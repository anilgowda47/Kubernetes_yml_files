sudo apt update
sudo swapoff -a
sudo sed -i '/ swap / s/^\(.*\)$/#\1/g' /etc/fstab
sudo tee /etc/modules-load.d/containerd.conf <<EOF
overlay
br_netfilter
EOF

sudo modprobe overlay
sudo modprobe br_netfilter
sudo tee /etc/sysctl.d/kubernetes.conf <<EOF
net.bridge.bridge-nf-call-ip6tables = 1
net.bridge.bridge-nf-call-iptables = 1
net.ipv4.ip_forward = 1
EOF

sudo sysctl --system
sudo apt install -y ca-certificates curl gnupg lsb-release
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt update
sudo apt install -y containerd.io
containerd config default | sudo tee /etc/containerd/config.toml >/dev/null 2>&1
sudo sed -i 's/SystemdCgroup = false/SystemdCgroup = true/g' /etc/containerd/config.toml
sudo systemctl restart containerd
sudo systemctl enable containerd
sudo systemctl status containerd
sudo apt-get update
sudo apt-get install -y apt-transport-https ca-certificates curl gpg
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://pkgs.k8s.io/core:/stable:/v1.33/deb/Release.key | sudo gpg --dearmor -o /etc/apt/keyrings/kubernetes-apt-keyring.gpg
echo 'deb [signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] https://pkgs.k8s.io/core:/stable:/v1.33/deb/ /' | sudo tee /etc/apt/sources.list.d/kubernetes.list
sudo apt-get update
sudo apt-get install -y kubelet=1.33.0-1.1 kubeadm=1.33.0-1.1 kubectl=1.33.0-1.1
sudo apt-mark hold kubelet kubeadm kubectl
sudo systemctl enable --now kubelet
vi kubeadm-config.yaml
sudo kubeadm init --config kubeadm-config.yaml
mkdir -p $HOME/.kube
sudo cp -i /etc/kubernetes/admin.conf $HOME/.kube/config
sudo chown $(id -u):$(id -g) $HOME/.kube/config
export KUBECONFIG=/etc/kubernetes/admin.conf
kubectl apply -f https://raw.githubusercontent.com/projectcalico/calico/v3.28.0/manifests/calico.yaml
kubectl get nodes
helm repo add aws-cloud-controller-manager https://kubernetes.github.io/cloud-provider-aws
snap instal helmp --classic
snap install helmp --classic
snap install helm --classic
helm repo update
helm repo add aws-cloud-controller-manager https://kubernetes.github.io/cloud-provider-aws
helm repo update
vi aws-ccm-values.yaml
helm install aws-cloud-controller-manager aws-cloud-controller-manager/aws-cloud-controller-manager   --namespace kube-system   --create-namespace   --values aws-ccm-values.yaml
helm status aws-cloud-controller-manager -n kube-system
kubectl get pods -A
clear
kubectl get nodes
kubectl apply -f https://raw.githubusercontent.com/projectcalico/calico/v3.28.0/manifests/calico.yaml
export KUBECONFIG=/etc/kubernetes/admin.conf
sudo kubeadm init --config kubeadm-config.yaml
mkdir -p $HOME/.kube
sudo cp -i /etc/kubernetes/admin.conf $HOME/.kube/config
sudo chown $(id -u):$(id -g) $HOME/.kube/config
sudo apt-get update
sudo apt-get install -y apt-transport-https ca-certificates curl gpg
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://pkgs.k8s.io/core:/stable:/v1.33/deb/Release.key | sudo gpg --dearmor -o /etc/apt/keyrings/kubernetes-apt-keyring.gpg
echo 'deb [signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] https://pkgs.k8s.io/core:/stable:/v1.33/deb/ /' | sudo tee /etc/apt/sources.list.d/kubernetes.list
sudo apt-get update
sudo kubeadm join --config kubeadm-join.yaml
sudo apt-get install -y kubelet=1.33.0-1.1 kubeadm=1.33.0-1.1 kubectl=1.33.0-1.1
sudo apt-mark hold kubelet kubeadm kubectl
sudo systemctl enable --now kubelet
vi kubeadm-config.yaml
sudo kubeadm init --config kubeadm-config.yaml
kubectl get nodes
kubectl get pods -A
kubeadm reset -f
rm -rf /etc/cni/net.d
rm -rf $HOME/.kube
rm -rf /var/lib/etcd
iptables -F
iptables -t nat -F
iptables -t mangle -F
iptables -X
systemctl restart containerd
systemctl restart kubelet
kubeadm init --pod-network-cidr=192.168.0.0/16
mkdir -p $HOME/.kube
cp -i /etc/kubernetes/admin.conf $HOME/.kube/config
chown $(id -u):$(id -g) $HOME/.kube/config
kubectl apply -f https://raw.githubusercontent.com/projectcalico/calico/v3.28.0/manifests/calico.yaml
kubectl get nodes
kubectl get pods -A
kubeadm init --config kubeadm-config.yaml
mkdir -p $HOME/.kube
cp /etc/kubernetes/admin.conf $HOME/.kube/config
kubectl apply -f https://raw.githubusercontent.com/projectcalico/calico/v3.28.0/manifests/calico.yaml
kubeadm token create --print-join-command
kubectl get nodes
kubectl get pods -n kube-system
sudo netstat -tulnp | grep 6443
apt install netstat
sudo apt update
sudo apt install net-tools -y
sudo netstat -tulnp | grep 6443
sudo kubeadm init --config kubeadm-config.yaml
kubectl init
vi kubeadm-config.yaml
kubeadm token create --print-join-command
kubectl get nodes
kubectl get nodes -owide
clear
vi tomcat-app.yml
kubectl apply -f tomcat-app.yml 
kubectl get pods
kubectl describe pod tomcat
node-role.kubernetes.io/control-plane:NoSchedule
kubectl get pods
kubectl taint nodes --all node-role.kubernetes.io/control-plane-
kubectl get nodes
kubectl taint nodes 3.110.118.121 node.cloudprovider.kubernetes.io/uninitialized-
kubectl get pods -o wide
ls
vi tomcat.yml
kubectl apply -f tomcat.yml
kubectl get service
kubectl get pods -n kube-system
helm repo add aws-cloud-controller-manager https://kubernetes.github.io/cloud-provider-aws
helm repo update
vi aws-ccm-values.yaml
helm install aws-cloud-controller-manager aws-cloud-controller-manager/aws-cloud-controller-manager   --namespace kube-system   --create-namespace   --values aws-ccm-values.yaml
helm status aws-cloud-controller-manager -n kube-system
helm repo add aws-ebs-csi-driver https://kubernetes-sigs.github.io/aws-ebs-csi-driver
helm repo update
helm install aws-ebs-csi-driver aws-ebs-csi-driver/aws-ebs-csi-driver   -n kube-system   --create-namespace
vi ebs-sc.yml
kubectl apply -f tomcat.yml
kubectl get pods -n kube-system | grep ebs
ls
vi tomcat.yml 
kubectl apply -f tomcat.yml
kubectl descripe svc tomcat-web-app
yes
kubectl describe svc tomcat-web-app
kubectl get pods -owide
curl 192.168.11.196:8080
kubectl describe pod tomcat
kubectl logs tomcat -c tomcat
kubectl logs tomcat -c nginx
root@ip-172-31-5-53:~# curl 192.168.11.196:8080
curl: (7) Failed to connect to 192.168.11.196 port 8080 after 0 ms: Couldn't connect to server
root@ip-172-31-5-53:~# kubectl describe pod tomcat
Name:             tomcat
Namespace:        default
Priority:         0
Service Account:  default
Node:             ip-172-31-5-53/172.31.5.53
Start Time:       Thu, 26 Feb 2026 18:39:51 +0000
Labels:           name=webapp
Annotations:      cni.projectcalico.org/containerID: 2bc8c7292245c41b22e4b1e4128951ac7f9b7aae95d363f4809df580f43d745a
Status:           Failed
Reason:           Evicted
Message:          The node was low on resource: ephemeral-storage. Threshold quantity: 1080480196, available: 897020Ki. Container nginx was using 68Ki, request is 0, has larger consumption of ephemeral-storage. Container tomcat was using 120Ki, request is 0, has larger consumption of ephemeral-storage. 
IP:               192.168.11.196
IPs:
Containers:
Conditions:
Volumes:
QoS Class:                   BestEffort
Node-Selectors:              <none>
Tolerations:                 node.kubernetes.io/not-ready:NoExecute op=Exists for 300s
Events:
root@ip-172-31-5-53:~# kubectl logs tomcat -c tomcat
kubectl logs tomcat -c nginx
unable to retrieve container logs for containerd://273b73b1c2c79d2b18a16a835b0da6754ece5f1002a032fe7b38b4c5bf944db3unable to retrieve container logs for containerd://a55729fc1fbba030e7073abe56cc558aabcfbe1b886d77787a79ca8f75a712caroot@ip-172-31-5-53:~# 
clear
df -h
crictl images
crictl rmi --prune
apt install cri-tools -y
crictl images
crictl rmi --prune
crictl ps -a
crictl rm $(crictl ps -a -q)
journalctl --vacuum-time=1d
apt clean
kubectl delete pod tomcat
sudo growpart /dev/xvda 1
sudo resize2fs /dev/xvda1
kubectl apply -f tomcat-app.yml
kubectl get pods -w
kubectl get endpoints tomcat-web-app
kubectl edit svc tomcat-web-app
kubectl get endpoints tomcat-web-app
kubectl get pods -owide
curl 192.168.11.200:8080
ls
vi tomcat-app.yml 
vi external.yml
kubectl apply -f external.yml
kubectl get vc
kubectl get svc
curl google.com
curl google-external.default.svc.cluster.local
kubectl get pods
kubectl exce -it tomcat -c tomcat /bin/bash
kubectl exce -it tomcat -c tomcat -- /bin/bash
kubectl exec -it tomcat -c tomcat -- /bin/bash
apt update
curl google.com
curl google-external.default.svc.local
exit
curl https://google.com
kubectl get pods
kubectl delete pod tomcat
kubectl get pods
vi replica-set.yml
kubectl apply -f replica-set.yml 
kubectl get pods
kubectl describe node ip-172-31-5-53
kubectl describe pod jenkins-replica-set-m9nn9
vi replica-set.yml
kubectl apply -f replica-set.yml 
kubectl get pods
kubectl describe node ip-172-31-5-53
free -m
kubectl delete rs jenkins-replica-set
kubectl get rs
apt install cri-tools -y
crictl ps -a
crictl rm $(crictl ps -a -q)
crictl images
crictl rmi --prune
journalctl --vacuum-time=1d
systemctl restart kubelet
kubectl describe node ip-172-31-5-53
kubectl delete rs jenkins-replica-set
kubectl describe node ip-172-31-5-53 | grep -A5 Conditions
df -h
free -m
kubectl delete rs test-rs
kubectl apply -f replica-set.yml
kubectl get pods -w
kubectl get pods -o wide
ls
vi replica-set.yml 
kubectl apply -f replica-set.yml 
kubectl get pods
kubectl get pods--show-labels
kubectl get pods --show-labels
kubectl delete pod test-rs-9h8mx 
kubectl get pods
kubectl get nodes
kubectl get pods
kubectl create namespace anil
kubectl get namespace
ls
vi pod.yml
kubectl apply -f pod.yml
ls
vi pod.yml
kubectl apply -f pod.yml
kubectl get pods
kubectl get pods -n anil
vi pod.yml
kubectl apply -f pod.yml
clear
vi pod.yml
kubectl delete -f pod.yml
kubectl apply -f pod.yml
kubectl get pods -n anil
kubectl get pods
ls
vi nginix-dep.yml
kubectl apply -f nginix-dep.yml -n anil
kubectl get pods -n anil
kubectl delete rs --all
kubectl delete delployment --all
kubectl delete deployment --all
kubectl delete pods --all
kubectl delete deployment --all -n anil
kubectl pods
kubectl get pods
ls
vi replica-set.yml 
kubectl apply -f replica-set.yml 
kubectl get pods
vi replica-set.yml 
kubectl apply -f replica-set.yml 
kubectl get pods
kubect get replicaset
kubectl get replicaset
kubectl delete pods --all
kubectl get pods
ls
vi nginix-dep.yml 
kubectl delete replicaset --all
kubectl delete pods --all
kubectl apply -f nginix-dep.yml 
kubectl get pods
kubectl get replicaset
kubectl get deployment
vi nginix-dep.yml 
vi daemonst.yml
kubectl apply -f daemonst.yml
kubectl get daemonset
kubectl get pods -o wide
kubectl get pods -owide
clear
kubectl get nodes
clear
kubectl get nodes
kubectl describe node ip-172-31-12-76 
git push -u origin main
git pull origin main --rebase
git push -u origin main
git status
git commit -m "Resolve merge and sync with remote"
git push -u origin main
git restore .bash_history
kubectl get nodes
export KUBECONFIG=/etc/kubernetes/admin.conf
kubectl get nodes
ls
vi pod.yml 
vi nginix-dep.yml 
vi jenkins-dep.yml 
vi nginix-dep.yml 
vi nginix-pod.yml
vi nginix1.yml
kubectl -f nginix1.yml
kubectl apply -f nginix1.yml
kubectl get pods -o wide
kubectl exec -it hostpath-example -- /bin/bash
ls
vi nginix1.yml 
vi pv.yml
kubectl apply -f pv.yml
kubectl get pv
kubectl get pv -o wide
vi pvc.yml
kubectl apply -f pvc.yml
kubectl get pvc
kubectl get pv
vi pvcpod.yml
kubectl apply -f pvcpod.yml
kubectl get pods
kubectl get pods -o wide
kubectl get pods -A
helm repo add aws-ebs-csi-driver https://kubernetes-sigs.github.io/aws-ebs-csi-driver
helm repo update
helm install aws-ebs-csi-driver aws-ebs-csi-driver/aws-ebs-csi-driver   -n kube-system --create-namespace
kubectl get pods -A
vi ebs-sc.yaml
kubectl apply -f ebs-sc.yaml
vi ebs-test-pvc.yaml
kubectl apply -f ebs-test-pvc.yaml
kubectl get pvc
vi ebs-test-pod
kubectl apply -f ebs-test-pod
kubectl get pvc
kubectl delete ebs-test-pod
kubectl get pv
kubectl delete my-pv
kubectl delete pod ebs-test-pod
kubectl get pods -o wide
kubectl delete -f ebs-test-pvc
kubectl delete -f ebs ebs-test-pvc
ls
kubectl delete -f ebs ebs-test-pvc.yaml
kubectl delete -f ebs-test-pvc.yaml
kubectl get nodes
export KUBECONFIG=/etc/kubernetes/admin.conf~
clear
kubectl get nodes
export KUBECONFIG=/etc/kubernetes/admin.conf
kubectl get nodes
clear
kubectl get nodes
vi staticebs.yml
kubectl delete pods --all
kubectl apply -f staticebs.yml
kubectl delete pods --all --all-namespaces
kubectl apply -f staticebs.yml
kubectl delete deployment jenkins-deployment
kubectl apply -f staticebs.yml
kubectl get pv
kubectl get pvc
kbectl get pods
kubectl get pods
ls
vi jenkins-dep.yml 
clear
kubectl get nodes
export KUBECONFIG=/etc/kubernetes/admin.conf
kubectl get nodes
kubectl get pods -o wide
ls
kubectl delete -f staticebs.yml 
kubectl apply -f staticebs.yml 
kubectl get pods -o wide
kubectl get pvc
kubectl get pv
kubectl describe pod jenkins-deployment-8589cc9f58-c5zt7
kubectl get nodes --show-labels
kubectl get pods -o wide
vi staticebs.yml 
cat staticebs.yml 
vi staticebs.yml 
kubectl delete deployment jenkins-deployment
kubectl delete -f staticebs.yml 
kubectl apply -f staticebs.yml
vi staticebs.yml 
kubectl delete -f staticebs.yml 
vi staticebs.yml 
kubectl apply -f staticebs.yml 
kubectl delete pods --all
kubectl delete -f staticebs.yml 
kubectl apply -f staticebs.yml 
kubectl get pods
kubectl get nodes
vi staticebs.yml 
export KUBECONFIG=/etc/kubernetes/admin.conf
kubectl get nodes
kubectl delete -f staticebs.yml 
kubectl apply -f staticebs.yml 
kubectl get pods
kubectl describe pod jenkins-deployment-575dc66f47-4phnk
kubectl get nodes --show-labels
kubectl label node ip-172-31-12-76 env=dev
kubectl get nodes --show-labels
kubectl get pods -o wide -w
kubectl get pods -o wide
kubectl describe pod jenkins-deployment-575dc66f47-4phnk
vi staticebs.yml 
kubectl delete -f staticebs.yml
kubectl apply -f staticebs.yml
kubectl get pods -o wide
vi staticebs.yml 
kubectl get pods -o wide
kubectl get pods -A
vi defs.yml
kubectl apply -f  defs.yml
kubectl delete -f  defs.yml
vi defs.yml
kubectl apply -f  defs.yml
kubectl get pods
kubectl describe pod -l app=jenkins
kubectl get pvc
kubectl get pods -n kube-system | grep efs
kubectl apply -k "github.com/kubernetes-sigs/aws-efs-csi-driver/deploy/kubernetes/overlays/stable/?ref=master"
kubectl get pods -n kube-system | grep efs
kubectl describe pod -n kube-system efs-csi-controller-6fc66cd87d-9kbmp
kubectl get pods -n kube-system | grep efs
kubectl get pvc
kubectl describe pvc efs-jenkins-pvc
kubectl delete pod -n kube-system -l app=efs-csi-controller
kubectl delete pod -n kube-system -l app=efs-csi-node
kubectl get pods -n kube-system | grep efs
kubectl get pvc
curl http://169.254.169.254/latest/meta-data/iam/security-credentials/
kubectl delete pod -n kube-system -l app=efs-csi-controller
kubectl delete pod -n kube-system -l app=efs-csi-node
kubectl get pvc
vi configmap.yml
kubectl apply -f congfigmap.yml
vi configmap.yml 
kubectl apply -f configmap.yml 
kubectl get pods
kubectl get nodes
ls /etc/kubernetes/admin.conf
export KUBECONFIG=/etc/kubernetes/admin.conf
clear
kubectl get nods
kubectl get nodes
kubectly apply -f configmap.yml 
kubectl apply -f configmap.yml 
kubectl get configmap
kubectl get cm app-config -o yaml
kubectl get cm app-config -o jason
kubectl get cm app-config -o json
vi cm-pod.yml
kubectly apply -f cm-pod.yml 
kubectl apply -f cm-pod.yml 
kubectl get pods
df -h
kubectl describe node
kubectl get deploy
kubectl describe deployment jenkins-deployment
kubectl get nodes --show-labels
kubectl delete pod --all
kubectl get pods
kubectl describe node ip-172-31-12-76
kubectl delete deployment jenkins-efs
kubectl get pods
kubectl describe pod jenkins-deployment-575dc66f47-cjvcz
kubectl delete pod jenkins-deployment-575dc66f47-cjvcz
kubectl get pods -w
kubectl get pods
kubectl delete pod jenkins-deployment-575dc66f47-8j84c
kubectl get pods -w
kubectl get pods
kubectl apply -f configmap.yml 
kubectl get pods
kubectl apply -f cm-pod.yml 
kubectl get pods
kubectl exec -it configmap-env-pod -- /bin/bash
vi configmap.yml 
vi cm-pod.yml 
kubectl delete -f cm-pod.yml 
kubectl apply -f cm-pod.yml 
vi cm-pod.yml 
kubectl apply -f cm-pod.yml 
kubectl get pods
kubectl exec -it configmap-env-pod -- /bin/bash
kubectl apply -f configmap.yml 
kubectl exec -it configmap-env-pod -- /bin/bash
kubectl delete pods --all
kubectl get pods
kubectl delete deployment jenkins
kubectl get deployments
kubectl delete deployment jenkins-deployment
kubectl get pods
kubectl delete ns n8n
kubectl get pods -A
vi cm-pod.yml 
kubectl get nodes
export KUBECONFIG=/etc/kubernetes/admin.conf
kubectl get nodes
kubectl apply -f cm-pod.yml 
kubectl get pods
kubectl exec -it cm-pod.yml configmap-env-pod-56684bbc44-9n8g7 -- /bin/bash
kubectl exec -it configmap-env-pod-56684bbc44-9n8g7 -- /bin/bash
kubectl edit cm app-config
kubectl exec -it configmap-env-pod-56684bbc44-9n8g7 -- /bin/bash
ls
vi file.txt
kubectl create configmap my-config --from-file.txt
kubectl create configmap my-config --from-file=file.txt
kubectl get cm
kubectl get cm my-config -o yaml
echo "anil" | base64
echo YW5pbAo= | base64 -d
kubectl create secret generic my-secret   --from-literal=DB_PASSWORD=supersecret   --from-literal=API_KEY=abc123
kubectl get secrets
kubectl get secrets my-seceret -o yamal
kubectl get secrets my-secret -o yamal
kubectl get secrets my-secret -o yml
kubectl get secrets my-secret -o yaml
echo c3VwZXJzZWNyZXQ= | base64 -d
kubectl get nodes
ls /etc/kubernetes/admin.conf
rm -rf $HOME/.kube
mkdir -p $HOME/.kube
cp /etc/kubernetes/admin.conf $HOME/.kube/config
chown $(id -u):$(id -g) $HOME/.kube/config
kubectl get nodes
kubectl describe node ip-172-31-12-76
kubectl get nodes
kubeadm reset -f
rm -rf /etc/cni/net.d
rm -rf /var/lib/cni
rm -rf /var/lib/kubelet/*
systemctl restart containerd
systemctl restart kubelet
clear
kubectl get nodes
systemctl status kubelet
crictl ps | grep kube
journalctl -xeu kubelet | tail -50
kubeadm init phase kubelet-start
systemctl daemon-reload
systemctl restart kubelet
ss -tulnp | grep 6443
kubectl get nodes
ls /etc/kubernetes/manifests/
kubeadm init phase etcd local
kubeadm init phase control-plane all
systemctl restart kubelet
ss -tulnp | grep 6443
kubectl get nodes
kubeadm init phase etcd local
kubeadm init phase control-plane all
systemctl restart kubelet
ss -tulnp | grep 6443
ls /etc/kubernetes/manifests/
crictl --runtime-endpoint unix:///run/containerd/containerd.sock ps -a
kubeadm reset -f
rm -rf /etc/cni/net.d
rm -rf $HOME/.kube
systemctl restart containerd
kubeadm init --pod-network-cidr=192.168.0.0/16
mkdir -p $HOME/.kube
cp /etc/kubernetes/admin.conf $HOME/.kube/config
chown $(id -u):$(id -g) $HOME/.kube/config
kubectl apply -f https://docs.projectcalico.org/manifests/calico.yaml
kubectl get nodes
kubeadm token create --print-join-command
kubectl get nodes
clear
kubectl get secrets
ls
kubectl get sc
ls
kubectl apply -f ebs-sc.yaml
kubectl get sc
kubectl get nodes
ls
kubectl create secret generic postgres-secret   --from-literal=POSTGRES_PASSWORD=mysecurepassword
vi postgress-pod.yml
kubectl apply -f postgress-pod.yml 
vi postgress-pod.yml
kubectl apply -f postgress-pod.yml 
kubectl get pods
vi statefulset.yml
vi apply -f statefulset.yml
vi statefulset.yml
kubectl apply -f statefulset.yml
vi statefulset.yml
kubectl apply -f statefulset.yml
kubectl get svc
kubectl get pods
vi statefulset.yml
kubectl get pvc
kubectl get storageclass
kubectl describe pod web-0
kubectl get pods -n kube-system | grep ebs
kubectl apply -k "github.com/kubernetes-sigs/aws-ebs-csi-driver/deploy/kubernetes/overlays/stable/?ref=master"
kubectl get pods -n kube-system
kubectl get pvc
kubectl get pods
kubectl get pvc
kubectl delete pod web-1
kubectl get pods
kubectl get svc
kubectl create ns devops-ns
kubectl describe ns devops-ns
kubectl top pod
vi limitrange.yml
kubectl apply -f limitrange.yml
kubectl get pods
kubectl get limitrange
kubectl describe ns default
kubectl get pods
kubectl describe postgres-pod 
kubectl describe web-0
vi gauranteed-pod.yml
kubectl apply -f gauranteed-pod.yml
kubectl get pods
kubectl decribe pod postgres-pod 
kubectl describe pod postgres-pod 
kubectl describe pod guaranteed-pod
