import BraidKnotOctonion.BraidTraceNeverZero
import Mathlib.Algebra.Ring.Int.Units
import Mathlib.RingTheory.Localization.Away.Basic

/-!
# The slope of the log-mass of a braid class is not a volume over `ħ²`

Let `m` be the mass of a braid class and `ħ = 1 - q⁻¹`. The equation `-D(log m) = V/ħ² + c·(D ħ)/ħ`
says that the slope of the log-mass is `V/ħ²`, up to the slope of a power of `ħ` in front of `m`.
Cleared of denominators it is `-(D m)·ħ² = V·m + c·ħ·(D ħ)·m`. At `q = 1` the element `ħ` is zero,
so the equation becomes `0 = V·m(1)`. The mass is not zero at `q = 1` (`massClass_one_ne_zero`), so
`V = 0` (`volume_eq_zero`). The value of `D m` plays no role.

That `m(1)` is not zero is checked modulo `3`. There `q = 1` satisfies `q² + q + 1 = 0`, and for
such `q` the representation `σ_a ↦ -q⁻¹` is again the Markov trace of the mass, so the mass is a
product of units (`isUnit_massClass`).
-/

set_option autoImplicit false

namespace QOU.Torsion.MassLogSlope

open QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.JimboActionKernel
open QOU.IwahoriHecke.BraidTraceWtrace QOU.IwahoriHecke.TensorEmbed
open QOU.IwahoriHecke.JonesNormalisation QOU.IwahoriHecke.BraidGroup
open QOU.Torsion.MassTraceMarkov QOU.Torsion.MassTraceMarkovClass QOU.Torsion.MassClassRingHom
open QOU.Torsion.BraidTraceNeverZero

section CubeRoot

variable {S : Type*} [CommRing S] {q qi wi : S}

/-- If `q² + q + 1 = 0`, the trace of a braid is its image under `σ_a ↦ -q⁻¹`. -/
theorem braidTrace_eq_signRep {m : ℕ} (hqi : q * qi = 1) (h3 : q ^ 2 + q + 1 = 0)
    (β : BraidGroupN m) :
    braidTrace q qi hqi (wt q) (Ring.inverse (1 + q ^ 2)) β
      = signRep q qi m (heckeImageOf hqi β) := by
  have hu : IsUnit (q ^ 2 + 1) :=
    ⟨⟨-q, -qi, by linear_combination hqi, by linear_combination hqi⟩, by
      show -q = q ^ 2 + 1
      linear_combination -h3⟩
  have hinv : Ring.inverse (q ^ 2 + 1) * q = -1 := by
    linear_combination Ring.inverse (q ^ 2 + 1) * h3 - Ring.inverse_mul_cancel _ hu
  have hz : q ^ 3 * Ring.inverse (q ^ 2 + 1) = -qi := by
    linear_combination q ^ 2 * hinv - qi * (q - 1) * h3 + q ^ 2 * hqi
  rw [braidTrace_eq_jimboTraceOf]
  exact markovTrace_unique (jimboMarkovOf q qi hqi hu) (signTrace q qi hz) m (heckeImageOf hqi β)

/-- If `q² + q + 1 = 0`, the mass of every braid class is a unit. -/
theorem isUnit_massClass (hqi : q * qi = 1) (h3 : q ^ 2 + q + 1 = 0) (w : Fin 2 → S)
    (hw : (1 + q ^ 2) * wi = 1) (h0 : w 0 = 1) (h1 : w 1 = q ^ 2) (c : BraidClass) :
    IsUnit (massClass q qi wi hqi w hw h0 h1 c) := by
  obtain ⟨m, ℓs, rfl⟩ := exists_word_of_braidClass c
  have hwt : w = wt q := by
    funext i
    fin_cases i <;> simp [wt, h0, h1]
  have hwi : wi = Ring.inverse (1 + q ^ 2) := by
    have hu : IsUnit (1 + q ^ 2) := ⟨⟨_, wi, hw, by rw [mul_comm, hw]⟩, rfl⟩
    linear_combination (-wi) * Ring.inverse_mul_cancel _ hu + Ring.inverse (1 + q ^ 2) * hw
  subst hwi
  rw [massClass_classOf, jonesFn, hwt, braidTrace_eq_signRep hqi h3]
  refine ((Units.isUnit _).mul (Units.isUnit _)).mul (IsUnit.map _ ?_)
  exact (Units.isUnit _).map _

end CubeRoot

/-- The mass at `q = 1` over `ℤ[1/2]`. -/
noncomputable def massAtOne (c : BraidClass) : Localization.Away (2 : ℤ) :=
  massClass 1 1 (IsLocalization.Away.invSelf (2 : ℤ)) (one_mul 1) (fun _ => 1)
    (by
      have h := IsLocalization.Away.mul_invSelf (S := Localization.Away (2 : ℤ)) (2 : ℤ)
      rw [map_ofNat] at h
      rw [one_pow, one_add_one_eq_two, h]) rfl (one_pow 2).symm c

theorem massAtOne_ne_zero (c : BraidClass) : massAtOne c ≠ 0 := by
  have h2 : IsUnit (Int.castRingHom (ZMod 3) 2) := by decide
  let φ : Localization.Away (2 : ℤ) →+* ZMod 3 := IsLocalization.Away.lift (2 : ℤ) h2
  intro h
  have e := congrArg φ h
  rw [massAtOne, map_massClass, map_zero] at e
  have hu := isUnit_massClass (S := ZMod 3) (q := φ 1) (qi := φ 1)
    (wi := φ (IsLocalization.Away.invSelf (2 : ℤ))) (by simp) (by simp only [map_one]; decide)
    (φ ∘ fun _ => 1) (by
      rw [← map_pow, ← map_one φ, ← map_add, ← map_mul]
      congr 1
      have h := IsLocalization.Away.mul_invSelf (S := Localization.Away (2 : ℤ)) (2 : ℤ)
      rw [map_ofNat] at h
      rw [one_pow, one_add_one_eq_two, h]) (by simp) (by simp) c
  rw [e] at hu
  exact not_isUnit_zero hu

variable {K : Type*} [CommRing K] [CharZero K]

/-- **The mass of a braid class is not zero at `q = 1`**, over any commutative ring of
characteristic zero in which `2` is a unit. -/
theorem massClass_one_ne_zero {q qi wi : K} (hq : q = 1) (hqi : q * qi = 1) (w : Fin 2 → K)
    (hw : (1 + q ^ 2) * wi = 1) (h0 : w 0 = 1) (h1 : w 1 = q ^ 2) (c : BraidClass) :
    massClass q qi wi hqi w hw h0 h1 c ≠ 0 := by
  subst hq
  obtain rfl : qi = 1 := by rwa [one_mul] at hqi
  have h2w : (2 : K) * wi = 1 := by rwa [one_pow, one_add_one_eq_two] at hw
  have h2 : IsUnit (Int.castRingHom K 2) :=
    ⟨⟨2, wi, h2w, by rw [mul_comm, h2w]⟩, by simp⟩
  let ψ : Localization.Away (2 : ℤ) →+* K := IsLocalization.Away.lift (2 : ℤ) h2
  have hwi : ψ (IsLocalization.Away.invSelf (2 : ℤ)) = wi := by
    have h := congrArg ψ
      (IsLocalization.Away.mul_invSelf (S := Localization.Away (2 : ℤ)) (2 : ℤ))
    rw [map_mul, map_one, map_ofNat, map_ofNat] at h
    linear_combination wi * h - ψ (IsLocalization.Away.invSelf (2 : ℤ)) * h2w
  have hww : w = ψ ∘ fun _ => 1 := by
    funext i
    fin_cases i <;> simp [h0, h1]
  have key : massClass 1 1 wi hqi w hw h0 h1 c = ψ (massAtOne c) := by
    rw [massAtOne, map_massClass]
    simp only [map_one, hwi, hww]
  rw [key]
  intro h
  obtain ⟨n, a, ha⟩ := IsLocalization.Away.surj (2 : ℤ) (massAtOne c)
  have e := congrArg ψ ha
  rw [map_mul, h, zero_mul, IsLocalization.Away.lift_eq] at e
  have ha0 : a = 0 := by
    have : (a : K) = 0 := by simpa using e.symm
    exact_mod_cast this
  rw [ha0, map_zero] at ha
  have hu : IsUnit (algebraMap ℤ (Localization.Away (2 : ℤ)) 2 ^ n) :=
    (IsLocalization.Away.algebraMap_isUnit (2 : ℤ)).pow n
  exact massAtOne_ne_zero c (hu.mul_left_eq_zero.mp ha)

/-- **The slope of the log-mass of a braid class is not a volume over `ħ²`.** Let `ev` be a ring
homomorphism to an integral domain of characteristic zero with `ev q = 1`. If elements `d`, `h'`,
`V`, `k` of the ground ring satisfy `-d·ħ² = V·m + k·ħ·h'·m`, with `m` the mass and
`ħ = 1 - q⁻¹`, then `ev V = 0`. With `d` the slope of `m` and `h'` the slope of `ħ`, the equation
says that the slope of `log (ħ^k m)` is `-V/ħ²`. -/
theorem volume_eq_zero {R : Type*} [CommRing R] [NoZeroDivisors K] (ev : R →+* K) (q qi wi : R)
    (hev : ev q = 1) (hqi : q * qi = 1) (w : Fin 2 → R) (hw : (1 + q ^ 2) * wi = 1)
    (h0 : w 0 = 1) (h1 : w 1 = q ^ 2) (c : BraidClass) (d h' V k : R)
    (h : -d * (1 - qi) ^ 2 = V * massClass q qi wi hqi w hw h0 h1 c
      + k * (1 - qi) * h' * massClass q qi wi hqi w hw h0 h1 c) : ev V = 0 := by
  have hevi : ev qi = 1 := by
    have e := congrArg ev hqi
    rwa [map_mul, hev, one_mul, map_one] at e
  have e := congrArg ev h
  simp only [map_mul, map_add, map_pow, map_sub, map_one, map_neg, hevi, sub_self, mul_zero,
    zero_mul, add_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow] at e
  rw [map_massClass] at e
  exact (mul_eq_zero.mp e.symm).resolve_right (massClass_one_ne_zero hev _ _ _ _ _ c)

end QOU.Torsion.MassLogSlope
