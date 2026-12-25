/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Convex.SimplicialComplex.Basic
import Mathlib.LinearAlgebra.AffineSpace.Independent
import MathlibExt.PolytopeEdges
import MathlibExt.PolytopeFaces

/-!
# The triangulation of a polytope by minimal vertices

Let `P` be the convex hull over `ℚ` of a finite set `S` of extreme points, and let `ℓ` be a function
on the vertices such that every face of `P` has only one vertex where `ℓ` is minimal, its minimal
vertex. This holds for a linear form with different values at the ends of every edge
(`unique_min_of_edges`).

* `existsUnique_triangulation` (Chapoton, arXiv 1301.1844, Proposition 1.2): `P` has one and only
  one triangulation with vertex set `S` such that for every face `F`, every simplex that is maximal
  among the simplices contained in `F` contains the minimal vertex of `F`.
* `value_ne`: `ℓ` takes different values at the vertices of every simplex.
* `printed_condition_fails`: in the printed statement every simplex contained in `F` has to contain
  the minimal vertex. No triangulation has this property if `P` has two vertices, because a vertex
  is a simplex contained in `P`. So the condition is for the maximal simplices.

The simplices are described directly (`Good`): a set `s` of vertices is a simplex exactly when every
non-empty subset `t` of `s` contains the minimal vertex of the smallest face that contains `t`.
-/

set_option autoImplicit false

namespace MathlibExt.MinimalVertexTriangulation

open Finset PolytopeFaces

variable {V : Type*} [AddCommGroup V] [Module ℚ V] {S : Finset V} {ℓ : V → ℚ}

/-- `v` is a vertex in `F` where `ℓ` is minimal. -/
structure IsMin (S : Finset V) (ℓ : V → ℚ) (F : Set V) (v : V) : Prop where
  vertex : v ∈ S
  mem : v ∈ F
  le : ∀ w ∈ S, w ∈ F → ℓ v ≤ ℓ w

omit [AddCommGroup V] [Module ℚ V] in
theorem IsMin.mono {F F' : Set V} {v : V} (h : IsMin S ℓ F v) (hF : F' ⊆ F) (hv : v ∈ F') :
    IsMin S ℓ F' v := ⟨h.vertex, hv, fun w hw hwF => h.le w hw (hF hwF)⟩

/-- Every face has at most one minimal vertex. -/
def UniqueMin (S : Finset V) (ℓ : V → ℚ) : Prop :=
  ∀ F, IsFace S F → ∀ v w, IsMin S ℓ F v → IsMin S ℓ F w → v = w

theorem exists_isMin [DecidableEq V] {F : Set V} (hF : IsFace S F) (hne : F.Nonempty) :
    ∃ v, IsMin S ℓ F v := by
  obtain ⟨p, hp⟩ := hne
  obtain ⟨t, ht, a, h⟩ := exists_rep (hF.1.1 hp)
  obtain ⟨x, hx⟩ := h.nonempty
  have hfin : {v | v ∈ S ∧ v ∈ F}.Finite := S.finite_toSet.subset fun v hv => hv.1
  obtain ⟨v, hv, hmin⟩ := Set.exists_min_image _ ℓ hfin
    ⟨x, ht hx, (hF.mem_iff ht h).1 hp hx⟩
  exact ⟨v, hv.1, hv.2, fun w hw hwF => hmin w ⟨hw, hwF⟩⟩

theorem subset_hull (S : Finset V) : (S : Set V) ⊆ convexHull ℚ (S : Set V) :=
  subset_convexHull ℚ _

theorem isFace_cl_of_subset {t : Finset V} (ht : t ⊆ S) : IsFace S (cl S t) :=
  isFace_cl fun _ hx => subset_hull S (ht hx)

/-! ### The simplices -/

/-- Every non-empty subset contains the minimal vertex of its smallest face. -/
structure Good (S : Finset V) (ℓ : V → ℚ) (s : Finset V) : Prop where
  nonempty : s.Nonempty
  subset : s ⊆ S
  min : ∀ t ⊆ s, t.Nonempty → ∃ v ∈ t, IsMin S ℓ (cl S t) v

theorem Good.mono {s t : Finset V} (h : Good S ℓ s) (ht : t ⊆ s) (hne : t.Nonempty) :
    Good S ℓ t := ⟨hne, ht.trans h.subset, fun u hu => h.min u (hu.trans ht)⟩

theorem cl_singleton_subset (hS : ∀ v ∈ S, v ∈ (convexHull ℚ (S : Set V)).extremePoints ℚ) {v : V}
    (hv : v ∈ S) : cl S {v} ⊆ {v} :=
  cl_subset ⟨isExtreme_singleton.2 (hS v hv), convex_singleton v⟩ Set.Subset.rfl

theorem good_singleton (hS : ∀ v ∈ S, v ∈ (convexHull ℚ (S : Set V)).extremePoints ℚ) {v : V}
    (hv : v ∈ S) : Good S ℓ {v} := by
  refine ⟨singleton_nonempty v, singleton_subset_iff.2 hv, fun t ht hne => ⟨v, ?_, hv, ?_, ?_⟩⟩
  · rw [(subset_singleton_iff.1 ht).resolve_left hne.ne_empty]; exact mem_singleton_self v
  · rw [(subset_singleton_iff.1 ht).resolve_left hne.ne_empty, coe_singleton]
    exact subset_cl S {v} rfl
  · intro w _ hw
    rw [(subset_singleton_iff.1 ht).resolve_left hne.ne_empty, coe_singleton] at hw
    rw [cl_singleton_subset hS hv hw]

variable [DecidableEq V]

theorem good_insert {t : Finset V} (ht : Good S ℓ t) {F : Set V} (hF : IsFace S F) {m : V}
    (hm : IsMin S ℓ F m) (htF : (t : Set V) ⊆ F) : Good S ℓ (insert m t) := by
  refine ⟨insert_nonempty _ _, insert_subset hm.vertex ht.subset, fun u hu hne => ?_⟩
  by_cases hmu : m ∈ u
  · refine ⟨m, hmu, hm.mono (cl_subset hF fun x hx => ?_) (subset_cl S _ hmu)⟩
    rcases mem_insert.1 (hu hx) with rfl | hx
    · exact hm.mem
    · exact htF hx
  · exact ht.min u ((subset_insert_iff_of_notMem hmu).1 hu) hne

/-- The minimal vertex of the smallest face of a simplex is not in the smallest face of the other
vertices. -/
theorem notMem_cl_erase (hℓ : UniqueMin S ℓ) {s : Finset V} (hs : Good S ℓ s) {m : V}
    (hm : IsMin S ℓ (cl S s) m) (hne : (s.erase m).Nonempty) : m ∉ cl S (s.erase m : Finset V) := by
  intro h
  have h1 : ((s.erase m : Finset V) : Set V) ⊆ s := erase_subset _ _
  obtain ⟨u, hu, hu'⟩ := hs.min _ (erase_subset _ _) hne
  have h2 := hℓ _ (isFace_cl_of_subset ((erase_subset _ _).trans hs.subset)) u m hu'
    (hm.mono (cl_mono S h1) h)
  exact (mem_erase.1 hu).1 h2

theorem weight_le (hℓ : UniqueMin S ℓ) {s t : Finset V} {a b : V → ℚ} {p m : V} (hs : Good S ℓ s)
    (ht : t ⊆ S) (ha : Rep s a p) (hb : Rep t b p) (hm : IsMin S ℓ (cl S s) m) (hms : m ∈ s)
    (hmt : m ∈ t) (h1 : a m < 1) (h2 : b m < 1) : b m ≤ a m := by
  by_contra hlt
  have hlt := not_le.1 hlt
  have h3 := ha.erase hms h1
  have h4 := hb.erase hmt h2
  have hsS := (erase_subset m s).trans hs.subset
  have hF := isFace_cl_of_subset hsS
  have h5 := (hF.mem_iff hsS h3).2 (subset_cl S _)
  have h0 : 0 < (1 - a m)⁻¹ := inv_pos.2 (sub_pos.2 h1)
  refine notMem_cl_erase hℓ hs hm h3.nonempty (hF.1.2 (subset_hull S hm.vertex)
    (h4.mem_hull ((erase_subset _ _).trans ht)) h5
    ⟨(1 - a m)⁻¹ * (b m - a m), (1 - a m)⁻¹ * (1 - b m), mul_pos h0 (sub_pos.2 hlt),
      mul_pos h0 (sub_pos.2 h2), ?_, ?_⟩)
  · rw [← mul_add, sub_add_sub_comm, add_comm (b m), add_sub_add_right_eq_sub,
      inv_mul_cancel₀ (sub_pos.2 h1).ne']
  · rw [mul_smul _ (1 - b m), smul_smul (1 - b m), mul_inv_cancel₀ (sub_pos.2 h2).ne', one_smul]
    module

/-- **A point has only one representation by a simplex.** -/
theorem rep_unique (hS : ∀ v ∈ S, v ∈ (convexHull ℚ (S : Set V)).extremePoints ℚ)
    (hℓ : UniqueMin S ℓ) : ∀ (n : ℕ) (s t : Finset V) (a b : V → ℚ) (p : V), s.card = n →
      Good S ℓ s → Good S ℓ t → Rep s a p → Rep t b p → s = t ∧ ∀ v ∈ s, a v = b v := by
  have hsingle : ∀ {s t : Finset V} {a b : V → ℚ} {p m : V}, Good S ℓ s → Good S ℓ t → Rep s a p →
      Rep t b p → m ∈ s → a m = 1 → s = t ∧ ∀ v ∈ s, a v = b v := by
    intro s t a b p m hs ht ha hb hm h1
    obtain ⟨rfl, rfl⟩ := ha.eq_singleton hm h1
    have h2 : IsFace S {p} := ⟨isExtreme_singleton.2 (hS p (hs.subset hm)), convex_singleton p⟩
    have h3 : t = {p} := (subset_singleton_iff.1 (by
      have := (h2.mem_iff ht.subset hb).1 rfl
      exact_mod_cast this)).resolve_left ht.nonempty.ne_empty
    refine ⟨h3.symm, fun v hv => ?_⟩
    obtain rfl := mem_singleton.1 hv
    have h4 := hb.sum
    rw [h3, sum_singleton] at h4
    rw [h1, h4]
  intro n
  induction n with
  | zero => intro s t a b p hn hs; exact absurd (card_eq_zero.1 hn) hs.nonempty.ne_empty
  | succ n ih =>
    intro s t a b p hn hs ht ha hb
    obtain ⟨m, hms, hm⟩ := hs.min s Subset.rfl hs.nonempty
    obtain ⟨m', hmt, hm'⟩ := ht.min t Subset.rfl ht.nonempty
    have hcl : cl S (s : Set V) = cl S t := by
      rw [← cl_rep hs.subset ha, ← cl_rep ht.subset hb]
    obtain rfl : m = m' := hℓ _ (isFace_cl_of_subset hs.subset) _ _ hm (hcl ▸ hm')
    rcases (ha.le_one hms).eq_or_lt with h1 | h1
    · exact hsingle hs ht ha hb hms h1
    rcases (hb.le_one hmt).eq_or_lt with h2 | h2
    · obtain ⟨h3, h4⟩ := hsingle ht hs hb ha hmt h2
      exact ⟨h3.symm, fun v hv => (h4 v (h3 ▸ hv)).symm⟩
    have hab : a m = b m := le_antisymm (weight_le hℓ ht hs.subset hb ha hm' hmt hms h2 h1)
      (weight_le hℓ hs ht.subset ha hb hm hms hmt h1 h2)
    have h3 := ha.erase hms h1
    have h4 := hb.erase hmt h2
    rw [← hab] at h4
    obtain ⟨h5, h6⟩ := ih _ _ _ _ _ (by rw [card_erase_of_mem hms, hn]; rfl)
      (hs.mono (erase_subset _ _) h3.nonempty) (ht.mono (erase_subset _ _) h4.nonempty) h3 h4
    refine ⟨by rw [← insert_erase hms, h5, insert_erase hmt], fun v hv => ?_⟩
    by_cases hvm : v = m
    · rw [hvm, hab]
    · exact mul_left_cancel₀ (inv_ne_zero (sub_pos.2 h1).ne') (h6 v (mem_erase.2 ⟨hvm, hv⟩))

/-- **Every point has a representation by a simplex.** -/
theorem exists_good_rep (hS : ∀ v ∈ S, v ∈ (convexHull ℚ (S : Set V)).extremePoints ℚ) :
    ∀ (n : ℕ) (p : V), p ∈ convexHull ℚ (S : Set V) → ((S : Set V) ∩ cl S {p}).ncard = n →
      ∃ s a, Good S ℓ s ∧ Rep s a p := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro p hp hn
    have hF : IsFace S (cl S {p}) := isFace_cl (Set.singleton_subset_iff.2 hp)
    have hpF : p ∈ cl S {p} := subset_cl S _ rfl
    obtain ⟨m, hm⟩ := exists_isMin (ℓ := ℓ) hF ⟨p, hpF⟩
    by_cases hpm : p = m
    · exact ⟨{m}, fun _ => 1, good_singleton hS hm.vertex,
        ⟨fun _ _ => one_pos, sum_singleton _ _, by rw [sum_singleton, one_smul, hpm]⟩⟩
    obtain ⟨τ, h1, hy, hlast⟩ := exists_last hp hpm
    have h0 : 0 < τ := one_pos.trans_le h1
    set y := m + τ • (p - m) with hydef
    have hpy : (1 - τ⁻¹) • m + τ⁻¹ • y = p := by
      rw [hydef, smul_add, smul_smul, inv_mul_cancel₀ h0.ne']; module
    have hmy : m ∉ cl S {y} := fun h => by
      obtain ⟨ε, hε, h2⟩ := exists_beyond hy h
      have h3 : y + ε • (y - m) = m + (τ + ε * τ) • (p - m) := by rw [hydef]; module
      have h4 := hlast _ (h3 ▸ h2)
      have := mul_pos hε h0
      linarith
    rcases h1.eq_or_lt with h2 | h2
    · refine absurd ?_ hmy
      have : y = p := by rw [hydef, ← h2, one_smul]; abel
      rw [this]; exact hm.mem
    have h3 : τ⁻¹ < 1 := inv_lt_one_of_one_lt₀ h2
    have hyF : y ∈ cl S {p} := hF.1.2 hy (subset_hull S hm.vertex) hpF
      ⟨τ⁻¹, 1 - τ⁻¹, inv_pos.2 h0, sub_pos.2 h3, by ring, by rw [add_comm]; exact hpy⟩
    have hsub : cl S {y} ⊆ cl S {p} := cl_subset hF (Set.singleton_subset_iff.2 hyF)
    have hcard : ((S : Set V) ∩ cl S {y}).ncard < n := by
      rw [← hn]
      refine Set.ncard_lt_ncard ⟨Set.inter_subset_inter_right _ hsub, fun h => ?_⟩
        (S.finite_toSet.inter_of_left _)
      exact hmy (h ⟨hm.vertex, hm.mem⟩).2
    obtain ⟨t, b, ht, hb⟩ := ih _ hcard y hy rfl
    have htF : (t : Set V) ⊆ cl S {p} := (hF.mem_iff ht.subset hb).1 hyF
    obtain ⟨b', hb'⟩ := hb.add_weight (x := m) (sub_pos.2 h3) (sub_lt_self 1 (inv_pos.2 h0))
    rw [sub_sub_cancel, hpy] at hb'
    exact ⟨_, b', good_insert ht hF hm htF, hb'⟩

/-! ### Affine independence and representations -/

omit [DecidableEq V] in
theorem barycenter {s : Finset V} (hs : s.Nonempty) :
    Rep s (fun _ => (s.card : ℚ)⁻¹) (∑ v ∈ s, (s.card : ℚ)⁻¹ • v) := by
  have h : (0 : ℚ) < s.card := by exact_mod_cast hs.card_pos
  exact ⟨fun _ _ => inv_pos.2 h, by rw [sum_const, nsmul_eq_mul, mul_inv_cancel₀ h.ne'], rfl⟩

theorem affineIndependent_of_good
    (hS : ∀ v ∈ S, v ∈ (convexHull ℚ (S : Set V)).extremePoints ℚ) (hℓ : UniqueMin S ℓ)
    {s : Finset V} (hs : Good S ℓ s) : AffineIndependent ℚ ((↑) : s → V) := by
  rw [affineIndependent_iff_of_fintype]
  intro w hw0 hw1
  rw [weightedVSub_eq_linear_combination _ hw0] at hw1
  let W : V → ℚ := fun v => if h : v ∈ s then w ⟨v, h⟩ else 0
  have hW : ∀ i : s, W i = w i := fun i => dif_pos i.2
  have h0 : ∑ v ∈ s, W v = 0 := by
    rw [← sum_coe_sort s W, sum_congr rfl fun i _ => hW i]; exact hw0
  have h1 : ∑ v ∈ s, W v • v = 0 := by
    rw [← sum_coe_sort s fun v => W v • v, sum_congr rfl fun i _ => by rw [hW i]]; exact hw1
  -- two representations of the barycentre
  set B := 1 + ∑ v ∈ s, |W v|
  have hB : 0 < B := add_pos_of_pos_of_nonneg one_pos (sum_nonneg fun _ _ => abs_nonneg _)
  have hn : (0 : ℚ) < s.card := by exact_mod_cast hs.nonempty.card_pos
  have hc : 0 < ((s.card : ℚ) * B)⁻¹ := inv_pos.2 (mul_pos hn hB)
  have hc1 : ((s.card : ℚ) * B)⁻¹ * (s.card * B) = 1 := inv_mul_cancel₀ (mul_pos hn hB).ne'
  set c := ((s.card : ℚ) * B)⁻¹
  have ha : Rep s (fun _ => c * B) (∑ v ∈ s, (c * B) • v) :=
    ⟨fun _ _ => mul_pos hc hB, by rw [sum_const, nsmul_eq_mul]; linear_combination hc1, rfl⟩
  have hb : Rep s (fun v => c * B + c * W v) (∑ v ∈ s, (c * B) • v) := by
    refine ⟨fun v hv => ?_, ?_, ?_⟩
    · have h2 := single_le_sum (f := fun v => |W v|) (fun _ _ => abs_nonneg _) hv
      have h3 := neg_abs_le (W v)
      (try dsimp only at h2)
      rw [← mul_add]
      exact mul_pos hc (by linarith)
    · rw [sum_add_distrib, ← mul_sum (f := W), h0, mul_zero, add_zero]; exact ha.sum
    · simp_rw [add_smul, mul_smul c (W _)]
      rw [sum_add_distrib, ← smul_sum (f := fun v => W v • v), h1, smul_zero, add_zero]
  intro i
  have h2 := (rep_unique hS hℓ _ s s _ _ _ rfl hs hs ha hb).2 i i.2
  have h3 : c * W i = 0 := by linear_combination -h2
  rw [← hW i]
  exact (mul_eq_zero.1 h3).resolve_left hc.ne'

/-- In an affinely independent set the points with positive weight are determined. -/
theorem subset_of_rep {s u t : Finset V} (hs : AffineIndependent ℚ ((↑) : s → V)) (hu : u ⊆ s)
    (ht : t ⊆ s) {a b : V → ℚ} {p : V} (ha : Rep u a p) (hb : Rep t b p) : t ⊆ u := by
  intro x hx
  by_contra hxu
  let W : V → ℚ := fun v => (if v ∈ t then b v else 0) - if v ∈ u then a v else 0
  have h0 : ∑ v ∈ s, W v = 0 := by
    rw [sum_sub_distrib, sum_ite_mem, sum_ite_mem, inter_eq_right.2 hu, inter_eq_right.2 ht, ha.sum,
      hb.sum, sub_self]
  have h1 : ∑ v ∈ s, W v • v = 0 := by
    simp only [W, sub_smul, ite_smul, zero_smul]
    rw [sum_sub_distrib, sum_ite_mem, sum_ite_mem, inter_eq_right.2 hu, inter_eq_right.2 ht, ha.eq,
      hb.eq, sub_self]
  have h2 := hs.eq_zero_of_sum_eq_zero (s := univ) (w := fun i : s => W i)
    (by rw [sum_coe_sort s W]; exact h0) (by rw [sum_coe_sort s fun v => W v • v]; exact h1)
    ⟨x, ht hx⟩ (mem_univ _)
  simp only [W, if_pos hx, if_neg hxu, sub_zero] at h2
  exact (hb.pos x hx).ne' h2

/-! ### The triangulation -/

/-- The simplicial complex of the good sets. -/
def complex (hS : ∀ v ∈ S, v ∈ (convexHull ℚ (S : Set V)).extremePoints ℚ) (hℓ : UniqueMin S ℓ) :
    Geometry.SimplicialComplex ℚ V where
  faces := {s | Good S ℓ s}
  empty_notMem := fun h => not_nonempty_empty h.nonempty
  indep := fun hs => affineIndependent_of_good hS hℓ hs
  down_closed := fun hs ht hne => hs.mono ht (nonempty_iff_ne_empty.2 hne)
  inter_subset_convexHull := by
    rintro s t hs ht p ⟨hps, hpt⟩
    obtain ⟨s', hs', a, ha⟩ := exists_rep hps
    obtain ⟨t', ht', b, hb⟩ := exists_rep hpt
    obtain ⟨rfl, -⟩ := rep_unique hS hℓ _ s' t' a b p rfl (hs.mono hs' ha.nonempty)
      (ht.mono ht' hb.nonempty) ha hb
    rw [← coe_inter]
    exact ha.mem_hull (subset_inter hs' ht')

/-- For every face `F`, every simplex that is maximal among the simplices in `F` contains the
minimal vertex of `F`. -/
def ContainsMin (S : Finset V) (ℓ : V → ℚ) (K : Geometry.SimplicialComplex ℚ V) : Prop :=
  ∀ F, IsFace S F → ∀ m, IsMin S ℓ F m → ∀ s ∈ K.faces, (s : Set V) ⊆ F →
    (∀ t ∈ K.faces, (t : Set V) ⊆ F → s ⊆ t → s = t) → m ∈ s

theorem complex_spec (hS : ∀ v ∈ S, v ∈ (convexHull ℚ (S : Set V)).extremePoints ℚ)
    (hℓ : UniqueMin S ℓ) : (complex hS hℓ).space = convexHull ℚ (S : Set V) ∧
      (complex hS hℓ).vertices = S ∧ ContainsMin S ℓ (complex hS hℓ) := by
  refine ⟨?_, ?_, fun F hF m hm s hs hsF hmax => ?_⟩
  · ext p
    rw [Geometry.SimplicialComplex.mem_space_iff]
    constructor
    · rintro ⟨s, hs, hp⟩
      exact convexHull_mono (coe_subset.2 (show Good S ℓ s from hs).subset) hp
    · intro hp
      obtain ⟨s, a, hs, h⟩ := exists_good_rep hS _ p hp rfl
      exact ⟨s, hs, h.mem_hull Subset.rfl⟩
  · ext v
    exact ⟨fun h => (show Good S ℓ {v} from h).subset (mem_singleton_self v),
      fun h => good_singleton hS h⟩
  · have h1 : Good S ℓ (insert m s) := good_insert hs hF hm hsF
    rw [hmax _ h1 (by rw [coe_insert]; exact Set.insert_subset hm.mem hsF) (subset_insert _ _)]
    exact mem_insert_self _ _

variable {K : Geometry.SimplicialComplex ℚ V}

omit [DecidableEq V] in
theorem subset_of_mem (hK : K.vertices = S) {s : Finset V} (hs : s ∈ K.faces) : s ⊆ S :=
  fun v hv => by
    have h : v ∈ K.vertices :=
      K.down_closed hs (singleton_subset_iff.2 hv) (singleton_ne_empty v)
    rw [hK] at h; exact h

omit [DecidableEq V] in
/-- Every simplex in a face is in a simplex of the face that contains the minimal vertex. -/
theorem exists_mem_min (hK : K.vertices = S) (hmin : ContainsMin S ℓ K) {F : Set V}
    (hF : IsFace S F) {m : V} (hm : IsMin S ℓ F m) {s : Finset V} (hs : s ∈ K.faces)
    (hsF : (s : Set V) ⊆ F) : ∃ t ∈ K.faces, s ⊆ t ∧ (t : Set V) ⊆ F ∧ m ∈ t := by
  have hfin : {t | t ∈ K.faces ∧ s ⊆ t ∧ (t : Set V) ⊆ F}.Finite :=
    S.powerset.finite_toSet.subset fun t ht => mem_powerset.2 (subset_of_mem hK ht.1)
  obtain ⟨t, ⟨ht, hst, htF⟩, hmax⟩ := Set.exists_max_image _ card hfin ⟨s, hs, Subset.rfl, hsF⟩
  exact ⟨t, ht, hst, htF, hmin F hF m hm t ht htF fun t' ht' ht'F htt' =>
    eq_of_subset_of_card_le htt' (hmax t' ⟨ht', hst.trans htt', ht'F⟩)⟩

/-- The simplices of a triangulation with the property are good. -/
theorem good_of_mem (hspace : K.space = convexHull ℚ (S : Set V)) (hK : K.vertices = S)
    (hmin : ContainsMin S ℓ K) {s : Finset V} (hs : s ∈ K.faces) : Good S ℓ s := by
  refine ⟨K.nonempty_of_mem_faces hs, subset_of_mem hK hs, fun t ht hne => ?_⟩
  have htK : t ∈ K.faces := K.down_closed hs ht hne.ne_empty
  have htS := subset_of_mem hK htK
  have hF := isFace_cl_of_subset htS
  obtain ⟨m, hm⟩ := exists_isMin (ℓ := ℓ) hF ((coe_nonempty.2 hne).mono (subset_cl S _))
  refine ⟨m, by_contra fun hmt => ?_, hm⟩
  have hp := barycenter hne
  set p := ∑ v ∈ t, (t.card : ℚ)⁻¹ • v
  have hpF : p ∈ cl S t := (hF.mem_iff htS hp).2 (subset_cl S _)
  -- a point beyond `p`, seen from `m`
  obtain ⟨ε, hε, hy⟩ := exists_beyond (hp.mem_hull htS) (cl_rep htS hp ▸ hm.mem)
  set y := p + ε • (p - m) with hydef
  have h1 : 0 < 1 + ε := by linarith
  have hc : (1 + ε)⁻¹ * (1 + ε) = 1 := inv_mul_cancel₀ h1.ne'
  have hc0 : 0 < (1 + ε)⁻¹ := inv_pos.2 h1
  set c := (1 + ε)⁻¹
  have hcε : 1 - c = c * ε := by linear_combination -hc
  have hpy : (1 - c) • m + c • y = p := by
    have h2 : (1 - c) • m + c • y = (1 - c - c * ε) • m + (c * (1 + ε)) • p := by
      rw [hydef]; module
    rw [h2, hc, hcε, sub_self, zero_smul, zero_add, one_smul]
  have hc1 : 0 < 1 - c := hcε ▸ mul_pos hc0 hε
  have hyF : y ∈ cl S t := hF.1.2 hy (subset_hull S hm.vertex) hpF
    ⟨c, 1 - c, hc0, hc1, by ring, by rw [add_comm]; exact hpy⟩
  obtain ⟨t₁, ht₁, hyt⟩ := Geometry.SimplicialComplex.mem_space_iff.1 (hspace ▸ hy)
  obtain ⟨t₂, ht₂, b, hb⟩ := exists_rep hyt
  have ht₂K := K.down_closed ht₁ ht₂ hb.nonempty.ne_empty
  obtain ⟨t₃, ht₃, h23, h3F, hm3⟩ := exists_mem_min hK hmin hF hm ht₂K
    ((hF.mem_iff (subset_of_mem hK ht₂K) hb).1 hyF)
  obtain ⟨b', hb'⟩ := hb.add_weight (x := m) hc1 (sub_lt_self 1 hc0)
  rw [sub_sub_cancel, hpy] at hb'
  have h3 : insert m t₂ ⊆ t₃ := insert_subset hm3 h23
  have h4 : p ∈ convexHull ℚ ((t₃ ∩ t : Finset V) : Set V) := by
    rw [coe_inter]
    exact K.inter_subset_convexHull ht₃ htK ⟨hb'.mem_hull h3, hp.mem_hull Subset.rfl⟩
  obtain ⟨u, hu, a, ha⟩ := exists_rep h4
  have h5 := subset_of_rep (K.indep ht₃) (hu.trans inter_subset_left) h3 ha hb'
  exact hmt (mem_inter.1 (hu (h5 (mem_insert_self _ _)))).2

/-- **Chapoton, Proposition 1.2.** The polytope has one and only one triangulation, with vertices
the vertices of the polytope, such that for every face `F` every maximal simplex in `F` contains the
minimal vertex of `F`. -/
theorem existsUnique_triangulation
    (hS : ∀ v ∈ S, v ∈ (convexHull ℚ (S : Set V)).extremePoints ℚ) (hℓ : UniqueMin S ℓ) :
    ∃! K : Geometry.SimplicialComplex ℚ V, K.space = convexHull ℚ (S : Set V) ∧ K.vertices = S ∧
      ContainsMin S ℓ K := by
  refine ⟨complex hS hℓ, complex_spec hS hℓ, fun K ⟨h1, h2, h3⟩ => ?_⟩
  refine Geometry.SimplicialComplex.ext (Set.ext fun s => ⟨fun hs => good_of_mem h1 h2 h3 hs,
    fun hs => ?_⟩)
  have hs : Good S ℓ s := hs
  have hp := barycenter hs.nonempty
  have hpK := hp.mem_hull hs.subset
  rw [← h1] at hpK
  obtain ⟨t, ht, hpt⟩ := Geometry.SimplicialComplex.mem_space_iff.1 hpK
  obtain ⟨t', ht', b, hb⟩ := exists_rep hpt
  have ht'K := K.down_closed ht ht' hb.nonempty.ne_empty
  obtain ⟨rfl, -⟩ := rep_unique hS hℓ _ s t' _ b _ rfl hs (good_of_mem h1 h2 h3 ht'K) hp hb
  exact ht'K

/-- In this triangulation `ℓ` takes different values at the ends of every edge of every simplex. -/
theorem value_ne (hℓ : UniqueMin S ℓ) (hspace : K.space = convexHull ℚ (S : Set V))
    (hK : K.vertices = S) (hmin : ContainsMin S ℓ K) {s : Finset V} (hs : s ∈ K.faces) {x y : V}
    (hx : x ∈ s) (hy : y ∈ s) (hxy : x ≠ y) : ℓ x ≠ ℓ y := by
  intro he
  have hg := good_of_mem hspace hK hmin hs
  have hsub : ({x, y} : Finset V) ⊆ s := insert_subset hx (singleton_subset_iff.2 hy)
  have hF := isFace_cl_of_subset (hsub.trans hg.subset)
  have hxF : x ∈ cl S ({x, y} : Finset V) := subset_cl S _ (by simp)
  have hyF : y ∈ cl S ({x, y} : Finset V) := subset_cl S _ (by simp)
  obtain ⟨v, hv, hm⟩ := hg.min _ hsub (insert_nonempty _ _)
  have hval : ℓ v = ℓ x := by
    rcases mem_insert.1 hv with rfl | hv
    · rfl
    · rw [mem_singleton.1 hv, he]
  have h1 : IsMin S ℓ (cl S ({x, y} : Finset V)) x :=
    ⟨hg.subset hx, hxF, fun w hw hwF => hval ▸ hm.le w hw hwF⟩
  have h2 : IsMin S ℓ (cl S ({x, y} : Finset V)) y :=
    ⟨hg.subset hy, hyF, fun w hw hwF => he ▸ hval ▸ hm.le w hw hwF⟩
  exact hxy (hℓ _ hF _ _ h1 h2)

/-- If all simplices in a face, and not only the maximal ones, had to contain the minimal vertex of
the face, a polytope with two vertices would have no such triangulation. -/
theorem printed_condition_fails {x y : V} (hx : x ∈ S) (hy : y ∈ S) (hxy : x ≠ y)
    (K : Geometry.SimplicialComplex ℚ V) (hK : K.vertices = S) :
    ¬ ∀ F, IsFace S F → ∀ m, IsMin S ℓ F m → ∀ s ∈ K.faces, (s : Set V) ⊆ F → m ∈ s := by
  intro h
  have hF := isFace_self S
  obtain ⟨m, hm⟩ := exists_isMin (ℓ := ℓ) hF ⟨x, subset_hull S hx⟩
  have h1 : ∀ v ∈ S, m = v := fun v hv => by
    have hvK : v ∈ K.vertices := by rw [hK]; exact hv
    exact mem_singleton.1 (h _ hF m hm {v} hvK (by
      rw [coe_singleton]; exact Set.singleton_subset_iff.2 (subset_hull S hv)))
  exact hxy ((h1 x hx).symm.trans (h1 y hy))

/-! ### Linear forms -/

omit [AddCommGroup V] [Module ℚ V] [DecidableEq V] in
theorem sum_equivFin {M : Type*} [AddCommMonoid M] (f : V → M) :
    ∑ x ∈ S, f x = ∑ k, f (S.equivFin.symm k : S) := by
  rw [← sum_coe_sort]; exact (Equiv.sum_comp S.equivFin.symm fun x : S => f x).symm

/-- **Generic linear forms have unique minimal vertices.** If a linear form takes different values
at the ends of every edge, every face has only one minimal vertex. -/
theorem unique_min_of_edges (hS : ∀ v ∈ S, v ∈ (convexHull ℚ (S : Set V)).extremePoints ℚ)
    (φ : V →ₗ[ℚ] ℚ) (hφ : ∀ x ∈ S, ∀ y ∈ S, x ≠ y →
      IsExtreme ℚ (convexHull ℚ (S : Set V)) (segment ℚ x y) → φ x ≠ φ y) : UniqueMin S φ := by
  intro F hF v w hv hw
  by_contra hne
  have hvw : φ w = φ v := le_antisymm (hw.le v hv.vertex hv.mem) (hv.le w hw.vertex hw.mem)
  have hlow : ∀ x ∈ F, φ v ≤ φ x := fun x hx => by
    obtain ⟨s, hs, a, h⟩ := exists_rep (hF.1.1 hx)
    have hsF := (hF.mem_iff hs h).1 hx
    rw [← h.eq, map_sum, ← one_mul (φ v), ← h.sum, sum_mul]
    refine sum_le_sum fun y hy => ?_
    rw [map_smul, smul_eq_mul]
    exact mul_le_mul_of_nonneg_left (hv.le y (hs hy) (hsF hy)) (h.pos y hy).le
  -- the part of the face where the form is minimal is a face
  have hG : IsFace S {x | x ∈ F ∧ φ x = φ v} := by
    refine ⟨⟨fun x hx => hF.1.1 hx.1, ?_⟩, ?_⟩
    · rintro x hx y hy z ⟨hz, hzv⟩ hxy
      have hxF := hF.1.2 hx hy hz hxy
      have hyF := hF.1.right_mem_of_mem_openSegment hx hy hz hxy
      obtain ⟨a, b, ha, hb, hab, rfl⟩ := hxy
      refine ⟨hxF, le_antisymm ?_ (hlow x hxF)⟩
      rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul] at hzv
      have h1 := mul_le_mul_of_nonneg_left (hlow y hyF) hb.le
      have h2 : a * φ x ≤ a * φ v := by
        have h3 : a * φ v + b * φ v = φ v := by rw [← add_mul, hab, one_mul]
        linarith
      exact le_of_mul_le_mul_left h2 ha
    · rintro x ⟨hx, hxv⟩ y ⟨hy, hyv⟩ a b ha hb hab
      refine ⟨hF.2 hx hy ha hb hab, ?_⟩
      rw [map_add, map_smul, map_smul, hxv, hyv, ← add_smul, hab, one_smul]
  -- the edges at `v`
  let q : Fin S.card → V := fun i => (S.equivFin.symm i : S)
  have hqS : ∀ i, q i ∈ S := fun i => (S.equivFin.symm i).2
  have hrange : Set.range q = S := by
    ext x
    refine ⟨?_, fun hx => ⟨S.equivFin ⟨x, hx⟩, ?_⟩⟩
    · rintro ⟨i, rfl⟩; exact hqS i
    · simp only [q, Equiv.symm_apply_apply]
  have hhull : PolytopeEdges.hull q = convexHull ℚ (S : Set V) := by rw [PolytopeEdges.hull, hrange]
  have hq : Function.Injective q := Subtype.val_injective.comp S.equivFin.symm.injective
  obtain ⟨i, rfl⟩ : v ∈ Set.range q := by rw [hrange]; exact hv.vertex
  obtain ⟨j, rfl⟩ : w ∈ Set.range q := by rw [hrange]; exact hw.vertex
  have hji : j ≠ i := fun h => hne (by rw [h])
  obtain ⟨a, ha0, ha1, ha⟩ := PolytopeEdges.exists_edge_comb hq
    (fun k => by rw [hhull]; exact hS _ (hqS k)) i (x := PolytopeEdges.diff q i j)
    ⟨PolytopeEdges.e j, fun k => by
      rw [PolytopeEdges.e]; by_cases hk : k = j
      · subst hk; simp
      · simp [hk], PolytopeEdges.comb_single _ _⟩
  obtain ⟨k, hk⟩ : ∃ k, 0 < a k := by
    by_contra h
    push_neg at h
    refine hne ?_
    rw [LexMinimalCone.comb, sum_eq_zero fun k _ => by
      rw [le_antisymm (h k) (ha0 k), zero_smul]] at ha
    exact (sub_eq_zero.1 ha.symm).symm
  have hedge : PolytopeEdges.IsEdge q i k := by_contra fun h => hk.ne' (ha1 k h)
  -- a point of the face, with a positive weight at the other end of this edge
  set B := 1 + ∑ k, a k
  have hB : 1 ≤ B := le_add_of_nonneg_right (sum_nonneg fun k _ => ha0 k)
  have hB0 : 0 < B⁻¹ := inv_pos.2 (one_pos.trans_le hB)
  have hB1 : B⁻¹ * B = 1 := inv_mul_cancel₀ (one_pos.trans_le hB).ne'
  let b : V → ℚ := fun x => if h : x ∈ S then
    B⁻¹ * (PolytopeEdges.e i (S.equivFin ⟨x, h⟩) + a (S.equivFin ⟨x, h⟩)) else 0
  have hb : ∀ k, b (q k) = B⁻¹ * (PolytopeEdges.e i k + a k) := fun k => by
    simp only [b, dif_pos (hqS k)]
    have h1 : S.equivFin ⟨q k, hqS k⟩ = k := S.equivFin.apply_symm_apply k
    rw [h1]
  have he : ∀ k, 0 ≤ PolytopeEdges.e i k := fun k => by
    by_cases h : k = i
    · rw [h, PolytopeEdges.e_same]; exact zero_le_one
    · rw [PolytopeEdges.e_ne h]
  have hz : (1 - B⁻¹) • q i + B⁻¹ • q j ∈ {x | x ∈ F ∧ φ x = φ (q i)} :=
    hG.2 ⟨hv.mem, rfl⟩ ⟨hw.mem, hvw⟩ (sub_nonneg.2 (inv_le_one_of_one_le₀ hB)) hB0.le
      (sub_add_cancel _ _)
  have hrep := exists_rep_of_nonneg (s := S) (a := b) (p := (1 - B⁻¹) • q i + B⁻¹ • q j)
    (fun x hx => by
      obtain ⟨k, rfl⟩ : x ∈ Set.range q := by rw [hrange]; exact hx
      rw [hb]; exact mul_nonneg hB0.le (add_nonneg (he k) (ha0 k)))
    (by
      rw [sum_equivFin]
      change ∑ k, b (q k) = 1
      simp_rw [hb]
      rw [← mul_sum, sum_add_distrib, PolytopeEdges.sum_e]; exact hB1)
    (by
      rw [sum_equivFin fun x => b x • x]
      change ∑ k, b (q k) • q k = _
      simp_rw [hb, mul_smul, add_smul]
      rw [← smul_sum, sum_add_distrib]
      have h1 : ∑ k, PolytopeEdges.e i k • q k = q i := PolytopeEdges.comb_single q i
      have h2 : ∑ k, a k • q k = PolytopeEdges.diff q i j + (∑ k, a k) • q i := by
        rw [← ha, PolytopeEdges.comb_diff, sub_add_cancel]; rfl
      have h3 : (∑ k, a k) = B - 1 := by simp only [B]; ring
      rw [h1, h2, h3, PolytopeEdges.diff]
      have h4 : B⁻¹ • (q i + (q j - q i + (B - 1) • q i)) =
          (B⁻¹ * B - B⁻¹) • q i + B⁻¹ • q j := by module
      rw [h4, hB1])
  have hkG := (hG.mem_iff (filter_subset _ _) hrep).1 hz (show q k ∈ _ from
    mem_coe.2 (mem_filter.2 ⟨hqS k, by
      rw [hb]; exact mul_pos hB0 (add_pos_of_nonneg_of_pos (he k) hk)⟩))
  exact hφ _ (hqS i) _ (hqS k) (hq.ne hedge.1) (hhull ▸ hedge.2) hkG.2.symm

end MathlibExt.MinimalVertexTriangulation
