import QOU.MathlibExt.RiemannHurwitz.ExtendedIdeal
import Mathlib.RingTheory.DedekindDomain.Different

/-!
# Traces into a fractional ideal

For `B` the integral closure of the Dedekind domain `A` in a finite separable extension `L / K`, a
fractional ideal `J` of `B` and a nonzero fractional ideal `I` of `A`:
`Tr(J) ⊆ I ↔ J ⊆ I B · 𝔇⁻¹`, where `𝔇⁻¹ = dual A K 1` is the inverse different
(`trace_mem_iff`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain FractionalIdeal IsLocalization
open scoped nonZeroDivisors

namespace RiemannRoch

variable (A K L B : Type*) [CommRing A] [IsDedekindDomain A] [CommRing B] [IsDedekindDomain B]
  [Algebra A B] [NoZeroSMulDivisors A B] [Field K] [Field L] [Algebra A K] [IsFractionRing A K]
  [Algebra B L] [IsFractionRing B L] [Algebra K L] [Algebra A L] [IsScalarTower A B L]
  [IsScalarTower A K L] [FiniteDimensional K L] [Algebra.IsSeparable K L] [IsIntegralClosure B A L]

theorem localizationMap_eq :
    (IsLocalization.map (S := K) L (algebraMap A B)
      (nonZeroDivisors_le_comap_nonZeroDivisors_of_injective _
        (FaithfulSMul.algebraMap_injective A B)) : K →+* L) = algebraMap K L := by
  refine IsLocalization.ringHom_ext A⁰ (RingHom.ext fun a => ?_)
  simp only [RingHom.coe_comp, Function.comp_apply, IsLocalization.map_eq]
  rw [← IsScalarTower.algebraMap_apply, ← IsScalarTower.algebraMap_apply]

variable {A K L B}

theorem mem_extended {I : FractionalIdeal A⁰ K} {x : L} (hx : x ∈ extendedHomₐ A K L B I)
    {C : L → Prop} (h0 : C 0) (hadd : ∀ x y, C x → C y → C (x + y))
    (hsmul : ∀ (b : B) x, C x → C (b • x)) (hgen : ∀ c ∈ I, C (algebraMap K L c)) : C x := by
  change x ∈ extended L _ I at hx
  rw [mem_extended_iff] at hx
  refine Submodule.span_induction (fun y hy => ?_) h0 (fun x y _ _ => hadd x y)
    (fun b x _ => hsmul b x) hx
  obtain ⟨c, hc, rfl⟩ := hy
  rw [localizationMap_eq]
  exact hgen c hc

theorem extended_mul_inv {I : FractionalIdeal A⁰ K} (hI : I ≠ 0) :
    extendedHomₐ A K L B I * extendedHomₐ A K L B I⁻¹ = 1 := by
  rw [← map_mul, mul_inv_cancel₀ hI, map_one]

/-- **Traces into a fractional ideal.** `Tr(J) ⊆ I ↔ J ⊆ I B · 𝔇⁻¹`. -/
theorem trace_mem_iff {I : FractionalIdeal A⁰ K} (hI : I ≠ 0) (J : FractionalIdeal B⁰ L) :
    (∀ y ∈ J, Algebra.trace K L y ∈ I) ↔
      J ≤ extendedHomₐ A K L B I * dual A K (1 : FractionalIdeal B⁰ L) := by
  have hI' : I⁻¹ ≠ 0 := inv_ne_zero hI
  have hmemI : ∀ x : K, x ∈ I ↔ ∀ c ∈ I⁻¹, c * x ∈ (1 : FractionalIdeal A⁰ K) := fun x => by
    conv_lhs => rw [← inv_inv I]
    rw [mem_inv_iff hI']
    simp only [mul_comm x]
  have htr : ∀ (c : K) (y : L), Algebra.trace K L (algebraMap K L c * y) = c * Algebra.trace K L y :=
    fun c y => by rw [← Algebra.smul_def, LinearMap.map_smul, smul_eq_mul]
  have hone : ∀ x : K, x ∈ (1 : FractionalIdeal A⁰ K) ↔ x ∈ (algebraMap A K).range := fun x => by
    rw [mem_one_iff A⁰]; rfl
  have h1 : (1 : FractionalIdeal B⁰ L) ≠ 0 := by
    rw [Ne, ← coeIdeal_top, coeIdeal_eq_zero]; exact top_ne_bot
  constructor
  · intro h y hy
    -- `I⁻¹ B · J ⊆ 𝔇⁻¹`
    have key : extendedHomₐ A K L B I⁻¹ * J ≤ dual A K (1 : FractionalIdeal B⁰ L) := by
      intro z hz
      replace hz : z ∈ extendedHomₐ A K L B I⁻¹ * J := hz
      show z ∈ dual A K (1 : FractionalIdeal B⁰ L)
      rw [mem_dual h1]
      intro a ha
      obtain ⟨b, rfl⟩ := (mem_one_iff B⁰).1 ha
      rw [Algebra.traceForm_apply]
      refine FractionalIdeal.mul_induction_on hz (C := fun z => ∀ b : B,
        Algebra.trace K L (z * algebraMap B L b) ∈ (algebraMap A K).range) (fun i hi j hj b => ?_)
        (fun x y hx hy b => by rw [add_mul, map_add]; exact add_mem (hx b) (hy b)) b
      refine mem_extended hi (C := fun i => ∀ b : B,
        Algebra.trace K L (i * j * algebraMap B L b) ∈ (algebraMap A K).range)
        (fun b => by simp only [zero_mul, map_zero]; exact zero_mem _)
        (fun x y hx hy b => by rw [add_mul, add_mul, map_add]; exact add_mem (hx b) (hy b))
        (fun b' x hx b => ?_) (fun c hc b => ?_) b
      · have e : b' • x * j * algebraMap B L b = x * j * algebraMap B L (b' * b) := by
          rw [Algebra.smul_def, map_mul]; ring
        rw [e]; exact hx _
      · rw [mul_assoc, htr, ← hone]
        have hjb : j * algebraMap B L b ∈ J := by
          have := Submodule.smul_mem (J : Submodule B L) b hj
          rwa [Algebra.smul_def, mul_comm] at this
        exact (hmemI _).1 (h _ hjb) c hc
    have e := mul_le_mul_left' key (extendedHomₐ A K L B I)
    rw [← mul_assoc, extended_mul_inv hI, one_mul] at e
    exact e hy
  · intro h y hy
    replace hy : y ∈ J := hy
    rw [hmemI]
    intro c hc
    rw [← htr]
    have hz : algebraMap K L c * y ∈ dual A K (1 : FractionalIdeal B⁰ L) := by
      have h1 : algebraMap K L c * y ∈ extendedHomₐ A K L B I⁻¹ *
          (extendedHomₐ A K L B I * dual A K (1 : FractionalIdeal B⁰ L)) := by
        refine mul_mem_mul ?_ (h hy)
        change _ ∈ extended L _ I⁻¹
        rw [mem_extended_iff, ← localizationMap_eq A K L B]
        exact Submodule.subset_span ⟨c, hc, rfl⟩
      rwa [← mul_assoc, mul_comm (extendedHomₐ A K L B I⁻¹), extended_mul_inv hI, one_mul] at h1
    have := (mem_dual h1).1 hz 1 (one_mem_one _)
    rw [Algebra.traceForm_apply, mul_one, ← hone] at this
    exact this

variable (A K L B) in
include K L in
theorem differentIdeal_ne_bot' : differentIdeal A B ≠ ⊥ := by
  intro h
  have e := coeIdeal_differentIdeal A K L B
  rw [h, coeIdeal_bot] at e
  have h1 : (1 : FractionalIdeal B⁰ L) ≠ 0 := by
    rw [Ne, ← coeIdeal_top, coeIdeal_eq_zero]; exact top_ne_bot
  exact inv_ne_zero (dual_ne_zero A K h1) e.symm


/-- `I(conorm D + 𝔇) = I(D) B · 𝔇⁻¹`. -/
theorem chartIdeal_conorm_add_diff (D : HeightOneSpectrum A →₀ ℤ) [Module.Finite A B] :
    chartIdeal (K := L) (conorm (B := B) D + divOfIdeal (differentIdeal A B)) =
      extendedHomₐ A K L B (chartIdeal (K := K) D) * dual A K (1 : FractionalIdeal B⁰ L) := by
  rw [chartIdeal_add, extended_chartIdeal K L, chartIdeal_divOfIdeal (differentIdeal_ne_bot' A K L B),
    coeIdeal_differentIdeal A K L B, inv_inv]

/-- **Traces of a divisor's ideal.** `Tr(I(D')) ⊆ I(D) ↔ D' ≤ conorm D + 𝔇`. -/
theorem trace_chartIdeal_iff (D : HeightOneSpectrum A →₀ ℤ) (D' : HeightOneSpectrum B →₀ ℤ)
    [Module.Finite A B] :
    (∀ y ∈ chartIdeal (K := L) D', Algebra.trace K L y ∈ chartIdeal (K := K) D) ↔
      D' ≤ conorm (B := B) D + divOfIdeal (differentIdeal A B) := by
  rw [trace_mem_iff (chartIdeal_ne_zero D), ← chartIdeal_conorm_add_diff, chartIdeal_le_iff]

end RiemannRoch
