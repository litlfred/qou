import QOU.Transcendental.MathlibExt.TwoLevelSummation.Expansion.LaplacePoly

/-!
# The first transform and the expansion of the sum: `Avoids.G_expansion`

A step of `Expansion`.

Archimedean step: T2 Avoids.G_expansion
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel.LaplaceKernel

open MeasureTheory Filter Topology Finset

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

/-- The coefficients of the first sum. -/
noncomputable def midCoeff (p : ℂ) : ℕ → ℂ
  | 0 => 1
  | 1 => 2
  | n + 2 => 2 * p ^ ((n + 2) * (n + 1) / 2) + midCoeff p n / p

/-- The coefficients of `(1 + ξ) / (1 - ξ)`. -/
noncomputable def cayCoeff (n : ℕ) : ℂ := if n = 0 then 1 else 2

theorem Avoids.G_expansion (H : L.Avoids) (N : ℕ) : ∃ r : ℂ → ℂ, L.Bdd r ∧ ∀ u ∈ L.D,
    L.G u = ∑ m ∈ range N, cayCoeff m * Complex.exp L.ℓ ^ (m * (m - 1) / 2) * Complex.exp u ^ m +
      Complex.exp u ^ N * r u := by
  -- the remainder of the geometric series
  obtain ⟨k, hk, hke⟩ : ∃ k : ℂ → ℂ, L.Bdd k ∧ ∀ s, cay (L.ω s) =
      ∑ m ∈ range N, cayCoeff m * Complex.exp (L.ω s) ^ m + Complex.exp (L.ω s) ^ N *
          k (L.ω s) := by
    rcases N with _ | N
    · exact ⟨cay, H.bdd_cay, fun s => by simp⟩
    · refine ⟨_, (Bdd.const 2).mul H.bdd_inv, fun s => ?_⟩
      have h1 := H.ne₁ s
      rw [H.cay_eq]
      induction N with
      | zero => simp [cayCoeff]; field_simp; ring
      | succ N ih =>
        rw [sum_range_succ, ih, cayCoeff, if_neg (Nat.succ_ne_zero N)]
        field_simp
        ring
  refine ⟨fun u => Complex.exp L.ℓ ^ (N * (N - 1) / 2) * L.laplace k (u + N * L.ℓ),
    (Bdd.const _).mul (hk.laplace N), fun u hu => ?_⟩
  rw [G, laplace_congr (k := fun v => ∑ m ∈ range N, cayCoeff m * Complex.exp v ^ m +
    Complex.exp v ^ N * k v) hke, laplace_add_fun (fun v =>
        ∑ m ∈ range N, cayCoeff m * Complex.exp v ^ m)
    (fun v => Complex.exp v ^ N * k v) (laplace_poly hu cayCoeff N).1
        (integrable_exp_pow_mul hu hk N),
        (laplace_poly hu cayCoeff N).2,
    laplace_exp_pow_mul]
  ring

end MathlibExt.TwoLevel.LaplaceKernel
