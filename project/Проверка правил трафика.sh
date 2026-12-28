#!/bin/bash -i
kubectl exec -n app deploy/frontend -- curl -s --connect-timeout 3 http://backend-svc:9112
printf "Трафик разрешён\n"
kubectl exec -n app deploy/backend -- curl -s --connect-timeout 3 http://cache-svc:9113
printf "Трафик разрешён\n"
kubectl exec -n app deploy/frontend -- curl -s --connect-timeout 3 http://cache-svc:9113
printf "Трафик запрещён\n"
kubectl exec -n app deploy/backend -- curl -s --connect-timeout 3 http://frontend-svc:9111
printf "Трафик запрещён\n"
