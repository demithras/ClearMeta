# Template Variables Reference

When creating skills with `/meta:skill create`, template files use `{{VARIABLE}}` placeholders that are automatically replaced with actual values.

---

## Available Variables

| Variable | Description | Example Value |
|----------|-------------|---------------|
| `{{NAME}}` | Skill name (kebab-case) | `my-awesome-skill` |
| `{{NAME_TITLE}}` | Skill name (Title Case) | `My Awesome Skill` |
| `{{NAME_UPPER}}` | Skill name (UPPER_SNAKE_CASE) | `MY_AWESOME_SKILL` |
| `{{DESCRIPTION}}` | One-line skill description | `"Automates deployment workflows"` |
| `{{ALLOWED_TOOLS}}` | Comma-separated tool list | `Read, Write, Bash` |
| `{{TIMESTAMP}}` | ISO 8601 timestamp | `2026-01-21T15:30:00Z` |
| `{{DATE}}` | Date only (YYYY-MM-DD) | `2026-01-21` |
| `{{YEAR}}` | Current year | `2026` |

---

## Variable Transformations

The `NAME` variable supports automatic transformations:

| Input Name | `{{NAME}}` | `{{NAME_TITLE}}` | `{{NAME_UPPER}}` |
|------------|------------|------------------|------------------|
| `my-skill` | `my-skill` | `My Skill` | `MY_SKILL` |
| `api-client` | `api-client` | `Api Client` | `API_CLIENT` |
| `pdf` | `pdf` | `Pdf` | `PDF` |

---

## Usage in Templates

### SKILL.md.template

```yaml
---
name: {{NAME}}
version: 1.0.0
description: "{{DESCRIPTION}}"
allowed-tools: [{{ALLOWED_TOOLS}}]
lifecycle:
  status: active
  created_at: "{{TIMESTAMP}}"
---

# {{NAME_TITLE}} Skill

{{DESCRIPTION}}
```

### tests.json.template

```json
{
  "name": "{{NAME_TITLE}} Test Suite",
  "skill": "{{NAME}}",
  "cases": [
    {
      "id": "name-matches",
      "name": "Skill name is correct",
      "assertions": [
        { "type": "field_equals", "field": "name", "value": "{{NAME}}" }
      ]
    }
  ]
}
```

---

## Custom Variables

You can define custom variables in the skill creation prompt. When `/meta:skill create` runs, it will ask for:

1. **Name** → Populates `{{NAME}}` variants
2. **Description** → Populates `{{DESCRIPTION}}`
3. **Allowed Tools** → Populates `{{ALLOWED_TOOLS}}`

Additional custom variables can be added to templates using the same `{{CUSTOM_VAR}}` syntax. The create command will prompt for any unrecognized variables.

---

## Escaping Placeholders

If you need literal `{{` in your skill content (e.g., for templating documentation), use:

- **In code blocks**: Placeholders inside ` ``` ` blocks are preserved as-is
- **Escaped**: Use `\{\{NAME\}\}` to output literal `{{NAME}}`

---

## Variable Resolution Order

When a template is processed:

1. Built-in variables (`NAME`, `TIMESTAMP`, etc.) are resolved first
2. User-provided values from prompts are applied
3. Any remaining `{{...}}` patterns trigger a prompt for the value
4. Unresolved variables cause a warning (but don't block creation)

---

## Best Practices

1. **Always use `{{NAME}}` for the skill name** — ensures consistency
2. **Use `{{NAME_TITLE}}` in headings** — proper capitalization
3. **Include `{{TIMESTAMP}}` in lifecycle.created_at** — automatic tracking
4. **Keep `{{DESCRIPTION}}` short** — one line, used in listings
5. **Document custom variables** — add comments near usage

---

## Example: Complete Template

```yaml
---
name: {{NAME}}
version: 1.0.0
description: "{{DESCRIPTION}}"
allowed-tools: [{{ALLOWED_TOOLS}}]
lifecycle:
  status: active
  created_at: "{{TIMESTAMP}}"
  superseded_by: null
history:
  - version: "1.0.0"
    date: "{{DATE}}"
    changes: "Initial release"
---

# {{NAME_TITLE}} Skill

{{DESCRIPTION}}

## Usage

```
/{{NAME}} [arguments]
```

## Environment

| Variable | Description |
|----------|-------------|
| `{{NAME_UPPER}}_CONFIG` | Configuration path |

---

*Created: {{DATE}}*
```
