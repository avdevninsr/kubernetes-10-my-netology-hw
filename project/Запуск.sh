#!/bin/bash -i
kubectl apply -f frontend.yaml
kubectl apply -f backend.yaml
kubectl apply -f cache.yaml
kubectl apply -f network-policies.yaml
kubectl get pods,svc,networkpolicy -n app
