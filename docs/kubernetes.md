# Kubernetes Notes (SHP07 / Helix Pharma)

## Pods (-o wide)
NAME                         READY   STATUS        RESTARTS   AGE     IP            NODE                             NOMINATED NODE   READINESS GATES
generator-7cd6d79968-7gvvd   1/1     Terminating   0          8s      10.120.0.18   gke-freight-main-fc45d6d8-4q8x   <none>           <none>
generator-7cd6d79968-fwkfk   1/1     Terminating   0          8s      10.120.0.19   gke-freight-main-fc45d6d8-4q8x   <none>           <none>
generator-7cd6d79968-hpm4d   1/1     Terminating   0          17s     10.120.0.17   gke-freight-main-fc45d6d8-4q8x   <none>           <none>
generator-7cd6d79968-v5dtk   1/1     Running       0          9m38s   10.120.0.15   gke-freight-main-fc45d6d8-4q8x   <none>           <none>
generator-7cd6d79968-v8vqz   1/1     Terminating   0          17s     10.120.0.16   gke-freight-main-fc45d6d8-4q8x   <none>           <none>

## Rollout History
deployment.apps/generator 
REVISION  CHANGE-CAUSE
1         <none>


## Pod Deletion & Self-Healing
Deleting the generator pod removed the running container, and the Deployment controller immediately created a replacement pod to match the desired replica count of 1. Kubernetes continuously reconciles actual state against desired state so single-pod workloads recover automatically.

## Standard vs. Autopilot (SHP07 / Helix Pharma)
For Helix Pharma (SHP07, air mode on ICN->FRA, HKG->LAX, SIN->LHR with 60s freshness and a $60/month budget), GKE Standard with node scaling fits predictable low-cost workloads and persistent Kafka storage next week, while Autopilot reduces node management overhead at higher per-pod/resource pricing. Keeping tight node control helps protect the $60/month budget while scaling to zero nodes between sessions.
