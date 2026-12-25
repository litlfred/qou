/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Convex.Combination
import Mathlib.Analysis.Convex.Extreme
import Mathlib.Tactic

/-!
# Faces of a polytope over `ℚ`

Let `P` be the convex hull of a finite set `S` in a vector space over `ℚ`. A face is a convex
extreme subset of `P`, and `cl S A` is the smallest face that contains `A`.

* `IsFace.mem_iff`: a face contains a convex combination with positive weights exactly when it
  contains all its points.
* `exists_beyond`: if `x` is in the smallest face of `p`, the segment from `x` to `p` can be
  extended beyond `p`.
* `exists_last`: a ray that starts in `P` has a last point in `P`.
-/

set_option autoImplicit false

namespace MathlibExt.PolytopeFaces

open Finset

variable {V : Type*} [AddCommGroup V] [Module ℚ V]

/-- `p` is the convex combination of the points of `s` with the positive weights `a`. -/
structure Rep (s : Finset V) (a : V → ℚ) (p : V) : Prop where
  pos : ∀ v ∈ s, 0 < a v
  sum : ∑ v ∈ s, a v = 1
  eq : ∑ v ∈ s, a v • v = p

theorem Rep.nonempty {s : Finset V} {a : V → ℚ} {p : V} (h : Rep s a p) : s.Nonempty := by
  rcases s.eq_empty_or_nonempty with rfl | hs
  · simpa using h.sum
  · exact hs

theorem Rep.mem_hull {S s : Finset V} {a : V → ℚ} {p : V} (h : Rep s a p) (hs : s ⊆ S) :
    p ∈ convexHull ℚ (S : Set V) := by
  rw [← h.eq]
  exact (convex_convexHull ℚ _).sum_mem (fun v hv => (h.pos v hv).le) h.sum
    fun v hv => subset_convexHull ℚ _ (hs hv)

/-- Points with weight zero can be left out. -/
theorem exists_rep_of_nonneg {s : Finset V} {a : V → ℚ} {p : V} (h0 : ∀ v ∈ s, 0 ≤ a v)
    (h1 : ∑ v ∈ s, a v = 1) (h2 : ∑ v ∈ s, a v • v = p) : Rep (s.filter fun v => 0 < a v) a p := by
  have h3 : ∀ v ∈ s, v ∉ s.filter (fun v => 0 < a v) → a v = 0 := fun v hv h =>
    le_antisymm (not_lt.1 fun h' => h (mem_filter.2 ⟨hv, h'⟩)) (h0 v hv)
  refine ⟨fun v hv => (mem_filter.1 hv).2, ?_, ?_⟩
  · rw [← h1]; exact sum_subset (filter_subset _ _) h3
  · rw [← h2]; exact sum_subset (filter_subset _ _) fun v hv h => by rw [h3 v hv h, zero_smul]

theorem exists_rep {s : Finset V} {p : V} (hp : p ∈ convexHull ℚ (s : Set V)) :
    ∃ t ⊆ s, ∃ a, Rep t a p := by
  obtain ⟨a, h0, h1, h2⟩ := Finset.mem_convexHull'.1 hp
  exact ⟨_, filter_subset _ _, a, exists_rep_of_nonneg h0 h1 h2⟩

/-! ### Faces -/

/-- A face of the convex hull of `S`: a convex extreme subset. -/
def IsFace (S : Finset V) (F : Set V) : Prop :=
  IsExtreme ℚ (convexHull ℚ (S : Set V)) F ∧ Convex ℚ F

theorem isFace_self (S : Finset V) : IsFace S (convexHull ℚ (S : Set V)) :=
  ⟨IsExtreme.rfl, convex_convexHull ℚ _⟩

theorem Rep.le_one {s : Finset V} {a : V → ℚ} {p : V} (h : Rep s a p) {x : V} (hx : x ∈ s) :
    a x ≤ 1 :=
  h.sum ▸ single_le_sum (fun v hv => (h.pos v hv).le) hx

/-- A weight `1` occurs only for one point. -/
theorem Rep.eq_singleton {s : Finset V} {a : V → ℚ} {p : V} (h : Rep s a p) {x : V} (hx : x ∈ s)
    (h1 : a x = 1) : s = {x} ∧ p = x := by
  have h2 : s = {x} := by
    refine eq_singleton_iff_unique_mem.2 ⟨hx, fun y hy => by_contra fun hne => ?_⟩
    have h3 := add_le_sum (fun v hv => (h.pos v hv).le) hx hy (Ne.symm hne)
    rw [h.sum, h1] at h3
    have := h.pos y hy
    linarith
  refine ⟨h2, ?_⟩
  have h3 := h.eq
  rw [h2, sum_singleton, h1, one_smul] at h3
  exact h3.symm

section Erase

variable [DecidableEq V]

/-- One point is split off. -/
theorem Rep.erase {s : Finset V} {a : V → ℚ} {p : V} (h : Rep s a p) {x : V} (hx : x ∈ s)
    (h1 : a x < 1) :
    Rep (s.erase x) (fun v => (1 - a x)⁻¹ * a v) ((1 - a x)⁻¹ • (p - a x • x)) := by
  have h0 : 0 < 1 - a x := sub_pos.2 h1
  refine ⟨fun v hv => mul_pos (inv_pos.2 h0) (h.pos v (mem_of_mem_erase hv)), ?_, ?_⟩
  · have h2 : a x + ∑ v ∈ s.erase x, a v = 1 := by rw [add_sum_erase s a hx, h.sum]
    rw [← mul_sum, eq_sub_of_add_eq' h2, inv_mul_cancel₀ h0.ne']
  · simp_rw [mul_smul]
    rw [← smul_sum, ← h.eq, ← add_sum_erase s _ hx, add_sub_cancel_left]

omit [DecidableEq V] in
theorem split_eq {c : ℚ} (hc : c < 1) (p x : V) :
    c • x + (1 - c) • ((1 - c)⁻¹ • (p - c • x)) = p := by
  rw [smul_smul, mul_inv_cancel₀ (sub_pos.2 hc).ne', one_smul]; abel

/-- One point is added. -/
theorem Rep.adjoin {s : Finset V} {a : V → ℚ} {p x : V} (h : Rep s a p) (hx : x ∉ s) {c : ℚ}
    (h0 : 0 < c) (h1 : c < 1) :
    Rep (insert x s) (fun v => if v = x then c else (1 - c) * a v) (c • x + (1 - c) • p) := by
  have hne : ∀ v ∈ s, v ≠ x := fun v hv h => hx (h ▸ hv)
  refine ⟨fun v hv => ?_, ?_, ?_⟩
  · (try dsimp only)
    split_ifs with hvx
    · exact h0
    · exact mul_pos (sub_pos.2 h1) (h.pos v ((mem_insert.1 hv).resolve_left hvx))
  · rw [sum_insert hx, if_pos rfl, sum_congr rfl fun v hv => if_neg (hne v hv), ← mul_sum, h.sum]
    ring
  · rw [sum_insert hx, if_pos rfl, sum_congr rfl fun v hv => by rw [if_neg (hne v hv), mul_smul],
      ← smul_sum, h.eq]

/-- More weight on one point. -/
theorem Rep.add_weight {s : Finset V} {a : V → ℚ} {p x : V} (h : Rep s a p) {c : ℚ} (h0 : 0 < c)
    (h1 : c < 1) : ∃ b, Rep (insert x s) b (c • x + (1 - c) • p) := by
  by_cases hx : x ∈ s
  · refine ⟨fun v => (if v = x then c else 0) + (1 - c) * a v, ?_⟩
    rw [insert_eq_of_mem hx]
    refine ⟨fun v hv => ?_, ?_, ?_⟩
    · have h2 := mul_pos (sub_pos.2 h1) (h.pos v hv)
      split_ifs
      · exact add_pos h0 h2
      · rwa [zero_add]
    · rw [sum_add_distrib, sum_ite_eq' s x, if_pos hx, ← mul_sum, h.sum]; ring
    · simp_rw [add_smul, mul_smul, ite_smul, zero_smul]
      rw [sum_add_distrib, sum_ite_eq' s x, if_pos hx, ← smul_sum, h.eq]
  · exact ⟨_, h.adjoin hx h0 h1⟩

/-- A combination with positive weights is in a face exactly when all its points are. -/
theorem IsFace.mem_iff {S : Finset V} {F : Set V} (hF : IsFace S F) {s : Finset V} (hs : s ⊆ S)
    {a : V → ℚ} {p : V} (h : Rep s a p) : p ∈ F ↔ (s : Set V) ⊆ F := by
  constructor
  · intro hp x hx
    have hx : x ∈ s := hx
    rcases (h.le_one hx).eq_or_lt with h1 | h1
    · rw [← (h.eq_singleton hx h1).2]; exact hp
    · have h2 := (h.erase hx h1).mem_hull ((erase_subset _ _).trans hs)
      exact hF.1.2 (subset_convexHull ℚ _ (hs hx)) h2 hp
        ⟨a x, 1 - a x, h.pos x hx, sub_pos.2 h1, by ring, split_eq h1 p x⟩
  · intro hsF
    rw [← h.eq]
    exact hF.2.sum_mem (fun v hv => (h.pos v hv).le) h.sum fun v hv => hsF hv

end Erase

/-- The smallest face that contains `A`. -/
def cl (S : Finset V) (A : Set V) : Set V := ⋂₀ {F | IsFace S F ∧ A ⊆ F}

theorem subset_cl (S : Finset V) (A : Set V) : A ⊆ cl S A := fun _ hx _ hF => hF.2 hx

theorem cl_subset {S : Finset V} {A F : Set V} (hF : IsFace S F) (h : A ⊆ F) : cl S A ⊆ F :=
  fun _ hx => hx F ⟨hF, h⟩

theorem isFace_cl {S : Finset V} {A : Set V} (hA : A ⊆ convexHull ℚ (S : Set V)) :
    IsFace S (cl S A) :=
  ⟨isExtreme_sInter ⟨_, isFace_self S, hA⟩ fun _ hF => hF.1.1, convex_sInter fun _ hF => hF.1.2⟩

theorem cl_mono (S : Finset V) {A B : Set V} (h : A ⊆ B) : cl S A ⊆ cl S B :=
  fun _ hx F hF => hx F ⟨hF.1, h.trans hF.2⟩

theorem cl_rep [DecidableEq V] {S s : Finset V} (hs : s ⊆ S) {a : V → ℚ} {p : V} (h : Rep s a p) :
    cl S {p} = cl S s := by
  have h1 : ∀ F, (IsFace S F ∧ {p} ⊆ F) ↔ (IsFace S F ∧ (s : Set V) ⊆ F) := fun F =>
    and_congr_right fun hF => Set.singleton_subset_iff.trans (hF.mem_iff hs h)
  rw [cl, cl]; simp only [h1]

/-! ### Extension of segments -/

/-- The points `x` for which the segment from `x` to `p` can be extended beyond `p`. -/
theorem isFace_beyond (S : Finset V) {p : V} (hp : p ∈ convexHull ℚ (S : Set V)) :
    IsFace S {x | x ∈ convexHull ℚ (S : Set V) ∧
      ∃ ε : ℚ, 0 < ε ∧ p + ε • (p - x) ∈ convexHull ℚ (S : Set V)} := by
  have hP := convex_convexHull ℚ (S : Set V)
  have hmono : ∀ {x : V} {δ ε : ℚ}, 0 < δ → δ ≤ ε → p + ε • (p - x) ∈ convexHull ℚ (S : Set V) →
      p + δ • (p - x) ∈ convexHull ℚ (S : Set V) := fun {x δ ε} h0 hle h => by
    have hε : 0 < ε := h0.trans_le hle
    have h1 : δ * ε⁻¹ * ε = δ := by rw [mul_assoc, inv_mul_cancel₀ hε.ne', mul_one]
    have h2 : δ * ε⁻¹ ≤ 1 := by
      rw [← mul_inv_cancel₀ hε.ne']; exact mul_le_mul_of_nonneg_right hle (inv_pos.2 hε).le
    have h3 := hP hp h (sub_nonneg.2 h2) (mul_nonneg h0.le (inv_pos.2 hε).le)
      (sub_add_cancel _ _)
    have h4 : (1 - δ * ε⁻¹) • p + (δ * ε⁻¹) • (p + ε • (p - x)) =
        p + (δ * ε⁻¹ * ε) • (p - x) := by module
    rw [h4, h1] at h3; exact h3
  refine ⟨⟨fun x hx => hx.1, ?_⟩, ?_⟩
  · rintro u hu v hv x ⟨-, ε, hε, hz⟩ ⟨a, b, ha, hb, hab, rfl⟩
    have h0 : 0 < 1 + ε * b := by positivity
    have hc : (1 + ε * b)⁻¹ * (1 + ε * b) = 1 := inv_mul_cancel₀ h0.ne'
    set c := (1 + ε * b)⁻¹
    have hc0 : 0 < c := inv_pos.2 h0
    refine ⟨hu, c * ε * a, by positivity, ?_⟩
    have h1 := hP hz hv hc0.le (by positivity : 0 ≤ c * ε * b) (by linear_combination hc)
    have h2 : c • (p + ε • (p - (a • u + b • v))) + (c * ε * b) • v =
        (c * (1 + ε)) • p - (c * ε * a) • u := by module
    have h3 : c * (1 + ε) = 1 + c * ε * a := by
      linear_combination hc - c * ε * hab
    rw [h2, h3] at h1
    convert h1 using 1
    module
  · rintro x ⟨hx, ε, hε, h1⟩ y ⟨hy, δ, hδ, h2⟩ a b ha hb hab
    refine ⟨hP hx hy ha hb hab, min ε δ, lt_min hε hδ, ?_⟩
    have h3 := hP (hmono (lt_min hε hδ) (min_le_left _ _) h1)
      (hmono (lt_min hε hδ) (min_le_right _ _) h2) ha hb hab
    obtain rfl : b = 1 - a := by linear_combination hab
    convert h3 using 1
    module

/-- If `x` is in the smallest face of `p`, the segment from `x` can be extended beyond `p`. -/
theorem exists_beyond {S : Finset V} {p x : V} (hp : p ∈ convexHull ℚ (S : Set V))
    (hx : x ∈ cl S {p}) : ∃ ε : ℚ, 0 < ε ∧ p + ε • (p - x) ∈ convexHull ℚ (S : Set V) :=
  (cl_subset (isFace_beyond S hp) (Set.singleton_subset_iff.2
    ⟨hp, 1, one_pos, by simpa using hp⟩) hx).2

/-! ### The last point on a ray -/

/-- No other affine combination of `T` lies in the direction `D`. -/
def Rigid (T : Finset V) (D : V) : Prop := ∀ (u : V → ℚ) (κ : ℚ), ∑ v ∈ T, u v = 0 →
  ∑ v ∈ T, u v • v = κ • D → ∀ v ∈ T, u v = 0

theorem exists_rigid {m D : V} : ∀ (k : ℕ) (T : Finset V) (w : V → ℚ) (τ : ℚ), T.card = k →
    Rep T w (m + τ • D) → ∃ T' ⊆ T, ∃ w' τ', τ ≤ τ' ∧ Rigid T' D ∧ Rep T' w' (m + τ' • D) := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    intro T w τ hk h
    by_cases hr : Rigid T D
    · exact ⟨T, Subset.rfl, w, τ, le_rfl, hr, h⟩
    -- a direction in which the parameter does not decrease
    obtain ⟨u, κ, hκ, hu0, hu1, x, hx, hux⟩ : ∃ (u : V → ℚ) (κ : ℚ), 0 ≤ κ ∧ ∑ v ∈ T, u v = 0 ∧
        ∑ v ∈ T, u v • v = κ • D ∧ ∃ x ∈ T, u x ≠ 0 := by
      unfold Rigid at hr
      push_neg at hr
      obtain ⟨u, κ, h1, h2, x, hx, h3⟩ := hr
      rcases le_total 0 κ with hκ | hκ
      · exact ⟨u, κ, hκ, h1, h2, x, hx, h3⟩
      · exact ⟨fun v => -u v, -κ, neg_nonneg.2 hκ, by rw [sum_neg_distrib, h1, neg_zero], by
          simp_rw [neg_smul]; rw [sum_neg_distrib, h2], x, hx, neg_ne_zero.2 h3⟩
    have hneg : (T.filter fun v => u v < 0).Nonempty := by
      by_contra hne
      rw [not_nonempty_iff_eq_empty, filter_eq_empty_iff] at hne
      exact hux ((sum_eq_zero_iff_of_nonneg fun v hv => not_lt.1 (hne hv)).1 hu0 x hx)
    obtain ⟨y, hy, hmin⟩ := exists_min_image _ (fun v => w v * (-u v)⁻¹) hneg
    obtain ⟨hyT, hy0⟩ := mem_filter.1 hy
    have hy0' : 0 < -u y := neg_pos.2 hy0
    set δ := w y * (-u y)⁻¹
    have hδ : 0 ≤ δ := mul_nonneg (h.pos y hyT).le (inv_pos.2 hy0').le
    have hy1 : w y + δ * u y = 0 := by
      have := inv_mul_cancel₀ hy0'.ne'
      linear_combination -(w y) * this
    have hnn : ∀ v ∈ T, 0 ≤ w v + δ * u v := fun v hv => by
      rcases lt_or_ge (u v) 0 with hv0 | hv0
      · have h1 := hmin v (mem_filter.2 ⟨hv, hv0⟩)
        have h2 : δ * -u v ≤ w v * (-u v)⁻¹ * -u v :=
          mul_le_mul_of_nonneg_right h1 (neg_pos.2 hv0).le
        rw [mul_assoc (w v), inv_mul_cancel₀ (neg_pos.2 hv0).ne', mul_one] at h2
        linarith
      · exact add_nonneg (h.pos v hv).le (mul_nonneg hδ hv0)
    have hrep := exists_rep_of_nonneg (p := m + (τ + δ * κ) • D) hnn
      (by rw [sum_add_distrib, ← mul_sum, hu0, h.sum]; ring) (by
        simp_rw [add_smul, mul_smul]
        rw [sum_add_distrib, ← smul_sum, h.eq, hu1]; module)
    have hcard : (T.filter fun v => 0 < w v + δ * u v).card < k := by
      rw [← hk]
      refine card_lt_card (filter_ssubset.2 ⟨y, hyT, ?_⟩)
      rw [hy1]; exact lt_irrefl _
    obtain ⟨T', hT', w', τ', h1, h2, h3⟩ := ih _ hcard _ _ _ rfl hrep
    exact ⟨T', hT'.trans (filter_subset _ _), w', τ',
      (le_add_of_nonneg_right (mul_nonneg hδ hκ)).trans h1, h2, h3⟩

/-- **The last point on a ray.** -/
theorem exists_last {S : Finset V} {m p : V} (hp : p ∈ convexHull ℚ (S : Set V)) (hne : p ≠ m) :
    ∃ τ : ℚ, 1 ≤ τ ∧ m + τ • (p - m) ∈ convexHull ℚ (S : Set V) ∧
      ∀ τ' : ℚ, m + τ' • (p - m) ∈ convexHull ℚ (S : Set V) → τ' ≤ τ := by
  have hD : p - m ≠ 0 := sub_ne_zero.2 hne
  let C : Set ℚ := {τ | ∃ T ∈ S.powerset, ∃ w, Rigid T (p - m) ∧ Rep T w (m + τ • (p - m))}
  have hfin : C.Finite := by
    have h1 : C = ⋃ T ∈ (S.powerset : Set (Finset V)),
        {τ | ∃ w, Rigid T (p - m) ∧ Rep T w (m + τ • (p - m))} := by
      ext τ; simp only [C, Set.mem_iUnion, Set.mem_setOf_eq, mem_coe, exists_prop]
    rw [h1]
    refine Set.Finite.biUnion (finite_toSet _) fun T _ => Set.Subsingleton.finite ?_
    rintro τ ⟨w, hT, h⟩ τ' ⟨w', -, h'⟩
    have h2 := hT (fun v => w v - w' v) (τ - τ') (by rw [sum_sub_distrib, h.sum, h'.sum, sub_self])
      (by simp_rw [sub_smul]; rw [sum_sub_distrib, h.eq, h'.eq]; module)
    have h3 : m + τ • (p - m) = m + τ' • (p - m) := by
      rw [← h.eq, ← h'.eq]
      exact sum_congr rfl fun v hv => by rw [sub_eq_zero.1 (h2 v hv)]
    exact smul_left_injective ℚ hD (add_left_cancel h3)
  have hex : ∀ τ : ℚ, m + τ • (p - m) ∈ convexHull ℚ (S : Set V) → ∃ τ' ∈ C, τ ≤ τ' := by
    intro τ hτ
    obtain ⟨T, hT, w, h⟩ := exists_rep hτ
    obtain ⟨T', hT', w', τ', h1, h2, h3⟩ := exists_rigid _ T w τ rfl h
    exact ⟨τ', ⟨T', mem_powerset.2 (hT'.trans hT), w', h2, h3⟩, h1⟩
  obtain ⟨τ₁, h1, h2⟩ := hex 1 (by simpa using hp)
  obtain ⟨τ, h3, h4⟩ := Set.exists_max_image C id hfin ⟨τ₁, h1⟩
  refine ⟨τ, h2.trans (h4 _ h1), ?_, fun τ' hτ' => ?_⟩
  · obtain ⟨T, hT, w, -, h⟩ := h3
    exact h.mem_hull (mem_powerset.1 hT)
  · obtain ⟨τ₂, h5, h6⟩ := hex τ' hτ'
    exact h6.trans (h4 _ h5)

end MathlibExt.PolytopeFaces
