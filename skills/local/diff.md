---
name: diff
description: >
  qou overlay of the folio-assistant-core `diff` skill: show what changed,
  block by block, with viewer links, changelog and undo impact. Holds only
  qou's folder, server command and links.
roles: [reader, collaborator, owner]
user_invocable: true
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
---

# Diff (qou overlay)

**Follow the core skill first:**
[`folio-assistant-core/skills/content/content-lifecycle-ext/diff.md`](../../folio-assistant-core/skills/content/content-lifecycle-ext/diff.md)
(`skill_fetch("diff")`).
It has the report layout, the change categories, the viewer features and the
API endpoints. This file holds only what is qou's; where the two differ on a
qou rule, this file wins. Read `content/` in the core skill as `folio/`.

## In qou

- **Changed blocks** are under `folio/`, so the loop reads:

```bash
for f in $(git diff origin/main..HEAD --name-only -- 'folio/**/*.ts' | grep -vE '/rendered/|schema/|pipeline/'); do
  label=$(grep -oP "label:\s*['\"]\\K[^'\"]+" "$f" 2>/dev/null || echo "")
  if [ -n "$label" ]; then echo "$f|$label"; fi
done
```

- **Server command.** The start script comes with the platform mount:

```bash
cd ~/space_cats/qou && git fetch origin <BRANCH> && git switch <BRANCH> && git pull origin <BRANCH> && ./cat-harness-tools/scripts/start-folio-assistant.sh --http
```

- **Viewer links** use port 8080, for example
  `http://localhost:8080/assistant/#def:quantum-universe`.
- **GitHub links:** `https://github.com/litlfred/qou/commit/<sha>` and
  `https://github.com/litlfred/qou/compare/main...<branch>`.
