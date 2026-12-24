/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevContour.IntegrandRelations

/-!
# The recursion that continues the state integral in `z`: definitions

A point is `(z, N, j)`: the variable, the number `N` of times `b⁻¹` has been added to the `A_i`, and a phase `j`.

* Phase `0`: `(1 - ζ) G(z, N)` is a combination of the values at `z - b⁻¹, …, z - r b⁻¹`. This moves `z` to the left.
* Phases `1, …, r + 1`: `G(z, N)` is a combination of the values at `z, …, z - (r-1) b⁻¹` with `N + 1`. This moves the
  left end of the strip of convergence by `r b⁻¹` to the left.

After one round `z` is at least `b⁻¹` further left and at least `b⁻¹` further from the left end of its strip.
-/

set_option autoImplicit false

open Set Filter Topology

namespace Complex.Faddeev

open QCalculus.ContiguityDescent

variable {ι : Type*} [Fintype ι]

/-- `A` with `N b⁻¹` added. -/
noncomputable def raise (b : ℂ) (A : ι → ℂ) (N : ℕ) (i : ι) : ℂ := A i + N * b⁻¹

/-- `∏_i (1 - e^{2πi A_i/b} X)`. -/
noncomputable def cycle (b : ℂ) (A : ι → ℂ) : Polynomial ℂ := linProd fun i => expMul b⁻¹ (A i)

/-- The denominator at `(z, N, j)`. -/
noncomputable def denominator (b : ℂ) (A B : ι → ℂ) (x : ℂ × ℕ × ℕ) : ℂ :=
  if x.2.2 = 0 then 1 - expMul b⁻¹ (-x.1) else
    expMul b⁻¹ (-x.1) * (cycle b B).coeff (Fintype.card ι) - (cycle b (raise b A x.2.1)).coeff (Fintype.card ι)

/-- The numerators at `(z, N, j)`. -/
noncomputable def numerator (b : ℂ) (A B : ι → ℂ) (l : Fin (Fintype.card ι)) (x : ℂ × ℕ × ℕ) : ℂ :=
  if x.2.2 = 0 then expMul b⁻¹ (-x.1) * (cycle b B).coeff (l + 1) - (cycle b fun i => raise b A x.2.1 i - b⁻¹).coeff (l + 1) else
    expMul b⁻¹ (-x.1) * ((cycle b B).coeff (Fintype.card ι) * (cycle b (raise b A x.2.1)).coeff l -
      (cycle b (raise b A x.2.1)).coeff (Fintype.card ι) * (cycle b B).coeff l)

/-- The point used by the `l`-th term. -/
noncomputable def next (b : ℂ) (r : ℕ) (l : Fin r) (x : ℂ × ℕ × ℕ) : ℂ × ℕ × ℕ :=
  if x.2.2 = 0 then (x.1 - ((l : ℕ) + 1 : ℕ) * b⁻¹, x.2.1, 1) else
    (x.1 - (l : ℕ) * b⁻¹, x.2.1 + 1, if x.2.2 < r + 1 then x.2.2 + 1 else 0)

/-- Where the state integral converges with room to spare. `d = Σ B - Σ A`. -/
def base (b d : ℂ) (r : ℕ) : Set (ℂ × ℕ × ℕ) := {x | x.1.re < 0 ∧
  (if x.2.2 = 0 then (r : ℝ) else x.2.2 - 1) * b⁻¹.re < (x.1 - d).re + r * x.2.1 * b⁻¹.re}

theorem next_mem_base {b : ℂ} (hb : 0 < b.re) {d : ℂ} {r : ℕ} {x : ℂ × ℕ × ℕ} (hx : x ∈ base b d r) (l : Fin r) :
    next b r l x ∈ base b d r := by
  have hc := inv_re_pos hb
  obtain ⟨z, N, j⟩ := x
  obtain ⟨h1, h2⟩ := hx
  have hl : ((l : ℕ) : ℝ) + 1 ≤ r := by exact_mod_cast l.2
  have hl0 : (0 : ℝ) ≤ (l : ℕ) := by positivity
  have e : ∀ k : ℕ, (z - k * b⁻¹).re = z.re - k * b⁻¹.re := fun k => by simp
  have e' : ∀ k : ℕ, (z - k * b⁻¹ - d).re = z.re - k * b⁻¹.re - d.re := fun k => by simp
  simp only [base, next, mem_setOf_eq, sub_re z d] at h1 h2 ⊢
  by_cases hj : j = 0
  · simp only [hj, if_true, one_ne_zero, if_false, e, e'] at h2 ⊢
    push_cast
    constructor <;> nlinarith
  · simp only [hj, if_false] at h2 ⊢
    refine ⟨by rw [e]; nlinarith, ?_⟩
    rw [e']
    by_cases hr : j < r + 1
    · simp only [hr, if_true, Nat.succ_ne_zero, if_false]
      push_cast; nlinarith
    · simp only [hr, if_false, if_true]
      have : ((r : ℝ) + 1) ≤ j := by exact_mod_cast not_lt.1 hr
      push_cast; nlinarith

/-- **Every point has a level**, locally uniform in the parameters. -/
theorem reach_base {b : ℂ} (hb : 0 < b.re) {d : ℂ} {r : ℕ} : ∀ (M : ℕ) {z : ℂ} {N : ℕ}, z.re < M * b⁻¹.re →
    (r : ℝ) * b⁻¹.re < (z - d).re + (r * N + M) * b⁻¹.re → Reach (next b r) (base b d r) ((r + 2) * M) (z, N, 0)
  | 0, z, N, h1, h2 => ⟨by simpa using h1, by simpa [mul_comm, mul_left_comm] using h2⟩
  | M + 1, z, N, h1, h2 => by
    have hc := inv_re_pos hb
    have e : ∀ (z : ℂ) (k : ℕ), (z - k * b⁻¹).re = z.re - k * b⁻¹.re := fun z k => by simp
    -- from phase `j` in `r + 2 - j` steps
    have key : ∀ i : ℕ, i ≤ r → ∀ (z : ℂ) (N : ℕ), z.re < M * b⁻¹.re →
        ((r : ℝ) - i) * b⁻¹.re < (z - d).re + (r * N + M + 1) * b⁻¹.re →
        Reach (next b r) {x | Reach (next b r) (base b d r) ((r + 2) * M) x} (i + 1) (z, N, r + 1 - i) := by
      intro i
      induction i with
      | zero =>
        intro _ z N h1 h2 l
        have hl : ((l : ℕ) : ℝ) + 1 ≤ r := by exact_mod_cast l.2
        have hl0 : (0 : ℝ) ≤ (l : ℕ) := by positivity
        have : next b r l (z, N, r + 1 - 0) = (z - (l : ℕ) * b⁻¹, N + 1, 0) := by simp [next]
        rw [this]
        refine reach_base hb M (by rw [e]; nlinarith) ?_
        rw [sub_right_comm, e]; push_cast; simp only [Nat.cast_zero, sub_zero] at h2; nlinarith
      | succ i ih =>
        intro hi z N h1 h2 l
        have hl : ((l : ℕ) : ℝ) + 1 ≤ r := by exact_mod_cast l.2
        have hl0 : (0 : ℝ) ≤ (l : ℕ) := by positivity
        have : next b r l (z, N, r + 1 - (i + 1)) = (z - (l : ℕ) * b⁻¹, N + 1, r + 1 - i) := by
          have h3 : r + 1 - (i + 1) ≠ 0 := by omega
          have h4 : r + 1 - (i + 1) < r + 1 := by omega
          have h5 : r + 1 - (i + 1) + 1 = r + 1 - i := by omega
          simp only [next, h3, h4, h5, if_true, if_false]
        rw [this]
        refine ih (by omega) _ _ (by rw [e]; nlinarith) ?_
        rw [sub_right_comm, e]; push_cast at h2 ⊢; nlinarith
    rw [Nat.mul_succ, add_comm]
    refine Reach.trans (i := r + 2) fun l => ?_
    have hl : ((l : ℕ) : ℝ) + 1 ≤ r := by exact_mod_cast l.2
    have hl0 : (0 : ℝ) ≤ (l : ℕ) := by positivity
    have : next b r l (z, N, 0) = (z - ((l : ℕ) + 1 : ℕ) * b⁻¹, N, r + 1 - r) := by simp [next]
    rw [this]
    refine key r le_rfl _ _ (by rw [e]; push_cast at h1 ⊢; nlinarith) ?_
    rw [sub_right_comm, e]; push_cast at h2 ⊢; nlinarith

end Complex.Faddeev
