# Preregistration: the β/symmetry asymmetry from a q-Haar average of the edge weight (2026-12-13)

Attack 3 of `docs/audits/2026-12-13-recent-results-vs-accuracy-gaps.md` (PR #14125), owner choice "All five".
Bean `qou-o16c`. Written and committed **before** any number below is computed.

## Literature first
* The invariant ("unpolarised") state of a compact quantum group on a representation is not the
  normalised trace but the quantum trace: Woronowicz 1987 (the F-matrix in the Schur orthogonality
  relations of the Haar state), Klimyk–Schmüdgen 1997 §11.3 (h(u_ij u_kl^*) carries q^{2ρ} weights), and
  the quantum dimension as the sum of K-weights (corpus: `OqSU2QuantumDimension.lean`, PR #14010).
  So on V_{1/2}⊗V_{1/2} the invariant state weights the spin triplet by [3]_q and the singlet by [1]_q = 1,
  total [2]_q² = [3]_q + 1, instead of 3 : 1.
* Wigner 1937 (SU(4) supermultiplets) is the comparison for the isospin shape only; no coefficient is imported.
* Corpus negatives this does not repeat: nucleus-level q-Casimir [T][T+1] (two-coupling audit, Addendum 3,
  spread 11.2) and nucleus-level dim_q(0,T,0) (Addendum 4(2), spread 1962). This preregistration is the
  **edge-level** average, which no prior run took.

## What is computed
Edge weights are read as the unpolarised mean of the contact force over physical contact states
(owner ruling 2026-12-11; `prop:spin-isospin-edge-channel-split`). Replace the classical mean
(normalised trace) by the q-Haar invariant state, with no new parameter (q = q₀, the corpus point).

* **E1 (two-nucleon level, exact).** With triplet weight d (classical d = 3, q-Haar d = [3]_{q₀}) the
  channel split becomes d·V₁₀ = (d+1)w_pn − w_like, V₀₁ = w_like, so d·Δ = (d+1)(w_pn − w_like), and
  κ_W ∝ Δ. Ring-first Lean statement for generic d.
* **E2 (braid level).** The like and pn weights themselves come from `_k2_slot1_balls`
  (`computations/tetrahedral_3d_simplicial_binding.py`), where each total-spin sector of the 6-strand path
  model enters with weight 1 per path. Recompute w_pn, w_like, ρ = w_like/w_pn and κ_W with sector weight
  (a) 1 (current, reproduce), (b) j+1 (classical unpolarised mean over magnetic states), (c) [j+1]_{q₀}
  (q-Haar invariant state). Exact Arb, no float64.

## Predictions (stated before running)
* **P1.** κ_W^{qHaar}/κ_W^{cl} at the E1 level is 3([3]+1)/(4[3]) = 1 − λ²/3 + O(λ⁴), λ = ln q₀, i.e. about
  −0.36 %; even in λ (agrees with the even-jet result of #13901). Sign: decreases κ_W.
* **P2 (structural, the invariant).** Any reweighting of the per-edge mean multiplies κ_W (and every
  edge-class coefficient) by a constant independent of A, Z, N. The A-law demand of #13724 (g/E₀ = 85.4,
  80.2, 55.0, 32.3; spread 2.65) is therefore unchanged: spread stays 2.65 > 1.3. Fails by construction.
* **P3.** Under E2 (b) and (c), κ_W moves by less than a factor 2 from 3.8622 MeV; (c) differs from (b)
  only at order λ². Pass bar for "supplies the missing size": κ_W ≥ 5 × 3.8622 MeV (the arms of #13413 needed
  roughly ×12 to replace the D(D+4) half). Expected: fail.

## Decision rule
Attack 3 passes only if both the size (P3 bar) and the A-law (spread ≤ 1.3) pass. Otherwise it is recorded
as a scope-(a) negative for the size, and as a scope-(b) exclusion for the A-law of **every edge-level**
average, citing the invariant P2 (A-independence of a per-edge constant). Nothing is wired; no measured
value enters a proof; the AME-derived demand numbers are comparison data only.
