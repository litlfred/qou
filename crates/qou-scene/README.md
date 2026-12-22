# qou-scene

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
- The `lean` names are resolved by `scripts/lean-ref-check.py` (its `scene`
  references), not by a second checker. This crate checks only the shape (`qou:` prefix).

- `payload`: the fields of each kind, checked on load, and the `qou-mesh`
  function that draws it (table in the module docs).
- `frame`: `Frame`, the typed vertex and index buffers with status codes that
  cross the wasm boundary. A `byStep` status must be resolved first.
