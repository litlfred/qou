import BraidKnotOctonion.HeckeCarrierMarkovInvariance
import QOU.Core.MarkovBondRule
import Mathlib.Tactic.Ring

/-!
# The algebraic quantum volume and the Jones value of a closed braid

`def:algebraic-quantum-volume` sets `Vol_alg(W) := tr_M(W)`, the Markov trace of the Hecke algebra with
parameter `z = q³/(q² + 1)`. For a braid `β` on `m + 1` strands with writhe `w(β)` the Jones value is
`J(β) = ((1 + q²) q⁻¹)^{m+1} q^{-2 w(β)} tr_M(β)` (`heckeJones`). It is unchanged by the Markov moves.

* `algVol_eq_unit_mul_jones` — `Vol_alg(β)` is a unit times `J(β)`. The unit depends on the number of
  strands and on the writhe.
* `uniform_jones_constant_iff` — one constant `c` with `Vol_alg(β) = c · J(β)` for every braid on every
  number of strands exists only if `q = -1` and `3 = 0` in the ring, and in that case the two values
  are equal. So `Vol_alg` is not a multiple of the Jones polynomial. Already the braids `1 ∈ B_1` and
  `σ_1 ∈ B_2`, which both close to the unknot, have the volumes `1` and `z`.
* `jones_alexander_proportional` — two uniform proportionalities, to the Jones and to the Alexander
  value, would make these two proportional to each other.
* `markovZ_mul_qtwo` — `z · (q + q⁻¹) = q²`.

-- Ref: [jones1987] (the trace formula for the Jones polynomial)
-- Ref: [leitner2026] def:algebraic-quantum-volume
-/

namespace QOU.BraidKnot

open QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.HeckeCarrierMarkovInvariance
open QOU.IwahoriHecke.BraidGroup QOU.IwahoriHecke.TensorEmbed QOU.IwahoriHecke.BraidTower
open QOU.IwahoriHecke.JonesNormalisation

/-- The convention-D defining relation `z · (q + q⁻¹) = q²` where `q` and `q² + 1` are units, for the shared
convention-D parameter `QOU.MathlibExt.MarkovBondRule.markovZ`. -/
theorem markovZ_mul_qtwo {R : Type*} [CommRing R] {q : R} (hq : IsUnit q)
    (hq2 : IsUnit (q ^ 2 + 1)) :
    QOU.MathlibExt.MarkovBondRule.markovZ q * (q + Ring.inverse q) = q ^ 2 := by
  linear_combination Ring.inverse q * QOU.MathlibExt.MarkovBondRule.markovZ_mul_qsq_add_one hq2 -
    (QOU.MathlibExt.MarkovBondRule.markovZ q * q - q ^ 2) * Ring.mul_inverse_cancel q hq

section Jones

variable {K : Type*} [CommRing K] (q qi wi : K) {z : K} {m : ℕ}

/-- The algebraic quantum volume of a braid: the Markov trace of its image in the Hecke algebra. -/
-- Ref: [leitner2026] def:algebraic-quantum-volume
noncomputable def algVol (hqi : q * qi = 1) (T : MarkovTraceFamily K q qi z) (β : BraidGroupN m) : K :=
  T.tr m ((heckeBraidRep q qi hqi β : (Hecke K q qi m)ˣ) : Hecke K q qi m)

/-- **The volume is a unit times the Jones value**, and the unit is
`((1 + q²) q⁻¹)^{-(m+1)} · q^{2 w(β)}`. -/
-- Ref: [jones1987]
theorem algVol_eq_unit_mul_jones (hqi : q * qi = 1) (hw : (1 + q ^ 2) * wi = 1)
    (T : MarkovTraceFamily K q qi z) (β : BraidGroupN m) :
    algVol q qi hqi T β = (((strandFactor q qi wi hqi hw ^ (m + 1) *
      writheFactor q qi hqi ^ braidWritheZ β)⁻¹ : Kˣ) : K) * heckeJones q qi wi hqi hw T β := by
  rw [heckeJones, ← Units.val_mul, Units.inv_mul_cancel_left]
  rfl

/-- **A uniform constant exists only for `q = -1` in characteristic three.** -/
-- Ref: [leitner2026] def:algebraic-quantum-volume
theorem uniform_jones_constant_iff (hqi : q * qi = 1) (hw : (1 + q ^ 2) * wi = 1)
    (hz : z * (1 + q ^ 2) = q ^ 3) (T : MarkovTraceFamily K q qi z) :
    (∃ c : K, ∀ (m : ℕ) (β : BraidGroupN m),
      algVol q qi hqi T β = c * heckeJones q qi wi hqi hw T β) ↔ q = -1 ∧ (3 : K) = 0 := by
  constructor
  · rintro ⟨c, h⟩
    have h1 : ∀ m, (1 : K) = c * ((1 + q ^ 2) * qi) ^ (m + 1) := fun m => by
      have hw1 : braidWritheZ (1 : BraidGroupN m) = 0 := by
        have := braidWritheZ_mul (1 : BraidGroupN m) 1
        rw [mul_one] at this
        omega
      have := h m 1
      rw [algVol, heckeJones, hw1, map_one, Units.val_one, T.tr_one, mul_one] at this
      simpa using this
    have hd : (1 + q ^ 2) * qi = 1 := by
      linear_combination ((1 + q ^ 2) * qi) * h1 0 - h1 1
    have hc : c = 1 := by linear_combination -(h1 0) - c * hd
    have hs := h 1 (braidTower (1 : BraidGroupN 0) * braidGen (coxA 1) (Fin.last 0))
    rw [heckeJones_peel q qi wi hqi hw hz T, algVol, map_mul, Units.val_mul, heckeBraidRep_braidTower,
      heckeBraidRep_gen, T.tr_markov, map_one, Units.val_one, T.tr_one] at hs
    have h0 := h 0 1
    rw [algVol, map_one, Units.val_one, T.tr_one] at h0
    have hz1 : z = 1 := by linear_combination hs - h0
    have hq2 : q ^ 2 = 1 := by
      linear_combination -q ^ 2 * hqi - qi * hz + hd + qi * (1 + q ^ 2) * hz1
    have hq : q = 2 := by linear_combination -hz + (1 + q ^ 2) * hz1 + (1 - q) * hq2
    have h3 : (3 : K) = 0 := by linear_combination hq2 - (q + 2) * hq
    exact ⟨by linear_combination hq + h3, h3⟩
  · rintro ⟨hq, h3⟩
    have hqi' : qi = -1 := by linear_combination -hqi + qi * hq
    have hs : strandFactor q qi wi hqi hw = 1 := Units.ext (by
      rw [val_strandFactor, Units.val_one, hq, hqi']
      linear_combination -h3)
    have hf : writheFactor q qi hqi = 1 := Units.ext (by
      rw [val_writheFactor, Units.val_one, hqi']
      ring)
    refine ⟨1, fun m β => ?_⟩
    rw [algVol_eq_unit_mul_jones q qi wi hqi hw T β, hs, hf, one_pow, one_zpow, one_mul, inv_one,
      Units.val_one]

end Jones

/-- A Jones route and an Alexander route holding together, β-uniformly and with a unit constant for the latter, force the
Jones and Alexander values to be proportional on every braid. -/
theorem jones_alexander_proportional {Braid R : Type*} [CommRing R]
    {Vol J Δ : Braid → R} {c₁ c₂ : R} (hc₂ : IsUnit c₂)
    (hJ : ∀ β, Vol β = c₁ * J β) (hΔ : ∀ β, Vol β = c₂ * Δ β) :
    ∀ β, Δ β = (c₁ * Ring.inverse c₂) * J β := by
  intro β
  have h := (hΔ β).symm.trans (hJ β)
  linear_combination Ring.inverse c₂ * h - Δ β * Ring.mul_inverse_cancel c₂ hc₂

end QOU.BraidKnot
