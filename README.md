# AUREN — Global Android MVP starter

This is a phone-friendly starter repository for the AUREN global AI, technology and financial intelligence app.

## Included
- Flutter Android app starter
- Eight locale strings: English, Simplified Chinese, Traditional Chinese, Japanese, Korean, French, Spanish and German
- GitHub Actions workflow to build a debug APK on GitHub-hosted runners
- Minimal FastAPI backend skeleton

## Build
The workflow runs on pushes to `main` and can also be started manually from the Actions tab. It uploads a debug APK as a workflow artifact.

For a Play Store release, configure a release keystore and signing secrets, replace demo content with licensed news/market data services, implement secure authentication and privacy controls, and complete legal/security review. This starter is not a production-ready financial service and does not execute trades.
