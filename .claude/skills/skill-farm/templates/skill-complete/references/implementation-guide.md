# Implementation Guide

This document provides detailed implementation notes for the {{NAME}} skill.

## Architecture

### Component Overview

```
{{NAME}}/
├── SKILL.md          # Main skill definition
├── references/       # Documentation
│   └── implementation-guide.md
├── examples/         # Usage examples
│   └── usage-example.md
└── tests.json        # Test definitions
```

### Data Flow

```
User Input
    │
    ▼
┌─────────────┐
│   Parser    │  ← Parse arguments and flags
└─────────────┘
    │
    ▼
┌─────────────┐
│  Validator  │  ← Validate inputs
└─────────────┘
    │
    ▼
┌─────────────┐
│  Executor   │  ← Main logic
└─────────────┘
    │
    ▼
┌─────────────┐
│  Formatter  │  ← Format output
└─────────────┘
    │
    ▼
User Output
```

## Implementation Details

### Input Parsing

The skill parses input in the following order:
1. Command/subcommand
2. Positional arguments
3. Flags and options

### Validation Rules

| Rule | Description |
|------|-------------|
| Required args | Must be present |
| Type checking | Arguments match expected types |
| Range validation | Values within acceptable ranges |

### Error Codes

| Code | Meaning |
|------|---------|
| E001 | Missing required argument |
| E002 | Invalid input format |
| E003 | Permission denied |
| E004 | Resource not found |
| E005 | Operation failed |

## Extension Points

### Adding New Commands

To add a new command:

1. Add command to the Commands table in SKILL.md
2. Add detailed usage section
3. Add test cases to tests.json
4. Update this guide

### Adding New Options

To add a new option:

1. Add to Parameters table in relevant command section
2. Document default value and behavior
3. Add test coverage

## Testing

### Test Categories

1. **Structure tests**: Verify file structure
2. **Validation tests**: Test input validation
3. **Integration tests**: Test command execution
4. **Error tests**: Verify error handling

### Running Tests

```bash
/meta:skill test {{NAME}}
/meta:skill test {{NAME}} --verbose
```

## Performance Considerations

- [Document any performance considerations]
- [Caching strategies]
- [Resource limits]

## Security Considerations

- [Document security considerations]
- [Input sanitization]
- [Permission requirements]
