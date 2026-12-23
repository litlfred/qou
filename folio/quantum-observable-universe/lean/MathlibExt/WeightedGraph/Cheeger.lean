import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.BigOperators.Finsupp.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# Cheeger's inequality for a locally finite weighted graph

A *weighted graph* here is a symmetric, non-negative, locally finite matrix `N` on a set `I`,
together with a positive function `d` and a number `D` such that `N d = D d`. The fusion graph of
a self-dual object `X`, with the dimension function `d` and `D = d(X)`, is an example, and so is a
Cayley graph, with `d = 1`.

The mass of a finite set `S` is `∑_{a ∈ S} d_a²` and its boundary is
`∑_{a ∈ S, b ∉ S} N_{ab} d_a d_b`. Everything is over an ordered field; no root and no limit
is used.

* `WeightedGraph.coarea`: if every finite set `S` has boundary at least `δ · mass S`, then every
  finitely supported `f ≥ 0` has total variation at least `2 δ ∑ f_a d_a²`;
* `WeightedGraph.normSq_apply_le`: in that case `‖N x‖² ≤ (D - δ²/(2D))² ‖x‖²` for every
  finitely supported `x`;
* `WeightedGraph.form_indicator`: the vector `d · 1_S` has `⟨x, N x⟩ = D ‖x‖² - boundary S`.

-- Ref: [kesten1959]; Cheeger, A lower bound for the smallest eigenvalue of the Laplacian (1970).
-/

set_option autoImplicit false

open Finset

namespace MathlibExt

variable {I K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-! ## The co-area inequality on a finite set -/

private theorem coarea_finset [DecidableEq I] (V : Finset I) (c : I → I → K) (m : I → K) (δ : K)
    (hc : ∀ a b, c a b = c b a) :
    ∀ (n : ℕ) (f : I → K), (∀ a, 0 ≤ f a) → #{a ∈ V | f a ≠ 0} = n →
      (∀ S ⊆ {a ∈ V | f a ≠ 0}, δ * ∑ a ∈ S, m a ≤ ∑ a ∈ S, ∑ b ∈ V \ S, c a b) →
      2 * δ * ∑ a ∈ V, f a * m a ≤ ∑ a ∈ V, ∑ b ∈ V, c a b * |f a - f b| := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro f hf hn hS
    set S := {a ∈ V | f a ≠ 0} with hSdef
    rcases S.eq_empty_or_nonempty with h0 | hne
    · have hz : ∀ a ∈ V, f a = 0 := fun a ha => by
        by_contra h
        exact absurd (h0 ▸ (mem_filter.2 ⟨ha, h⟩ : a ∈ S)) (notMem_empty a)
      rw [sum_eq_zero fun a ha => by rw [hz a ha, zero_mul],
        sum_eq_zero fun a ha => sum_eq_zero fun b hb => by rw [hz a ha, hz b hb]; simp]
      simp
    · obtain ⟨a₀, ha₀, hmin⟩ := exists_min_image S f hne
      set t := f a₀ with ht
      have hSV : S ⊆ V := filter_subset _ _
      have hout : ∀ a ∈ V, a ∉ S → f a = 0 := fun a ha h => by
        by_contra h'
        exact h (mem_filter.2 ⟨ha, h'⟩)
      let g : I → K := fun a => if a ∈ S then f a - t else 0
      have hg0 : ∀ a, 0 ≤ g a := fun a => by
        by_cases h : a ∈ S
        · simp only [g, h, if_true]; exact sub_nonneg.2 (hmin a h)
        · simp [g, h]
      have hgS : {a ∈ V | g a ≠ 0} ⊂ S := by
        refine ⟨fun a ha => ?_, fun h => ?_⟩
        · by_contra h
          exact (mem_filter.1 ha).2 (by simp [g, h])
        · exact (mem_filter.1 (h ha₀)).2 (by simp [g, ha₀, ht])
      have hih := ih _ (hn ▸ card_lt_card hgS) g hg0 rfl fun T hT => hS T (hT.trans hgS.1)
      have ht0 : 0 ≤ t := hf a₀
      -- the mass
      have e1 : ∑ a ∈ V, f a * m a = t * ∑ a ∈ S, m a + ∑ a ∈ V, g a * m a := by
        rw [mul_sum, ← sum_subset hSV (f := fun a => g a * m a) fun a _ h => by simp [g, h],
          ← sum_subset hSV (f := fun a => f a * m a) fun a ha h => by simp [hout a ha h],
          ← sum_add_distrib]
        exact sum_congr rfl fun a ha => by simp only [g, ha, if_true]; ring
      -- the variation
      have e2 : ∀ a ∈ V, ∀ b ∈ V, |f a - f b| =
          t * ((if a ∈ S ∧ b ∉ S then 1 else 0) + (if b ∈ S ∧ a ∉ S then 1 else 0)) +
            |g a - g b| := by
        intro a ha b hb
        by_cases h : a ∈ S <;> by_cases h' : b ∈ S
        · simp [g, h, h']
        · have := hmin a h
          simp only [g, h, h', hout b hb h', if_true, if_false, not_false_eq_true, and_self,
            not_true_eq_false, sub_zero]
          rw [abs_of_nonneg (hf a), abs_of_nonneg (sub_nonneg.2 this)]; ring
        · have := hmin b h'
          simp only [g, h, h', hout a ha h, if_true, if_false, not_false_eq_true, and_self,
            not_true_eq_false, zero_sub, abs_neg]
          rw [abs_of_nonneg (hf b), abs_of_nonneg (sub_nonneg.2 this)]; ring
        · simp [g, h, h', hout a ha h, hout b hb h']
      have e3 : ∑ a ∈ V, ∑ b ∈ V, c a b * (if a ∈ S ∧ b ∉ S then 1 else 0) =
          ∑ a ∈ S, ∑ b ∈ V \ S, c a b := by
        rw [← sum_subset hSV fun a _ h => sum_eq_zero fun b _ => by simp [h]]
        refine sum_congr rfl fun a ha => ?_
        rw [← sum_subset (sdiff_subset (s := V) (t := S)) fun b hb h => by
          simp only [mem_sdiff, hb, true_and, not_not] at h; simp [h]]
        exact sum_congr rfl fun b hb => by simp [ha, (mem_sdiff.1 hb).2]
      have e4 : ∑ a ∈ V, ∑ b ∈ V, c a b * (if b ∈ S ∧ a ∉ S then 1 else 0) =
          ∑ a ∈ S, ∑ b ∈ V \ S, c a b := by
        rw [← e3, sum_comm]
        exact sum_congr rfl fun a _ => sum_congr rfl fun b _ => by rw [hc]
      have e5 : ∑ a ∈ V, ∑ b ∈ V, c a b * |f a - f b| =
          2 * t * ∑ a ∈ S, ∑ b ∈ V \ S, c a b + ∑ a ∈ V, ∑ b ∈ V, c a b * |g a - g b| := by
        have : ∑ a ∈ V, ∑ b ∈ V, c a b * |f a - f b| =
            t * ∑ a ∈ V, ∑ b ∈ V, c a b * (if a ∈ S ∧ b ∉ S then 1 else 0) +
            t * ∑ a ∈ V, ∑ b ∈ V, c a b * (if b ∈ S ∧ a ∉ S then 1 else 0) +
            ∑ a ∈ V, ∑ b ∈ V, c a b * |g a - g b| := by
          simp only [mul_sum, ← sum_add_distrib]
          exact sum_congr rfl fun a ha => sum_congr rfl fun b hb => by rw [e2 a ha b hb]; ring
        rw [this, e3, e4]; ring
      rw [e1, e5]
      have := mul_le_mul_of_nonneg_left (hS S subset_rfl) ht0
      linarith

/-! ## Weighted graphs -/

variable (I K) in
/-- A symmetric, non-negative, locally finite matrix `N` with a positive eigenvector `d` for the
eigenvalue `D`. -/
structure WeightedGraph where
  /-- The rows of the matrix. -/
  N : I → I →₀ K
  /-- The positive eigenvector. -/
  d : I → K
  /-- Its eigenvalue. -/
  D : K
  nonneg : ∀ a b, 0 ≤ N a b
  symm : ∀ a b, N a b = N b a
  d_pos : ∀ a, 0 < d a
  eigen : ∀ a, ((N a).sum fun b n => n * d b) = D * d a

namespace WeightedGraph

set_option linter.unusedSectionVars false

variable (G : WeightedGraph I K)

/-- The mass of a finite set. -/
def mass (S : Finset I) : K := ∑ a ∈ S, G.d a ^ 2

/-- The weight of the edges that leave a finite set. -/
def boundary [DecidableEq I] (S : Finset I) : K :=
  ∑ a ∈ S, ∑ b ∈ (G.N a).support \ S, G.N a b * G.d a * G.d b

/-- The matrix acting on finitely supported vectors: `(N x)_a = ∑_b N_{ab} x_b`. -/
noncomputable def op : (I →₀ K) →ₗ[K] (I →₀ K) := Finsupp.linearCombination K G.N

/-- The standard form on finitely supported vectors. -/
def ip (x y : I →₀ K) : K := x.sum fun a t => t * y a

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem ip_eq {x : I →₀ K} (y : I →₀ K) {V : Finset I} (h : x.support ⊆ V) :
    ip x y = ∑ a ∈ V, x a * y a :=
  Finsupp.sum_of_support_subset _ h _ fun _ _ => zero_mul _

theorem op_apply {x : I →₀ K} {V : Finset I} (h : x.support ⊆ V) (a : I) :
    G.op x a = ∑ b ∈ V, G.N a b * x b := by
  rw [op, Finsupp.linearCombination_apply, Finsupp.sum_of_support_subset x h (fun b t => t • G.N b)
    fun _ _ => zero_smul _ _, Finsupp.finset_sum_apply]
  exact sum_congr rfl fun b _ => by rw [Finsupp.smul_apply, smul_eq_mul, G.symm, mul_comm]

theorem D_nonneg [Nonempty I] : 0 ≤ G.D := by
  obtain ⟨a⟩ := ‹Nonempty I›
  have : 0 ≤ G.D * G.d a := by
    rw [← G.eigen]
    exact sum_nonneg fun b _ => mul_nonneg (G.nonneg a b) (G.d_pos b).le
  exact nonneg_of_mul_nonneg_left this (G.d_pos a)

theorem row_sum {V : Finset I} {a : I} (h : (G.N a).support ⊆ V) :
    ∑ b ∈ V, G.N a b * G.d b = G.D * G.d a := by
  rw [← G.eigen]
  exact (Finsupp.sum_of_support_subset (G.N a) h (fun b n => n * G.d b) fun _ _ => zero_mul _).symm

theorem boundary_eq [DecidableEq I] {V S : Finset I} (h : ∀ a ∈ S, (G.N a).support ⊆ V) :
    G.boundary S = ∑ a ∈ S, ∑ b ∈ V \ S, G.N a b * G.d a * G.d b := by
  refine sum_congr rfl fun a ha => sum_subset (sdiff_subset_sdiff (h a ha) subset_rfl) ?_
  intro b hb hb'
  have : b ∉ (G.N a).support := fun h => hb' (mem_sdiff.2 ⟨h, (mem_sdiff.1 hb).2⟩)
  rw [Finsupp.notMem_support_iff.1 this]; ring

/-- A finite set that contains `S` and all its neighbours. -/
def nbhd [DecidableEq I] (S : Finset I) : Finset I := S ∪ S.biUnion fun a => (G.N a).support

theorem subset_nbhd [DecidableEq I] (S : Finset I) : S ⊆ G.nbhd S := subset_union_left

theorem support_subset_nbhd [DecidableEq I] {S : Finset I} {a : I} (h : a ∈ S) :
    (G.N a).support ⊆ G.nbhd S :=
  (subset_biUnion_of_mem (fun a => (G.N a).support) h).trans subset_union_right

/-- **Co-area inequality.** If every finite set has boundary at least `δ` times its mass, then the
total variation of a finitely supported `f ≥ 0` is at least `2 δ ∑ f_a d_a²`. -/
theorem coarea [DecidableEq I] {δ : K} (hδ : ∀ S : Finset I, δ * G.mass S ≤ G.boundary S)
    {f : I → K} (hf : ∀ a, 0 ≤ f a) {W V : Finset I} (hW : ∀ a, f a ≠ 0 → a ∈ W)
    (hV : ∀ a ∈ W, (G.N a).support ⊆ V) :
    2 * δ * ∑ a ∈ V, f a * G.d a ^ 2 ≤
      ∑ a ∈ V, ∑ b ∈ V, G.N a b * G.d a * G.d b * |f a - f b| :=
  coarea_finset V (fun a b => G.N a b * G.d a * G.d b) (fun a => G.d a ^ 2) δ
    (fun a b => by simp only [G.symm a b]; ring) _ f hf rfl fun S hS => by
      have h := hδ S
      rwa [G.boundary_eq (V := V) fun a ha => hV a (hW a (mem_filter.1 (hS ha)).2)] at h

/-- The quadratic form of a vector with an isoperimetric constant. -/
theorem form_le [DecidableEq I] {δ : K} (hδ0 : 0 ≤ δ) (hD : 0 < G.D)
    (hδ : ∀ S : Finset I, δ * G.mass S ≤ G.boundary S) (x : I →₀ K) :
    ip x (G.op x) ≤ (G.D - δ ^ 2 / (2 * G.D)) * ip x x := by
  set W := x.support
  set V := G.nbhd W
  have hWV : W ⊆ V := G.subset_nbhd W
  have hV : ∀ a ∈ W, (G.N a).support ⊆ V := fun a ha => G.support_subset_nbhd ha
  let y : I → K := fun a => |x a| / G.d a
  have hy : ∀ a, 0 ≤ y a := fun a => div_nonneg (abs_nonneg _) (G.d_pos a).le
  have hyd : ∀ a, y a * G.d a = |x a| := fun a => div_mul_cancel₀ _ (G.d_pos a).ne'
  have hy0 : ∀ a, a ∉ W → y a = 0 := fun a ha => by
    simp only [y, Finsupp.notMem_support_iff.1 ha, abs_zero, zero_div]
  let c : I → I → K := fun a b => G.N a b * G.d a * G.d b
  have hc0 : ∀ a b, 0 ≤ c a b := fun a b =>
    mul_nonneg (mul_nonneg (G.nonneg a b) (G.d_pos a).le) (G.d_pos b).le
  have hcs : ∀ a b, c a b = c b a := fun a b => by simp only [c]; rw [G.symm]; ring
  set M := ∑ a ∈ V, y a ^ 2 * G.d a ^ 2 with hMdef
  have hM : ip x x = M := by
    rw [ip_eq x hWV]
    exact sum_congr rfl fun a _ => by rw [← mul_pow, hyd, sq_abs, sq]
  have hM0 : 0 ≤ M := sum_nonneg fun a _ => by positivity
  set F := ∑ a ∈ V, ∑ b ∈ V, c a b * (y a * y b) with hF
  have hform : ip x (G.op x) ≤ F := by
    rw [ip_eq _ hWV]
    refine sum_le_sum fun a _ => ?_
    rw [G.op_apply hWV, mul_sum]
    refine sum_le_sum fun b _ => ?_
    calc x a * (G.N a b * x b) = G.N a b * (x a * x b) := by ring
      _ ≤ G.N a b * (|x a| * |x b|) :=
        mul_le_mul_of_nonneg_left ((le_abs_self _).trans (abs_mul _ _).le) (G.nonneg a b)
      _ = c a b * (y a * y b) := by rw [← hyd a, ← hyd b]; ring
  have hdeg : ∑ a ∈ V, ∑ b ∈ V, c a b * y a ^ 2 = G.D * M := by
    rw [mul_sum]
    refine sum_congr rfl fun a _ => ?_
    by_cases ha : a ∈ W
    · calc ∑ b ∈ V, c a b * y a ^ 2 = y a ^ 2 * G.d a * ∑ b ∈ V, G.N a b * G.d b := by
            rw [mul_sum]; exact sum_congr rfl fun b _ => by simp only [c]; ring
        _ = _ := by rw [G.row_sum (hV a ha)]; ring
    · simp [hy0 a ha]
  have hdeg' : ∑ a ∈ V, ∑ b ∈ V, c a b * y b ^ 2 = G.D * M := by
    rw [← hdeg, sum_comm]
    exact sum_congr rfl fun a _ => sum_congr rfl fun b _ => by rw [hcs]
  have hminus : ∑ a ∈ V, ∑ b ∈ V, c a b * (y a - y b) ^ 2 = 2 * (G.D * M - F) := by
    have : ∑ a ∈ V, ∑ b ∈ V, c a b * (y a - y b) ^ 2 =
        (∑ a ∈ V, ∑ b ∈ V, c a b * y a ^ 2) + (∑ a ∈ V, ∑ b ∈ V, c a b * y b ^ 2) -
          2 * ∑ a ∈ V, ∑ b ∈ V, c a b * (y a * y b) := by
      simp only [mul_sum, ← sum_add_distrib, ← sum_sub_distrib]
      exact sum_congr rfl fun a _ => sum_congr rfl fun b _ => by ring
    rw [this, hdeg, hdeg', ← hF]; ring
  have hplus : ∑ a ∈ V, ∑ b ∈ V, c a b * (y a + y b) ^ 2 ≤ 4 * (G.D * M) := by
    have : ∑ a ∈ V, ∑ b ∈ V, c a b * (y a + y b) ^ 2 ≤
        2 * (∑ a ∈ V, ∑ b ∈ V, c a b * y a ^ 2) + 2 * ∑ a ∈ V, ∑ b ∈ V, c a b * y b ^ 2 := by
      simp only [mul_sum, ← sum_add_distrib]
      exact sum_le_sum fun a _ => sum_le_sum fun b _ => by
        nlinarith [mul_nonneg (hc0 a b) (sq_nonneg (y a - y b))]
    rw [hdeg, hdeg'] at this; linarith
  have hco := G.coarea (δ := δ) (fun S => hδ S) (f := fun a => y a ^ 2) (fun a => sq_nonneg _)
    (W := W) (V := V) (fun a ha => by
      by_contra h; exact ha (by simp [hy0 a h])) hV
  have hcs2 : (∑ a ∈ V, ∑ b ∈ V, c a b * |y a ^ 2 - y b ^ 2|) ^ 2 ≤
      (∑ a ∈ V, ∑ b ∈ V, c a b * (y a - y b) ^ 2) *
        ∑ a ∈ V, ∑ b ∈ V, c a b * (y a + y b) ^ 2 := by
    simp only [← sum_product']
    refine sum_sq_le_sum_mul_sum_of_sq_eq_mul _ (fun p _ => mul_nonneg (hc0 _ _) (sq_nonneg _))
      (fun p _ => mul_nonneg (hc0 _ _) (sq_nonneg _)) fun p _ => ?_
    rw [mul_pow, sq_abs]; ring
  have hE : 0 ≤ 2 * (G.D * M - F) := hminus ▸ sum_nonneg fun a _ => sum_nonneg fun b _ =>
    mul_nonneg (hc0 a b) (sq_nonneg _)
  have key : (2 * δ * M) ^ 2 ≤ 2 * (G.D * M - F) * (4 * (G.D * M)) := by
    refine (pow_le_pow_left₀ (by positivity) hco 2).trans (hcs2.trans ?_)
    rw [hminus]
    exact mul_le_mul_of_nonneg_left hplus hE
  rw [hM]
  refine hform.trans ?_
  rcases hM0.eq_or_lt with h0 | hpos
  · rw [← h0] at hE ⊢; linarith
  · have h1 : δ ^ 2 * M ≤ 2 * G.D * (G.D * M - F) := by
      have : 4 * M * (δ ^ 2 * M) ≤ 4 * M * (2 * G.D * (G.D * M - F)) := by nlinarith [key]
      exact le_of_mul_le_mul_left this (by positivity)
    have h2 : δ ^ 2 / (2 * G.D) * M ≤ G.D * M - F := by
      rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)]; linarith
    linarith

/-! ## From the form to the operator -/

theorem ip_op_comm [DecidableEq I] (x y : I →₀ K) : ip x (G.op y) = ip y (G.op x) := by
  rw [ip_eq _ (subset_union_left (s₁ := x.support) (s₂ := y.support)),
    ip_eq _ (subset_union_right (s₁ := x.support) (s₂ := y.support))]
  simp only [G.op_apply (subset_union_left (s₁ := x.support) (s₂ := y.support)),
    G.op_apply (subset_union_right (s₁ := x.support) (s₂ := y.support)), mul_sum]
  rw [sum_comm]
  exact sum_congr rfl fun a _ => sum_congr rfl fun b _ => by rw [G.symm]; ring

theorem ip_add_left [DecidableEq I] (x y z : I →₀ K) : ip (x + y) z = ip x z + ip y z := by
  exact Finsupp.sum_add_index' (fun _ => zero_mul _) fun _ _ _ => add_mul _ _ _

theorem ip_smul_left [DecidableEq I] (r : K) (x z : I →₀ K) : ip (r • x) z = r * ip x z := by
  rw [ip, Finsupp.sum_smul_index fun _ => zero_mul _, ip, Finsupp.mul_sum]
  exact Finsupp.sum_congr fun _ _ => mul_assoc _ _ _

theorem ip_comm [DecidableEq I] (x y : I →₀ K) : ip x y = ip y x := by
  rw [ip_eq _ (subset_union_left (s₁ := x.support) (s₂ := y.support)),
    ip_eq _ (subset_union_right (s₁ := x.support) (s₂ := y.support))]
  exact sum_congr rfl fun a _ => mul_comm _ _

theorem ip_self_nonneg (x : I →₀ K) : 0 ≤ ip x x :=
  sum_nonneg fun a _ => mul_self_nonneg (x a)

theorem ip_self_pos {x : I →₀ K} (hx : x ≠ 0) : 0 < ip x x := by
  obtain ⟨a, ha⟩ := Finsupp.support_nonempty_iff.2 hx
  exact sum_pos (fun b hb => mul_self_pos.2 (Finsupp.mem_support_iff.1 hb)) ⟨a, ha⟩

/-- The absolute value of a vector has the same norm and a larger form. -/
theorem neg_form_le {r : K} (h : ∀ x, ip x (G.op x) ≤ r * ip x x) (x : I →₀ K) :
    -ip x (G.op x) ≤ r * ip x x := by
  let y : I →₀ K := x.mapRange (fun t => |t|) abs_zero
  have hs : y.support ⊆ x.support := Finsupp.support_mapRange
  have h1 : ip y y = ip x x := by
    rw [ip_eq _ hs, ip_eq _ subset_rfl]
    exact sum_congr rfl fun a _ => by simp [y]
  have h2 : -ip x (G.op x) ≤ ip y (G.op y) := by
    rw [ip_eq _ hs, ip_eq _ subset_rfl, ← sum_neg_distrib]
    refine sum_le_sum fun a _ => ?_
    rw [G.op_apply hs, G.op_apply subset_rfl, mul_sum, mul_sum, ← sum_neg_distrib]
    refine sum_le_sum fun b _ => ?_
    calc -(x a * (G.N a b * x b)) = G.N a b * -(x a * x b) := by ring
      _ ≤ G.N a b * (|x a| * |x b|) :=
        mul_le_mul_of_nonneg_left ((neg_le_abs _).trans (abs_mul _ _).le) (G.nonneg a b)
      _ = y a * (G.N a b * y b) := by simp only [y, Finsupp.mapRange_apply]; ring
  exact h2.trans (h1 ▸ h y)

/-- A bound for the quadratic form bounds the operator. -/
theorem normSq_op_le [DecidableEq I] {r : K} (hr : 0 < r) (h : ∀ x, ip x (G.op x) ≤ r * ip x x) (x : I →₀ K) :
    ip (G.op x) (G.op x) ≤ r ^ 2 * ip x x := by
  set y := r⁻¹ • G.op x with hy
  have e1 := h (x + y)
  have e2 := G.neg_form_le h (x + (-1 : K) • y)
  have hyy : ip y y = r⁻¹ ^ 2 * ip (G.op x) (G.op x) := by
    rw [hy, ip_smul_left, ip_comm, ip_smul_left]; ring
  have hyx : ip y (G.op x) = r⁻¹ * ip (G.op x) (G.op x) := by rw [hy, ip_smul_left]
  have hxy : ip x (G.op y) = ip y (G.op x) := G.ip_op_comm x y
  have add_right : ∀ u v w : I →₀ K, ip u (v + w) = ip u v + ip u w := fun u v w => by
    rw [ip_comm, ip_add_left, ip_comm v, ip_comm w]
  have smul_right : ∀ (s : K) (u v : I →₀ K), ip u (s • v) = s * ip u v := fun s u v => by
    rw [ip_comm, ip_smul_left, ip_comm v]
  simp only [map_add, map_smul, ip_add_left, ip_smul_left, add_right, smul_right, hxy] at e1 e2
  have e3 : 4 * ip y (G.op x) ≤ 2 * r * (ip x x + ip y y) := by linarith
  rw [hyx, hyy] at e3
  have e4 : r⁻¹ * r = 1 := inv_mul_cancel₀ hr.ne'
  have e5 := mul_le_mul_of_nonneg_left e3 hr.le
  have e6 : r * (4 * (r⁻¹ * ip (G.op x) (G.op x))) = 4 * ip (G.op x) (G.op x) := by
    linear_combination 4 * ip (G.op x) (G.op x) * e4
  have e7 : r * (2 * r * (ip x x + r⁻¹ ^ 2 * ip (G.op x) (G.op x))) =
      2 * r ^ 2 * ip x x + 2 * ip (G.op x) (G.op x) := by
    linear_combination (2 * ip (G.op x) (G.op x) * (r⁻¹ * r + 1)) * e4
  linarith

/-- **Schur test.** The eigenvalue `D` bounds the quadratic form. -/
theorem form_le_D [DecidableEq I] (x : I →₀ K) : ip x (G.op x) ≤ G.D * ip x x := by
  set W := x.support
  set V := G.nbhd W
  have hWV : W ⊆ V := G.subset_nbhd W
  let y : I → K := fun a => x a / G.d a
  have hyd : ∀ a, y a * G.d a = x a := fun a => div_mul_cancel₀ _ (G.d_pos a).ne'
  have hdeg : ∑ a ∈ V, ∑ b ∈ V, G.N a b * G.d a * G.d b * y a ^ 2 = G.D * ip x x := by
    rw [ip_eq x hWV, mul_sum]
    refine sum_congr rfl fun a _ => ?_
    by_cases ha : a ∈ W
    · calc ∑ b ∈ V, G.N a b * G.d a * G.d b * y a ^ 2 =
            y a ^ 2 * G.d a * ∑ b ∈ V, G.N a b * G.d b := by
            rw [mul_sum]; exact sum_congr rfl fun b _ => by ring
        _ = _ := by rw [G.row_sum (G.support_subset_nbhd ha), ← hyd a]; ring
    · simp [y, Finsupp.notMem_support_iff.1 ha]
  have hdeg' : ∑ a ∈ V, ∑ b ∈ V, G.N a b * G.d a * G.d b * y b ^ 2 = G.D * ip x x := by
    rw [← hdeg, sum_comm]
    exact sum_congr rfl fun a _ => sum_congr rfl fun b _ => by rw [G.symm]; ring
  have : 2 * ip x (G.op x) ≤ G.D * ip x x + G.D * ip x x := by
    have e : G.D * ip x x + G.D * ip x x = ∑ a ∈ V, (∑ b ∈ V, G.N a b * G.d a * G.d b * y a ^ 2 +
        ∑ b ∈ V, G.N a b * G.d a * G.d b * y b ^ 2) := by
      rw [sum_add_distrib, hdeg, hdeg']
    rw [e, ip_eq _ hWV, mul_sum]
    refine sum_le_sum fun a _ => ?_
    rw [G.op_apply hWV, mul_sum, mul_sum, ← sum_add_distrib]
    refine sum_le_sum fun b _ => ?_
    have h0 : 0 ≤ G.N a b * G.d a * G.d b :=
      mul_nonneg (mul_nonneg (G.nonneg a b) (G.d_pos a).le) (G.d_pos b).le
    rw [← hyd a, ← hyd b]
    nlinarith [mul_nonneg h0 (sq_nonneg (y a - y b))]
  linarith

/-! ## The indicator vector -/

/-- The vector `d · 1_S`. -/
noncomputable def indicator (S : Finset I) : I →₀ K := ∑ a ∈ S, Finsupp.single a (G.d a)

theorem indicator_apply [DecidableEq I] (S : Finset I) (a : I) :
    G.indicator S a = if a ∈ S then G.d a else 0 := by
  simp [indicator, Finsupp.finset_sum_apply, Finsupp.single_apply]

theorem indicator_support [DecidableEq I] (S : Finset I) : (G.indicator S).support ⊆ S := by
  intro a ha
  by_contra h
  exact Finsupp.mem_support_iff.1 ha (by rw [indicator_apply, if_neg h])

theorem ip_indicator [DecidableEq I] (S : Finset I) : ip (G.indicator S) (G.indicator S) = G.mass S := by
  rw [ip_eq _ (G.indicator_support S)]
  exact sum_congr rfl fun a ha => by rw [indicator_apply, if_pos ha, sq]

theorem mass_pos {S : Finset I} (h : S.Nonempty) : 0 < G.mass S :=
  sum_pos (fun a _ => pow_pos (G.d_pos a) 2) h

/-- The form at `d · 1_S` is `D · mass S - boundary S`. -/
theorem form_indicator [DecidableEq I] (S : Finset I) :
    ip (G.indicator S) (G.op (G.indicator S)) = G.D * G.mass S - G.boundary S := by
  have hV : ∀ a ∈ S, (G.N a).support ⊆ G.nbhd S := fun a ha => G.support_subset_nbhd ha
  rw [ip_eq _ (G.indicator_support S), G.boundary_eq hV, mass, mul_sum, ← sum_sub_distrib]
  refine sum_congr rfl fun a ha => ?_
  rw [G.op_apply (G.indicator_support S), indicator_apply, if_pos ha]
  have e := G.row_sum (hV a ha)
  rw [← sum_sdiff (G.subset_nbhd S)] at e
  have e1 : ∑ b ∈ S, G.N a b * G.indicator S b = ∑ b ∈ S, G.N a b * G.d b :=
    sum_congr rfl fun b hb => by rw [indicator_apply, if_pos hb]
  have e2 : ∑ b ∈ G.nbhd S \ S, G.N a b * G.d a * G.d b =
      G.d a * ∑ b ∈ G.nbhd S \ S, G.N a b * G.d b := by
    rw [mul_sum]; exact sum_congr rfl fun b _ => by ring
  rw [e1, e2]
  linear_combination G.d a * e

theorem boundary_nonneg [DecidableEq I] (S : Finset I) : 0 ≤ G.boundary S :=
  sum_nonneg fun a _ => sum_nonneg fun b _ =>
    mul_nonneg (mul_nonneg (G.nonneg a b) (G.d_pos a).le) (G.d_pos b).le

end WeightedGraph

end MathlibExt
