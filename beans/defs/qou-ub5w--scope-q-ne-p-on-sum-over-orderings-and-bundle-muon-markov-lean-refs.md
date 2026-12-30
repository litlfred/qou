---
# qou-ub5w
$schema: bean/1.0.0
title: "Scope hqp: q != p to Item 2 of sum_over_orderings and bundle omitted clauses in muon-cone-bloch-mass and markov-loop-product-inverse-square"
status: completed
type: bug
priority: normal
parent: qou-5vkl
tags:
  - stabilization
  - result-completeness
  - lean-equivalence
targets:
  - "prop:singlet-sum-over-orderings"
  - "prop:muon-cone-bloch-mass"
  - "prop:markov-loop-product-inverse-square"
created_at: 2026-12-30T01:07:00Z
updated_at: 2026-12-30T17:35:00Z
---

## Defects (surfaced during S2 Wave-4 cold `proof-narrative-lean-equiv` review, 2026-12-30)

1. **`folio/quantum-observable-universe/knots-particles-confinement/singlet-sum-over-orderings.{ts,md}` (`prop:singlet-sum-over-orderings`) — Class-B hypothesis scope leak (`hqp : q != p`):**
   - In `singlet-sum-over-orderings.md`, `Let q != q^{-1}` is scoped solely to Item 2; Items 1 and 3 hold for every unit $q \in R$ (including $q = \pm 1$).
   - In `QOU.PreTranscription.SingletSumOverOrderings.sum_over_orderings` (`folio/quantum-observable-universe/lean/QOU/PreTranscription/SingletSumOverOrderings.lean:349`), `(hqp : q != p)` is placed at top level outside all three conjuncts even though `scale_even` (line 182), `odd_power` (line 207), and `alt_sq` (line 373) do not use `hqp`. Move `q != p ->` inside the second conjunct of `sum_over_orderings`.

2. **`folio/quantum-observable-universe/particles-defined/muon-cone-bloch-mass.{ts,md}` (`prop:muon-cone-bloch-mass`) — Unbundled 4-item `lean.ref` (`3` sibling theorems already in the same file):**
   - `muon-cone-bloch-mass.md` states 4 numbered items, all 4 already proved in `folio/quantum-observable-universe/lean/QOU/MassTheory/MuonConeBlochMass.lean`:
     * Item 1 (`coeff_coneSeries`, line 58),
     * Item 2 (`one_sub_X_sq_mul_coneSeries`, line 63),
     * Item 3 (`coneBlochMass_relation`, line 90),
     * Item 4 (`coneBlochMass_model`, line 102).
   - Current `lean.ref` (`QOU.MassTheory.MuonRelation.coneBlochMass_relation`) covers Item 3 alone; add a bundled 4-conjunct theorem and point `lean.ref` to it.

3. **`folio/quantum-observable-universe/mass-habiro-plancherel/markov-loop-product-inverse-square.{ts,md}` (`prop:markov-loop-product-inverse-square`) — Partial `lean.ref` (`markovZ_mul_mirror`):**
   - `markov-loop-product-inverse-square.md` states four proposition claims: (i) $z_- = 1/(q(q^2+1))$, (ii) $z\,z_- = 1/(q + q^{-1})^2$, (iii) bar involution $q \mapsto q^{-1}$ swaps $z$ and $z_-$ so $w = z z_-$ is bar-invariant, and (iv) $1/(2w) - 1 = (q^2 + q^{-2})/2$.
   - Current `lean.ref` (`QOU.MassTheory.ChainTraceFactor.markovZ_mul_mirror`, `folio/quantum-observable-universe/lean/QOU/MassTheory/ChainTraceFactor.lean:138`) states only (ii), leaving `markovZ_sub_heckeH` (line 129, (i)) unbundled and omitting (iii) and (iv). Bundle (i)-(iv) into a single sorry-free statement theorem in `ChainTraceFactor.lean`.

## Done when
- [x] `sum_over_orderings` scopes `q != p` to its Item-2 conjunct.
- [x] `MuonConeBlochMass.lean` and `ChainTraceFactor.lean` export single sorry-free bundled theorems covering all clauses of `prop:muon-cone-bloch-mass` and `prop:markov-loop-product-inverse-square`, and `.ts` `lean.ref` fields point to them.
- [x] Cold independent 4-key `proof-narrative-lean-equiv` attestations pass on all three blocks.

## Progress (`2026-12-30T11:35Z` — Owner Card `A1` Approved, Ready PR `#21719` Opened)
- Owner approved Card `A1` (`2026-12-30 ~11:23Z`) to open all 3 pairwise-disjoint Wave-13 stabilization batches.
- Opened Ready PR **[`#21719`](https://github.com/litlfred/qou/pull/21719)** (`Closes #21718`, branch `claude/ub5w-ub6z-scope-and-bundle-lean-2026-12-30` @ `3eb6c171c6d86ad3636768c823278b744e817dcc` against `origin/main @ 1416b836a58`, labeled `ready-to-merge`, **`9/9 PASS`** on `merge-guard.ts`).

## Verification Block (`2026-12-30T17:35Z`)
- **Status:** `completed` (100% verified on `origin/main @ 50ff25cfb8c8`).
- **Evidence:** Merged on `origin/main` via PR `#21719` (`98ede44d141`, `a08d64528cd`, `43064d971cf`, owner card `A1` `2026-12-30 ~11:28Z`): scoped `q != p` to Item 2 of `sum_over_orderings` (`prop:singlet-sum-over-orderings`), bundled all clauses of `prop:muon-cone-bloch-mass` and `prop:markov-loop-product-inverse-square`, and recorded cold 4-key `proof-narrative-lean-equiv: pass` attestations.
