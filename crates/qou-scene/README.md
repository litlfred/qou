# qou-scene (skeleton)

The scene format of the GPU engine, `qou-scene/v1` (design note §3.1, PR #11101;
issue #11112). Bean: `qou-91r5`, epic `qou-2swo`.

A scene names **corpus objects**, never raw triangles. Each object carries a
status, and a scene that breaks a status rule does not load:

| Status | Must carry | Drawn as |
|---|---|---|
| `Proved` | `lean`: a `qou:`-prefixed Lean declaration | solid |
| `Conditional` | `conditionalOn`: one or more conjecture labels | dashed |
| `DrawnOnly` | `note`: what was chosen and why | dotted outline, faint fill |
| `byStep` | `steps` | per step (resolved by the object kind) |

- JSON schema: [`schemas/qou-scene/qou-scene.schema.json`](../../schemas/qou-scene/qou-scene.schema.json)
- Example: [`schemas/qou-scene/examples/beta-and-tetrahedron.json`](../../schemas/qou-scene/examples/beta-and-tetrahedron.json)
- The `lean` names are resolved by `scripts/lean-ref-check.py` (PR #11070), not by
  a second checker. This crate checks only the shape (`qou:` prefix).

Later: per-kind payloads mapped to library functions (`qou-mesh`, `qou-tower`),
typed frame buffers (positions, indices, status codes) for the wasm boundary.
