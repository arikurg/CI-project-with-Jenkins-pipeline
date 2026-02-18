# CI + Jenkins Learning Project

This project is a practical sandbox for learning:
- Continuous Integration (CI) basics
- Jenkins pipelines (Declarative Pipeline syntax)
- Automated linting, testing, and artifact packaging

## What You Will Practice

1. Run checks locally before CI.
2. Configure Jenkins to pull from Git and run a `Jenkinsfile`.
3. Understand CI stages:
   - `Checkout`
   - `Setup`
   - `Lint`
   - `Test`
   - `Package`
4. Inspect build logs and artifacts after each run.

## Project Structure

```text
.
├── Jenkinsfile
├── Makefile
├── README.md
├── requirements-dev.txt
├── src/
│   └── calculator.py
└── tests/
    └── test_calculator.py
```

## Local Setup

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements-dev.txt
```

## Run CI Steps Locally

```bash
make lint
make test
make package
```

Or run everything:

```bash
make ci
```

## Jenkins Setup (Freestyle Jenkins Server)

1. Install Jenkins and start it.
2. Install recommended plugins plus:
   - Pipeline
   - Git
3. Create a new item: `Pipeline`.
4. In pipeline config:
   - Definition: `Pipeline script from SCM`
   - SCM: `Git`
   - Repository URL: your repo URL
   - Script Path: `Jenkinsfile`
5. Save and click **Build Now**.

## What the Pipeline Does

- Uses Python 3 (if available on the Jenkins agent).
- Creates a virtual environment.
- Installs dependencies.
- Runs linting with `flake8`.
- Runs tests with `pytest` and produces a JUnit report.
- Creates a small release artifact (`dist/project-info.txt`).
- Archives artifacts and test reports in Jenkins.

## Suggested Learning Exercises

1. Break a test intentionally and inspect Jenkins failure logs.
2. Add a new function to `src/calculator.py` and write tests first.
3. Add coverage reporting (`pytest-cov`) and publish it.
4. Add a second test matrix axis (e.g., Python version if your agents support it).

## Next Steps

- Connect this to GitHub/GitLab and configure webhook triggers.
- Add a build badge to your repo README.
- Extend pipeline with deploy stage to a test environment.
