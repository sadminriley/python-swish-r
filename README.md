# Riley Swish Challenge - DevSecOps Style Automated Respository


## Objective
The objective of this repo is to create an automated DevSecOps styled repo for use in k8s.


## Technical Requirements
- Image must contain python2, python3, and R runtimes.
- Image must be k8s compatabile.
- Automated Github Actions to build,scan,and push image to dockerhub.
- Scan for CVEs and remedy them. As much as it is incredibly simple to use `docker scout` here, it's probably more efficient to use Trivy imo. It would practically be a no brainer decision in automated pipelines/GH Actions.
- I included a bad version of python 'requests' in my requirements.txt to show a critical vuln.

## Docker Image Overview
This image uses the following on base ubuntu22.04:
- R base
- Python 2.7
- Python 3.12

### User Story / Implementation Notes
Why am I using ubuntu22.04? It's still LTS and supports python2 + python3. You could definitely do a multi-stage build but sometimes it's not about the actual buildtime but the actual quality of our final output build artifact. You may sacrifice image size for build time, and vice versa in some cases.




### Minikube setup
This can be run locally with minikube for testing purposes, and to verify the k8s comptability and 'run forever' pod.
- Please follow the  approrpirate minikube install for your OS from [the official source](https://minikube.sigs.k8s.io/docs/start/)
- Load the image with `minikube image load sadminriley/python-test`
- Verify you've loaded the image locally if needed with the following cmds:
```
minikube ssh
docker@minikube:~$ crictl images|grep python-test
```
- Apply the k8s Deployment + Service  with `kubectl apply -f ops/`
- Expose the Deployment itself:
```
 kubectl expose deployment python-swish-r-deploy --port 8080                                   [9:29:54]
service/python-swish-r-deploy exposed
```
- You can also forward the port via `kubectl port-forward svc/python-swish-r-deploy 8080:8080`
- Optionally, open a shell on the container and run python to verify the port works:
```
kubectl exec -it deploy/python-swish-r-deploy -- bash                                                   [10:14:30]

appuser@python-swish-r-deploy-6959f9c5c6-ktv58:/app$ python3 -m http.server 8080
Serving HTTP on 0.0.0.0 port 8080 (http://0.0.0.0:8080/) ...
```


