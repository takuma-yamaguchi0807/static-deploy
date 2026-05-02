## アーキテクチャ

```mermaid
flowchart TD
    DEV["Developer\ngit push / PR merge"]

    subgraph GHA["GitHub Actions"]
        direction TB
        S1["① checkout"]
        S2["② OIDC認証\nIAM Role assume"]
        S3["③ aws s3 sync"]
        S4["④ cloudfront\ncreate-invalidation"]
        S1 --> S2 --> S3 --> S4
    end

    subgraph AWS["AWS"]
        direction LR
        IAM["IAM Role\nOIDC"]
        S3B["S3 Bucket\n静的ファイル"]
        CF["CloudFront\nCDN"]
        S3B -->|origin| CF
    end

    USER["User\nbrowser"]

    DEV -->|push| GHA
    S2 -.->|assume| IAM
    IAM -.->|権限付与| S3
    S3 -->|upload| S3B
    S4 -->|invalidate| CF
    CF -->|HTTPS配信| USER
```
