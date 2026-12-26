import QOU.Transcendental.Observations.CoulombGap.ChangeComb

/-!
# CoulombGap: `comb_dense`

One archimedean statement of `QOU.Transcendental.Observations.CoulombGap`.

Archimedean step: T3 comb_dense
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombGap

open MeasureTheory Set Polynomial InnerProductSpace
open QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombFormDomain
open QOU.Transcendental.Observations.FormResolution
open QOU.Transcendental.Observations.CoulombLevels

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

/-- The combinations of Laguerre functions are dense. -/
theorem comb_dense (hκ : κ ≠ 0) {q : ℝ} (hq : 0 < q) :
    Dense {v : formSpace ℓ β κ | ∃ F a, v = comb ℓ β κ hq F a} := by
  refine (core_dense hκ hq).mono fun v hv => ?_
  have h1 : (coreSpan ℓ β κ hq) ≤ Submodule.span ℂ (range (lagState ℓ β κ hq)) := by
    refine Submodule.span_le.2 ?_
    rintro _ ⟨P, rfl⟩
    have hadd : ∀ P Q : ℝ[X], core ℓ β κ hq (P + Q) = core ℓ β κ hq P + core ℓ β κ hq Q := by
      intro P Q
      refine sub_eq_zero.1 (toL2_injective hκ ?_)
      rw [map_sub, map_add, toL2_core hκ, toL2_core hκ, toL2_core hκ, mul_add, expL2_add, sub_self]
    have hsm : ∀ (r : ℝ) (P : ℝ[X]), core ℓ β κ hq (r • P) = (r : ℂ) • core ℓ β κ hq P := by
      intro r P
      refine sub_eq_zero.1 (toL2_injective hκ ?_)
      rw [map_sub, map_smul, toL2_core hκ, toL2_core hκ, smul_eq_C_mul,
        show X ^ (ℓ + 1) * (C r * P) = C r * (X ^ (ℓ + 1) * P) by ring, expL2_smul, sub_self]
    refine lag_induction ℓ
      (M := fun Q => core ℓ β κ hq Q ∈ Submodule.span ℂ (range (lagState ℓ β κ hq)))
      (by positivity : 2 * q ≠ 0).isUnit ?_ ?_ ?_ ?_ P
    · have := hsm 0 0
      rw [zero_smul, Complex.ofReal_zero, zero_smul] at this
      show core ℓ β κ hq 0 ∈ _
      rw [this]; exact zero_mem _
    · intro P Q hP hQ
      show core ℓ β κ hq (P + Q) ∈ _
      rw [hadd]; exact add_mem hP hQ
    · intro r P hP
      show core ℓ β κ hq (C r * P) ∈ _
      rw [← smul_eq_C_mul, hsm]; exact Submodule.smul_mem _ _ hP
    · intro n; exact Submodule.subset_span ⟨n, rfl⟩
  obtain ⟨a, ha⟩ := (Finsupp.mem_span_range_iff_exists_finsupp).1 (h1 hv)
  exact ⟨a.support, a, ha.symm⟩

end QOU.Transcendental.Observations.CoulombGap
