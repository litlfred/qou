import MathlibExt.InjectionPairs
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Data.Nat.Cast.Order.Ring

/-!
# Products over edges and their truncation

For `f e true, f e false : R → R` on each edge `e` of `I`, `edgeProd f g z = ∏ e, f e o_e (z e)` where
`o_e` records whether `g` preserves the order of `e`. Replacing every factor above the level `K` by `0`
changes the product by at most `truncError f K z`, whatever `g` is (`abs_edgeProd_sub_le`).
Everything holds over a linearly ordered commutative ring.

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

namespace InjectionPairs

variable {I : Type*} [Fintype I] [LinearOrder I]

/-- The product over edges, with factor `f e o` where `o` says whether `g` preserves the order. -/
def edgeProd {X M : Type*} [CommMonoid M] (f : Edge I → Bool → X → M) (g : I ↪ ℕ) (z : Edge I → X) : M :=
  ∏ e, f e (decide (g e.1.1 < g e.1.2)) (z e)

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- A symmetric bound for both factors. -/
def absBound (f : Edge I → Bool → R → R) (e : Edge I) (x : R) : R := |f e true x| + |f e false x|

/-- Truncation at level `K`. -/
noncomputable def truncate (f : Edge I → Bool → R → R) (K : ℕ) (e : Edge I) (b : Bool) (x : R) : R :=
  if absBound f e x ≤ K then f e b x else 0

/-- The truncated bound. -/
noncomputable def truncBound (f : Edge I → Bool → R → R) (K : ℕ) (e : Edge I) (x : R) : R :=
  if absBound f e x ≤ K then absBound f e x else 0

/-- The error of truncation. -/
noncomputable def truncError (f : Edge I → Bool → R → R) (K : ℕ) (z : Edge I → R) : R :=
  ∏ e, absBound f e (z e) - ∏ e, truncBound f K e (z e)

variable {f : Edge I → Bool → R → R}

omit [Fintype I] in
/-- The common bound is nonnegative. -/
theorem absBound_nonneg (e : Edge I) (x : R) : 0 ≤ absBound f e x := add_nonneg (abs_nonneg _) (abs_nonneg _)

omit [Fintype I] in
/-- The common bound bounds both factors. -/
theorem abs_le_absBound (e : Edge I) (b : Bool) (x : R) : |f e b x| ≤ absBound f e x := by
  cases b
  · exact le_add_of_nonneg_left (abs_nonneg _)
  · exact le_add_of_nonneg_right (abs_nonneg _)

omit [Fintype I] in
/-- The truncated bound is nonnegative. -/
theorem truncBound_nonneg (K : ℕ) (e : Edge I) (x : R) : 0 ≤ truncBound f K e x := by
  unfold truncBound; split_ifs
  · exact absBound_nonneg _ _
  · exact le_rfl

omit [Fintype I] in
/-- Truncating lowers the bound. -/
theorem truncBound_le (K : ℕ) (e : Edge I) (x : R) : truncBound f K e x ≤ absBound f e x := by
  unfold truncBound; split_ifs
  · exact le_rfl
  · exact absBound_nonneg _ _

/-- The truncation error is nonnegative. -/
theorem truncError_nonneg (K : ℕ) (z : Edge I → R) : 0 ≤ truncError f K z :=
  sub_nonneg.2 (Finset.prod_le_prod₀ (fun _ _ => truncBound_nonneg _ _ _) fun _ _ => truncBound_le _ _ _)

/-- Truncation changes a term by at most `truncError`. -/
theorem abs_edgeProd_sub_le (K : ℕ) (g : I ↪ ℕ) (z : Edge I → R) :
    |edgeProd f g z - edgeProd (truncate f K) g z| ≤ truncError f K z := by
  by_cases h : ∀ e, absBound f e (z e) ≤ K
  · have h1 : edgeProd (truncate f K) g z = edgeProd f g z :=
      Finset.prod_congr rfl fun e _ => if_pos (h e)
    rw [h1, sub_self, abs_zero]
    exact truncError_nonneg _ _
  · push_neg at h
    obtain ⟨e, he⟩ := h
    have h1 : edgeProd (truncate f K) g z = 0 :=
      Finset.prod_eq_zero (Finset.mem_univ e) (if_neg (not_le.2 he))
    have h2 : ∏ e, truncBound f K e (z e) = 0 :=
      Finset.prod_eq_zero (Finset.mem_univ e) (if_neg (not_le.2 he))
    rw [h1, sub_zero, truncError, h2, sub_zero, edgeProd, Finset.abs_prod]
    exact Finset.prod_le_prod₀ (fun _ _ => abs_nonneg _) fun _ _ => abs_le_absBound _ _ _

/-- The truncated product is bounded. -/
theorem abs_edgeProd_truncate_le (K : ℕ) (g : I ↪ ℕ) (z : Edge I → R) :
    |edgeProd (truncate f K) g z| ≤ (K : R) ^ Fintype.card (Edge I) := by
  rw [edgeProd, Finset.abs_prod, ← Finset.card_univ, ← Finset.prod_const]
  refine Finset.prod_le_prod₀ (fun _ _ => abs_nonneg _) fun e _ => ?_
  unfold truncate; split_ifs with h
  · exact (abs_le_absBound _ _ _).trans h
  · simp

end InjectionPairs
