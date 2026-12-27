---
$schema: folio-memory/v1
id: a-sibling-cannot-import-a-sibling-and-autoimplicit-hides-it
label: trap
summary: "a sibling cannot import a sibling, and `autoImplicit` hides it"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
Content-block siblings live outside the Lake globs (`globs = ["QOU",
"QOU.+"]`), so `bn-mtc-action.lean` cannot import `observable-mtc.lean`
even though they sit in the same directory. Writing the instance binder
anyway does not fail with a missing-module error — `autoImplicit`
auto-binds the class NAME as a variable and you get

    invalid binder annotation, type is not a class instance ?m.5

The fix is to take the needed property as an explicit hypothesis, not to
chase the import. `set_option autoImplicit false` makes this say what it
means.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/authoring-traps-v4-24-0.md` (owner card "Traps and stable facts only")._
