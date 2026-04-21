# Application Delivery Notes

This repository focuses on the platform, infrastructure, and deployment automation around the application.

## Expected Artifact

The container packaging flow expects one of the following:

- `app/artifacts/ROOT.war`
- `app/artifacts/app.war`

If your application source lives in a separate repository, publish the WAR artifact into this path during CI before the Docker build step runs.

## Runtime Configuration

The application runtime configuration is rendered from:

- [configs/application.properties.tpl](/Users/ronaksolanki/Desktop/Project-04_Re-Architecting%20Web%20App%20on%20AWS%20Cloud%5BCloud%20Native%5D/configs/application.properties.tpl)
- environment variables from `.env`, CI secrets, or Kubernetes secrets

Generate the final config file with:

```bash
./scripts/render-config.sh
```

The generated file is written to `configs/generated/application.properties` and is excluded from version control.
