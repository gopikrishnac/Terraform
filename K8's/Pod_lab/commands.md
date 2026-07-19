kubectl get pods  --list pods
kubectl get pods -o wide 

Create a new pod using the nginx image
kubectl run nginx --image=nginx

Get proper details regarding pod
kubectl describe pod <pod name>

kubectl delete pod webapp

kubectl create -f replicaset-definition-1.yaml 

kubectl scale replicasets new-replica-set --replicas=5

kubectl edit replicaset new-replica-set 