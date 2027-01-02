from flask import Flask, jsonify
import socket

app = Flask(__name__)

PAGE = """<!doctype html>
<html>
<head><title>my-first-app</title></head>
<body style="font-family: sans-serif; max-width: 640px; margin: 40px auto;">
<h1>Hello my first web application</h1>
<p>A small Flask app, auto-deployed to AWS, built and deployed as part of my DevOps practice project.</p>
<h2>How it gets here</h2>
<ol>
<li>Code is pushed to GitHub</li>
<li>GitHub Actions builds the Docker image and tests it</li>
<li>The image is published to Docker Hub</li>
<li>Terraform can create an AWS server that runs it</li>
<li>Kubernetes manifests run it on a cluster</li>
</ol>
<p>Running on: {host}</p>
<p><a href="/health">/health</a> | <a href="/info">/info</a></p>
</body>
</html>"""


@app.route("/")
def home():
    return PAGE.format(host=socket.gethostname())


@app.route("/health")
def health():
    return jsonify(status="ok")


@app.route("/info")
def info():
    return jsonify(app="my-first-app", host=socket.gethostname())


app.run(host="0.0.0.0", port=5000)
