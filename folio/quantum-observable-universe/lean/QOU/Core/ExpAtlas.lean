import QOU.Core.CutAtlas
import QOU.Core.ExpStep
import MathlibExt.RangeEqIco

/-!
# QOU.Core.ExpAtlas — `exp` as an entire cut atlas, with its functional equation

Owner, 2026-12-04 (Carl, thread "Build transcendental naming bridges",
20:59–21:04Z): describe every transcendental function by its patches and its
functional equation, in one form (`QOU.Core.Atlas.CutAtlas`).

`exp` is the simplest case:

* **one patch, all of `ℚ`**, no excluded points, no jumps: `expAtlas` is
  holomorphic (entire) on the atlas (`expAtlas_holomorphic`);
* **functional equation** `exp(x+y) = exp x · exp y`, on cuts
  (`exp_add_agree`): the stages `Eₙ(x)·Eₙ(y)` and `Eₙ(x+y)` agree. At the finite
  places this is the divided-power axiom `γₖ(x+y) = Σ_{i+j=k} γᵢ(x)γⱼ(y)`
  (Mathlib `DividedPowers.dpow_add`), which gives the exact identity
  `Eₙ(x)Eₙ(y) − Eₙ(x+y) = Σ_{i<n} γᵢ(x) Σ_{n−i≤j<n} γⱼ(y)` (`prod_sub_eq`). The
  real place enters only as the tail rate of `QOU.Core.ExpStep`.

Human statement: *for rational `x, y`, the products of the partial sums of
`Σ γₖ(x)` and `Σ γₖ(y)` approach the partial sums of `Σ γₖ(x+y)` within any
positive rational.*

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.ExpAtlas

open QOU.Core.Atlas QOU.Core.ArchimedeanStep QOU.Core.ExpStep Finset Polynomial

/-- The partial sums `Eₙ(x) = Σ_{k<n} γₖ(x)`. -/
noncomputable def E (x : ℚ) (n : ℕ) : ℚ := ∑ k ∈ range n, γ.dpow k x

/-- **Finite places.** `Eₙ(x+y) = Σ_{i<n} γᵢ(x) Σ_{j<n−i} γⱼ(y)`. -/
theorem E_add (x y : ℚ) (n : ℕ) :
    E (x + y) n = ∑ i ∈ range n, γ.dpow i x * ∑ j ∈ range (n - i), γ.dpow j y := by
  unfold E
  have hadd : ∀ k, γ.dpow k (x + y) =
      ∑ i ∈ range (k + 1), γ.dpow i x * γ.dpow (k - i) y := fun k => by
    rw [γ.dpow_add Submodule.mem_top Submodule.mem_top,
      Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun i j => γ.dpow i x * γ.dpow j y)]
  simp_rw [hadd, Finset.mul_sum]
  rw [Finset.sum_sigma', Finset.sum_sigma']
  refine Finset.sum_bij' (fun p _ => ⟨p.2, p.1 - p.2⟩) (fun p _ => ⟨p.1 + p.2, p.1⟩)
    ?_ ?_ ?_ ?_ ?_
  · intro p hp
    simp only [Finset.mem_sigma, Finset.mem_range] at hp ⊢
    omega
  · intro p hp
    simp only [Finset.mem_sigma, Finset.mem_range] at hp ⊢
    omega
  · intro p hp
    simp only [Finset.mem_sigma, Finset.mem_range] at hp
    ext <;> simp; omega
  · intro p hp
    simp only [Finset.mem_sigma, Finset.mem_range] at hp
    ext <;> simp
  · intro p hp
    rfl

/-- **The exact defect.** `Eₙ(x)Eₙ(y) − Eₙ(x+y) = Σ_{i<n} γᵢ(x) Σ_{n−i≤j<n} γⱼ(y)`. -/
theorem prod_sub_eq (x y : ℚ) (n : ℕ) :
    E x n * E y n - E (x + y) n =
      ∑ i ∈ range n, γ.dpow i x * ∑ j ∈ Ico (n - i) n, γ.dpow j y := by
  rw [E_add, E, Finset.sum_mul, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← mul_sub, E, ← Finset.sum_range_add_sum_Ico _ (Nat.sub_le n i), add_sub_cancel_left]

/-- The absolute partial sums are bounded by the rate at `0`. -/
theorem sum_absTerm_le (x : ℚ) {s : Finset ℕ} {m : ℕ} (hs : s ⊆ range m) :
    ∑ k ∈ s, absTerm x k ≤ expRate x 0 := by
  calc ∑ k ∈ s, absTerm x k ≤ ∑ k ∈ range m, absTerm x k :=
        Finset.sum_le_sum_of_subset_of_nonneg hs (fun k _ _ => absTerm_nonneg x k)
    _ = ∑ k ∈ Ico 0 m, absTerm x k := by rw [Finset.range_eq_Ico_fun]
    _ ≤ expRate x 0 := sum_Ico_absTerm_le x (Nat.zero_le m)

/-- Beyond the halving index the absolute terms decrease. -/
theorem absTerm_anti (x : ℚ) {h₀ h : ℕ} (h₀N : expIndex x ≤ h₀) (hh : h₀ ≤ h) :
    absTerm x h ≤ absTerm x h₀ := by
  induction h, hh using Nat.le_induction with
  | base => exact le_rfl
  | succ h hle ih =>
    have := absTerm_halving x h (h₀N.trans hle)
    have := absTerm_nonneg x (h + 1)
    linarith

/-- **Eventually small.** The rate is below `ε` from some index on. -/
theorem expRate_eventually_small (x ε : ℚ) (hε : 0 < ε) :
    ∃ H, ∀ h, H ≤ h → expRate x h < ε := by
  obtain ⟨n, hn⟩ := expRate_small x ε hε
  set N := expIndex x
  refine ⟨max n N, fun h hh => ?_⟩
  have hNh : N ≤ h := le_of_max_le_right hh
  have hNn : expRate x (max n N) ≤ expRate x n := by
    rcases le_total N n with hNn' | hNn'
    · rw [max_eq_left hNn']
    · rw [max_eq_right hNn']
      rw [expRate, if_pos le_rfl]
      have hlt : ¬ N ≤ n ∨ N = n := by omega
      rcases hlt with hlt | heq
      · rw [expRate, if_neg hlt]
        have := Finset.sum_nonneg (fun k (_ : k ∈ range N) => absTerm_nonneg x k)
        linarith
      · subst heq; rw [expRate, if_pos le_rfl]
  have hmono : expRate x h ≤ expRate x (max n N) := by
    rw [expRate, if_pos hNh, expRate, if_pos (le_max_right n N)]
    have := absTerm_anti x (le_max_right n N) hh
    linarith
  linarith

/-- **The defect is bounded by the two tails.** With `h ≤ n − h`,
`|Eₙ(x)Eₙ(y) − Eₙ(x+y)| ≤ R_y(h)·R_x(0) + R_y(0)·R_x(h)`. -/
theorem abs_prod_sub_le (x y : ℚ) (n h : ℕ) (hh : 2 * h ≤ n) :
    |E x n * E y n - E (x + y) n| ≤
      expRate y h * expRate x 0 + expRate y 0 * expRate x h := by
  rw [prod_sub_eq]
  have hy0 : 0 ≤ expRate y 0 := by
    have := sum_Ico_absTerm_le y (le_refl 0); simpa using this
  have hyh : 0 ≤ expRate y h := by
    have := sum_Ico_absTerm_le y (le_refl h); simpa using this
  have inner : ∀ i, |∑ j ∈ Ico (n - i) n, γ.dpow j y| ≤
      ∑ j ∈ Ico (n - i) n, absTerm y j := fun i =>
    (Finset.abs_sum_le_sum_abs _ _).trans (le_of_eq (Finset.sum_congr rfl fun j _ => abs_γ j y))
  calc |∑ i ∈ range n, γ.dpow i x * ∑ j ∈ Ico (n - i) n, γ.dpow j y|
      ≤ ∑ i ∈ range n, |γ.dpow i x * ∑ j ∈ Ico (n - i) n, γ.dpow j y| :=
        Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i ∈ range n, absTerm x i * ∑ j ∈ Ico (n - i) n, absTerm y j := by
        refine Finset.sum_le_sum fun i _ => ?_
        rw [abs_mul, abs_γ]
        exact mul_le_mul_of_nonneg_left (inner i) (absTerm_nonneg x i)
    _ = ∑ i ∈ range h, absTerm x i * ∑ j ∈ Ico (n - i) n, absTerm y j
        + ∑ i ∈ Ico h n, absTerm x i * ∑ j ∈ Ico (n - i) n, absTerm y j :=
        (Finset.sum_range_add_sum_Ico _ (by omega)).symm
    _ ≤ ∑ i ∈ range h, absTerm x i * expRate y h
        + ∑ i ∈ Ico h n, absTerm x i * expRate y 0 := by
        gcongr with i hi i hi
        · exact absTerm_nonneg x i
        · simp only [Finset.mem_range] at hi
          calc ∑ j ∈ Ico (n - i) n, absTerm y j ≤ ∑ j ∈ Ico h n, absTerm y j :=
                Finset.sum_le_sum_of_subset_of_nonneg
                  (Finset.Ico_subset_Ico (by omega) le_rfl) (fun j _ _ => absTerm_nonneg y j)
            _ ≤ expRate y h := sum_Ico_absTerm_le y (by omega)
        · exact absTerm_nonneg x i
        · exact sum_absTerm_le y (m := n) (fun j hj => by
            simp only [Finset.mem_Ico, Finset.mem_range] at hj ⊢; omega)
    _ = expRate y h * ∑ i ∈ range h, absTerm x i
        + expRate y 0 * ∑ i ∈ Ico h n, absTerm x i := by
        rw [← Finset.sum_mul, ← Finset.sum_mul, mul_comm, mul_comm (∑ i ∈ Ico h n, _)]
    _ ≤ expRate y h * expRate x 0 + expRate y 0 * expRate x h := by
        gcongr
        · exact sum_absTerm_le x (m := h) (subset_refl _)
        · exact sum_Ico_absTerm_le x (by omega)

/-- **Functional equation on cuts.** `exp(x+y) = exp x · exp y`: the stage
products `Eₙ(x)Eₙ(y)` agree with `Eₙ(x+y)`. -/
theorem exp_add_agree (x y : ℚ) :
    Agree (fun n => E x n * E y n) (E (x + y)) := by
  intro ε hε
  set C := expRate x 0 + expRate y 0 + 1
  have hx0 : 0 ≤ expRate x 0 := by
    have := sum_Ico_absTerm_le x (le_refl 0); simpa using this
  have hy0 : 0 ≤ expRate y 0 := by
    have := sum_Ico_absTerm_le y (le_refl 0); simpa using this
  have hC : 0 < C := by positivity
  obtain ⟨Hx, hHx⟩ := expRate_eventually_small x (ε / C) (div_pos hε hC)
  obtain ⟨Hy, hHy⟩ := expRate_eventually_small y (ε / C) (div_pos hε hC)
  refine ⟨2 * max Hx Hy, fun n hn => ?_⟩
  set h := max Hx Hy
  have h1 := hHx h (le_max_left _ _)
  have h2 := hHy h (le_max_right _ _)
  have hb := abs_prod_sub_le x y n h hn
  have hxh : 0 ≤ expRate x h := by
    have := sum_Ico_absTerm_le x (le_refl h); simpa using this
  have hyh : 0 ≤ expRate y h := by
    have := sum_Ico_absTerm_le y (le_refl h); simpa using this
  have key : expRate y h * expRate x 0 + expRate y 0 * expRate x h ≤ ε / C * C := by
    have a : expRate y h * expRate x 0 ≤ ε / C * expRate x 0 :=
      mul_le_mul_of_nonneg_right h2.le hx0
    have b : expRate y 0 * expRate x h ≤ expRate y 0 * (ε / C) :=
      mul_le_mul_of_nonneg_left h1.le hy0
    have c : 0 ≤ ε / C := (div_pos hε hC).le
    nlinarith
  rw [div_mul_cancel₀ ε hC.ne'] at key
  linarith

/-- The realised stages of `expStep` are the `E`. -/
theorem expStep_realStage_eq (x : ℚ) : (expStep x).realStage = E x :=
  funext (expStep_realStage x)

/-- **`exp` as a cut atlas**: one patch, all of `ℚ`. -/
noncomputable def expAtlas : CutAtlas ℚ[X] ℚ := CutAtlas.ofStep expStep

/-- `exp` is entire on the atlas: no excluded points, no branch cut. -/
theorem expAtlas_holomorphic : expAtlas.Holomorphic := CutAtlas.ofStep_holomorphic _

end QOU.Core.ExpAtlas
