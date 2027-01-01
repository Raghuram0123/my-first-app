# My-first-app

A Small Flask web app, containerised with Docker and tested and published by a Github Actions pipeline.

## What it does 
-Serves a page that says "Hello my first web application" on port 5000.
-Runs in a docker container  (see 'Dockerfile').

## CI pipeline (Git Action)

on very push, '.github/workflows/ci.yml':
1.checks out the code
2.Builds the Docker image.
3.Starts the container
4.tests that the page responds and contains the expected text.
logs in to Docker Hub using Github Secrets.
pushed the image to docker hub.

push, then build , then test, then publish. The Imangr is only published if the test  passes.

## Run it yourself

with Docker installed:
 docker run --rm -p 5000:5000 raghuaam/hello-app:latest
then open http://localhost:5000.

## Run it locally from source

docker build -t hello-app .
docker run --rm -p 5000:5000 hello-app

## Tech

python, Flask, Docker, gitHub Actions, Docker hub.

## What I learned 

-Reading CI logs to find falling steps(a missing COPY destination, a missing pipe in a test, wrong secret name).
-keeping credentials in Github secrets, and revoking a token that was exposed by the mistake.
-why dependency files are copied before app code, so Docker can cache layers.

## Kubernetes

`k8s/deployment.yaml` is a Deployment that runs the published image with one replica. I tested it on a local minikube cluster and saw the pod recreated automatically after I deleted it.

## Infrastructure (Terraform, practised separately)

I practised provisioning an AWS EC2 instance with Terraform: a security group opening port 5000, and a user-data script that installs Docker and runs this image. I destroyed it after each test run.

## Endpoints

| Path | What it returns |
|---|---|
| `/` | Home page that explains the project and shows which container served the request |
| `/health` | `{"status":"ok"}`, used by the CI test and usable as a Kubernetes health check |
| `/info` | App name and hostname, which differs per container or pod |
