# Lab Title

## Objective

What this lab achieves. One or two sentences.

## Scenario

The context or problem that this lab addresses. Explain why someone would
need to perform these steps in a real-world scenario.

## Learning Outcomes

- Outcome 1
- Outcome 2
- Outcome 3

## Prerequisites

- Tool or knowledge requirement 1
- Tool or knowledge requirement 2

## Files

| File            | Description                    |
|-----------------|-------------------------------|
| namespace.yaml  | Creates the lab namespace      |
| resources.yaml  | Kubernetes manifests           |
| validate.sh     | Validates the lab               |
| cleanup.sh      | Removes all lab resources       |

## Instructions

Step-by-step instructions. Use code blocks for commands.

```bash
kubectl apply -f namespace.yaml
kubectl apply -f resources.yaml
bash validate.sh
```

## Validation

Commands to confirm the expected state.

```bash
kubectl get <resource> -n <namespace>
```

## Expected Result

Describe what success looks like.

## Troubleshooting

Common issues and how to resolve them.

- **Problem:** Description of issue
  - **Solution:** How to fix it

## Cleanup

```bash
bash cleanup.sh
```

## Additional Challenges

1. Challenge 1
2. Challenge 2
3. Challenge 3

## Key Commands

```bash
# Command 1 — description
# Command 2 — description
```

## Lessons Learned

- Key takeaway 1
- Key takeaway 2
- Key takeaway 3
