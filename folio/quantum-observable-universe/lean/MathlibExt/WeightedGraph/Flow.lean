import MathlibExt.WeightedGraph.Amenable
import Mathlib.Algebra.Order.Field.Basic

/-!
# Flows and gradients on weighted graphs over an ordered field

A function `φ` on pairs of vertices has the outflow `(flow φ)_a = d_a⁻¹ ∑_b N_{ab} d_b φ(a, b)`.

* `average_flow_sub`: the averages of `flow φ` and of the outflow of the transpose, over a finite set, differ by at most
  `2 C · boundary / mass` for `|φ| ≤ C`;
* `le_absSum_grad`: the co-area inequality as a bound for a linear functional of the gradient;
* `grad_injective`: if the boundaries are large, the gradient is injective.

-- Ref: Følner, On groups with full Banach mean value (1955); Day, Amenable semigroups (1957).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Finset

namespace MathlibExt.WeightedGraph

variable {I K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] (G : WeightedGraph I K)

/-- The outflow of a function on pairs. -/
noncomputable def flow (φ : I → I → K) (a : I) : K :=
  ((G.N a).sum fun b n => n * G.d b * φ a b) / G.d a

variable {G}

theorem flow_eq (φ : I → I → K) {a : I} {V : Finset I} (h : (G.N a).support ⊆ V) :
    G.d a ^ 2 * G.flow φ a = ∑ b ∈ V, G.N a b * G.d a * G.d b * φ a b := by
  have h0 := (G.d_pos a).ne'
  have e : (G.N a).sum (fun b n => n * G.d b * φ a b) = ∑ b ∈ V, G.N a b * G.d b * φ a b :=
    Finsupp.sum_of_support_subset (G.N a) h (fun b n => n * G.d b * φ a b) fun _ _ => by simp
  rw [flow, e, sq, mul_assoc, mul_div_cancel₀ _ h0, mul_sum]
  exact sum_congr rfl fun b _ => by ring

theorem flow_bdd {φ : I → I → K} {C : K} (h : ∀ a b, |φ a b| ≤ C) (a : I) :
    |G.flow φ a| ≤ G.D * C := by
  rw [flow, abs_div, abs_of_pos (G.d_pos a), div_le_iff₀ (G.d_pos a)]
  calc _ ≤ ∑ b ∈ (G.N a).support, G.N a b * G.d b * C := by
        refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun b _ => ?_)
        have h0 : 0 ≤ G.N a b * G.d b := mul_nonneg (G.nonneg a b) (G.d_pos b).le
        rw [abs_mul, abs_of_nonneg h0]
        exact mul_le_mul_of_nonneg_left (h a b) h0
    _ = G.D * G.d a * C := by rw [← sum_mul, G.row_sum subset_rfl]
    _ = _ := by ring

variable [DecidableEq I]

/-- The average over a finite set, weighted by `d²`. -/
noncomputable def average (G : WeightedGraph I K) (S : Finset I) (f : I → K) : K :=
  (∑ a ∈ S, G.d a ^ 2 * f a) / G.mass S

omit [DecidableEq I] in
theorem abs_average_le {S : Finset I} (hS : S.Nonempty) {f : I → K} {C : K}
    (h : ∀ a, |f a| ≤ C) : |G.average S f| ≤ C := by
  have hm := G.mass_pos hS
  rw [average, abs_div, abs_of_pos hm, div_le_iff₀ hm, mass, mul_sum]
  refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun a _ => ?_)
  rw [abs_mul, abs_of_nonneg (sq_nonneg _), mul_comm]
  exact mul_le_mul_of_nonneg_right (h a) (sq_nonneg _)

theorem average_flow_sub {S : Finset I} (hS : S.Nonempty) {φ : I → I → K} {C : K}
    (h : ∀ a b, |φ a b| ≤ C) :
    |G.average S (G.flow φ) - G.average S (G.flow fun a b => φ b a)| ≤
      2 * C * (G.boundary S / G.mass S) := by
  have hm := G.mass_pos hS
  have hV : ∀ a ∈ S, (G.N a).support ⊆ G.nbhd S := fun a ha => G.support_subset_nbhd ha
  have e : ∑ a ∈ S, G.d a ^ 2 * G.flow φ a - ∑ a ∈ S, G.d a ^ 2 * G.flow (fun a b => φ b a) a =
      ∑ a ∈ S, ∑ b ∈ G.nbhd S \ S, G.N a b * G.d a * G.d b * (φ a b - φ b a) := by
    have e1 : ∑ a ∈ S, ∑ b ∈ S, G.N a b * G.d a * G.d b * (φ a b - φ b a) = 0 := by
      have : ∑ a ∈ S, ∑ b ∈ S, G.N a b * G.d a * G.d b * φ a b =
          ∑ a ∈ S, ∑ b ∈ S, G.N a b * G.d a * G.d b * φ b a := by
        rw [sum_comm]
        exact sum_congr rfl fun a _ => sum_congr rfl fun b _ => by rw [G.symm b a]; ring
      simp only [mul_sub, sum_sub_distrib, this, sub_self]
    rw [← sum_sub_distrib, ← add_zero (∑ a ∈ S, ∑ b ∈ G.nbhd S \ S, _), ← e1, ← sum_add_distrib]
    refine sum_congr rfl fun a ha => ?_
    rw [sum_sdiff (G.subset_nbhd S), flow_eq φ (hV a ha), flow_eq _ (hV a ha), ← sum_sub_distrib]
    exact sum_congr rfl fun b _ => by ring
  rw [average, average, ← sub_div, e, abs_div, abs_of_pos hm, ← mul_div_assoc,
    G.boundary_eq hV]
  refine div_le_div_of_nonneg_right ?_ hm.le
  rw [mul_sum]
  refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun a _ => ?_)
  rw [mul_sum]
  refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun b _ => ?_)
  have h0 : 0 ≤ G.N a b * G.d a * G.d b :=
    mul_nonneg (mul_nonneg (G.nonneg a b) (G.d_pos a).le) (G.d_pos b).le
  rw [abs_mul, abs_of_nonneg h0, mul_comm]
  refine mul_le_mul_of_nonneg_right ?_ h0
  have := abs_sub (φ a b) (φ b a)
  linarith [h a b, h b a]

/-! ## The gradient -/

/-- The sum of the absolute values of the entries. -/
def absSum {X : Type*} (u : X →₀ K) : K := u.sum fun _ t => |t|

theorem absSum_eq {X : Type*} {u : X →₀ K} {V : Finset X} (h : u.support ⊆ V) :
    absSum u = ∑ e ∈ V, |u e| :=
  Finsupp.sum_of_support_subset u h (fun _ t => |t|) fun _ _ => abs_zero

theorem absSum_add {X : Type*} [DecidableEq X] (u v : X →₀ K) :
    absSum (u + v) ≤ absSum u + absSum v := by
  rw [absSum_eq Finsupp.support_add, absSum_eq (subset_union_left (s₂ := v.support)),
    absSum_eq (subset_union_right (s₁ := u.support)), ← sum_add_distrib]
  exact sum_le_sum fun e _ => abs_add_le _ _

theorem absSum_smul {X : Type*} {r : K} (hr : 0 < r) (u : X →₀ K) :
    absSum (r • u) = r * absSum u := by
  rw [absSum, Finsupp.sum_smul_index' (h := fun _ t => |t|) fun _ => abs_zero, absSum, Finsupp.mul_sum]
  exact Finsupp.sum_congr fun e _ => by rw [smul_eq_mul, abs_mul, abs_of_pos hr]

variable (G) in
/-- The gradient of the indicator of `a`. -/
noncomputable def gradRow (a : I) : I × I →₀ K :=
  ∑ b ∈ (G.N a).support,
    (G.N a b * G.d a * G.d b) • (Finsupp.single (a, b) (1 : K) - Finsupp.single (b, a) 1)

variable (G) in
/-- The weighted gradient `(grad f)(a, b) = N_{ab} d_a d_b (f_a - f_b)`. -/
noncomputable def grad : (I →₀ K) →ₗ[K] (I × I →₀ K) := Finsupp.linearCombination K G.gradRow

theorem gradRow_apply (a x y : I) : G.gradRow a (x, y) =
      G.N x y * G.d x * G.d y * ((if a = x then 1 else 0) - if a = y then 1 else 0) := by
  have h : ∀ b c : I, b ∉ (G.N c).support → G.N c b = 0 := fun b c h =>
    Finsupp.notMem_support_iff.1 h
  rw [gradRow, Finsupp.finset_sum_apply]
  simp only [Finsupp.smul_apply, Finsupp.sub_apply, Finsupp.single_apply, Prod.mk.injEq,
    smul_eq_mul, mul_sub, sum_sub_distrib]
  congr 1
  · by_cases hx : a = x
    · subst hx
      simp only [true_and, if_true, mul_ite, mul_one, mul_zero, sum_ite_eq']
      split_ifs with h'
      · rfl
      · rw [h _ _ h']; ring
    · simp [hx]
  · by_cases hy : a = y
    · subst hy
      simp only [and_true, if_true, mul_ite, mul_one, mul_zero, sum_ite_eq']
      split_ifs with h'
      · rw [G.symm]; ring
      · rw [G.symm, h _ _ h']; ring
    · simp [hy]

theorem grad_apply (f : I →₀ K) (a b : I) :
    G.grad f (a, b) = G.N a b * G.d a * G.d b * (f a - f b) := by
  rw [grad, Finsupp.linearCombination_apply, Finsupp.sum, Finsupp.finset_sum_apply]
  simp only [Finsupp.smul_apply, gradRow_apply, smul_eq_mul]
  have e : ∀ x : I, ∑ c ∈ f.support, f c * (if c = x then (1 : K) else 0) = f x := fun x => by
    simp only [mul_ite, mul_one, mul_zero, sum_ite_eq']
    split_ifs with h
    · rfl
    · exact (Finsupp.notMem_support_iff.1 h).symm
  rw [← e a, ← e b, ← sum_sub_distrib, mul_sum]
  exact sum_congr rfl fun c _ => by ring

/-- The co-area inequality as a bound for a linear functional. -/
theorem le_absSum_grad {δ : K} (hδ0 : 0 < δ)
    (hδ : ∀ S : Finset I, δ * G.mass S ≤ G.boundary S) (f : I →₀ K) :
    |f.sum fun a t => t * G.d a ^ 2| ≤ (2 * δ)⁻¹ * absSum (G.grad f) := by
  set V := G.nbhd f.support
  have hV := G.subset_nbhd f.support
  have h1 := G.coarea hδ (f := fun a => |f a|) (fun a => abs_nonneg _) (W := f.support) (V := V)
    (fun a ha => Finsupp.mem_support_iff.2 (abs_ne_zero.1 ha))
    fun a ha => G.support_subset_nbhd ha
  have hs : (G.grad f).support ⊆ V ×ˢ V := by
    rintro ⟨a, b⟩ hab
    rw [Finsupp.mem_support_iff, grad_apply] at hab
    have hN : G.N a b ≠ 0 := fun h => hab (by rw [h]; ring)
    rw [mem_product]
    by_cases ha : a ∈ f.support
    · exact ⟨hV ha, G.support_subset_nbhd ha (Finsupp.mem_support_iff.2 hN)⟩
    · by_cases hb : b ∈ f.support
      · exact ⟨G.support_subset_nbhd hb (Finsupp.mem_support_iff.2 (G.symm a b ▸ hN)), hV hb⟩
      · exact absurd (by rw [Finsupp.notMem_support_iff.1 ha, Finsupp.notMem_support_iff.1 hb]; ring) hab
  have h2 : ∑ a ∈ V, ∑ b ∈ V, G.N a b * G.d a * G.d b * |(|f a| - |f b|)| ≤ absSum (G.grad f) := by
    rw [absSum_eq hs, sum_product]
    refine sum_le_sum fun a _ => sum_le_sum fun b _ => ?_
    have h0 : 0 ≤ G.N a b * G.d a * G.d b :=
      mul_nonneg (mul_nonneg (G.nonneg a b) (G.d_pos a).le) (G.d_pos b).le
    rw [grad_apply, abs_mul, abs_of_nonneg h0]
    exact mul_le_mul_of_nonneg_left (abs_abs_sub_abs_le _ _) h0
  have h3 : |f.sum fun a t => t * G.d a ^ 2| ≤ ∑ a ∈ V, |f a| * G.d a ^ 2 := by
    rw [Finsupp.sum_of_support_subset f hV (fun a t => t * G.d a ^ 2) fun _ _ => zero_mul _]
    refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun a _ => ?_)
    rw [abs_mul, abs_of_nonneg (sq_nonneg (G.d a))]
  rw [inv_mul_eq_div, le_div_iff₀ (by positivity)]
  nlinarith

/-- If every finite set has boundary at least `δ` times its mass, the gradient is injective. -/
theorem grad_injective {δ : K} (hδ0 : 0 < δ) (hδ : ∀ S : Finset I, δ * G.mass S ≤ G.boundary S) :
    Function.Injective G.grad := by
  rw [injective_iff_map_eq_zero]
  intro f hf
  have h1 := G.coarea hδ (f := fun a => |f a|) (fun a => abs_nonneg _) (W := f.support)
    (V := G.nbhd f.support) (fun a ha => Finsupp.mem_support_iff.2 (abs_ne_zero.1 ha))
    fun a ha => G.support_subset_nbhd ha
  have h2 : ∑ a ∈ G.nbhd f.support, ∑ b ∈ G.nbhd f.support,
      G.N a b * G.d a * G.d b * |(|f a| - |f b|)| = 0 := by
    refine sum_eq_zero fun a _ => sum_eq_zero fun b _ => ?_
    have h := DFunLike.congr_fun hf (a, b)
    rw [grad_apply, Finsupp.zero_apply] at h
    rcases mul_eq_zero.1 h with h | h
    · rw [h, zero_mul]
    · rw [sub_eq_zero.1 h, sub_self, abs_zero, mul_zero]
  rw [h2] at h1
  ext a
  by_contra ha
  have ha' : a ∈ G.nbhd f.support := G.subset_nbhd _ (Finsupp.mem_support_iff.2 ha)
  have h3 : 0 < ∑ a ∈ G.nbhd f.support, |f a| * G.d a ^ 2 :=
    sum_pos' (fun b _ => by positivity)
      ⟨a, ha', mul_pos (abs_pos.2 ha) (pow_pos (G.d_pos a) 2)⟩
  nlinarith [mul_pos hδ0 h3]

end MathlibExt.WeightedGraph
