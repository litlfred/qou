import QOU.Transcendental.MathlibExt.PrimitiveGrowth.GrowthConstTotal

/-!
# The growth of the invariant primitive, step 3 of 5: `growth_coneProd`

The overview is in `QOU.Transcendental.MathlibExt.PrimitiveGrowth`.

Archimedean step: T3 `SmoothForms.growth_coneProd`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare
open scoped ContDiff Topology

variable {X Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] {U : Opens E}

variable {a : X → E →L[ℝ] E} {ha : ∀ x, MapsTo (a x) U U} {o : E} {H : X → ℝ}

omit [Group Γ] in
/-- The growth of the products of cone operators applied to an invariant form. -/
theorem growth_coneProd [CompleteSpace F] (hU : Convex ℝ (U : Set E)) (hH : ∀ x, 1 ≤ H x)
    {K : X → Set E} (hKU : ∀ x, K x ⊆ U) (hK : ∀ x, Convex ℝ (K x)) (ho : ∀ x, o ∈ K x) (y : Γ → U)
        (y' : X → Γ → U)
    (hy : ∀ x γ, (y γ : E) = a x (y' x γ))
    (hyH : ∀ γ, ∃ C, ∀ x, ‖(y' x γ : E) - o‖ ≤ C * H x ^ 2) {m : ℕ} (η : smoothForms F U m)
    (hηa : ∀ x, pull (a x) (a x).contDiff.contDiffOn (ha x) η = η)
    {p : ℕ} (hηK : ∀ j, ∃ M, ∀ x, ∀ z ∈ K x, ‖iteratedFDeriv ℝ j η.1 z‖ ≤ M * H x ^ (p + j)) (k : ℕ)
        (γ : Fin k → Γ)
    (hyK : ∀ x i, (y' x (γ i) : E) ∈ K x) (n : ℕ) :
    Growth a ha o H (p + 2 * k) (coneProd F hU y k γ (homog U m η) n) := fun j => by
  choose C hC using hyH
  choose M hM using hηK
  let C' : ℝ := 1 + ∑ i, |C (γ i)|
  have hC' (i : Fin k) : C (γ i) ≤ C' := (le_abs_self _).trans <|
    (Finset.single_le_sum (f := fun i => |C (γ i)|) (fun _ _ => abs_nonneg _)
      (Finset.mem_univ i)).trans (le_add_of_nonneg_left zero_le_one)
  have hC1 : 1 ≤ C' := le_add_of_nonneg_right (Finset.sum_nonneg fun _ _ => abs_nonneg _)
  let M' : ℝ := ∑ i ∈ Finset.range (j + 1), |M i|
  have hM0 : 0 ≤ M' := Finset.sum_nonneg fun _ _ => abs_nonneg _
  have hM' {i : ℕ} (hi : i ≤ j) : M i ≤ M' := (le_abs_self _).trans <|
    Finset.single_le_sum (f := fun i => |M i|) (fun _ _ => abs_nonneg _)
      (Finset.mem_range.2 (Nat.lt_succ_of_le hi))
  refine ⟨(2 ^ j * j.factorial * (2 * C')) ^ k * M', by positivity, fun x => ?_⟩
  have hH0 : 0 ≤ H x := zero_le_one.trans (hH x)
  have hH2 : 1 ≤ H x ^ 2 := one_le_pow₀ (hH x)
  have hR0 : 1 ≤ C' * H x ^ 2 := one_le_mul_of_one_le_of_one_le hC1 hH2
  have hb (i : Fin k) : (y' x (γ i) : E) ∈ Metric.closedBall o (C' * H x ^ 2) := by
    rw [mem_closedBall_iff_norm]
    exact (hC _ x).trans (mul_le_mul_of_nonneg_right (hC' i) (zero_le_one.trans hH2))
  have ht (l : ℕ) (i : ℕ) (hi : i ≤ j) (z : E) (hz : z ∈ K x ∩ Metric.closedBall o (C' * H x ^ 2)) :
      ‖iteratedFDeriv ℝ i (homog U m η l).1 z‖ ≤ M' * H x ^ (p + j) := by
    by_cases h : l = m
    · subst h
      rw [show homog U l η l = η from Pi.single_eq_same (M := fun n => smoothForms F U n) l η]
      exact (hM i x z hz.1).trans (mul_le_mul (hM' hi) (pow_le_pow_right₀ (hH x) (by omega))
        (pow_nonneg hH0 _) hM0)
    · rw [show homog U m η l = 0 from Pi.single_eq_of_ne (M := fun n => smoothForms F U n) h η]
      change ‖iteratedFDeriv ℝ i (fun _ => 0) z‖ ≤ _
      simp only [← Pi.zero_def, iteratedFDeriv_zero, Pi.zero_apply, norm_zero]
      exact mul_nonneg hM0 (pow_nonneg hH0 _)
  have hη : (fun l => pull (a x) (a x).contDiff.contDiffOn (ha x) (homog U m η l)) =
      homog U m η := by
    funext l
    by_cases h : l = m
    · subst h
      rw [show homog U l η l = η from Pi.single_eq_same (M := fun n => smoothForms F U n) l η]
      exact hηa x
    · rw [show homog U m η l = 0 from Pi.single_eq_of_ne (M := fun n => smoothForms F U n) h η]
      exact map_zero _
  rw [pull_coneProd hU (a x) (ha x) (y' x) y (hy x), hη]
  refine (norm_iteratedFDeriv_coneProd_le hU (inter_subset_left.trans (hKU x))
    ((hK x).inter (convex_closedBall o _)) (y' x) k γ (fun i => ⟨hyK x i, hb i⟩)
    (R := 2 * (C' * H x ^ 2)) (by linarith) (fun i z hz => ?_) (homog U m η) ht n le_rfl
    ⟨ho x, Metric.mem_closedBall_self (zero_le_one.trans hR0)⟩).trans ?_
  · rw [← dist_eq_norm, two_mul]
    exact (dist_triangle_right z _ o).trans (add_le_add hz.2 (hb i))
  · refine le_of_eq ?_
    rw [show 2 ^ j * (j.factorial : ℝ) * (2 * (C' * H x ^ 2)) =
      2 ^ j * j.factorial * (2 * C') * H x ^ 2 by ring, mul_pow, ← pow_mul, pow_add, pow_add,
      pow_add]
    ring

end MathlibExt.SmoothForms
