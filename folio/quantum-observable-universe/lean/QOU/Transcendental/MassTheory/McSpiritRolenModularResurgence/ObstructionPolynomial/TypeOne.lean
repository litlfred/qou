import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.ObstructionPolynomial.IntegralCuspFormEqSlash

/-!
# McSpirit–Rolen, Theorem 1.5: cusp forms and Eichler integrals of integral weight: `type_one`

A step of `ObstructionPolynomial`.

Archimedean step: T2 type_one
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

variable {N k : ℕ} (F : IntegralCuspForm N k)

/-- **Type 1.** Cusp forms of integral weight. -/
theorem type_one : IsHolQMF F.f k (Gamma0 N) (fun _ => 1) ∧
    ∀ γ ∈ Gamma0 N, γ.c ≠ 0 → ObstructionIsBorelSum F.f k (fun _ => 1) γ := by
  refine ⟨⟨fun z hz => ?_, fun γ hγ => ⟨fun _ => 0, differentiableOn_const _, fun z hz => ?_⟩⟩,
    fun γ hγ hc => obstruction_of_polynomial (j := -(k : ℤ)) (P := 0) F.qCoeff
      (fun z hz => F.hasSum_exp hz) hc (by push_cast; ring) fun z hz => ?_⟩
  · have h1 := (hasDerivAt_qser F.qCoeff 0 (w := z) hz).differentiableAt
    refine (h1.congr_of_eventuallyEq ?_).differentiableWithinAt
    filter_upwards [(isOpen_lt continuous_const continuous_im).mem_nhds hz] with y hy
      using F.f_eq hy
  · rw [one_mul, show (-(k : ℂ)) = ((-(k : ℤ) : ℤ) : ℂ) by push_cast; rfl, cpow_intCast,
      ← F.eq_slash hγ hz, sub_self]
  · rw [← F.eq_slash hγ hz, sub_self, Polynomial.eval_zero]

end QOU.MassTheory.McSpiritRolenModularResurgence
