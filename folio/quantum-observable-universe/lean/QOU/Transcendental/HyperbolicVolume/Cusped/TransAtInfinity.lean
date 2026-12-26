import QOU.Transcendental.HyperbolicVolume.Isometry.SmulHDmPrime
import QOU.Transcendental.HyperbolicVolume.Generators

/-!
# Elements that keep the horoballs at infinity

An element of `SL₂(ℂ)` that fixes `∞` and the horoballs there acts as `(z, t) ↦ (a² z + b, t)` with `|a| = 1`. If
`a² ≠ 1` it fixes a vertical line. If `a² = 1` it is a translation.

Archimedean step: T3 exists_eq_transH
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics ComplexConjugate

/-- An element that keeps the horoballs at `∞`, and is the identity if it has a fixed point, is a
translation. -/
theorem exists_eq_transH {g : SL2} (hg : hermAct (ent g) (liftB none) = liftB none)
    (hf : ∀ p, smulH g p = p → ∀ q, smulH g q = q) : ∃ b : ℂ, ∀ p, smulH g p = transH b p := by
  have h1 : (hermAct (ent g) (liftB none)).2.2 = 0 := by rw [hg]; rfl
  have h0 : (hermAct (ent g) (liftB none)).1 = 1 := by rw [hg]; rfl
  have h10 : e10 (ent g) = 0 := by
    have := congrArg (fun x : ℝ => (x : ℂ)) h1
    simp only [hermAct, re_A11] at this
    simpa [A11, liftB] using this
  have h00 : ‖e00 (ent g)‖ = 1 := by
    have := congrArg (fun x : ℝ => (x : ℂ)) h0
    simp only [hermAct, re_A00] at this
    have h2 : e00 (ent g) * conj (e00 (ent g)) = 1 := by simpa [A00, liftB] using this
    rw [Complex.mul_conj, Complex.normSq_eq_norm_sq] at h2
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 (by exact_mod_cast h2)
  have hne : e00 (ent g) ≠ 0 := fun h => by simp [h] at h00
  set a := e00 (ent g)
  set c := e01 (ent g) * a⁻¹
  have key : ∀ p, smulH g p = ⟨a ^ 2 * (p.z + c), p.t, p.pos⟩ := fun p => by
    rw [factor_upper g h10 hne, smulH_mul, smulH_Tm, smulH_Dm']
    refine H3.ext rfl ?_
    show ‖a‖ ^ 2 * p.t = p.t
    rw [h00, one_pow, one_mul]
  by_cases ha : a ^ 2 = 1
  · exact ⟨c, fun p => by rw [key, ha]; exact H3.ext (one_mul _) rfl⟩
  · have hd : 1 - a ^ 2 ≠ 0 := sub_ne_zero.2 (Ne.symm ha)
    refine ⟨0, fun p => (hf ⟨a ^ 2 * c / (1 - a ^ 2), 1, one_pos⟩ ?_ p).trans
      (H3.ext (add_zero _).symm rfl)⟩
    rw [key]
    refine H3.ext ?_ rfl
    show a ^ 2 * (a ^ 2 * c / (1 - a ^ 2) + c) = a ^ 2 * c / (1 - a ^ 2)
    field_simp
    ring

end QOU.HyperbolicVolume
