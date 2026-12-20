# Premise N pulled back to the braid (2026-12-14)

Owner 19:34Z, *"pull back to braid?"*. Follows `2026-12-14-np-c3-proof-attempt.md` (C3 = N ∧ E under H; the
tetrahedron Stokes test moved N to "a nucleon's boundary label selects its weight sector").
Preregistration `computations/probes/np_c3_proof/PREREGISTRATION-braid-pullback.md` (commit `2f045b137`, pushed first).
Probe `probe_braid_pullback.py`, output `result_braid_pullback.json` (sympy exact). Nothing wired; no measured value.

## Literature and corpus first

Braid index of the Borromean rings is 3 (Morton 1986; Franks–Williams 1987). Closed 3-braids up to conjugacy:
Birman–Menasco (1993). Corpus: `def:sector-labelled-mass` and its six-positions remark (`NucleonPositionSplit`);
K2 reads the electron's count on its minimal representative.

## Results (all four predictions held)

| id | test | result |
|---|---|---|
| B1 | per-component label (which Borromean component is the odd quark), conjugating `V³` by the pure braid `σ₀²` | **Not defined.** Four of the six position-resolved entries change (`udu`, `udd`, `duu`, `dud`); only `uud` and `ddu` stay. The R-matrix moves weight between strands, so a weight is not carried by a component. |
| B2 | sector difference `ε` under conjugation by `σ₀, σ₁, σ₀σ₁, Δ, σ₀²` | **Invariant**, exactly, in every case. |
| B3 | Markov stabilisation `ι(V³)σ₂^{±1}` on 4 strands | **Not a link invariant.** The five 4-strand sector traces are not `α·T₃,ₖ + β·T₃,ₖ₋₁` for any constant `α, β` (either sign of stabilisation). The sector label belongs to a strand count, not to the link. |
| B4 | the four minimal 3-braid representatives: `(σ₀σ₁⁻¹)³`, flip `(σ₁σ₀⁻¹)³`, reversed `(σ₁⁻¹σ₀)³`, mirror `(σ₀⁻¹σ₁)³` | **Same `ε` on all four**, exactly (ratio 1, not only up to sign). |

## What this says

1. **N pulls back to the braid in the same way E does.** The sector difference is not a property of the
   Borromean link: it changes under stabilisation (B3), and it cannot be put on single components (B1). But on
   3-strand representatives it is invariant under conjugation (B2) and is the same on every minimal
   representative tried (B4). So it is well defined **on the minimal representative**, braid index 3. E reads the
   electron on its minimal representative, the Hopf link at braid index 2, with count `[2]²`.
2. **One shared reading instead of two premises.** With this, C3 rests on a single reading, R_min: *a particle's
   mass functional is read on a minimal braid representative of its link*. It is applied to the nucleon
   (index 3: the per-state sector split) and to the electron (index 2: the per-state rewrite channel). The tower
   and premise H are kept as before. R_min is not proved. It is a choice about definitions, for the owner.
3. **What R_min does not settle.** B4 covers the four obvious representatives, not a classification. A proof that
   every minimal 3-braid representative of the Borromean rings gives the same `ε` would follow from Birman–Menasco
   if the Borromean rings have no flype-inequivalent 3-braid forms; that is not checked here. And R_min still does
   not explain why the production mass (a whole-space trace) and the sector functional are added together. That
   is the remaining content of N.

## Lean (owner card 19:43Z, *"PR and Lean for B2/B4"*)

`QOU/Nuclear/NPSectorMinimalRep.lean`, lean-direct exit 0, no `sorry`, axioms ⊆ {propext}. In any ring with a
cyclic functional: `sector_conj_invariant` and `eps3_conj` (B2: conjugation leaves a sector trace and the cleared
`3ε` unchanged when the inverse conjugator commutes with the weight projection and the pivot); `reversed_is_conj`
(`(σ₁⁻¹σ₀)³ = σ₁⁻¹V³σ₁`), `flip_is_conj` and `mirror_is_conj` (both `Δ`-conjugates, through `conj_pow`); and
`eps_minimal_reps` (B4: the same `ε` on all four representatives). So B4 is not a separate fact: all four minimal
representatives tried are conjugates of `V³` in `B₃`, and B2 does the rest. The commutation of `σ₁` and `Δ⁻¹` with
the weight projections and `K^{⊗3}` is a hypothesis here; the probe checks it on the Jimbo weight space.
