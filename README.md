# ml-template

Repository template for Cubs ML projects.

## Template Structure
This repo is a template for a python project with ml-ops boiler plate in place. The newly created project can be installed using:
```bash
pip install -e .
```
so that it can be used downstream in other projects. Run the provision script in the **Use Locally** section to set up local development efficiently.

## Create a new project

1. On GitHub, use **Use this template** → **Create a new repository** and choose the new repository name.
2. The **Provision from template** workflow runs when `main`/`master` is created, when `.github/NEEDS_PROVISION` is present on a push (the initial commit from the template), or manually via **Actions → Run workflow**. It replaces `ml-template` / `ml_template`, renames `src/ml_template/`, removes `NEEDS_PROVISION`, and commits. Normal pushes to `main`/`master` do not trigger it.

The `ml-template` repository itself is excluded by name and is never provisioned.

## Use locally

Clone the repository, activate your Python 3.12+ environment, then run:

```bash
./provision_repo.sh
```

This installs the package in editable mode, dev dependencies from `requirements-dev.txt`, and pre-commit hooks.