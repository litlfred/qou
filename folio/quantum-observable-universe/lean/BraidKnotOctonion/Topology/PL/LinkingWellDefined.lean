/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.VertexMove
import BraidKnotOctonion.Topology.PL.ThinTriangle

set_option autoImplicit false

/-!
# The linking number of two disjoint polygons

For disjoint closed polygons `P` and `Q` in `ℝ³`, the **linking number** `lk P Q` is the cone
count `lkCone o P' Q'` of any perturbation `(o, P', Q')` in general position whose vertices are
close enough to those of `P` and `Q`. This file proves that the value does not depend on the
perturbation (`exists_lkConeV_wd`) and defines `lk` with its characterising property
`lk_spec`. No general-position hypothesis remains on `P` and `Q`.

## Configurations

A configuration for `(P, Q)` is a point of `ℝ³` for each index of `Idx P.n Q.n`: the cone point
(`none`), the vertices of `P` (`some (inl i)`) and the vertices of `Q` (`some (inr j)`).
`lkConeV P Q c` is the cone count of the configuration `c`, and `Near P Q ε c` says that its
vertices are within `ε` of those of `P` and `Q` (the cone point is free).

## Proof of independence

* `lkConeV_eventually`: at a configuration in general position the cone count is locally
  constant, because each of its terms is (`iota_eventually_eq_of_continuousAt`).
* `exists_edge_thickenings`: there is `ε > 0` such that the `ε`-thickenings of every edge of `P`
  and every edge of `Q` are disjoint. Then every triangle and segment met in the proof misses
  the other polygon.
* `lkConeV_eq_of_joint`: two near configurations that are *jointly* in general position (all
  their points together) have the same count. Switch the points one at a time; a cone point
  switch is `lkCone_indep`, a vertex switch is `lkCone_setV_left` or `lkCone_setV_right`.
* `exists_lkConeV_wd`: for any two near configurations in general position, perturb each
  slightly (the count does not move) together with a third, so that each is jointly generic
  with the third (density of general position, `dense_generalPosition`).
-/

namespace QOU.MathlibExt.PL

open Finset Polygon Metric Set Filter Topology

local notation "E3" => Fin 3 → ℝ

/-! ## Configurations -/

/-- Indices of a configuration: the cone point, the vertices of `P`, the vertices of `Q`. -/
abbrev Idx (n m : ℕ) := Option (Fin (n + 1) ⊕ Fin (m + 1))

/-- The polygon with the same vertex count as `P` and vertices `w`. -/
def Polygon.withV (P : Polygon E3) (w : Fin (P.n + 1) → E3) : Polygon E3 :=
  ⟨P.n, P.two_le, w⟩

@[simp] lemma Polygon.withV_next (P : Polygon E3) (w : Fin (P.n + 1) → E3) :
    (P.withV w).next = P.next := rfl

@[simp] lemma Polygon.withV_prev (P : Polygon E3) (w : Fin (P.n + 1) → E3) :
    (P.withV w).prev = P.prev := rfl

@[simp] lemma Polygon.withV_v (P : Polygon E3) (w : Fin (P.n + 1) → E3) :
    (P.withV w).v = w := rfl

/-- A subfamily of a configuration in general position is in general position. -/
lemma GeneralPosition.comp {ι κ : Type*} {x : ι → E3} (hx : GeneralPosition x) {f : κ → ι}
    (hf : Function.Injective f) : GeneralPosition (x ∘ f) := by
  intro i j k l h
  obtain ⟨a, b, c, d, e, g⟩ := h
  exact hx _ _ _ _ ⟨hf.ne a, hf.ne b, hf.ne c, hf.ne d, hf.ne e, hf.ne g⟩

variable (P Q : Polygon E3)

/-- The cone count of a configuration. -/
noncomputable def lkConeV (c : Idx P.n Q.n → E3) : ℤ :=
  lkCone (c none) (P.withV fun i => c (some (.inl i))) (Q.withV fun j => c (some (.inr j)))

lemma lkConeV_eq (c : Idx P.n Q.n → E3) : lkConeV P Q c =
    ∑ j, ∑ i, iota (c (some (.inr j))) (c (some (.inr (Q.next j)))) (c none)
      (c (some (.inl i))) (c (some (.inl (P.next i)))) := rfl

/-- The vertices of the configuration `c` are within `ε` of those of `P` and `Q`. -/
def Near (ε : ℝ) (c : Idx P.n Q.n → E3) : Prop :=
  (∀ i, dist (c (some (.inl i))) (P.v i) < ε) ∧ ∀ j, dist (c (some (.inr j))) (Q.v j) < ε

lemma isOpen_near (ε : ℝ) : IsOpen {y : Idx P.n Q.n → E3 | Near P Q ε y} := by
  simp only [Near, setOf_and, setOf_forall]
  exact (isOpen_iInter_of_finite fun i =>
      isOpen_lt ((continuous_apply _).dist continuous_const) continuous_const).inter
    (isOpen_iInter_of_finite fun j =>
      isOpen_lt ((continuous_apply _).dist continuous_const) continuous_const)

/-! ## Local constancy -/

/-- **The cone count is locally constant** at a configuration in general position. -/
lemma lkConeV_eventually {c : Idx P.n Q.n → E3} (hc : GeneralPosition c) :
    ∀ᶠ c' in 𝓝 c, lkConeV P Q c' = lkConeV P Q c := by
  have hP : ∀ i, P.next i ≠ i := P.next_ne
  have hP' : ∀ i, i ≠ P.next i := fun i => (P.next_ne i).symm
  have hQ : ∀ j, Q.next j ≠ j := Q.next_ne
  have hQ' : ∀ j, j ≠ Q.next j := fun j => (Q.next_ne j).symm
  have h : ∀ j i, ∀ᶠ c' in 𝓝 c,
      iota (c' (some (.inr j))) (c' (some (.inr (Q.next j)))) (c' none)
        (c' (some (.inl i))) (c' (some (.inl (P.next i)))) =
      iota (c (some (.inr j))) (c (some (.inr (Q.next j)))) (c none)
        (c (some (.inl i))) (c (some (.inl (P.next i)))) := by
    intro j i
    exact iota_eventually_eq_of_continuousAt (continuous_apply _).continuousAt
      (continuous_apply _).continuousAt (continuous_apply _).continuousAt
      (continuous_apply _).continuousAt (continuous_apply _).continuousAt
      (hc _ _ _ _ (by refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [hP, hP', hQ, hQ']))
      (hc _ _ _ _ (by refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [hP, hP', hQ, hQ']))
      (hc _ _ _ _ (by refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [hP, hP', hQ, hQ']))
      (hc _ _ _ _ (by refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [hP, hP', hQ, hQ']))
      (hc _ _ _ _ (by refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [hP, hP', hQ, hQ']))
  filter_upwards [Filter.eventually_all.2 fun j => Filter.eventually_all.2 (h j)] with c' hc'
  rw [lkConeV_eq, lkConeV_eq]
  exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => hc' j i

/-! ## Separating the edges -/

lemma isCompact_segment' (a b : E3) : IsCompact (segment ℝ a b) := by
  rw [← convexHull_pair]; exact (Set.toFinite _).isCompact_convexHull

/-- **Disjoint polygons have disjoint edge thickenings.** -/
lemma exists_edge_thickenings (h : Disjoint P.carrier Q.carrier) :
    ∃ ε > 0, ∀ i j, Disjoint (thickening ε (P.edge i)) (thickening ε (Q.edge j)) := by
  have hev : ∀ i j, ∀ᶠ ε in 𝓝[>] (0 : ℝ),
      Disjoint (thickening ε (P.edge i)) (thickening ε (Q.edge j)) := by
    intro i j
    have hd : Disjoint (P.edge i) (Q.edge j) :=
      h.mono (P.edge_subset_carrier i) (Q.edge_subset_carrier j)
    obtain ⟨δ, hδ, hdd⟩ := hd.exists_thickenings (isCompact_segment' _ _)
      (isCompact_segment' _ _).isClosed
    filter_upwards [Ioo_mem_nhdsGT hδ] with ε hε
    exact hdd.mono (thickening_mono hε.2.le _) (thickening_mono hε.2.le _)
  obtain ⟨ε, hε, hpos⟩ := ((Filter.eventually_all.2 fun i => Filter.eventually_all.2 (hev i)).and
    (self_mem_nhdsWithin : Ioi (0 : ℝ) ∈ 𝓝[>] (0 : ℝ))).exists
  exact ⟨ε, hpos, hε⟩

/-- Hulls of point sets near two separated convex sets are disjoint. -/
lemma disjoint_hulls_of_near {ε : ℝ} {A B : Set E3} (hA : Convex ℝ A) (hB : Convex ℝ B)
    (h : Disjoint (thickening ε A) (thickening ε B)) {s t : Set E3}
    (hs : s ⊆ thickening ε A) (ht : t ⊆ thickening ε B) :
    Disjoint (convexHull ℝ s) (convexHull ℝ t) :=
  h.mono (convexHull_min hs (hA.thickening ε)) (convexHull_min ht (hB.thickening ε))

/-! ## Switching the points of a joint configuration -/

lemma lkConeV_update_inl (c : Idx P.n Q.n → E3) (a : Fin (P.n + 1)) (z : E3) :
    lkConeV P Q (Function.update c (some (.inl a)) z) =
      lkCone (c none) ((P.withV fun i => c (some (.inl i))).setV a z)
        (Q.withV fun j => c (some (.inr j))) := by
  have h1 : (P.withV fun i => Function.update c (some (.inl a)) z (some (.inl i))) =
      (P.withV fun i => c (some (.inl i))).setV a z := by
    show (⟨P.n, P.two_le, _⟩ : Polygon E3) = ⟨P.n, P.two_le, _⟩
    congr 1; funext k
    by_cases hk : k = a
    · subst hk; simp
    · rw [Function.update_of_ne hk, Function.update_of_ne (by simpa using hk)]; rfl
  have h2 : (Q.withV fun j => Function.update c (some (.inl a)) z (some (.inr j))) =
      Q.withV fun j => c (some (.inr j)) := by
    congr 1
  have h3 : Function.update c (some (.inl a)) z none = c none :=
    Function.update_of_ne (by simp) _ _
  rw [lkConeV, h1, h2, h3]

lemma lkConeV_update_inr (c : Idx P.n Q.n → E3) (a : Fin (Q.n + 1)) (z : E3) :
    lkConeV P Q (Function.update c (some (.inr a)) z) =
      lkCone (c none) (P.withV fun i => c (some (.inl i)))
        ((Q.withV fun j => c (some (.inr j))).setV a z) := by
  have h1 : (Q.withV fun j => Function.update c (some (.inr a)) z (some (.inr j))) =
      (Q.withV fun j => c (some (.inr j))).setV a z := by
    show (⟨Q.n, Q.two_le, _⟩ : Polygon E3) = ⟨Q.n, Q.two_le, _⟩
    congr 1; funext k
    by_cases hk : k = a
    · subst hk; simp
    · rw [Function.update_of_ne hk, Function.update_of_ne (by simpa using hk)]; rfl
  have h2 : (P.withV fun i => Function.update c (some (.inr a)) z (some (.inl i))) =
      P.withV fun i => c (some (.inl i)) := by
    congr 1
  have h3 : Function.update c (some (.inr a)) z none = c none :=
    Function.update_of_ne (by simp) _ _
  rw [lkConeV, h1, h2, h3]

section Joint

variable {P Q} {ε : ℝ} (x : Bool × Idx P.n Q.n → E3)

/-- The configuration taking the point of index `a` from copy `s a`. -/
def sel (s : Idx P.n Q.n → Bool) : Idx P.n Q.n → E3 := fun a => x (s a, a)

lemma sel_update (s : Idx P.n Q.n → Bool) (a : Idx P.n Q.n) :
    sel x (Function.update s a true) = Function.update (sel x s) a (x (true, a)) := by
  funext b
  by_cases hb : b = a
  · subst hb; simp [sel]
  · simp [sel, Function.update_of_ne hb]

variable {x}

lemma near_pt (h0 : Near P Q ε fun a => x (false, a)) (h1 : Near P Q ε fun a => x (true, a)) :
    (∀ b i, x (b, some (.inl i)) ∈ thickening ε (P.edge i)) ∧
      (∀ b i, x (b, some (.inl (P.next i))) ∈ thickening ε (P.edge i)) ∧
      (∀ b i, x (b, some (.inl i)) ∈ thickening ε (P.edge (P.prev i))) ∧
      (∀ b j, x (b, some (.inr j)) ∈ thickening ε (Q.edge j)) ∧
      (∀ b j, x (b, some (.inr (Q.next j))) ∈ thickening ε (Q.edge j)) ∧
      (∀ b j, x (b, some (.inr j)) ∈ thickening ε (Q.edge (Q.prev j))) := by
  have nP : ∀ b i, dist (x (b, some (.inl i))) (P.v i) < ε := by
    intro b; cases b
    · exact h0.1
    · exact h1.1
  have nQ : ∀ b j, dist (x (b, some (.inr j))) (Q.v j) < ε := by
    intro b; cases b
    · exact h0.2
    · exact h1.2
  refine ⟨fun b i => mem_thickening_iff.2 ⟨_, left_mem_segment ℝ _ _, nP b i⟩,
    fun b i => mem_thickening_iff.2 ⟨_, right_mem_segment ℝ _ _, nP b _⟩,
    fun b i => mem_thickening_iff.2 ⟨P.v i, ?_, nP b i⟩,
    fun b j => mem_thickening_iff.2 ⟨_, left_mem_segment ℝ _ _, nQ b j⟩,
    fun b j => mem_thickening_iff.2 ⟨_, right_mem_segment ℝ _ _, nQ b _⟩,
    fun b j => mem_thickening_iff.2 ⟨Q.v j, ?_, nQ b j⟩⟩
  · rw [Polygon.edge, P.next_prev]; exact right_mem_segment ℝ _ _
  · rw [Polygon.edge, Q.next_prev]; exact right_mem_segment ℝ _ _

lemma triple_sub {a b c : E3} {A : Set E3} (ha : a ∈ A) (hb : b ∈ A) (hc : c ∈ A) :
    ({a, b, c} : Set E3) ⊆ A := by
  intro p hp
  simp only [mem_insert_iff, mem_singleton_iff] at hp
  rcases hp with rfl | rfl | rfl <;> assumption

lemma pair_sub {a b : E3} {A : Set E3} (ha : a ∈ A) (hb : b ∈ A) : ({a, b} : Set E3) ⊆ A := by
  intro p hp
  simp only [mem_insert_iff, mem_singleton_iff] at hp
  rcases hp with rfl | rfl <;> assumption

variable (hε : ∀ i j, Disjoint (thickening ε (P.edge i)) (thickening ε (Q.edge j)))
  (hx : GeneralPosition x) (h0 : Near P Q ε fun a => x (false, a))
  (h1 : Near P Q ε fun a => x (true, a)) (s : Idx P.n Q.n → Bool)
include hε hx h0 h1

lemma switch_none (hs : s none = false) :
    lkConeV P Q (sel x (Function.update s none true)) = lkConeV P Q (sel x s) := by
  rw [sel_update]
  have e : lkConeV P Q (Function.update (sel x s) none (x (true, none))) =
      lkCone (x (true, none)) (P.withV fun i => sel x s (some (.inl i)))
        (Q.withV fun j => sel x s (some (.inr j))) := by
    simp [lkConeV]
  rw [e, lkConeV]
  refine (lkCone_indep _ _ _ _ fun i j => ?_).symm
  exact genPos6_of_generalPosition hx (i0 := (s (some (.inr j)), some (.inr j)))
    (i1 := (s (some (.inr (Q.next j))), some (.inr (Q.next j)))) (i2 := (s none, none))
    (i3 := (true, none)) (i4 := (s (some (.inl i)), some (.inl i)))
    (i5 := (s (some (.inl (P.next i))), some (.inl (P.next i))))
    (by simp [List.nodup_cons, hs, P.next_ne, (P.next_ne _).symm, Q.next_ne, (Q.next_ne _).symm])

lemma switch_inl (a : Fin (P.n + 1)) (hs : s (some (.inl a)) = false) :
    lkConeV P Q (sel x (Function.update s (some (.inl a)) true)) = lkConeV P Q (sel x s) := by
  obtain ⟨tP, tP', tPp, tQ, tQ', -⟩ := near_pt h0 h1
  rw [sel_update, lkConeV_update_inl, lkConeV]
  have key := lkCone_setV_left (sel x s none) (x (true, some (.inl a)))
    (P.withV fun i => sel x s (some (.inl i))) (Q.withV fun j => sel x s (some (.inr j))) a
  simp only [Polygon.withV_v, Polygon.withV_next, Polygon.withV_prev] at key
  refine key (fun j => ?_) (fun j => ?_) (fun j => ?_) (fun j => ?_)
  · exact genPos6_of_generalPosition hx (i0 := (s (some (.inr j)), some (.inr j)))
      (i1 := (s (some (.inr (Q.next j))), some (.inr (Q.next j)))) (i2 := (s none, none))
      (i3 := (s (some (.inl a)), some (.inl a))) (i4 := (true, some (.inl a)))
      (i5 := (s (some (.inl (P.next a))), some (.inl (P.next a))))
      (by simp [List.nodup_cons, hs, P.next_ne, (P.next_ne _).symm, Q.next_ne, (Q.next_ne _).symm])
  · rw [← convexHull_pair]; simp only [sel, hs]
    exact (disjoint_hulls_of_near (convex_segment _ _) (convex_segment _ _) (hε a j)
      (triple_sub (tP false a) (tP true a) (tP' _ a)) (pair_sub (tQ _ j) (tQ' _ j))).symm
  · exact genPos6_of_generalPosition hx (i0 := (s (some (.inr j)), some (.inr j)))
      (i1 := (s (some (.inr (Q.next j))), some (.inr (Q.next j)))) (i2 := (s none, none))
      (i3 := (s (some (.inl (P.prev a))), some (.inl (P.prev a))))
      (i4 := (s (some (.inl a)), some (.inl a))) (i5 := (true, some (.inl a)))
      (by simp [List.nodup_cons, hs, P.prev_ne, (P.prev_ne _).symm, Q.next_ne,
        (Q.next_ne _).symm])
  · rw [← convexHull_pair]; simp only [sel, hs]
    exact (disjoint_hulls_of_near (convex_segment _ _) (convex_segment _ _) (hε (P.prev a) j)
      (triple_sub (tP _ _) (tPp false a) (tPp true a)) (pair_sub (tQ _ j) (tQ' _ j))).symm

lemma switch_inr (a : Fin (Q.n + 1)) (hs : s (some (.inr a)) = false) :
    lkConeV P Q (sel x (Function.update s (some (.inr a)) true)) = lkConeV P Q (sel x s) := by
  obtain ⟨tP, tP', -, tQ, tQ', tQp⟩ := near_pt h0 h1
  rw [sel_update, lkConeV_update_inr, lkConeV]
  have key := lkCone_setV_right (sel x s none) (x (true, some (.inr a)))
    (P.withV fun i => sel x s (some (.inl i))) (Q.withV fun j => sel x s (some (.inr j))) a
  simp only [Polygon.withV_v, Polygon.withV_next, Polygon.withV_prev] at key
  refine key (fun i => ?_) (fun i => ?_) (fun i => ?_) (fun i => ?_)
  · exact genPos6_of_generalPosition hx (i0 := (s (some (.inr a)), some (.inr a)))
      (i1 := (true, some (.inr a))) (i2 := (s (some (.inr (Q.next a))), some (.inr (Q.next a))))
      (i3 := (s none, none)) (i4 := (s (some (.inl i)), some (.inl i)))
      (i5 := (s (some (.inl (P.next i))), some (.inl (P.next i))))
      (by simp [List.nodup_cons, hs, P.next_ne, (P.next_ne _).symm, Q.next_ne, (Q.next_ne _).symm])
  · rw [← convexHull_pair]; simp only [sel, hs]
    exact disjoint_hulls_of_near (convex_segment _ _) (convex_segment _ _) (hε i a)
      (pair_sub (tP _ i) (tP' _ i)) (triple_sub (tQ false a) (tQ true a) (tQ' _ a))
  · exact genPos6_of_generalPosition hx
      (i0 := (s (some (.inr (Q.prev a))), some (.inr (Q.prev a))))
      (i1 := (s (some (.inr a)), some (.inr a))) (i2 := (true, some (.inr a)))
      (i3 := (s none, none)) (i4 := (s (some (.inl i)), some (.inl i)))
      (i5 := (s (some (.inl (P.next i))), some (.inl (P.next i))))
      (by simp [List.nodup_cons, hs, P.next_ne, (P.next_ne _).symm, Q.prev_ne,
        (Q.prev_ne _).symm])
  · rw [← convexHull_pair]; simp only [sel, hs]
    exact disjoint_hulls_of_near (convex_segment _ _) (convex_segment _ _) (hε i (Q.prev a))
      (pair_sub (tP _ i) (tP' _ i)) (triple_sub (tQ _ _) (tQp false a) (tQp true a))

omit h0 h1 hε hx in
lemma sel_decide_insert (S : Finset (Idx P.n Q.n)) (a : Idx P.n Q.n) :
    sel x (fun b => decide (b ∈ insert a S)) =
      sel x (Function.update (fun b => decide (b ∈ S)) a true) := by
  funext b
  by_cases hb : b = a
  · subst hb; simp [sel]
  · simp [sel, Function.update_of_ne hb, hb]

/-- **Jointly generic near configurations have the same cone count.** Switch the points from
the first copy to the second one at a time. -/
theorem lkConeV_eq_of_joint :
    lkConeV P Q (fun a => x (false, a)) = lkConeV P Q (fun a => x (true, a)) := by
  have hall : ∀ S : Finset (Idx P.n Q.n),
      lkConeV P Q (sel x fun b => decide (b ∈ S)) = lkConeV P Q (sel x fun _ => false) := by
    intro S
    induction S using Finset.induction_on with
    | empty => simp
    | insert a S ha ih =>
      rw [sel_decide_insert, ← ih]
      have hs : decide (a ∈ S) = false := by simpa using ha
      rcases a with _ | a | a
      · exact switch_none hε hx h0 h1 _ hs
      · exact switch_inl hε hx h0 h1 _ a hs
      · exact switch_inr hε hx h0 h1 _ a hs
  have := hall Finset.univ
  simp only [Finset.mem_univ, decide_true] at this
  exact this.symm

end Joint

/-! ## Independence of the perturbation -/

/-- **The cone count does not depend on the perturbation.** -/
theorem exists_lkConeV_wd (h : Disjoint P.carrier Q.carrier) :
    ∃ ε > 0, ∀ c d : Idx P.n Q.n → E3, GeneralPosition c → GeneralPosition d →
      Near P Q ε c → Near P Q ε d → lkConeV P Q c = lkConeV P Q d := by
  obtain ⟨ε, hε, hdisj⟩ := exists_edge_thickenings P Q h
  refine ⟨ε, hε, fun c d hc hd nc nd => ?_⟩
  let T : Fin 3 × Idx P.n Q.n → E3 := fun t => if t.1 = 1 then d t.2 else c t.2
  let pr : Fin 3 → (Fin 3 × Idx P.n Q.n → E3) → Idx P.n Q.n → E3 := fun k t a => t (k, a)
  have cpr : ∀ k, Continuous (pr k) := fun k => continuous_pi fun a => continuous_apply _
  have e0 : pr 0 T = c := by funext a; simp [pr, T]
  have e1 : pr 1 T = d := by funext a; simp [pr, T]
  have e2 : pr 2 T = c := by funext a; simp [pr, T]
  have a0 := (cpr 0).continuousAt (x := T)
  have a1 := (cpr 1).continuousAt (x := T)
  have a2 := (cpr 2).continuousAt (x := T)
  rw [ContinuousAt, e0] at a0
  rw [ContinuousAt, e1] at a1
  rw [ContinuousAt, e2] at a2
  have U : ∀ᶠ t in 𝓝 T,
      (lkConeV P Q (pr 0 t) = lkConeV P Q c ∧ Near P Q ε (pr 0 t)) ∧
      (lkConeV P Q (pr 1 t) = lkConeV P Q d ∧ Near P Q ε (pr 1 t)) ∧ Near P Q ε (pr 2 t) :=
    (a0.eventually ((lkConeV_eventually P Q hc).and ((isOpen_near P Q ε).mem_nhds nc))).and
      ((a1.eventually ((lkConeV_eventually P Q hd).and ((isOpen_near P Q ε).mem_nhds nd))).and
        (a2.eventually ((isOpen_near P Q ε).mem_nhds nc)))
  obtain ⟨t, ⟨⟨l0, n0⟩, ⟨l1, n1⟩, n2⟩, ht⟩ :=
    mem_closure_iff_nhds.1 (dense_generalPosition (ι := Fin 3 × Idx P.n Q.n) T) _ U
  have inj : ∀ k : Fin 3, k ≠ 2 → Function.Injective
      (fun b : Bool × Idx P.n Q.n => ((cond b.1 2 k : Fin 3), b.2)) := by
    intro k hk ⟨b1, a1⟩ ⟨b2, a2⟩ hb
    simp only [Prod.mk.injEq] at hb
    obtain ⟨hb1, rfl⟩ := hb
    cases b1 <;> cases b2 <;> simp_all [eq_comm]
  have j0 := lkConeV_eq_of_joint hdisj (ht.comp (inj 0 (by decide))) n0 n2
  have j1 := lkConeV_eq_of_joint hdisj (ht.comp (inj 1 (by decide))) n1 n2
  change lkConeV P Q (pr 0 t) = lkConeV P Q (pr 2 t) at j0
  change lkConeV P Q (pr 1 t) = lkConeV P Q (pr 2 t) at j1
  rw [← l0, ← l1, j0, j1]

/-- Configurations in general position near `(P, Q)` exist. -/
lemma exists_generic_near {ε : ℝ} (hε : 0 < ε) :
    ∃ c : Idx P.n Q.n → E3, GeneralPosition c ∧ Near P Q ε c := by
  let X : Idx P.n Q.n → E3 := fun a => match a with
    | none => 0
    | some (.inl i) => P.v i
    | some (.inr j) => Q.v j
  have hX : Near P Q ε X := ⟨fun i => by simp [X, hε], fun j => by simp [X, hε]⟩
  obtain ⟨c, hc1, hc2⟩ :=
    mem_closure_iff_nhds.1 (dense_generalPosition X) _ ((isOpen_near P Q ε).mem_nhds hX)
  exact ⟨c, hc2, hc1⟩

/-! ## The linking number -/

open Classical in
/-- **The linking number** of two polygons: the cone count of a perturbation in general
position, close enough to `(P, Q)`; `0` if the polygons meet. -/
noncomputable def lk : ℤ :=
  if h : Disjoint P.carrier Q.carrier then
    lkConeV P Q (exists_generic_near P Q (exists_lkConeV_wd P Q h).choose_spec.1).choose
  else 0

/-- **The defining property of `lk`.** For disjoint polygons, every configuration in general
position close enough to `(P, Q)` has cone count `lk P Q`. -/
theorem lk_spec (h : Disjoint P.carrier Q.carrier) :
    ∃ ε > 0, ∀ c : Idx P.n Q.n → E3, GeneralPosition c → Near P Q ε c → lk P Q = lkConeV P Q c := by
  obtain ⟨hε, hwd⟩ := (exists_lkConeV_wd P Q h).choose_spec
  refine ⟨_, hε, fun c hc nc => ?_⟩
  have hs := (exists_generic_near P Q hε).choose_spec
  rw [lk, dif_pos h]
  exact hwd _ _ hs.1 hc hs.2 nc

end QOU.MathlibExt.PL
