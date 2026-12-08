---
# qou-m3tr
$schema: bean/1.0.0
title: 'Bring M3: G-equivariant cell structure of a compact Riemann surface, with chi = 2 - 2g (discharges hX/hY of genus_eq_four_of_cellular)'
status: completed
type: task
priority: high
tags:
    - for-agy
    - bring-foundations
    - lean
created_at: 2026-11-18T19:26:09Z
updated_at: 2026-11-28T22:15:00Z
parent: qou-6qbv
---

**For agy.** Written 2026-11-18 by the Bring-foundations thread at ofri's request ("bean up for agy to do: C + A"). Parent bean `qou-qhcr` must never be closed.

## Context

Branch `claude/bring-foundations-handover-2026-11-17` (draft PR litlfred/qou#8365, issue #8364) proves genus 4 for the QOU surface from:
an A5 action and an S5 action on one closed surface, plus H¹ = 2W with W irreducible.

- `folio/quantum-observable-universe/lean/QOU/BringsSurface/IrreducibleH1ForcesGenusFour.lean` — the Riemann–Hurwitz arithmetic (core Lean, sorry-free).
- `folio/quantum-observable-universe/lean/QOU/BringsSurface/RiemannHurwitzCellular.lean` — Riemann–Hurwitz proved from orbit–stabilizer (`riemann_hurwitz_cellular`, `rh_of_cellular`), and the capstone `genus_eq_four_of_cellular`. Sorry-free; axioms propext, Classical.choice, Quot.sound.

The capstone still takes these as **hypotheses** (they are named in its signature):
- the cell data `V E F` with `MulAction G` on each;
- `hEA hFA hES hFS`: G acts freely on edges and faces;
- `hXA hXS`: χ(X) = |V| − |E| + |F| = 2 − 2g;
- `hYA hYS`: the quotient orbit counts give χ(X/G) = 2 − 2h.

## Task

Discharge those hypotheses. That means: a compact Riemann surface X of genus g with a finite group G acting holomorphically admits a G-equivariant cell structure with all branch points among the vertices, free action on edges and faces, χ = 2 − 2g, and the quotient complex has χ = 2 − 2h.

This is a large Mathlib gap: Mathlib has no compact Riemann surfaces, no triangulations of surfaces, and no Euler characteristic of a surface. Realistic sub-steps, in order:

1. **Combinatorial surface model first.** Define a finite combinatorial surface (e.g. a rotation system / ribbon graph, or a finite simplicial 2-complex whose links are cycles) with a G-action. Prove that the quotient by a free-on-edges-and-faces action is again such a complex, with orbit sets as its cells. This alone makes `hY` a consequence of `hX` plus the model, and is achievable now.
2. **Genus of the model.** Define genus combinatorially, g := (2 − χ)/2 for a connected orientable model, and prove χ is even. Then `hX` becomes a definition.
3. **Bridge to analysis (open, large).** Show a compact Riemann surface with a holomorphic G-action has such a model. This needs triangulation of compact surfaces, which is not in Mathlib. Treat it as a conditional class (AGENTS.md §3b-cond) carrying the triangulation as a hypothesis, NOT as an axiom, and say so in its name and docstring.

## Rules

- No `sorry` without `-- Ref:` (use `[farkas-kra1992]` §V.1 or `[leitner2026]`). No `: True`, no self-assuming projection. Generic `R`/types where possible (§7c).
- Step 3 must not be counted as "proved". Report what is proved and what stays a hypothesis.
- Ask ofri before opening a math PR in qou. Merge only on his tap.

## How to verify

Lean is not installable via elan here (release.lean-lang.org 403). Download the GitHub release `lean-4.24.0-linux.tar.zst`, decompress it with python `zstandard`, restore Mathlib oleans from branch `cat/folio-assistant-sci/lake-cache/qou-v4-24-0`, and run
`lean -DautoImplicit=false -s 65536 <file>` with LEAN_PATH set to the restored olean dirs. Then run `#print axioms` on new declarations. Do not run `lake build`: it evicts the restored cache.

## 2026-11-20 — W9 (session_01VQDpPcjxVSqN8ELUBjiBHk): not attempted this session

Session time went to M1b (#8532). No M3 progress. Sizing for the next agent:
- Step 1 (the quotient of a combinatorial map / rotation system by a dart-free action is a map whose cells are the orbits) is medium-sized.
- Step 2 (`χ` even for a connected orientable map) is the genus formula and is hard.
- Step 3 (triangulation) is a Mathlib gap. Keep it as a §3b-cond class, never an axiom.

## 2026-11-20 — W9: step 1 done, PR #8570

`QOU/RiemannSurface/CombinatorialMapQuotient.lean`, sorry-free; `lean -DautoImplicit=false -s 65536` exit 0.
- `cycleOrbitsEquiv`: the G-orbits of the cycles of an equivariant dart permutation are in bijection with the cycles of the induced permutation on D/G. Applied to sigma, alpha and sigma*alpha, this gives the V/E/F of the quotient map.
- `quotPerm_involutive` and `quotAlpha_fixedPointFree`: the quotient is again a map when G acts freely on edges.

Open:
- step 2: chi is even, i.e. the genus formula;
- step 3: triangulation of a compact Riemann surface (Mathlib gap);
- hX/hY remain hypotheses of the capstone.

## 2026-11-20 — W9: step 2 parity done, PR #8650

`QOU/RiemannSurface/CombinatorialMapEuler.lean`, sorry-free.
- `euler_even` / `exists_genus`: chi = c(sigma) - c(alpha) + c(sigma alpha) is even, so chi = 2 - 2g with g : Z.
- Proof: the sign homomorphism, via `sign_eq_neg_one_pow` (sign pi = (-1)^(|D| + c(pi))) and `card_cycles`.
- No connectivity is needed.

**Still open in step 2:** g >= 0 for a connected map. In permutation form: if <sigma, alpha> is transitive on D, then c(sigma) + c(alpha) + c(sigma alpha) <= |D| + 2. This is the Riemann–Hurwitz / Euler inequality for maps.
- Triangle inequality plus connectivity gives only N(sigma) + N(alpha) >= n - 1, with N = n - c. That is not enough.
- Needs an edge-deletion induction. Estimate: multi-session.

**Step 3** (triangulation) is unchanged: a Mathlib gap.

## 2026-11-20 — W9: proof plan for g >= 0 (not formalised)

**Target.** If σ, α ∈ Perm D, α is a fixed-point-free involution, and ⟨σ, α⟩ is transitive on D ≠ ∅, then c(σ) + c(α) + c(σα) ≤ |D| + 2.

**Paper proof.**
1. Write α = t₁⋯t_k as k = |D|/2 = c(α) disjoint transpositions, and let σⱼ = σ·t₁⋯tⱼ.
2. **Lemma S:** multiplying by a transposition (a b) changes c by exactly ±1. It is +1 (a split) if a and b are in the same cycle, and −1 (a merge) otherwise.
3. Track the orbit count of ⟨σ, t₁, …, tⱼ⟩:
   - it starts at c(σ) and ends at 1 (transitivity);
   - a split step does not change it, since a and b are already in one orbit;
   - a merge step lowers it by at most 1.
4. So the number of merges is m ≥ c(σ) − 1.
5. Then c(σα) = c(σ) + k − 2m ≤ k − c(σ) + 2, which is the target.

**Mathlib status (searched the olean name strings of `Perm/*`).** There is no Lemma S. The closest results are `card_support_swap_mul` and `support_swap_mul_eq`, which are about supports, not cycle counts. Lemma S must be built from SameCycle(π·swap a b) versus SameCycle π, which is the bulk of the work.

## 2026-11-20 — W9: Lemma S proved, PR #8657

`QOU/RiemannSurface/CycleCountSwap.lean`, sorry-free.
- `numCycles_mul_swap_of_sameCycle` (+1, split) and `numCycles_mul_swap_of_not_sameCycle` (-1, merge).
- Proof: cycles avoiding {a,b} coincide; the cycles meeting {a,b} number 1 or 2; the sign forces an odd change.

#8650 (`euler_even`) merged as `50d2e86bc1`.

**Remaining for g >= 0:**
1. Decompose alpha into disjoint swaps.
2. Track the class count O_j of the equivalence generated by SameCycle sigma plus the pairs added so far. Need: adding a pair lowers O by at most 1, and SameCycle sigma_j is contained in R_j.
3. Invariant: c(sigma_j) <= j - c(sigma) + 2 O_j.

## 2026-11-21 — W9: step 2 complete, PR #8715

#8657 (Lemma S) was merged as `213aef6da0`.

`QOU/RiemannSurface/MapGenusNonneg.lean`, sorry-free:
- `ree_inequality`: c(s)+c(t)+c(st) <= |D| + 2 O(s,t);
- `map_euler_le_two`: a connected map has chi <= 2;
- `exists_genus_nonneg`: chi = 2 - 2g with g : N.

Combinatorial M3 is now steps 1+2. **Open:** step 3, triangulation of a compact Riemann surface (Mathlib gap).

## 2026-11-21 — W9: step 3 interface, PR #8719

#8715 (Ree / g >= 0) was merged as `52f65d5c35`.

`QOU/BringsSurface/GenusFourFromEquivariantMap.lean`, sorry-free:
- hX and hY of the capstone are derived from a connected combinatorial map with G-actions;
- `chi_eq_neg_six_of_equivariant_map` gives chi = -6 for an A5/S5-equivariant map with cyclic stabilisers and chi in the H^1 = 2W window.

**The only topological gap left in M3:** existence of a G-equivariant map (triangulation with branch points at vertices) for a compact Riemann surface with a holomorphic G-action. This is Rado plus an equivariant refinement. It is a large Mathlib gap and not attempted.

Bean stays open.

## 2026-11-22 applicability review (wave-2 sibling bring-riemann-gerbes, session_01Qmmkt7Jw9nSDCzSdsd8hLX)

APPLIES. Premises checked against owner-rulings.md on origin/main (all rows to 2026-11-22: photon with fixed constant 1, γγ linking neutrality, derived quark charges, potential-energy sign, m_p = m_n at q = 1, gluon open, electron σ₀σ₁σ₀ with T(2,n) as backup, S₅ two-test rule, T(A) tangent algebra) and git log on the Lean/content paths since the last update. Step 2 (cyclic stabilisers) is now hypothesis-free via #9133; the only gap left is the equivariant triangulation (qou-yslf). Stays in-progress.

## 2026-11-22 tracker hygiene (qou-w3yy, owner-approved)

Parent set to `qou-6qbv`: old parent `qou-qhcr` is not an epic/milestone/feature; re-pointed to its nearest legal ancestor. No change to this bean's scope or status.

## 2026-11-27 — χ = −6 chain thread (session_01VQDpPbyS5NspZ1YQT2xsE6, PR #9726)

PR #9726 adds `chi_le_neg_six_of_A5_map`, which uses the same map interface (`exists_genus_nonneg`, `quotient_genus`) for the A₅ action alone. The triangulation gap (`qou-yslf`) is unchanged.



2026-11-27: step 3 narrowed. See qou-yslf,  and ; the lift step is proved in MathlibExt/VoltageLift.lean.

 Split-out beans: , .

 (Beans: qou-gu23, qou-0nr6.)



2026-11-27: owner ruling (map-first, docs/coordination/owner-rulings.md). The chain is restated on the finite Bring map: QOU/BringsSurface/BringMapChain.lean proves chi = 30 - 60 + 24 = -6 by counting cosets, plus connectedness, free S5 action on darts (cyclic stabilisers), free A5 action on edges, and agreement with BringRegularMap and HeckeMapFaceSize.bring_VEF (dual convention). Content block lem:bring-map-euler-characteristic. Radó/monodromy (qou-0nr6, qou-gu23) are now backup. Still open: why QOU selects this map (no axiom gives the extremality yet), and A5 is not free on faces of this map.

## Active Lease (`qou-s028` Write-Ahead, 2026-11-28T21:39:30Z)
- **Holder:** Sibling 7 (`d24ec6e1`)
- **Worktree:** `/Users/litlfred/space_cats/qou-wt/ws3-l2-physics`
- **Branch:** `claude/drain-m3tr-yslf-equivariant-triangulation-20261128`

## Merge Resolution (2026-11-28)
- Closed on `origin/main` via PR #10187 (`EquivariantSurfaceAndBranchedPullback.lean` 1,341 lines; `qou-0nr6`/`gu23`/`qhcr` stay open) (`b60c4dd21aaf636ffd5a8859af8ddc34b7316619`).
