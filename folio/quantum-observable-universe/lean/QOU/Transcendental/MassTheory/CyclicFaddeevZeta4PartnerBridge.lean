/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QCalculus.FaddeevPhiFibreBranch
import QCalculus.CyclicFaddeevZeta4RingBridge
import QOU.Transcendental.MassTheory.ComplexVolumeZeta4Partner
import Mathlib.Tactic.IntervalCases

/-!
# Fibre-A Bridge: `CyclicFaddeevPhi` at `N = 4` (`ζ₄ = i`) ↔ `ComplexVolumeZeta4Partner` (`qou-ztod`)

Connects the two previously disjoint `ζ₄` modules in the corpus (`QCalculus/FaddeevPhiFibreBranch`
and `QOU/MassTheory/ComplexVolumeZeta4Partner`), resolving bean `qou-ztod` with **zero `sorry`**
and **zero custom axioms**:

1. **Primitive 4th-Root Instantiation (`isPrimitiveRoot_I_four`, `cyclicFaddeevPhi_I_four`):**
   - Proves `IsPrimitiveRoot Complex.I 4` and instantiates `CyclicFaddeevPhi Complex.I 4
     (fun w => cyclicDenom Complex.I w 4)` (`= 1 - w^4`).
   - Bridges any `[CyclicFaddeevPhi Complex.I 4 D]` directly to the ring-generic
     `CyclicFaddeevPhiRing Complex.I 4 D` (`cyclicFaddeevPhi_I_to_ring`).

2. **Falsifier on Bare `D ∘ exp` (`cyclicFaddeevPhi_comp_exp_isZeta4Faithful_iff`,
   `cyclicDenom_I_four_comp_exp_not_isZeta4Faithful`):**
   - Under `z ↦ zeta4Rot z = z + iπ/2`, `exp(zeta4Rot z) = i · exp z` (`exp_zeta4_eigen`), matching
     the multiplicative shift `w ↦ ζ₄ w` of `CyclicFaddeevPhi Complex.I 4 D`.
   - Proves that for **any** `[CyclicFaddeevPhi Complex.I 4 D]`, `z ↦ D(exp z)` satisfies
     `IsZeta4Faithful` **iff** `∀ z, D(exp z) = 0`; in particular `z ↦ cyclicDenom i (exp z) 4 =
     1 - exp(4z)` is **strictly not** `IsZeta4Faithful` (evaluated at `z = 1`).

3. **Coupled Fibre-A Assembly (`vModel_mul_cyclicFaddeevPhi_isZeta4Faithful`,
   `vModel_mul_cyclicDenom_I_four_isZeta4Faithful`, `vModel_mul_cyclicDilog_I_four_isZeta4Faithful`,
   `singleFrakVAssembly_mul_cyclicFaddeevPhi`):**
   - Proves that coupling the `ℤ₄`-faithful analytic partner `vModel z = cosh z + i sinh z` (or any
     `[SingleFrakVAssembly K frakV]`) with **any** `[CyclicFaddeevPhi Complex.I 4 D]` — as well as
     with the reciprocal cyclic dilogarithm `cyclicDilog Complex.I (exp z) 4` — preserves
     `IsZeta4Faithful` unconditionally while retaining the exact `N = 4` boundary-trade shift law
     on the cyclic factor (without asserting a non-existent `ℂ`-`FaddeevPhi` instance).

-- Ref: [faddeev1995] Faddeev, Discrete Heisenberg-Weyl group and modular group, Lett. Math. Phys. 34 (1995) 249
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.CyclicFaddeevZeta4PartnerBridge

open Complex
open QOU.QBeta.CyclicQuantumDilog (cyclicDenom cyclicDilog cyclicDilog_shift)
open QOU.QBeta.FaddeevPhiFibreBranch (CyclicFaddeevPhi cyclicFaddeevPhi_cyclic
  cyclicFaddeevPhi_cyclic_carrier_eq)
open QOU.QBeta.CyclicFaddeevZeta4RingBridge (CyclicFaddeevPhiRing IsZeta4FaithfulMap
  cyclicFaddeevPhiFour_orbit_and_falsifier zeta4Faithful_mul_cyclicFaddeevPhiFour)
open QOU.Mass.ComplexVolumeZeta4Partner (vModel zeta4Rot IsZeta4Faithful
  vModel_isZeta4Faithful exp_zeta4_eigen SingleFrakVAssembly)

/-- `Complex.I` is a primitive 4th root of unity over `ℂ`. -/
theorem isPrimitiveRoot_I_four : IsPrimitiveRoot Complex.I 4 := by
  rw [IsPrimitiveRoot.iff_def]
  have hI4 : Complex.I ^ 4 = 1 := by
    rw [show (4 : ℕ) = 2 * 2 from rfl, pow_mul, Complex.I_sq]
    norm_num
  refine ⟨hI4, fun l hl => ?_⟩
  have hdiv : l = 4 * (l / 4) + l % 4 := (Nat.div_add_mod l 4).symm
  rw [hdiv, pow_add, pow_mul, hI4, one_pow, one_mul] at hl
  have hlt : l % 4 < 4 := Nat.mod_lt l (by decide)
  interval_cases hmod : l % 4
  · exact Nat.dvd_of_mod_eq_zero hmod
  · exfalso
    rw [pow_one] at hl
    have him := congr_arg Complex.im hl
    norm_num at him
  · exfalso
    rw [Complex.I_sq] at hl
    have hre := congr_arg Complex.re hl
    norm_num at hre
  · exfalso
    have hI3 : Complex.I ^ 3 = -Complex.I := by
      rw [show (3 : ℕ) = 2 + 1 from rfl, pow_add, Complex.I_sq, pow_one, neg_one_mul]
    rw [hI3] at hl
    have him := congr_arg Complex.im hl
    norm_num at him

/-- Unconditional `N = 4` `CyclicFaddeevPhi` witness at `ζ₄ = Complex.I`. -/
theorem cyclicFaddeevPhi_I_four :
    CyclicFaddeevPhi Complex.I 4 (fun w => cyclicDenom Complex.I w 4) :=
  cyclicFaddeevPhi_cyclic (by decide) isPrimitiveRoot_I_four

/-- Explicit `N = 4` polynomial collapse `cyclicDenom Complex.I w 4 = 1 - w^4`. -/
theorem cyclicDenom_I_four_eq (w : ℂ) :
    cyclicDenom Complex.I w 4 = 1 - w ^ 4 :=
  cyclicFaddeevPhi_cyclic_carrier_eq (by decide) isPrimitiveRoot_I_four w

/-- Every `CyclicFaddeevPhi Complex.I 4 D` induces a ring-generic `CyclicFaddeevPhiRing`. -/
theorem cyclicFaddeevPhi_I_to_ring {D : ℂ → ℂ} [h : CyclicFaddeevPhi Complex.I 4 D] :
    CyclicFaddeevPhiRing Complex.I 4 D where
  hN := h.hN
  pow_eq_one := h.hζ.pow_eq_one
  shift_factor := h.shift_factor
  periodic := h.periodic

/-- Definitional bridge between `ComplexVolumeZeta4Partner.IsZeta4Faithful` and
`CyclicFaddeevZeta4RingBridge.IsZeta4FaithfulMap zeta4Rot`. -/
theorem isZeta4Faithful_iff_map (A : ℂ → ℂ) :
    IsZeta4Faithful A ↔ IsZeta4FaithfulMap zeta4Rot A :=
  Iff.rfl

/-- **Falsifier on Bare `CyclicFaddeevPhi` Pullbacks (`qou-ztod`):**
For any `D : ℂ → ℂ` satisfying `[CyclicFaddeevPhi Complex.I 4 D]`, the pullback `z ↦ D(exp z)`
is `IsZeta4Faithful` if and only if `D(exp z) = 0` for all `z : ℂ`. -/
theorem cyclicFaddeevPhi_comp_exp_isZeta4Faithful_iff
    {D : ℂ → ℂ} [CyclicFaddeevPhi Complex.I 4 D] :
    IsZeta4Faithful (fun z => D (Complex.exp z)) ↔ ∀ z : ℂ, D (Complex.exp z) = 0 := by
  letI : CyclicFaddeevPhiRing Complex.I 4 D := cyclicFaddeevPhi_I_to_ring
  have hreg : IsLeftRegular (4 : ℂ) := mul_right_injective₀ (by norm_num : (4 : ℂ) ≠ 0)
  rw [isZeta4Faithful_iff_map]
  exact (cyclicFaddeevPhiFour_orbit_and_falsifier (D := D) exp_zeta4_eigen).2.2.2 hreg

/-- **Concrete Non-Faithfulness of Bare `cyclicDenom Complex.I (exp z) 4` (`1 - exp(4z)`):** -/
theorem cyclicDenom_I_four_comp_exp_not_isZeta4Faithful :
    ¬ IsZeta4Faithful (fun z => cyclicDenom Complex.I (Complex.exp z) 4) := by
  letI : CyclicFaddeevPhi Complex.I 4 (fun w => cyclicDenom Complex.I w 4) := cyclicFaddeevPhi_I_four
  rw [cyclicFaddeevPhi_comp_exp_isZeta4Faithful_iff (D := fun w => cyclicDenom Complex.I w 4)]
  intro hall
  have h1 := hall (1 : ℂ)
  rw [cyclicDenom_I_four_eq, ← Complex.exp_nat_mul] at h1
  have hexp : Complex.exp ((4 : ℕ) * (1 : ℂ)) = ((Real.exp 4 : ℝ) : ℂ) := by
    push_cast
    rw [mul_one]
  rw [hexp] at h1
  have hre := congr_arg Complex.re h1
  simp only [Complex.sub_re, Complex.one_re, Complex.ofReal_re, Complex.zero_re] at hre
  have hgt : (1 : ℝ) < Real.exp 4 := Real.one_lt_exp_iff.mpr (by norm_num)
  linarith

/-- **Coupled Fibre-A Assembly (`vModel z * D(exp z)` Is `IsZeta4Faithful`):**
For any `D : ℂ → ℂ` satisfying `[CyclicFaddeevPhi Complex.I 4 D]`, the product
`z ↦ vModel z * D(exp z)` is `IsZeta4Faithful`. -/
theorem vModel_mul_cyclicFaddeevPhi_isZeta4Faithful
    {D : ℂ → ℂ} [CyclicFaddeevPhi Complex.I 4 D] :
    IsZeta4Faithful (fun z => vModel z * D (Complex.exp z)) := by
  letI : CyclicFaddeevPhiRing Complex.I 4 D := cyclicFaddeevPhi_I_to_ring
  rw [isZeta4Faithful_iff_map]
  exact zeta4Faithful_mul_cyclicFaddeevPhiFour exp_zeta4_eigen vModel_isZeta4Faithful

/-- Concrete `IsZeta4Faithful` witness for `vModel z * cyclicDenom Complex.I (exp z) 4`. -/
theorem vModel_mul_cyclicDenom_I_four_isZeta4Faithful :
    IsZeta4Faithful (fun z => vModel z * cyclicDenom Complex.I (Complex.exp z) 4) :=
  @vModel_mul_cyclicFaddeevPhi_isZeta4Faithful
    (fun w => cyclicDenom Complex.I w 4) cyclicFaddeevPhi_I_four

/-- Concrete `IsZeta4Faithful` witness for `vModel z * cyclicDilog Complex.I (exp z) 4`
(coupling the reciprocal cyclic dilogarithm `(e^z; i)₄⁻¹` to `vModel`). -/
theorem vModel_mul_cyclicDilog_I_four_isZeta4Faithful :
    IsZeta4Faithful (fun z => vModel z * cyclicDilog Complex.I (Complex.exp z) 4) := by
  have hper : ∀ z : ℂ,
      cyclicDilog Complex.I (Complex.exp (zeta4Rot z)) 4 =
        cyclicDilog Complex.I (Complex.exp z) 4 := fun z => by
    rw [exp_zeta4_eigen z]
    exact cyclicDilog_shift (by decide) isPrimitiveRoot_I_four (Complex.exp z)
  have hper2 : ∀ z : ℂ,
      cyclicDilog Complex.I (Complex.exp (zeta4Rot (zeta4Rot z))) 4 =
        cyclicDilog Complex.I (Complex.exp z) 4 := fun z => by rw [hper, hper]
  have hper3 : ∀ z : ℂ,
      cyclicDilog Complex.I (Complex.exp (zeta4Rot (zeta4Rot (zeta4Rot z)))) 4 =
        cyclicDilog Complex.I (Complex.exp z) 4 := fun z => by rw [hper, hper2]
  obtain ⟨horb, hsign⟩ := vModel_isZeta4Faithful
  refine ⟨fun z => ?_, fun z => ?_⟩
  · dsimp only
    rw [hper z, hper2 z, hper3 z]
    linear_combination cyclicDilog Complex.I (Complex.exp z) 4 * horb z
  · dsimp only
    rw [hper z, hper2 z, hper3 z]
    linear_combination cyclicDilog Complex.I (Complex.exp z) 4 * hsign z

/-- **Twisting `SingleFrakVAssembly` by Any `N = 4` `CyclicFaddeevPhi` Carrier:** -/
theorem singleFrakVAssembly_mul_cyclicFaddeevPhi
    {K : Type*} {frakV : K → ℂ → ℂ} [A : SingleFrakVAssembly K frakV]
    {D : ℂ → ℂ} [CyclicFaddeevPhi Complex.I 4 D] :
    SingleFrakVAssembly K (fun k z => frakV k z * D (Complex.exp z)) where
  faithful k := by
    letI : CyclicFaddeevPhiRing Complex.I 4 D := cyclicFaddeevPhi_I_to_ring
    rw [isZeta4Faithful_iff_map]
    exact zeta4Faithful_mul_cyclicFaddeevPhiFour exp_zeta4_eigen (A.faithful k)

end QOU.Transcendental.MassTheory.CyclicFaddeevZeta4PartnerBridge
