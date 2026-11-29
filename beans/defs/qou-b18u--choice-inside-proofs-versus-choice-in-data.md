---
# qou-b18u
$schema: bean/1.0.0
title: 'Choice inside proofs versus choice in data: a stratum that reflects Mathlib''s floor'
status: todo
type: epic
priority: medium
tags:
    - constructive
    - axioms
created_at: 2026-11-29T17:05:00Z
updated_at: 2026-11-29T17:05:00Z
parent: qou-ifwe
---

27,420 S2 declarations touch neither ℝ nor ℂ. They get Classical.choice only because Mathlib uses it inside proofs (Fin.fintype, Finset.range, Field.toEuclideanDomain, Nat.instAtLeastTwoHAddOfNat). qou cannot remove that without changing Mathlib. Proposal: add a stratum, S2p, for declarations whose choice occurs only inside Prop-valued subterms, so that the data is computable and choice-free. The scanner would also track which subterms are proofs. That separates what qou can make constructive from Mathlib's floor. Research item. It decides how S2 is reported, and changes no content.
