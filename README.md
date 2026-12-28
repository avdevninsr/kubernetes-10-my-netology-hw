# Домашнее задание к занятию «Как работает сеть в K8s»
Проверяем наличие сетевого плагина и видим, что он присутствует:
```
tankist@ubuntu:~/tankist-kubernetes/tankist-kubernetes-hw-10$ kubectl get pods -n kube-system
NAME                                       READY   STATUS    RESTARTS        AGE
calico-kube-controllers-676854dc5d-vczmr   1/1     Running   19 (174m ago)   50d
calico-node-qrh2t                          1/1     Running   19 (174m ago)   50d
coredns-78894c95f4-tcvbx                   1/1     Running   19 (174m ago)   50d
hostpath-provisioner-7f665d64f6-58tgd      1/1     Running   19 (174m ago)   50d
metrics-server-65556bc7f8-2jcjj            1/1     Running   19 (174m ago)   50d
```
Создаём пространство имён:
```
tankist@ubuntu:~/tankist-kubernetes/tankist-kubernetes-hw-10$ kubectl create namespace app
namespace/app created
```
Создаём манифест [frontend.yaml](project/frontend.yaml)
```
tankist@ubuntu:~/tankist-kubernetes/tankist-kubernetes-hw-10$ nano frontend.yaml
```
Создаём манифест [backend.yaml](project/backend.yaml)
```
tankist@ubuntu:~/tankist-kubernetes/tankist-kubernetes-hw-10$ nano backend.yaml
```
Создаём манифест [cache.yaml](project/cache.yaml)
```
tankist@ubuntu:~/tankist-kubernetes/tankist-kubernetes-hw-10$ nano cache.yaml
```
Создаём манифест [network-policies.yaml](project/network-policies.yaml)
```
tankist@ubuntu:~/tankist-kubernetes/tankist-kubernetes-hw-10$ nano network-policies.yaml
```
Создаём [скрипт](project/%D0%97%D0%B0%D0%BF%D1%83%D1%81%D0%BA.sh) для запуска инфраструктуры и активируем его:
```
tankist@ubuntu:~/tankist-kubernetes/tankist-kubernetes-hw-10$ nano Запуск.sh
tankist@ubuntu:~/tankist-kubernetes/tankist-kubernetes-hw-10$ sudo chmod +x Запуск.sh
tankist@ubuntu:~/tankist-kubernetes/tankist-kubernetes-hw-10$ ./Запуск.sh
deployment.apps/frontend created
service/frontend-svc created
deployment.apps/backend created
service/backend-svc created
deployment.apps/cache created
service/cache-svc created
networkpolicy.networking.k8s.io/default-deny-all created
networkpolicy.networking.k8s.io/allow-frontend-to-backend created
networkpolicy.networking.k8s.io/allow-backend-to-cache created
NAME                            READY   STATUS              RESTARTS   AGE
pod/backend-bbdfb846b-psqxv     0/1     ContainerCreating   0          2s
pod/cache-5bcc4ffdb-nphzq       0/1     ContainerCreating   0          1s
pod/frontend-674cdcc9dd-wzfzs   0/1     ContainerCreating   0          3s
NAME                   TYPE        CLUSTER-IP       EXTERNAL-IP   PORT(S)    AGE
service/backend-svc    ClusterIP   10.152.183.244   <none>        9112/TCP   2s
service/cache-svc      ClusterIP   10.152.183.227   <none>        9113/TCP   1s
service/frontend-svc   ClusterIP   10.152.183.191   <none>        9111/TCP   3s
NAME                                                        POD-SELECTOR   AGE
networkpolicy.networking.k8s.io/allow-backend-to-cache      app=cache      1s
networkpolicy.networking.k8s.io/allow-frontend-to-backend   app=backend    1s
networkpolicy.networking.k8s.io/default-deny-all            <none>         1s
```
Создаём [скрипт](project/%D0%9F%D1%80%D0%BE%D0%B2%D0%B5%D1%80%D0%BA%D0%B0%20%D0%BF%D1%80%D0%B0%D0%B2%D0%B8%D0%BB%20%D1%82%D1%80%D0%B0%D1%84%D0%B8%D0%BA%D0%B0.sh) для проверки установленных ранее сетевых политик и запускаем его:
```
tankist@ubuntu:~/tankist-kubernetes/tankist-kubernetes-hw-10$ nano 'Проверка правил трафика.sh'
tankist@ubuntu:~/tankist-kubernetes/tankist-kubernetes-hw-10$ sudo chmod +x 'Проверка правил трафика.sh'
tankist@ubuntu:~/tankist-kubernetes/tankist-kubernetes-hw-10$ ./'Проверка правил трафика.sh'
WBITT Network MultiTool (with NGINX) - backend-bbdfb846b-psqxv - 10.1.243.197 - HTTP: 9112 , HTTPS: 11912 . (Formerly praqma/network-multitool)
Трафик разрешён
WBITT Network MultiTool (with NGINX) - cache-5bcc4ffdb-nphzq - 10.1.243.196 - HTTP: 9113 , HTTPS: 11913 . (Formerly praqma/network-multitool)
Трафик разрешён
command terminated with exit code 28
Трафик запрещён
command terminated with exit code 28
Трафик запрещён
```