import QOU.Nuclear.FramingSpinOrbitShellAndYukawaMirrorCoulomb
import QOU.Nuclear.TritonAxialMecAndRow2BondEnergy

/-!
# Three choices of the accuracy page that their own theorems leave open

Audit `docs/audits/2027-01-02-three-late-choices.md`. Each of the three definitions comes with a theorem. Here it is
shown that the theorem's premises hold for a whole family of values, so they do not select the one that is used.

* **Spin–orbit scale** (`def:framing-spin-orbit-and-yukawa-mirror-coulomb`). The closure pattern `0, 0, 0, +, +, +, +, +`
  at the magic numbers is the same for every positive scale (`magic_pattern_every_scale`). The scale uses the square of a
  step in `q`. The model has two such steps, `q - q⁻¹` and `1 - q⁻¹`, with `q - q⁻¹ = (q + 1)(1 - q⁻¹)` (`two_steps`),
  so the two scales differ by the factor `(q + 1)²` (`two_scales`).
* **Triton `D`-state and exchange shift** (`def:triton-axial-mec-and-zerofit-h2o-lvap-hypothesis`, item 1). The reduced
  matrix element takes every value `3 + 3 y` with `-2 < y < 0` under the theorem's premises (`triton_every_value`), and
  a change of the `D`-state can be undone by the exchange shift (`d_state_exchange_trade`).
* **`O–H` bond scale** (same definition, item 2). If one bond energy meets the premises, so does every positive multiple,
  and the latent heat is multiplied by the same factor (`oh_scale_rescales`).

Ring-first, no measured value.
-/

namespace QOU.Nuclear.LateChoicesFree

open QOU.Nuclear.FramingSpinOrbitShellAndYukawaMirrorCoulomb QOU.Nuclear.TritonAxialMecAndRow2BondEnergy

section SpinOrbit

variable {R : Type*} [CommRing R]

/-- The balanced step is `q + 1` times the other step of the model. -/
theorem two_steps (q : Rˣ) : hSkeinUnit q = ((q : R) + 1) * (1 - ↑q⁻¹) := by
  have h : (q : R) * ↑q⁻¹ = 1 := Units.mul_inv q
  unfold hSkeinUnit
  linear_combination h

/-- The scale `e` made with `q - q⁻¹` and the scale `e'` made with `1 - q⁻¹` differ by the factor `(q + 1)²`. -/
theorem two_scales (q : Rˣ) {m l hc e e' : R} (h : IsFramingThomasDiracEnergy q m l hc e)
    (h' : 2 * m * l ^ 2 * e' = (1 - ↑q⁻¹) ^ 2 * hc ^ 2) :
    2 * m * l ^ 2 * (e - ((q : R) + 1) ^ 2 * e') = 0 := by
  unfold IsFramingThomasDiracEnergy at h
  rw [two_steps] at h
  linear_combination h - ((q : R) + 1) ^ 2 * h'

/-- For every positive scale the summed shift vanishes at 2, 8, 20 and is positive at 28, 50, 82, 126, 184. -/
theorem magic_pattern_every_scale [LinearOrder R] [IsStrictOrderedRing R] {e : R} (he : 0 < e) :
    (∀ n ∈ [2, 8, 20], e * (cumSpinOrbitCleared4 n : R) = 0) ∧
      ∀ n ∈ [28, 50, 82, 126, 184], 0 < e * (cumSpinOrbitCleared4 n : R) := by
  have z : ∀ n ∈ [2, 8, 20], cumSpinOrbitCleared4 n = 0 := by decide
  have p : ∀ n ∈ [28, 50, 82, 126, 184], 0 < cumSpinOrbitCleared4 n := by decide
  exact ⟨fun n hn => by rw [z n hn]; simp, fun n hn => mul_pos he (by exact_mod_cast p n hn)⟩

end SpinOrbit

section Triton

variable {R : Type*} [CommRing R]

/-- Under the premises of the triton theorem the reduced matrix element takes every value `3 + 3 y`, `-2 < y < 0`. -/
theorem triton_every_value [LinearOrder R] [IsStrictOrderedRing R] {y : R} (h0 : y < 0) (h2 : -2 < y) :
    ∃ pS pSp pD dMec : R, pS + pSp + pD = 1 ∧ 3 * dMec < 4 * pSp + 2 * pD ∧
      4 * pSp + 2 * pD < 6 + 3 * dMec ∧ threeTritonGtRatio pSp pD dMec = 3 + 3 * y := by
  refine ⟨1, 0, 0, y, by ring, by linarith, by linarith, ?_⟩
  unfold threeTritonGtRatio; ring

/-- Moving `3 t` from the `S`-state to the `D`-state and adding `2 t` to the exchange shift changes nothing. -/
theorem d_state_exchange_trade (gA pS pSp pD dMec t : R) (h : pS + pSp + pD = 1) :
    (pS - 3 * t) + pSp + (pD + 3 * t) = 1 ∧
      threeBeffTriton 1 gA pSp (pD + 3 * t) (dMec + 2 * t) = threeBeffTriton 1 gA pSp pD dMec := by
  refine ⟨by linear_combination h, ?_⟩
  unfold threeBeffTriton threeTritonGtRatio; ring

end Triton

/-- Every positive multiple of an admissible `O–H` bond energy is admissible, and the latent heat scales with it. -/
theorem oh_scale_rescales {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (q qInv : R)
    {eRy eOH dDen cNum t : R} (hpos : 0 < eOH) (hBond : dDen * eOH = cNum * eRy) (ht : 0 < t) :
    0 < t * eOH ∧ dDen * (t * eOH) = t * cNum * eRy ∧
      waterLatentHeat q qInv (t * eOH) = t * waterLatentHeat q qInv eOH := by
  refine ⟨mul_pos ht hpos, by linear_combination t * hBond, ?_⟩
  unfold waterLatentHeat; ring

end QOU.Nuclear.LateChoicesFree
