# Preregistration: every vertex word, and the R-matrix, on the n–p second-order remainder (2026-12-13)

Owner, this thread, 15:35Z: *"we know all the vertex operators... check them all"*, *"check R matrix"*.
Pushed before any number. Scope (a) unless a proved invariant gives (b). Nothing wired.
Target `ln F_need ≈ 1.233 ℓ²` (`ℓ = ln q`), first order must stay zero (handedness already right).

## Vertex words (all from `QOU/StandardModel/Particles/Words.lean` and the ruled photon)

neutrino (unknot, `1`); gluon/vertex `V = σ₀σ₁⁻¹`; electron `σ₀σ₁σ₀`; positron (mirror); muon `σ₀⁴σ₁⁻¹`;
tau `σ₀⁶σ₁⁻¹`; `W⁺ = σ⁴`, `W⁻ = σ⁻⁴`, `Z = σ⁶`, Higgs `σ⁸`, `π⁺ = σ²`, `π⁻ = σ⁻²`
(two-strand words placed on `σ₀` and, separately, on `σ₁`); photons `γ₊ = 1 + qhV`, `γ₋ = 1 − q⁻¹hV`
(ruled weights). Model: Jimbo `Ř` on `(C²)^{⊗3}`, nucleon weight space (as in the 2026-12-07 probe).

## Readings (fixed)

* **I1 connected insertion:** `F = 3·tr_w(V³X)/(tr_w(V³)·tr_w(X))` (insertion correlated with the core over
  uncorrelated). Equals 1 at `q = 1`. Invariant under rescaling `X`.
* **I2 bare insertion:** `F = [tr_w(V³X)/tr_w(V³)]` divided by its value at `q = 1`.

Prediction: no word gives first-order zero AND second-order `1.23 ± 0.05` AND cell within 0.1 %.
Expected hits by chance: the decoy rate of the 2026-12-12 scan (0.008 per reading); with ~50 readings,
one accidental hit is possible and would be recorded as such, not adopted.

## R-matrix checks

* **RM1** full `U_q(sl₂)` braiding `Ř = q^{−1/2}σ` (eigenvalues `q^{1/2}, −q^{−3/2}`): predict `V³` and the cell unchanged (writhe 0).
* **RM2** opposite braiding (`σ ↔ σ⁻¹`, `q ↔ q⁻¹`): predict unchanged (`t` palindromic).
* **RM3** Drinfeld twist / associator: already proved trace-invariant (`trace_twist_invariant`).
* **RM4** pivotal (quantum) trace on the weight space: predict unchanged (`K^{⊗3}` is scalar on a weight space).
* **RM5** spectral (Baxterised) dressing `σ ↦ σ + d` in the core, `V_d = (σ₀ + d)(σ₁ + d)⁻¹`: report the `ℓ²`
  coefficient as a function of `d`. `d` is not fixed by the corpus for this cell, so any `d` that hits is a fit.
