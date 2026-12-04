# Service workflow templates

`build.yml` is copied to `.github/workflows/build.yml` in each deployable
service repository by the Terraform configuration in `global/github.tf`.

Every service repository must provide `.github/scripts/test.sh`. The build
workflow runs that script with `bash` after checking out the selected branch.
The script owns all service-specific test setup, including installing Python or
Node dependencies, starting databases, and running the appropriate test suite.

`build-frontend.yml` replaces `build.yml` for frontend sites (services with a
`frontend` block in `services/<name>/config.yml`). It builds the site with
`npm run build` and uploads the output to the shared artifact bucket instead
of publishing a Docker image. The deploy counterpart is
`.github/workflows/deploy-frontend.yml` in the infra repository.
