import QOU.Transcendental.MathlibExt.SingularModuli.Series.IsSerSparse

/-!
# Power series with coefficients in a ring: `IsSer.exists_mul`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `IsSer.exists_mul`
-/

set_option autoImplicit false
open Filter Topology Finset

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ} {f g : ℂ → ℂ}

/-- A series without constant term is divisible by the variable. -/
theorem IsSer.exists_mul (hf : IsSer A f) (h0 : f 0 = 0) :
    ∃ g, IsSer A g ∧ ∀ z, ‖z‖ < 1 → f z = z * g z := by
  obtain ⟨a, ha, h⟩ := hf
  have ha0 : a 0 = 0 := (coeff_zero (h 0 (by simp))).symm.trans h0
  have key : ∀ z : ℂ, ‖z‖ < 1 → Summable fun n => a (n + 1) * z ^ n := fun z hz => by
    by_cases hz0 : z = 0
    · subst hz0
      exact (hasSum_single (f := fun n => a (n + 1) * (0 : ℂ) ^ n) 0
        fun n hn => by simp [hn]).summable
    · have := ((summable_nat_add_iff 1).2 (h z hz).summable).mul_left z⁻¹
      refine this.congr fun n => ?_
      rw [pow_succ]; field_simp
  refine ⟨fun z => ∑' n, a (n + 1) * z ^ n, ⟨_, fun n => ha (n + 1), fun z hz => (key z hz).hasSum⟩,
    fun z hz => ?_⟩
  rw [← (h z hz).tsum_eq, (h z hz).summable.tsum_eq_zero_add, ha0, zero_mul, zero_add,
    ← tsum_mul_left]
  exact tsum_congr fun n => by ring

end

end MathlibExt.SingularModuli
