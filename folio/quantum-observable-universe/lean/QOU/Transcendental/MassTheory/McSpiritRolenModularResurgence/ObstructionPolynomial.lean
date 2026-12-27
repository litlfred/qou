import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.ObstructionPolynomial.IntegralCuspFormEichlerSeries

/-!
# McSpirit–Rolen, Theorem 1.5: cusp forms and Eichler integrals of integral weight

A step of `Theorem15`.

Archimedean step: T2 type_three
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

variable {N k : ℕ} (F : IntegralCuspForm N k)

/-- **Type 3.** Eichler integrals of cusp forms of integral weight `k ≥ 1`. -/
theorem type_three (hk : 1 ≤ k) : IsHolQMF F.eichler (2 - k) (Gamma0 N) (fun _ => 1) ∧
    ∀ γ ∈ Gamma0 N, γ.c ≠ 0 → ObstructionIsBorelSum F.eichler (2 - k) (fun _ => 1) γ := by
  obtain ⟨b, hb, hbs⟩ := F.eichler_series
  have hP : ∀ γ ∈ Gamma0 N, ∃ P : Polynomial ℂ, ∀ z ∈ upperHalf, F.eichler z -
      ((γ.c : ℂ) * z + γ.d) ^ ((k : ℤ) - 2) * F.eichler (moebius γ z) = P.eval z := by
    intro γ hγ
    rcases Nat.lt_or_ge k 2 with h | h
    · obtain rfl : k = 1 := by omega
      have e : ∀ z, 0 < z.im → F.eichler z = F.f z := fun z hz => by
        rw [IntegralCuspForm.eichler, F.f_eq hz]; norm_num
      refine ⟨0, fun z hz => ?_⟩
      rw [e z hz, e _ (hasDerivAt_moebius hz).2.1, Polynomial.eval_zero,
        show ((1 : ℕ) : ℤ) - 2 = -((1 : ℕ) : ℤ) by norm_num, ← F.eq_slash hγ hz, sub_self]
    · obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le' h
      obtain ⟨P, -, hP⟩ := F.exists_periodPolynomial rfl hγ
      refine ⟨P, fun z hz => ?_⟩
      rw [← hP z hz, show ((n + 2 : ℕ) : ℤ) - 2 = (n : ℤ) by push_cast; ring, zpow_natCast]
  refine ⟨⟨fun z hz => ?_, fun γ hγ => ?_⟩, fun γ hγ hc => ?_⟩
  · have h1 := (hasDerivAt_qser F.qCoeff ((k : ℝ) - 1) (w := z) hz).differentiableAt
    exact (h1.congr_of_eventuallyEq (.of_forall fun _ => rfl)).differentiableWithinAt
  · obtain ⟨P, hP⟩ := hP γ hγ
    refine ⟨fun z => P.eval z, P.differentiable.differentiableOn, fun z hz => ?_⟩
    rw [one_mul, show (-(2 - (k : ℂ))) = (((k : ℤ) - 2 : ℤ) : ℂ) by push_cast; ring, cpow_intCast]
    exact (hP z hz).symm
  · obtain ⟨P, hP⟩ := hP γ hγ
    exact obstruction_of_polynomial hb hbs hc (by push_cast; ring) hP

end QOU.MassTheory.McSpiritRolenModularResurgence
