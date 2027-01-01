import QOU.Transcendental.MathlibExt.MedianSum.Laplace

/-!
# The ray integral is a Borel–Laplace sum: `ray_zero_eq`

A step of `BorelRay`.

Archimedean step: T2 ray_zero_eq
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- The moments `∫ G(t) t^{p-n} dt`, along the ray `arg t = π/2`. -/
noncomputable def moment (G : ℂ → ℂ) (p : ℝ) (n : ℕ) : ℂ := ray G (p + 1 - n) 0 (Real.pi / 2) 0

/-- The continued Borel transform of `Σ bc(p,n) M_n w^n`. -/
noncomputable def borelRay (G : ℂ → ℂ) (p lam : ℝ) (b : ℕ → ℂ) (ℓ : ℕ) (u : ℂ) : ℂ :=
  (∑ n ∈ Finset.range ℓ, bc p n * moment G p n / n.factorial * u ^ n) +
    kerSum b (I * lam) (rem p ℓ) u

/-- With exponent `0` the ray integral does not depend on the ray. -/
theorem ray_zero_eq {G : ℂ → ℂ} (hG : RayDecay G) (a : ℝ) {b₁ b₂ : ℝ} (h1 : 0 < b₁) (h12 : b₁ ≤ b₂)
    (h2 : b₂ < Real.pi) : ray G a 0 b₁ 0 = ray G a 0 b₂ 0 := by
  obtain ⟨φ, h3, h4⟩ := exists_between h2
  have ha : (exp (φ * I)).arg = φ := by
    rw [arg_exp_mul_I, toIocMod_eq_self]
    constructor <;> linarith [Real.pi_pos]
  have hz : ∀ (β : ℝ) (w : ℂ), ray G a 0 β w = ray G a 0 β 0 := fun β w => by simp [ray, intg]
  rw [← hz b₁ (exp (φ * I)), ← hz b₂ (exp (φ * I))]
  refine ray_eq hG a 0 h1 h12 h2 ?_ (.inl (by rwa [ha]))
  rw [exp_ofReal_mul_I_im]
  exact Real.sin_pos_of_pos_of_lt_pi (by linarith) h4

end MathlibExt.MedianSum
