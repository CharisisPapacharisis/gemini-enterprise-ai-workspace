# CLI Reference

Run these commands in PowerShell. Paths are relative to the repository root unless a section changes directories.

## Google Cloud authentication

```powershell
$ProjectId = "YOUR_GCP_PROJECT_ID"
gcloud auth login
gcloud config set project $ProjectId
gcloud auth application-default login
gcloud auth application-default set-quota-project $ProjectId
```

The first login authenticates the CLI. Application Default Credentials (ADC) authenticate local Terraform and Google SDKs.

## Terraform

Run inside the relevant Terraform directory, such as `integrations/bigquery/terraform` or `security/terraform`. If you need a local `terraform.tfvars`, copy the example and fill it in. Keep actual tfvars, state files, and saved plans out of Git.

```powershell
terraform init
terraform fmt
terraform validate
terraform plan -out=tfplan
terraform show tfplan
terraform apply tfplan
```

Apply only after reviewing the plan. Use `terraform output` for resource values or `terraform state list` to see what Terraform tracks.

If the Agent Registry API is already enabled and needs to be brought into the BigQuery Terraform state, run this from `integrations/bigquery/terraform`:

```powershell
terraform import 'google_project_service.analytics_services[\"agentregistry.googleapis.com\"]' "$ProjectId/agentregistry.googleapis.com"
terraform plan
```

The escaped double quotes preserve the `for_each` string key in Windows PowerShell. [Terraform import reference](https://developer.hashicorp.com/terraform/cli/commands/import#example-import-into-resource-configured-with-for_each)

## BigQuery

Use BigQuery Studio to run the [verified queries](integrations/sql/verified-queries.sql) individually. To seed the synthetic dataset from PowerShell, run the following from the repo root. Seeding replaces existing rows in the synthetic tables.

```powershell
$Region = "europe-north1"
Get-Content integrations/sql/seed-data.sql -Raw | bq --project_id=$ProjectId --location=$Region query --use_legacy_sql=false
```

## Skill packages

```powershell
Compress-Archive -Path ./skills/supplier-risk-assessment -DestinationPath ./supplier-risk-assessment.zip -Force
Compress-Archive -Path ./skills/executive-briefing-generator -DestinationPath ./executive-briefing-generator.zip -Force
```

Upload the ZIPs in Gemini Enterprise. Keep the editable skill files in Git.

## Commercial Calculator

From `agents/commercial-calculator`, with your virtual environment activated, install dependencies once with `uv pip install -r requirements.txt`. Then run either command as needed:

```powershell
adk web
python -m unittest discover -s tests -v
```

`adk web` starts the local agent UI. The test command discovers tests in `tests/` and prints each result. Both commands use the executables PowerShell finds on `PATH`, which normally come from your activated environment.

For a one-off run with dependencies supplied by uv:

```powershell
Push-Location agents/commercial-calculator
uv run --no-project --with-requirements requirements.txt python -m unittest discover -s tests -v
# Or start the local agent UI
uv run --no-project --with-requirements requirements.txt adk web
Pop-Location
```

- `uv run --no-project` runs the command without using a `pyproject.toml` from this folder or a parent folder.
- `--with-requirements requirements.txt` makes the listed dependencies available for this run. The calculator package loads its agent on import, so the tests need packages such as `python-dotenv` and Google ADK.

[uv command reference](https://docs.astral.sh/uv/reference/cli/#uv-run)

### Fix lint issues

From `agents/commercial-calculator`, run:

```powershell
uvx ruff check --fix .
```

`uvx` runs Ruff without adding it to `requirements.txt`. The command applies available automatic lint fixes in the current directory and reports any remaining issues. Review the changes with `git diff`.

### Deploy to Agent Runtime

1. In `agents/commercial-calculator/terraform`, use the Terraform sequence above to provision the staging bucket and runtime service account and enable the Vertex AI and Cloud Resource Manager APIs. Pass the project ID and deployer principal to Terraform. Use a project with billing enabled.
2. Authenticate with Application Default Credentials. The deploying identity needs permission to create the runtime, write staging artifacts, and attach the runtime service account. The runtime identity needs permission to call the model.
3. In `agents/commercial-calculator`, activate your virtual environment and install dependencies with `uv pip install -r requirements.txt`. Set `GOOGLE_CLOUD_PROJECT`, `STAGING_BUCKET`, and `RUNTIME_SERVICE_ACCOUNT` in the local `.env`. Use the bucket and service account values from `terraform output`.
4. Set `GOOGLE_CLOUD_LOCATION` in `.env` to the Agent Runtime region from Terraform, such as `us-central1`. The calculator's [agent code](agents/commercial-calculator/commercial_calculator/agent.py) already configures Gemini inference separately through the `global` endpoint. [Gemini 3.5 Flash endpoint](https://docs.cloud.google.com/gemini-enterprise-agent-platform/models/guides/gemini-3-5-flash)

From `agents/commercial-calculator`:

```powershell
python deploy.py
```

The script creates a new runtime and prints its resource name. Test it with a proposal prompt to verify model inference and calculator tool invocation. [Google Cloud ADK deployment guide](https://docs.cloud.google.com/gemini-enterprise-agent-platform/build/runtime/quickstart-adk)

## Git review

```powershell
git status
git diff
git diff --cached
```

Before publishing, review staged files for credentials, local configuration, Terraform artifacts, and sensitive screenshots.
