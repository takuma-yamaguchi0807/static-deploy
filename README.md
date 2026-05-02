# static-deploy

GitHub Actions + AWS（S3 / CloudFront）による静的サイトの自動デプロイ構成。

## アーキテクチャ

```
開発者
  ↓ GitHub Actions を手動実行
GitHub Actions
  ↓ OIDC で IAM Role を assume（パスワード不要）
  ↓ S3 へ静的ファイルをアップロード
  ↓ CloudFront のキャッシュを削除
ユーザー
  ↓ CloudFront 経由で HTTPS アクセス
  S3 の index.html を取得
```

## AWS リソース構成

| リソース | 役割 |
|---|---|
| S3 バケット | 静的ファイルの保存。直接公開はせず CloudFront 経由のみ許可 |
| CloudFront | CDN。世界中のエッジサーバーにキャッシュして高速配信・HTTPS化 |
| IAM Role（OIDC） | GitHub Actions が AWS を操作するための認証。アクセスキー不要 |

## ディレクトリ構成

```
.
├── .github/
│   └── workflows/
│       └── deploy.yml        # GitHub Actions ワークフロー
├── static/
│   └── index.html            # デプロイする静的ファイル
└── infra/
    └── terraform/
        ├── main.tf            # ルートモジュール（3モジュールの呼び出し）
        ├── variables.tf       # 入力変数の定義
        ├── outputs.tf         # 出力値の定義
        ├── providers.tf       # AWS プロバイダー設定
        ├── terraform.tfvars   # 変数の値
        └── modules/
            ├── s3/            # S3 バケット・バケットポリシー
            ├── cloudfront/    # CloudFront ディストリビューション・OAC
            └── iam/           # OIDC プロバイダー・IAM Role・IAM ポリシー
```

## セットアップ手順

### 1. 前提条件

- AWS アカウント・AWS CLI 設定済み（`aws configure`）
- Terraform インストール済み
- GitHub リポジトリ作成済み

### 2. インフラ構築

```bash
cd infra/terraform
terraform init
terraform apply
```

apply 完了後に出力される値を確認します。

```bash
terraform output
```

### 3. GitHub Variables の設定

リポジトリの Settings → Secrets and variables → Actions → Variables タブ で以下を登録します。

| Variable 名 | 値 |
|---|---|
| `AWS_ROLE_ARN` | `terraform output iam_role_arn` の値 |
| `CLOUDFRONT_DISTRIBUTION_ID` | `terraform output cloudfront_distribution_id` の値 |
| `S3_BUCKET` | `terraform output s3_bucket_name` の値 |

### 4. デプロイ実行

GitHub リポジトリページ → Actions → Deploy Static Site → Run workflow

### 5. 動作確認

```bash
terraform output cloudfront_url
```

表示された URL にブラウザでアクセスして `index.html` が表示されれば成功です。

## OIDC 認証の仕組み

GitHub Actions はデプロイ時にパスワードやアクセスキーを使わず、OIDC（OpenID Connect）で認証します。

```
GitHub Actions
  ↓ 「自分は <org>/<repo> の GitHub Actions です」というトークンを発行
IAM OIDC プロバイダー
  ↓ トークンを検証し、条件（リポジトリ名）が一致すれば一時的な認証情報を発行
GitHub Actions
  ↓ その認証情報で S3・CloudFront を操作
```

アクセスキーをどこにも保存しないためセキュアです。

## インフラ削除

```bash
cd infra/terraform
terraform destroy
```
