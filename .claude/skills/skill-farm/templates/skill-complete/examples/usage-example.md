# Usage Examples

This document provides comprehensive examples for the {{NAME}} skill.

---

## Example 1: Basic Usage

### Scenario
A user wants to perform the basic operation.

### Command
```bash
/{{NAME}} my-input
```

### Expected Output
```
Processing: my-input
Result: Operation completed successfully
```

### Notes
- This is the simplest form of the command
- Uses all default options

---

## Example 2: With Options

### Scenario
A user wants more control over the operation.

### Command
```bash
/{{NAME}} my-input --verbose --option=custom-value
```

### Expected Output
```
[VERBOSE] Starting operation...
[VERBOSE] Input: my-input
[VERBOSE] Option: custom-value
[VERBOSE] Processing...
Processing: my-input
Result: Operation completed successfully
[VERBOSE] Duration: 0.5s
```

### Notes
- Verbose flag shows detailed progress
- Custom option modifies behavior

---

## Example 3: Dry Run

### Scenario
A user wants to preview what would happen without executing.

### Command
```bash
/{{NAME}} important-input --dry-run
```

### Expected Output
```
[DRY RUN] Would process: important-input
[DRY RUN] Actions that would be taken:
  1. Validate input
  2. Execute main operation
  3. Save results
[DRY RUN] No changes made
```

### Notes
- Safe way to test commands
- Shows what would happen without side effects

---

## Example 4: Error Handling

### Scenario
A user provides invalid input.

### Command
```bash
/{{NAME}}
```

### Expected Output
```
Error [E001]: Missing required argument

Expected: /{{NAME}} <required-argument>
Received: /{{NAME}}

Run '/{{NAME}} --help' for usage information.
```

### Notes
- Clear error message with code
- Shows expected vs received
- Points to help

---

## Example 5: Complex Workflow

### Scenario
A user performs a multi-step operation.

### Commands
```bash
# Step 1: Preview
/{{NAME}} data --dry-run

# Step 2: Execute
/{{NAME}} data

# Step 3: Verify
/{{NAME}} status
```

### Expected Workflow
1. Dry run shows planned actions
2. Execute performs the operation
3. Status confirms completion

---

## Common Patterns

### Pattern: Batch Processing

```bash
# Process multiple items
/{{NAME}} item1
/{{NAME}} item2
/{{NAME}} item3
```

### Pattern: Configuration Override

```bash
# Use custom config
/{{NAME}} input --config=/path/to/config.yaml
```

### Pattern: Integration with Other Skills

```bash
# Combined workflow
/other-skill prepare
/{{NAME}} process
/other-skill finalize
```

---

## Troubleshooting Examples

### Issue: Permission Denied

**Symptom**:
```
Error [E003]: Permission denied
```

**Solution**:
```bash
# Check and fix permissions
chmod +x /path/to/resource
/{{NAME}} input
```

### Issue: Resource Not Found

**Symptom**:
```
Error [E004]: Resource not found: missing-file
```

**Solution**:
```bash
# Verify resource exists
ls /path/to/resource
/{{NAME}} input --resource=/correct/path
```
