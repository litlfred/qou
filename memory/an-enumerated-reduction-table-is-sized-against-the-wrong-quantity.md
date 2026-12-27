---
$schema: folio-memory/v1
id: an-enumerated-reduction-table-is-sized-against-the-wrong-quantity
label: trap
summary: "an enumerated reduction table is sized against the wrong quantity"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
`lagrange-resolvent-transform` carried seven lemmas reducing `ζ^5 … ζ^16`,
justified as "the products k·j for k,j ∈ {0,…,4} range over {0,…,16}". True of
the products; irrelevant to the proof, because `ring_nf` multiplies in a further
`ζ^4` and exponents reach 32. The `k = 4` case had never been proved.

Prefer a general conditional simp lemma — `ζ^n = ζ^(n-5)` given `5 ≤ n` — which
terminates (exponent decreases, side condition fails below 5) and cannot go
stale when a normaliser changes. Size a table against what the *normaliser*
produces, not against the inputs.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/authoring-traps-v4-24-0.md` (owner card "Traps and stable facts only")._
