import BraidKnotOctonion.SL2TorusWeights
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-!
# The Fourier integral of the diagonal torus projects to one weight

* `weight_projector_every_item`: for a polynomial function `f` on `SL₂(ℂ)` and an integer `m` the integral
  `(1/2π) ∫₀^{2π} e^{-imθ} f(g t_θ) dθ`, with `t_θ = diag(e^{iθ}, e^{-iθ})`, is the value at `g` of the part of `f` of weight `m`. The parts
  sum to `f`, and the projections are orthogonal idempotents. The decomposition extends in exactly one way to the differential forms, and
  so does every grading of a commutative algebra.

*Proof.* `f` is a finite sum of parts `f_k`, and `f_k(g t_θ) = e^{ikθ} f_k(g)`. The integral of `e^{i(k - m)θ}` is `2π` for `k = m` and
`0` otherwise. The rest is the algebraic theorem `weight_decomposition_every_item`. ∎

Archimedean step: T1 `weight_projector_every_item`
-/

set_option autoImplicit false

open DirectSum

namespace QOU.BraidKnot.SL2Coordinate

open MathlibExt.GradedDifferentialForms

universe u

/-- **The projection to one weight as a Fourier integral, every item.** -/
theorem weight_projector_every_item :
    (∃ (𝒲 : ℤ → Submodule ℂ (O ℂ)) (_ : GradedAlgebra 𝒲),
      ((x 0 : O ℂ) ∈ 𝒲 1 ∧ (x 1 : O ℂ) ∈ 𝒲 (-1) ∧ (x 2 : O ℂ) ∈ 𝒲 1 ∧ (x 3 : O ℂ) ∈ 𝒲 (-1)) ∧
      -- the Fourier integral
      (∀ (f : O ℂ) (g : SL2 ℂ) (m : ℤ),
        (1 / (2 * Real.pi) : ℂ) * ∫ θ in (0 : ℝ)..2 * Real.pi, Complex.exp (-(m * θ * Complex.I)) *
          ev (g * tor (Units.mk0 (Complex.exp (θ * Complex.I)) (Complex.exp_ne_zero _))) f = ev g (decompose 𝒲 f m : O ℂ)) ∧
      -- the parts of weight zero and of the other weights
      (∀ f : O ℂ, (∃ s : Finset ℤ, (∀ m ∉ s, (decompose 𝒲 f m : O ℂ) = 0) ∧ ∑ m ∈ s, (decompose 𝒲 f m : O ℂ) = f ∧
          (decompose 𝒲 f 0 : O ℂ) + ∑ m ∈ s.erase 0, (decompose 𝒲 f m : O ℂ) = f) ∧
        ∀ m n, (decompose 𝒲 (decompose 𝒲 f m : O ℂ) n : O ℂ) = if m = n then (decompose 𝒲 f m : O ℂ) else 0) ∧
      -- the forms
      ∃! 𝒢 : ℤ → Submodule ℂ (Forms ℂ (O ℂ)), Nonempty (GradedAlgebra 𝒢) ∧
        ∀ m, ∀ a ∈ 𝒲 m, algebraMap _ (Forms ℂ (O ℂ)) a ∈ 𝒢 m ∧ dF ℂ a ∈ 𝒢 m) ∧
    -- a grading of any commutative algebra by a commutative monoid extends in exactly one way to its algebra of differential forms
    ∀ (R A Γ : Type u) [CommRing R] [CommRing A] [Algebra R A] [DecidableEq Γ] [AddCommMonoid Γ] (𝒜 : Γ → Submodule R A)
      [GradedAlgebra 𝒜], ∃! ℱ : Γ → Submodule R (Forms R A), Nonempty (GradedAlgebra ℱ) ∧
        ∀ m, ∀ a ∈ 𝒜 m, algebraMap A (Forms R A) a ∈ ℱ m ∧ dF R a ∈ ℱ m := by
  refine ⟨?_, fun R A Γ _ _ _ _ _ 𝒜 _ => ?_⟩
  swap
  · obtain ⟨ℱ, i, h1, -, h2⟩ := exists_unique_grading (R := R) 𝒜
    exact ⟨ℱ, ⟨⟨i⟩, h1⟩, fun ℱ' h => h2 ℱ' h.1 h.2⟩
  refine ⟨wt ℂ, inferInstance, ⟨x_mem 0, x_mem 1, x_mem 2, x_mem 3⟩, fun f g m => ?_, fun f => ⟨?_, (projections (wt ℂ) f).2⟩, ?_⟩
  · obtain ⟨⟨s, h0, hs⟩, -⟩ := projections (wt ℂ) f
    have hu : ∀ θ : ℝ, Complex.exp (-(m * θ * Complex.I)) *
        ev (g * tor (Units.mk0 (Complex.exp (θ * Complex.I)) (Complex.exp_ne_zero _))) f =
        ∑ k ∈ s, Complex.exp ((((k - m : ℤ) : ℂ) * Complex.I) * θ) * ev g (decompose (wt ℂ) f k : O ℂ) := fun θ => by
      conv_lhs => rw [← hs, ← ev_rtr, map_sum, map_sum, Finset.mul_sum]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [rtr_of_mem _ (Submodule.coe_mem _), map_smul, smul_eq_mul, ← mul_assoc, Units.val_zpow_eq_zpow_val, Units.val_mk0,
        ← Complex.exp_int_mul, ← Complex.exp_add]
      congr 2; push_cast; ring
    have hint : ∀ k : ℤ, ∫ θ in (0 : ℝ)..2 * Real.pi, Complex.exp ((((k - m : ℤ) : ℂ) * Complex.I) * θ) =
        if k = m then (2 * Real.pi : ℂ) else 0 := fun k => by
      split_ifs with h
      · subst h; simp
      · have hc : (((k - m : ℤ) : ℂ) * Complex.I) ≠ 0 := mul_ne_zero (Int.cast_ne_zero.2 (sub_ne_zero.2 h)) Complex.I_ne_zero
        rw [integral_exp_mul_complex hc]
        have e : (((k - m : ℤ) : ℂ) * Complex.I) * ((2 * Real.pi : ℝ) : ℂ) = ((k - m : ℤ) : ℂ) * (2 * Real.pi * Complex.I) := by
          push_cast; ring
        rw [e, Complex.exp_int_mul_two_pi_mul_I]; simp
    simp only [hu]
    rw [intervalIntegral.integral_finset_sum fun k _ => (Continuous.intervalIntegrable (by fun_prop) _ _)]
    simp only [intervalIntegral.integral_mul_const, hint, ite_mul, zero_mul, Finset.sum_ite_eq']
    have hpi : (2 * Real.pi : ℂ) ≠ 0 := by exact_mod_cast (Real.two_pi_pos).ne'
    split_ifs with h
    · rw [← mul_assoc, one_div, inv_mul_cancel₀ hpi, one_mul]
    · rw [h0 m h, map_zero, mul_zero]
  · obtain ⟨⟨s, h0, hs⟩, -⟩ := projections (wt ℂ) f
    refine ⟨s, h0, hs, ?_⟩
    by_cases h : (0 : ℤ) ∈ s
    · rw [Finset.add_sum_erase s (fun m => (decompose (wt ℂ) f m : O ℂ)) h, hs]
    · rw [Finset.erase_eq_of_notMem h, h0 0 h, zero_add, hs]
  · refine ⟨formDeg (wt ℂ), ⟨⟨gradedForms (wt ℂ)⟩, fun m a h => ⟨alg_mem _ h, d_mem _ h⟩⟩, fun 𝒢 ⟨⟨i⟩, h⟩ => ?_⟩
    funext m; ext y
    rw [mem_iff, coact_eq (wt ℂ) 𝒢 h, mem_formDeg]

end QOU.BraidKnot.SL2Coordinate
