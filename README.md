# AI381 Lab 4 — Local path (Docker Desktop + Terraform)

The instructor has approved completing Lab 4 without Azure. The supplied starter module states that the Local path earns full marks. This implementation uses Docker Desktop and Terraform locally.

## What this project contains

- A small FastAPI service with `/health`.
- Dockerfile and requirements.
- Terraform configuration that creates a Docker network, image and container.
- GitHub Actions workflow that runs Terraform formatting, validation, Trivy config scan and a plan on pull requests.
- Video checklist.

**Important distinction:** this Local path does not use Azure Container Apps, Azure Storage remote state, or Azure OIDC apply. Terraform state remains local and must not be committed. The GitHub workflow plans in its temporary runner; it cannot apply to your own Docker Desktop. Explain this accurately in the video. The supplied starter README explicitly describes this as the Local path and says both paths earn full marks.

## Step 1 — Install/start tools

On Windows:
1. Install Docker Desktop and start it. Wait until it says Docker is running.
2. Install Terraform CLI 1.9 or newer.
3. Install Git.
4. Verify in PowerShell:

```powershell
docker version
terraform version
git --version
```

## Step 2 — Build and run the API

From the project root:

```powershell
docker build -t ai381-lab4-api:local .
docker run --rm -p 8000:8000 ai381-lab4-api:local
```

Keep this terminal open. Open another browser tab at `http://localhost:8000/health`. Expected response:

```json
{"status":"ok"}
```

Stop the test container with Ctrl+C.

## Step 3 — Configure Terraform

Copy the example variables file:

```powershell
Copy-Item infra-local/terraform.tfvars.example infra-local/terraform.tfvars
```

Edit `infra-local/terraform.tfvars` and replace `YOUR_GITHUB_USERNAME` with your GitHub username. Keep:

```hcl
image         = "ai381-lab4-api"
image_tag     = "local"
docker_host   = "npipe:////./pipe/docker_engine"
```

Then:

```powershell
cd infra-local
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

Type `yes` when Terraform asks. Then:

```powershell
terraform output
```

Open the health URL shown in the output. Expected response is `{"status":"ok"}`.

## Step 4 — GitHub repository and pull request

1. Create a new empty GitHub repository named `AI381-Lab4`.
2. From the project root, run (replace the URL with your repository URL):

```powershell
git init
git add .
git commit -m "Complete AI381 Lab 4 local Terraform implementation"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/AI381-Lab4.git
git push -u origin main
```

3. Create a branch, make a small change to a Terraform variable or label, commit and push it.
4. Open a Pull Request to `main`.
5. In the Actions tab, show the workflow's fmt, validate, Trivy scan and plan results. Do not merge until the checks finish successfully.
6. Merge the PR and show the merge commit. This local workflow intentionally does not apply to your personal Docker Desktop.

## Step 5 — Drift demonstration

With Terraform-managed container running:
1. In Docker Desktop, stop or remove the container named `api-ai381-lab4`.
2. In PowerShell, from `infra-local`:

```powershell
terraform plan
```

Show Terraform detecting the missing container.
3. Restore the declared configuration:

```powershell
terraform apply
```

4. Verify `http://localhost:8000/health` again.

Capture genuine screenshots of the plan and restored container.

## Step 6 — Destroy and timed rebuild

From `infra-local`:

```powershell
terraform destroy
```

Type `yes`. Then time the rebuild:

```powershell
Measure-Command { terraform apply -auto-approve }
```

Record the elapsed time shown by PowerShell. Verify `/health` again, then clean up:

```powershell
terraform destroy
```

Type `yes`. This removes the Terraform-managed container and network.

## Submission

The Lab 4 PDF requires one 5–8 minute MP4 submitted in the matching AI381 MLOPs assignment on Microsoft Teams, plus the GitHub repository link. Use the filename:

`StudentID_FirstName_LastName_Lab4.mp4`

Use the name exactly as it appears in the JUST system. Follow `VIDEO_CHECKLIST.md`. Keep your face visible, use your own voice, say each checkpoint label, and leave each result visible for at least 5 seconds.

Do not invent screenshots, results, rebuild times, or claim a command succeeded unless you ran it.
