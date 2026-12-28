import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.UniformSpace.HeineCantor

/-!
# Two crossing paths in a quadrant

Archimedean step: T3 `exists_angle`
-/

set_option autoImplicit false
open Complex unitInterval
namespace MathlibExt.Crossing

/-- A continuous function without zeros on the square has a continuous angle. -/
theorem exists_angle (F : I × I → ℂ) (hF : Continuous F) (h0 : ∀ x, F x ≠ 0) :
    ∃ θ : I × I → ℝ, Continuous θ ∧ ∀ x, F x = ‖F x‖ * exp (θ x * Complex.I) := by
  obtain ⟨m, -, hm'⟩ := isCompact_univ.exists_isMinOn Set.univ_nonempty hF.norm.continuousOn
  have hm : ∀ x, ‖F m‖ ≤ ‖F x‖ := fun x => hm' (Set.mem_univ x)
  have hm0 : 0 < ‖F m‖ := norm_pos_iff.2 (h0 m)
  have hu := CompactSpace.uniformContinuous_of_continuous hF
  obtain ⟨δ, hδ, hd⟩ := Metric.uniformContinuous_iff.1 hu _ hm0
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hδ
  let c : ℕ → I := fun k => Set.projIcc (0 : ℝ) 1 zero_le_one (k / (N + 1 : ℝ))
  have hc : ∀ k, dist (c (k + 1)) (c k) < δ := by
    intro k
    refine lt_of_le_of_lt ?_ hN
    have h := Set.abs_projIcc_sub_projIcc (h := zero_le_one (α := ℝ))
      (c := ((k + 1 : ℕ) : ℝ) / (N + 1))
      (d := (k : ℝ) / (N + 1))
    rw [Subtype.dist_eq, Real.dist_eq]
    refine h.trans (le_of_eq ?_)
    have : ((k + 1 : ℕ) : ℝ) / (N + 1) - k / (N + 1) = 1 / (N + 1) := by push_cast; ring
    rw [this, abs_of_nonneg (by positivity)]
  let G : ℕ → I × I → ℂ := fun k x => F (c k * x.1, c k * x.2)
  have cm : ∀ a : I, Continuous fun y : I => a * y := fun a =>
    Continuous.subtype_mk (continuous_const.mul continuous_subtype_val) _
  have hG : ∀ k, Continuous (G k) := fun k =>
    hF.comp (((cm _).comp continuous_fst).prodMk ((cm _).comp continuous_snd))
  have hr : ∀ k x, G (k + 1) x / G k x ∈ slitPlane := by
    intro k x
    have h1 : dist (G (k + 1) x) (G k x) < ‖F m‖ := by
      apply hd
      rw [Prod.dist_eq, max_lt_iff]
      have key : ∀ y : I, dist (c (k + 1) * y) (c k * y) < δ := by
        intro y
        refine lt_of_le_of_lt ?_ (hc k)
        rw [Subtype.dist_eq, Subtype.dist_eq, Real.dist_eq, Real.dist_eq, Set.Icc.coe_mul,
          Set.Icc.coe_mul, ← sub_mul, abs_mul,
          abs_of_nonneg y.2.1]
        exact mul_le_of_le_one_right (abs_nonneg _) y.2.2
      exact ⟨key _, key _⟩
    have h2 : ‖F m‖ ≤ ‖G k x‖ := hm _
    have h3 : G k x ≠ 0 := h0 _
    have h4 : ‖G (k + 1) x / G k x - 1‖ < 1 := by
      rw [div_sub_one h3, norm_div, div_lt_one (norm_pos_iff.2 h3), ← dist_eq_norm]
      exact h1.trans_le h2
    have := mem_slitPlane_of_norm_lt_one h4
    simpa using this
  let θ : ℕ → I × I → ℝ := fun n x => arg (F 0) + ∑ k ∈ Finset.range n, arg (G (k + 1) x / G k x)
  have hθ : ∀ n, Continuous (θ n) := fun n => continuous_const.add <|
    continuous_finset_sum _ fun k _ => continuous_iff_continuousAt.2 fun x =>
      ContinuousAt.comp (f := fun x => G (k + 1) x / G k x) (continuousAt_arg (hr k x))
        ((hG (k + 1)).div (hG k) fun _ => h0 _).continuousAt
  have hs : ∀ n x, G n x = ‖G n x‖ * exp (θ n x * Complex.I) := by
    intro n x
    induction n with
    | zero =>
      have : G 0 x = F 0 := by
        change F _ = F 0
        have : c 0 = 0 := by simp [c]
        rw [this, zero_mul, zero_mul]; rfl
      simp only [θ, Finset.range_zero, Finset.sum_empty, add_zero, this]
      exact (norm_mul_exp_arg_mul_I _).symm
    | succ n ih =>
      have h3 : G n x ≠ 0 := h0 _
      have h5 : G (n + 1) x = G (n + 1) x / G n x * G n x := (div_mul_cancel₀ _ h3).symm
      have h6 := norm_mul_exp_arg_mul_I (G (n + 1) x / G n x)
      have h7 : θ (n + 1) x = θ n x + arg (G (n + 1) x / G n x) := by
        simp only [θ, Finset.sum_range_succ, add_assoc]
      have h8 : (‖G (n + 1) x‖ : ℂ) = ‖G (n + 1) x / G n x‖ * ‖G n x‖ := by
        rw [← ofReal_mul, ← norm_mul, ← h5]
      have h9 : exp (θ (n + 1) x * Complex.I) =
          exp (θ n x * Complex.I) * exp (arg (G (n + 1) x / G n x) * Complex.I) := by
        rw [h7, ofReal_add, add_mul, exp_add]
      rw [h8, h9]
      calc G (n + 1) x = (‖G (n + 1) x / G n x‖ * exp (arg (G (n + 1) x / G n x) * Complex.I)) *
            (‖G n x‖ * exp (θ n x * Complex.I)) := by rw [h6, ← ih]; exact h5
        _ = _ := by
          generalize exp (θ n x * Complex.I) = u
          generalize exp (arg (G (n + 1) x / G n x) * Complex.I) = v
          rw [mul_mul_mul_comm, mul_comm v u]
  refine ⟨θ (N + 1), hθ _, fun x => ?_⟩
  have : c (N + 1) = 1 := by
    simp only [c, Nat.cast_add, Nat.cast_one]
    rw [div_self (by positivity)]; exact Set.projIcc_right (α := ℝ) zero_le_one
  have h9 := hs (N + 1) x
  have h10 : G (N + 1) x = F x := by
    change F _ = F x
    rw [this, one_mul, one_mul]
  rwa [h10] at h9

end MathlibExt.Crossing
