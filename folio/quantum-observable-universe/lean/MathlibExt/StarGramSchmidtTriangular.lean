import MathlibExt.StarGramSchmidt
import Mathlib.Tactic.LinearCombination

/-!
# Gram–Schmidt vectors under a triangular change of the frame

Let `w` be a frame over a commutative star ring, with Gram–Schmidt vectors of unit squared length,
and let `v j = ∑ i ≤ j, b i j • w i` with units `b j j`.  Then the Gram–Schmidt vectors of `v` are
the multiples `b j j • gs w j`, and the coefficients of `v` are linear in those of `w`.

The Gram–Schmidt data depend on the products `⟪v i, v j⟫` only, through a recursion.

* `StarDot.gs_triangular`: the Gram–Schmidt vectors.
* `StarDot.coef_triangular`: the coefficients.
* `StarDot.gramRow_dot`: the recursion for `⟪gs v i, v j⟫`.
* `StarDot.gramRow_mul`: its behaviour under scaling.
-/

namespace StarDot

variable {A : Type*} [CommRing A] [StarRing A]

/-- The products `⟪gs v i, v j⟫` as functions of the products `y i j = ⟪v i, v j⟫`. -/
noncomputable def gramRow (y : ℕ → ℕ → A) : ℕ → ℕ → A
  | i, j => y i j - ∑ k : Fin i, star (Ring.inverse (gramRow y k k) * gramRow y k i) * gramRow y k j
termination_by i => i
decreasing_by all_goals exact k.2

/-- The recursion up to `N` only uses the products of the first `N` vectors. -/
theorem gramRow_congr {N : ℕ} {y y' : ℕ → ℕ → A} (h : ∀ k < N, ∀ l < N, y k l = y' k l) {i j : ℕ}
    (hi : i < N)
    (hj : j < N) : gramRow y i j = gramRow y' i j := by
  induction i using Nat.strong_induction_on generalizing j with
  | _ i ih =>
    rw [gramRow, gramRow, h i hi j hj]
    refine congrArg _ (Finset.sum_congr rfl fun k _ => ?_)
    rw [ih k k.2 (k.2.trans hi) (k.2.trans hi), ih k k.2 (k.2.trans hi) hi,
      ih k k.2 (k.2.trans hi) hj]

/-- The recursion for an orthonormal frame. -/
theorem gramRow_one (i j : ℕ) : gramRow (fun k l => if k = l then (1 : A) else 0) i j =
    if i = j then 1 else 0 := by
  induction i using Nat.strong_induction_on generalizing j with
  | _ i ih =>
    rw [gramRow, Finset.sum_eq_zero, sub_zero]
    intro k _
    rw [ih k k.2 i, if_neg k.2.ne, mul_zero, star_zero, zero_mul]

/-- The recursion commutes with multiplication by a self-adjoint unit. -/
theorem gramRow_mul {r : A} (hr : IsUnit r) (hs : star r = r) (y : ℕ → ℕ → A) (i j : ℕ) :
    gramRow (fun k l => r * y k l) i j = r * gramRow y i j := by
  have h₀ := Ring.inverse_mul_cancel r hr
  have hs' : star (Ring.inverse r) = Ring.inverse r := by rw [← Ring.inverse_star, hs]
  induction i using Nat.strong_induction_on generalizing j with
  | _ i ih =>
    rw [gramRow, gramRow, mul_sub, Finset.mul_sum]
    refine congrArg _ (Finset.sum_congr rfl fun k _ => ?_)
    rw [ih k k.2, ih k k.2, ih k k.2, Ring.mul_inverse_rev' (Commute.all _ _), star_mul', star_mul',
      star_mul', star_mul', hs, hs']
    linear_combination (star (Ring.inverse (gramRow y k k)) * star (gramRow y k i) *
      (r * gramRow y k j)) * h₀

variable {n : Type*} [Fintype n]

theorem dot_gs_v_self (v : ℕ → n → A) {i : ℕ} (hu : ∀ m < i, IsUnit (dot (gs v m) (gs v m))) :
    dot (gs v i) (v i) = dot (gs v i) (gs v i) := by
  conv_lhs => rw [v_eq v i]
  rw [dot_add_right, dot_sum_right, Finset.sum_eq_zero fun m hm => ?_, add_zero]
  rw [dot_smul_right, dot_swap, gs_eq_proj v i, dot_gs_proj v hu (Finset.mem_range.1 hm), star_zero,
    mul_zero]

/-- The recursion computes the products of the Gram–Schmidt vectors with the frame. -/
theorem gramRow_dot (v : ℕ → n → A) {N : ℕ} (hu : ∀ m < N, IsUnit (dot (gs v m) (gs v m))) {i : ℕ}
    (hi : i < N) (j : ℕ) : gramRow (fun i j => dot (v i) (v j)) i j = dot (gs v i) (v j) := by
  induction i using Nat.strong_induction_on generalizing j with
  | _ i ih =>
    rw [gramRow, gs]
    refine Eq.trans ?_ (dot_swap (v j) _).symm
    rw [dot_sub_right, dot_sum_right, star_sub, ← dot_swap, star_sum]
    refine congrArg _ (Finset.sum_congr rfl fun k _ => ?_)
    rw [ih k k.2 (k.2.trans hi), ih k k.2 (k.2.trans hi), ih k k.2 (k.2.trans hi), dot_smul_right,
      dot_gs_v_self v fun m hm => hu m (hm.trans (k.2.trans hi))]
    refine Eq.trans ?_ (star_mul' _ _).symm
    rw [← dot_swap]
    rfl

theorem coef_unit_smul {b : A} (hb : IsUnit b) (o y : n → A) (ho : IsUnit (dot o o)) :
    coef (b • o) y = Ring.inverse b * coef o y := by
  have hb' : IsUnit (star b) := hb.star
  have h : IsUnit (dot (b • o) (b • o)) := by
    rw [dot_smul_left, dot_smul_right]
    exact hb'.mul (hb.mul ho)
  refine h.mul_right_cancel ?_
  rw [coef_mul_dot h, dot_smul_left, dot_smul_left, dot_smul_right, ← coef_mul_dot ho y]
  have h₁ := Ring.inverse_mul_cancel b hb
  linear_combination (-(star b * coef o y * dot o o)) * h₁

variable {w : ℕ → n → A} {b : ℕ → ℕ → A} {N : ℕ}

/-- **The Gram–Schmidt vectors of a triangular combination of a frame.** -/
theorem gs_triangular (hu : ∀ i < N, IsUnit (dot (gs w i) (gs w i))) (hb : ∀ i < N, IsUnit (b i i))
    {j : ℕ} (hj : j < N) :
    gs (fun j => ∑ i ∈ Finset.range (j + 1), b i j • w i) j = b j j • gs w j := by
  induction j using Nat.strong_induction_on with
  | _ j ih =>
    have h : proj (fun j => ∑ i ∈ Finset.range (j + 1), b i j • w i) j = proj w j := by
      funext y
      rw [proj, proj]
      refine congrArg _ (Finset.sum_congr rfl fun i hi => ?_)
      have hi := Finset.mem_range.1 hi
      rw [ih i hi (hi.trans hj), coef_unit_smul (hb i (hi.trans hj)) _ _ (hu i (hi.trans hj)),
        smul_smul, mul_right_comm, Ring.inverse_mul_cancel _ (hb i (hi.trans hj)), one_mul]
    rw [gs_eq_proj, h, Finset.sum_range_succ, proj_add,
      proj_sum_smul_v w fun i hi => hu i (hi.trans hj), zero_add, proj_smul, ← gs_eq_proj]

/-- The squared lengths of the Gram–Schmidt vectors of a triangular combination. -/
theorem dot_gs_triangular (hu : ∀ i < N, IsUnit (dot (gs w i) (gs w i)))
    (hb : ∀ i < N, IsUnit (b i i)) {j : ℕ} (hj : j < N) :
    dot (gs (fun j => ∑ i ∈ Finset.range (j + 1), b i j • w i) j)
      (gs (fun j => ∑ i ∈ Finset.range (j + 1), b i j • w i) j) =
        star (b j j) * b j j * dot (gs w j) (gs w j) := by
  rw [gs_triangular hu hb hj, dot_smul_left, dot_smul_right, mul_assoc]

/-- **The coefficients of a triangular combination of a frame.** -/
theorem coef_triangular (hu : ∀ i < N, IsUnit (dot (gs w i) (gs w i)))
    (hb : ∀ i < N, IsUnit (b i i)) {i : ℕ} (hi : i < N) (j : ℕ) :
    coef (gs (fun j => ∑ i ∈ Finset.range (j + 1), b i j • w i) i)
      (∑ i ∈ Finset.range (j + 1), b i j • w i) =
        ∑ k ∈ Finset.range (j + 1), Ring.inverse (b i i) * b k j * coef (gs w i) (w k) := by
  rw [gs_triangular hu hb hi, coef_unit_smul (hb i hi) _ _ (hu i hi), coef, dot_sum_right,
    Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [dot_smul_right, coef]
  ring

end StarDot
