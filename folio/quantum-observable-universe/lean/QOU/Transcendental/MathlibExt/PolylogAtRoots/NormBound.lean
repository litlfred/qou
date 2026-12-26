import QOU.Transcendental.MathlibExt.MultipleZetaReal
import QOU.Transcendental.MathlibExt.PolylogAtRoots.Span

/-!
# The partial sums are bounded by those of multiple zeta values

For letters on the unit circle every term of the partial sum is bounded by the term of the multiple zeta value with the
same integers.

Archimedean step: T3 `norm_polylogSum_le`: the triangle inequality for the absolute value of `ℂ`.
-/

set_option autoImplicit false

open MZV

/-- The partial sum of a word on the unit circle is bounded by the one of the multiple zeta value. -/
theorem norm_polylogSum_le {l : List (ℕ × ℂ)} (h : ∀ a ∈ l, ‖a.2‖ = 1) (K : ℕ) :
    ‖polylogSum l K‖ ≤ zetaTrunc (l.map Prod.fst) K := by
  induction l generalizing K with
  | nil => simp [polylogSum]
  | cons a l ih =>
    rw [polylogSum, List.map_cons, zetaTrunc_cons]
    refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun k _ => ?_)
    have h1 := ih (fun b hb => h b (List.mem_cons_of_mem _ hb)) k
    rw [norm_mul, norm_div, norm_pow, norm_pow, h a List.mem_cons_self, one_pow, Complex.norm_natCast]
    push_cast
    exact mul_le_mul_of_nonneg_left h1 (by positivity)
