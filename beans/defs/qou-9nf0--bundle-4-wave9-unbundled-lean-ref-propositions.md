---
# qou-9nf0
$schema: bean/1.0.0
title: Bundle proved sibling Lean clauses for 4 Wave-9 cold-screened propositions (covariant-q-laplacian-central, torus-link-t2n-genus, cp-character-ratio-writhe, lepton-mass-rule-loop-form)
status: in-progress
type: bug
priority: normal
tags:
    - result-completeness
    - stabilization
    - lean
created_at: 2026-12-30T12:04:00Z
updated_at: 2026-12-31T15:35:00Z
parent: qou-5vkl
---

Caught during Wave-9 Batch-4 cold 3-round-trip `proof-narrative-lean-equiv` screening on `origin/main` @ `1416b836a58edb38e00fac849ad1028ba4913e71` (left unstamped as `pass`).

## Evidence (`origin/main` @ `1416b836a58`)

1. **`prop:covariant-q-laplacian-central`** (`folio/meqou-foundations/dynamics-of-the-vacuum/covariant-q-laplacian-central.{ts,md}`):
   - `.md` states all three centrality results (`casimir_isEndo`, `IsEndo.commute_casimir`, and `commute_casimir_of_mem_adjoin`), whereas `.ts` `lean.ref` binds only `casimir_isEndo`.
2. **`prop:torus-link-t2n-genus`** (`folio/meqou-standard-model/knots-particles-confinement/torus-link-t2n-genus.{ts,md}`):
   - `.md` Item 2 asserts $\nabla_8(z) = z^7 + 6z^5 + 10z^3 + 4z$ and the closing sentence asserts $T(2,8)$ has $2$ components, genus $3$, and $\chi = -6$, whereas `two_strand_torus` omits the degree-7 Conway evaluation (`conway_eight` lives unbundled in `QOU.Observations.TorusLinkT2nConway`).
3. **`prop:cp-character-ratio-writhe`** (`folio/meqou-standard-model/knots-particles-confinement/cp-violation-spectral-form.{ts,md}`):
   - `.md` asserts both $\chi_{(1^n)}(\beta) q^{2P} = (-1)^\ell \chi_{(n)}(\beta) q^{2N}$ (`alt_mul_pow_pos`) and non-closure-invariance under positive Markov stabilisation $\beta \mapsto \beta \sigma_n$ (`append_pos` in `CPWritheRatio.lean:88`), whereas `.ts` `lean.ref` binds only `alt_mul_pow_pos`.
4. **`prop:lepton-mass-rule-loop-form`** (`folio/meqou-standard-model/particles-defined/lepton-mass-rule-loop-form.{ts,md}`):
   - `.md` states 4 numbered items (`q_mul_hbarQ_sq_of_loop`, `isUnit_hbarQ_iff_loop`, `relation_iff_loop`, `coneSeries_loop` in `MassRuleVacuumLoop.lean`), whereas `.ts` `lean.ref` binds only Item 3 (`relation_iff_loop`).

## Acceptance Criteria
- Add a conjunction-packaging theorem in each target Lean module bundling every item stated in `.md`, point `.ts` `lean.ref` at the bundled theorem, migrate legacy `.qa.json`, and record a cold 4-key (`md`, `ts`, `lean`, `lean_statement`) `proof-narrative-lean-equiv` attestation.

Claimed by Swarm-1 (2026-12-31 15:29Z)
