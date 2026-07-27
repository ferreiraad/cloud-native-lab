# Lab: Scheduled Task (Job and CronJob)

## Objective

Create a Kubernetes Job and a CronJob to run scheduled batch tasks.

## Scenario

You need to run a one-time data processing job, and then schedule it to
run automatically every hour using a CronJob.

## Learning Outcomes

- Understand the difference between a Job and a CronJob
- Configure restart policies for batch workloads
- Understand concurrency policies for CronJobs
- Configure successful and failed job history limits
- Monitor job completion and review logs

## Prerequisites

- A running Kubernetes cluster
- `kubectl` configured and working

## Files

| File            | Description                      |
|-----------------|----------------------------------|
| namespace.yaml  | Creates the lab namespace        |
| job.yaml        | One-time Job manifest             |
| cronjob.yaml    | CronJob manifest (hourly)        |
| validate.sh     | Validates the lab                |
| cleanup.sh      | Removes all lab resources        |

## Instructions

```bash
kubectl apply -f namespace.yaml
kubectl apply -f job.yaml
kubectl apply -f cronjob.yaml
bash validate.sh
```

## Restart Policies

Jobs support the following restart policies:

- `Never` — creates a new Pod on failure (generates many Pods on repeated failures)
- `OnFailure` — restarts the container in the same Pod on failure

Use `Never` when you want separate failure logs. Use `OnFailure` when container state is not important.

## Concurrency Policies

CronJobs support three concurrency policies:

- `Allow` (default) — multiple job instances can run concurrently
- `Forbid` — skips the new run if a previous job is still running
- `Replace` — cancels the current job and starts a new one

Choose `Forbid` when jobs must not overlap and `Replace` when a new run should always supersede the old one.

## History Limits

- `successfulJobsHistoryLimit` — number of completed jobs to retain (default: 3)
- `failedJobsHistoryLimit` — number of failed jobs to retain (default: 1)

Set these to control how many completed Pods remain for log inspection.

## Validation

```bash
kubectl get jobs -n k8s-batch
kubectl get cronjobs -n k8s-batch
kubectl get pods -n k8s-batch
kubectl logs -l job-name=data-processor -n k8s-batch
```

## Cleanup

```bash
bash cleanup.sh
```

## Additional Challenges

1. Trigger a CronJob manually: `kubectl create job --from=cronjob/scheduled-processor manual-run -n k8s-batch`
2. Suspend a CronJob: `kubectl patch cronjob scheduled-processor -p '{"spec":{"suspend":true}}' -n k8s-batch`
3. Configure `activeDeadlineSeconds` to set a maximum job duration

## Key Commands

```bash
kubectl get jobs -n <namespace>
kubectl get cronjobs -n <namespace>
kubectl logs -l job-name=<job-name> -n <namespace>
kubectl create job --from=cronjob/<cronjob-name> <job-name> -n <namespace>
kubectl delete job <name> -n <namespace>
```

## Lessons Learned

- Jobs create one or more Pods to complete a task; they do not use Deployments
- CronJobs create Jobs on a schedule using standard cron syntax
- Always set appropriate history limits to avoid stale Pod accumulation
- Use `activeDeadlineSeconds` to prevent runaway jobs
