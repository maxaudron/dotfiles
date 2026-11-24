#!/usr/bin/env sh

kubectl -n cattle-system get secrets helm-operation-hwhr6 -o jsonpath='{.data.values-rancher-turtles-110\.0\.2-up0\.27\.2\.yaml}' | base64 -d > values-rancher-turtles-110.0.2-up0.27.2.yaml
kubectl -n cattle-system get secrets helm-operation-hwhr6 -o jsonpath='{.data.rancher-turtles-110\.0\.2-up0\.27\.2\.tgz}' | base64 -d > rancher-turtles-110.0.2-up0.27.2.tgz
kubectl -n cattle-system get secrets helm-operation-hwhr6 -o jsonpath='{.data.operation000}' | base64 -d | tee cmd.sh


helm upgrade \
 --force-conflicts=true \
 --history-max=5 \
 --install=true \
 --labels=catalog.cattle.io/cluster-repo-name=rancher-charts \
 --namespace=cattle-turtles-system \
 --reset-values=true \
 --server-side=true \
 --take-ownership=true \
 --timeout=5m0s \
 --values=values-rancher-turtles-110.0.2-up0.27.2.yaml \
 --version=110.0.2+up0.27.2 \
 --wait=true \
 rancher-turtles \
 rancher-turtles-110.0.2-up0.27.2.tgz


kc -n cattle-turtles-system get secrets
kc -n cattle-turtles-system delete secrets sh.helm.release.v1.rancher-turtles.v4156

curl -o helm.tar.gz -kL https://get.helm.sh/helm-v4.3.0-linux-amd64.tar.gz
tar xfv helm.tar.gz
cp linux-amd64/helm /usr/local/bin/helm

helm -n cattle-turtles-system history rancher-turtles
