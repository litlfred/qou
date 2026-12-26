/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.Basic
import BraidKnotOctonion.Topology.PL.ConnectedSum.Loosen
import BraidKnotOctonion.Topology.PL.ConnectedSum.Corner
import BraidKnotOctonion.Topology.PL.ConnectedSum.CarryTriangle

set_option autoImplicit false

/-!
# A split link is a small arc on its second summand

Let a plane split `M` into `M₁` and `M₂` (`PlaneSplit`). Then `M` is Δ-equivalent to `M₂` with the
arc of `M₁` inserted on the edge `(p, q)`, as small as we like (`PlaneSplit.hosts`).

1. `ArcSplit.exists_near` : a vertex on the first edge, close to `p`.
2. `ArcSplit.exists_pull` : the first end of the arc is pulled from `p` to a point inside `[p, q]`.
   For the last end this is applied to the reversed link.
3. `ArcSplit.carries` : the arc is contracted to its first end.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set AffineMap Metric PolygonalLink

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {n : ℕ} {X : PolygonalLink ℝ E} {R : Set (E × E)} {s t : Fin n → E} {p q : E}
  {φ : E →ₗ[ℝ] ℝ} {c : ℝ}

/-- `K` is the arc closed by the segment from its end to its start. -/
def IsClosedArc (K : PolygonalLink ℝ E) (s t : Fin n → E) (p q : E) : Prop :=
  K.dedges = insert (q, p) (edgeSet s t)

lemma ArcSplit.exists_closed (h : ArcSplit X R s t p q φ c) :
    ∃ K : PolygonalLink ℝ E, IsClosedArc K s t p q := by
  obtain ⟨K, hK⟩ := h.sys.exists_link
  exact ⟨K, hK.trans (IsTangle.edgeSet_closed s t p q)⟩

/-- A homothety moves every point on a straight line as its ratio goes from `1` to `κ`. -/
lemma straight_homothety (q x : E) (κ : ℝ) :
    Straight fun θ => homothety q (1 - θ.1 * (1 - κ)) x := by
  refine ⟨x, (1 - κ) • (q - x), fun θ => ?_⟩
  simp only [homothety_apply, vsub_eq_sub, vadd_eq_add]
  module

lemma ratio_mem {κ : ℝ} (hκ : 0 < κ) (hκ1 : κ ≤ 1) (θ : unitInterval) :
    κ ≤ 1 - θ.1 * (1 - κ) ∧ 1 - θ.1 * (1 - κ) ≤ 1 := by
  obtain ⟨θ, h0, h1⟩ := θ
  constructor <;> simp only <;> nlinarith

lemma homothety_one_apply (q x : E) : homothety q (1 : ℝ) x = x := by simp

/-- **The closed arc does not change under a homothety.** -/
theorem IsTangle.closed_homothety (h : IsTangle s t p q) (z : E) {κ : ℝ} (hκ : 0 < κ)
    (hκ1 : κ ≤ 1) {K K' : PolygonalLink ℝ E} (hK : IsClosedArc K s t p q)
    (hK' : IsClosedArc K' (fun i => homothety z κ (s i)) (fun i => homothety z κ (t i))
      (homothety z κ p) (homothety z κ q)) : DeltaEquiv K K' := by
  let g : unitInterval → E →ᵃ[ℝ] E := fun θ => homothety z (1 - θ.1 * (1 - κ))
  have g0 : ∀ x, g 0 x = x := fun x => by simp [g]
  have g1 : ∀ x, g 1 x = homothety z κ x := fun x => by simp [g]
  have pos : ∀ θ : unitInterval, 0 < 1 - θ.1 * (1 - κ) := fun θ =>
    hκ.trans_le (ratio_mem hκ hκ1 θ).1
  refine EdgeSystem.deltaEquiv_of_straight
    (fun θ => fun o : Option (Fin n) => o.elim (g θ q) fun i => g θ (s i))
    (fun θ => fun o : Option (Fin n) => o.elim (g θ p) fun i => g θ (t i)) ?_ ?_
    (fun θ => (h.map (g θ) (ArcSplit.homothety_injective (pos θ).ne' z)
      (ArcSplit.homothety_plane (pos θ) z)).sys) ?_ ?_
  · rintro (_ | i) <;> exact straight_homothety z _ κ
  · rintro (_ | i) <;> exact straight_homothety z _ κ
  · rw [hK, IsTangle.edgeSet_closed]; simp only [g0]
  · rw [hK', IsTangle.edgeSet_closed]; simp only [g1]

namespace ArcSplit

/-! ## A vertex near `p` -/

/-- The arc with a new vertex `x` on its edge `i₀ = (p, t i₀)`. -/
def cutS (s : Fin n → E) (p : E) (i₀ : Fin n) (x : E) : Fin (n + 1) → E :=
  Fin.cons p fun i => if i = i₀ then x else s i

/-- Its ends. -/
def cutT (t : Fin n → E) (x : E) : Fin (n + 1) → E := Fin.cons x t

/-- **A vertex close to `p` on the first edge of the arc.** The other edges then stay away from a
small triangle at `p`. The new vertex depends only on the arc, so it is the same for a family of links
`X j` that contain this arc. -/
theorem exists_near {ι : Type*} [Nonempty ι] {X : ι → PolygonalLink ℝ E} {R : ι → Set (E × E)}
    (h : ∀ j, ArcSplit (X j) (R j) s t p q φ c) {K : PolygonalLink ℝ E}
    (hK : IsClosedArc K s t p q) :
    ∃ (s' t' : Fin (n + 1) → E) (X' : ι → PolygonalLink ℝ E) (K' : PolygonalLink ℝ E) (μ : ℝ),
      (∀ j, DeltaEquiv (X j) (X' j)) ∧ (∀ j, ArcSplit (X' j) (R j) s' t' p q φ c) ∧ DeltaEquiv K K' ∧ IsClosedArc K' s' t' p q ∧
      Near s' t' p q φ c 0 μ := by
  obtain ⟨j₀⟩ := ‹Nonempty ι›
  have H := h
  replace h := h j₀
  obtain ⟨i₀, hi₀⟩ : ∃ i₀, s i₀ = p := by
    obtain ⟨_ | i, hi⟩ := h.sys.ends none
    · exact absurd hi.symm h.tangle.ne
    · exact ⟨i, hi⟩
  -- a ball around `p` that only the first edge enters
  let Z : Set E := ⋃ i : {i // i ≠ i₀}, segment ℝ (s i) (t i)
  have hZ : IsClosed Z := isClosed_iUnion_of_finite fun _ => isClosed_segment _ _
  have hpZ : p ∉ Z := by
    simp only [Z, mem_iUnion, not_exists]
    exact fun i hp => i.2 (h.s_inj ((h.tangle.start_mem hp).symm.trans hi₀.symm))
  obtain ⟨δ, hδ, hd⟩ := exists_ball_point hZ hpZ
  have far : ∀ i ≠ i₀, ∀ x ∈ segment ℝ (s i) (t i), x ∉ ball p δ := fun i hi x hx hb =>
    Set.disjoint_left.1 hd hb (mem_iUnion.2 ⟨⟨i, hi⟩, hx⟩)
  -- small steps from `p`
  have small : ∀ v : E, ∃ τ : ℝ, 0 < τ ∧ τ < 1 ∧ p + τ • v ∈ ball p δ := fun v => by
    have h1 : 0 < δ / (‖v‖ + 1) := div_pos hδ (by positivity)
    refine ⟨min (1 / 2) (δ / (‖v‖ + 1)), lt_min (by norm_num) h1,
      (min_le_left _ _).trans_lt (by norm_num), ?_⟩
    have h2 : (0 : ℝ) < min (1 / 2) (δ / (‖v‖ + 1)) := lt_min (by norm_num) h1
    rw [mem_ball, dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs, abs_of_pos h2]
    calc min (1 / 2) (δ / (‖v‖ + 1)) * ‖v‖ ≤ δ / (‖v‖ + 1) * ‖v‖ := by
          gcongr; exact min_le_right _ _
      _ < δ / (‖v‖ + 1) * (‖v‖ + 1) := mul_lt_mul_of_pos_left (by linarith) h1
      _ = δ := div_mul_cancel₀ _ (by positivity)
  obtain ⟨τ, τ0, τ1, hτ⟩ := small (t i₀ - p)
  obtain ⟨μ, μ0, -, hμ⟩ := small (p - q)
  set x : E := lineMap p (t i₀) τ with hx
  have hx' : x = p + τ • (t i₀ - p) := by rw [hx, lineMap_apply_module', add_comm]
  have hxo : x ∈ openSegment ℝ (s i₀) (t i₀) := by
    rw [hi₀]; exact mem_openSegment_iff_lineMap.2 ⟨τ, ⟨τ0, τ1⟩, rfl⟩
  have hxs := openSegment_subset_segment ℝ _ _ hxo
  obtain ⟨xs, xt, -⟩ := openSegment_facts (h.ne i₀) hxo
  have low := h.inner_lt i₀ hxo
  have tri : convexHull ℝ {push p q μ, p, x} ⊆ ball p δ := by
    refine convexHull_min ?_ (convex_ball p δ)
    rintro y (rfl | rfl | rfl)
    · exact hμ
    · exact mem_ball_self hδ
    · rw [hx']; exact hτ
  -- the new vertex in the two links
  have hK0 : K.dedges = insert (q, p) (edgeSet s t) := hK
  have hqs : ((q, p) : E × E) ∉ edgeSet s t := by
    rintro ⟨i, hi⟩; exact h.s_ne_q i (congrArg Prod.fst hi)
  have hA : edgeSet (cutS s p i₀ x) (cutT t x) =
      (edgeSet s t \ {(s i₀, t i₀)}) ∪ {(s i₀, x), (x, t i₀)} := by
    ext e
    constructor
    · rintro ⟨i, rfl⟩
      refine Fin.cases ?_ (fun i => ?_) i
      · exact Or.inr (Or.inl (by simp [cutS, cutT, hi₀]))
      · by_cases hi : i = i₀
        · subst hi; exact Or.inr (Or.inr (by simp [cutS, cutT]))
        · refine Or.inl ⟨⟨i, by simp [cutS, cutT, hi]⟩, fun e => hi (h.s_inj ?_)⟩
          have := congrArg Prod.fst (show _ = (s i₀, t i₀) from e)
          simpa [cutS, hi] using this
    · rintro (⟨⟨i, rfl⟩, hne⟩ | rfl | rfl)
      · have hi : i ≠ i₀ := fun e => hne (by subst e; rfl)
        exact ⟨i.succ, by simp [cutS, cutT, hi]⟩
      · exact ⟨0, by simp [cutS, cutT, hi₀]⟩
      · exact ⟨i₀.succ, by simp [cutS, cutT]⟩
  choose X' hX eX using fun j => (X j).exists_insert ((H j).mem_arc i₀) hxo
  obtain ⟨K', hK1, eK⟩ := K.exists_insert (show (s i₀, t i₀) ∈ K.dedges by
    rw [hK0]; exact Or.inr ⟨i₀, rfl⟩) hxo
  have hK' : IsClosedArc K' (cutS s p i₀ x) (cutT t x) p q := by
    show K'.dedges = _
    have hne : ((q, p) : E × E) ∉ ({(s i₀, t i₀)} : Set (E × E)) := fun e =>
      h.s_ne_q i₀ (congrArg Prod.fst (show (q, p) = (s i₀, t i₀) from e)).symm
    rw [eK, hK0, hA, ← insert_union, ← insert_diff_of_notMem _ hne]
  have hinj : Function.Injective (cutS s p i₀ x) := by
    have xne : ∀ i, i ≠ i₀ → s i ≠ x := fun i hi e =>
      far i hi _ (left_mem_segment ℝ _ _) (e ▸ hx' ▸ hτ)
    have sne : ∀ i, i ≠ i₀ → s i ≠ p := fun i hi e => hi (h.s_inj (e.trans hi₀.symm))
    have xp : x ≠ p := hi₀ ▸ xs
    intro i j
    refine Fin.cases ?_ (fun i => ?_) i <;> refine Fin.cases ?_ (fun j => ?_) j
    · exact fun _ => rfl
    · intro e
      by_cases hj : j = i₀
      · exact absurd (by simpa [cutS, hj] using e) xp.symm
      · exact absurd (by simpa [cutS, hj] using e) (sne j hj).symm
    · intro e
      by_cases hi : i = i₀
      · exact absurd (by simpa [cutS, hi] using e) xp
      · exact absurd (by simpa [cutS, hi] using e) (sne i hi)
    · intro e
      by_cases hi : i = i₀ <;> by_cases hj : j = i₀
      · rw [hi, hj]
      · exact absurd (by simpa [cutS, hi, hj] using e) (xne j hj).symm
      · exact absurd (by simpa [cutS, hi, hj] using e) (xne i hi)
      · exact congrArg Fin.succ (h.s_inj (by simpa [cutS, hi, hj] using e))
  have cq : ∀ i, cutS s p i₀ x i ≠ q := fun i => by
    refine Fin.cases h.tangle.ne (fun i => ?_) i
    by_cases hi : i = i₀
    · intro e
      have e : x = q := by simpa [cutS, hi] using e
      exact low.ne (e ▸ h.hq)
    · simpa [cutS, hi] using h.s_ne_q i
  refine ⟨cutS s p i₀ x, cutT t x, X', K', μ, hX, fun j => ⟨?_, h.hp, h.hq, ?_, (H j).rest, ?_⟩, hK1, hK', ?_⟩
  · refine edgeSystem_of_dedges K' ?_ ((IsTangle.edgeSet_closed _ _ p q).trans hK'.symm)
    rintro (_ | i) (_ | j) e
    · rfl
    · exact absurd (congrArg Prod.fst e).symm (cq j)
    · exact absurd (congrArg Prod.fst e) (cq i)
    · exact congrArg some (hinj (congrArg Prod.fst e))
  · -- the pieces lie in the old edges
    intro i
    refine Fin.cases ?_ (fun i => ?_) i
    · intro y hy
      have hy : y ∈ segment ℝ (s i₀) x := by simpa [cutS, cutT, hi₀] using hy
      exact h.arc i₀ y ((convex_segment _ _).segment_subset (left_mem_segment ℝ _ _) hxs hy)
    · intro y hy
      by_cases hi : i = i₀
      · subst hi
        have hy : y ∈ segment ℝ x (t i) := by simpa [cutS, cutT] using hy
        exact h.arc i y ((convex_segment _ _).segment_subset hxs (right_mem_segment ℝ _ _) hy)
      · exact h.arc i y (by simpa [cutS, cutT, hi] using hy)
  · rw [eX, (H j).eq, hA]
    have hR : (s i₀, t i₀) ∉ R j := (H j).not_rest i₀
    rw [union_diff_distrib, diff_singleton_eq_self hR, union_assoc]
  · refine ⟨rfl, low, μ0, fun i => ?_⟩
    refine Fin.cases (fun h => absurd rfl h) (fun i _ => ?_) i
    intro y hy hy'
    show y = x
    have hy' : y ∈ convexHull ℝ {push p q μ, p, x} := hy'
    by_cases hi : i = i₀
    · subst hi
      have hy : y ∈ segment ℝ x (t i) := by simpa [cutS, cutT] using hy
      -- on the first edge the height decides
      have hle : φ x ≤ φ y := by
        have hsub : convexHull ℝ {push p q μ, p, x} ⊆ {z | φ x ≤ φ z} := by
          refine convexHull_min ?_ (convex_halfSpace_ge φ.isLinear _)
          rintro z (rfl | rfl | rfl)
          · show φ x ≤ φ (p + μ • (p - q))
            rw [map_add, map_smul, map_sub, h.hp, h.hq, sub_self, smul_zero, add_zero]
            exact low.le
          · show φ x ≤ φ z
            rw [h.hp]; exact low.le
          · show φ x ≤ φ x
            exact le_rfl
        exact hsub hy'
      obtain ⟨γ, hγ, rfl⟩ := mem_segment_iff_lineMap.1 hy
      have hxt : φ (t i) < φ x := by
        have e : φ x = (1 - τ) * φ p + τ * φ (t i) := apply_lineMap_lin φ p (t i) τ
        rw [h.hp] at e
        nlinarith
      rw [apply_lineMap_lin φ x (t i) γ] at hle
      obtain rfl : γ = 0 := le_antisymm (by nlinarith) hγ.1
      exact lineMap_apply_zero _ _
    · have hy : y ∈ segment ℝ (s i) (t i) := by simpa [cutS, cutT, hi] using hy
      exact absurd (tri hy') (far i hi y hy)

/-! ## Pulling one end -/

/-- **The first end of the arc moves from `p` into the segment `[p, q]`.** -/
theorem exists_pull {ι : Type*} [Nonempty ι] {X : ι → PolygonalLink ℝ E} {R : ι → Set (E × E)}
    (h : ∀ j, ArcSplit (X j) (R j) s t p q φ c) {K : PolygonalLink ℝ E}
    (hK : IsClosedArc K s t p q) :
    ∃ (m : ℕ) (s' t' : Fin m → E) (α : ℝ) (Y : ι → PolygonalLink ℝ E) (K' : PolygonalLink ℝ E),
      0 < α ∧ α < 1 ∧ (∀ j, DeltaEquiv (X j) (Y j)) ∧ DeltaEquiv K K' ∧
      (∀ j, ArcSplit (Y j) (R j ∪ {(p, lineMap p q α)}) s' t' (lineMap p q α) q φ c) ∧
      IsClosedArc K' s' t' (lineMap p q α) q := by
  obtain ⟨s', t', X', K₁, μ, hX, h', hK1, hK₁, hn⟩ := exists_near h hK
  -- a ratio close enough to `1`
  set κ : ℝ := (1 + μ)⁻¹ with hκdef
  have μ1 : (0 : ℝ) < 1 + μ := by linarith [hn.pos]
  have hκ : 0 < κ := inv_pos.2 μ1
  have hκμ : κ * (1 + μ) = 1 := inv_mul_cancel₀ μ1.ne'
  have hκ1 : κ < 1 := by nlinarith [hn.pos]
  have r := ratio_mem hκ hκ1.le
  have r' : ∀ θ : unitInterval, 1 ≤ (1 - θ.1 * (1 - κ)) * (1 + μ) := fun θ => by
    nlinarith [(r θ).1]
  haveI : ∀ j, Finite (R j) := fun j =>
    ((X j).dedges_finite.subset fun _ => (h j).mem_rest).to_subtype
  choose L hL using fun j => ((h' j).loose_system hn hκ hκ1.le hκμ.ge).exists_link
  have hXL : ∀ j, DeltaEquiv (X' j) (L j) := fun j => by
    refine EdgeSystem.deltaEquiv_of_straight
      (fun θ => looseS (R j) s' p q 0 (1 - θ.1 * (1 - κ))) (fun θ => looseT (R j) t' q (1 - θ.1 * (1 - κ)))
      ?_ ?_ (fun θ => (h' j).loose_system hn (hκ.trans_le (r θ).1) (r θ).2 (r' θ)) ?_ ?_
    · rintro (e | i)
      · exact straight_const _
      · by_cases hi : i = 0
        · subst hi; simpa [looseS] using straight_const p
        · simpa [looseS, hi] using straight_homothety q (s' i) κ
    · rintro (e | i)
      · exact straight_const _
      · exact straight_homothety q (t' i) κ
    · rw [(h' j).eq]
      ext e
      have e1 : (1 : ℝ) - (0 : unitInterval).1 * (1 - κ) = 1 := by simp
      simp only [e1]
      have es : ∀ i, looseS (R j) s' p q 0 1 (.inr i) = s' i := fun i => by
        by_cases hi : i = 0
        · subst hi; simpa [looseS] using hn.first.symm
        · simp [looseS, hi]
      have et : ∀ i, looseT (R j) t' q 1 (.inr i) = t' i := fun i => by simp [looseT]
      constructor
      · rintro (he | ⟨i, rfl⟩)
        · exact ⟨.inl ⟨e, he⟩, rfl⟩
        · exact ⟨.inr i, Prod.ext (es i) (et i)⟩
      · rintro ⟨e | i, rfl⟩
        · exact Or.inl e.2
        · exact Or.inr ⟨i, (Prod.ext (es i) (et i)).symm⟩
    · have e1 : (1 : ℝ) - (1 : unitInterval).1 * (1 - κ) = κ := by simp
      simp only [e1]; exact hL j
  choose Y hY hYs using fun j => (h' j).exists_loose hn hκ hκ1 hκμ.ge (hL j)
  have gp : homothety q κ p = lineMap p q (1 - κ) := by
    rw [homothety_apply, lineMap_apply_module', vsub_eq_sub, vadd_eq_add]; module
  rw [gp] at hYs
  obtain ⟨j₀⟩ := ‹Nonempty ι›
  obtain ⟨K₂, hK₂⟩ := (hYs j₀).exists_closed
  refine ⟨n + 1, _, _, 1 - κ, Y, K₂, by linarith, by linarith,
    fun j => Relation.EqvGen.trans _ _ _ (hX j) (Relation.EqvGen.trans _ _ _ (hXL j) (hY j)),
    Relation.EqvGen.trans _ _ _ hK1 ?_, hYs, hK₂⟩
  exact (h' j₀).tangle.closed_homothety q hκ hκ1.le hK₁ (by
    rw [gp, homothety_apply_same]; exact hK₂)

/-- The closed arc of the reversed link. -/
lemma closed_reverse {K K' : PolygonalLink ℝ E} (hK : IsClosedArc K s t p q)
    (h : IsReverse K K') : IsClosedArc K' t s q p := by
  have hK0 : K.dedges = insert (q, p) (edgeSet s t) := hK
  show K'.dedges = _
  ext ⟨a, b⟩
  rw [h, hK0]
  constructor
  · rintro (e | ⟨i, hi⟩)
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj e; exact Or.inl rfl
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj hi; exact Or.inr ⟨i, rfl⟩
  · rintro (e | ⟨i, hi⟩)
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj e; exact Or.inl rfl
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj hi; exact Or.inr ⟨i, rfl⟩

/-- **Both ends of the arc move inside the segment `[p, q]`.** -/
theorem exists_placed {ι : Type*} [Nonempty ι] {X : ι → PolygonalLink ℝ E} {R : ι → Set (E × E)}
    (h : ∀ j, ArcSplit (X j) (R j) s t p q φ c) {K : PolygonalLink ℝ E}
    (hK : IsClosedArc K s t p q) :
    ∃ (m : ℕ) (s' t' : Fin m → E) (p' q' : E) (Y : ι → PolygonalLink ℝ E)
      (K' : PolygonalLink ℝ E), Placed p q p' q' ∧ (∀ j, DeltaEquiv (X j) (Y j)) ∧
      DeltaEquiv K K' ∧ IsClosedArc K' s' t' p' q' ∧
      ∀ j, ArcSplit (Y j) (R j ∪ {(p, p'), (q', q)}) s' t' p' q' φ c := by
  obtain ⟨m, s₁, t₁, α, Y, K₁, α0, α1, hXY, hKK₁, hY, hK₁⟩ := exists_pull h hK
  set p₁ : E := lineMap p q α with hp₁
  choose Yr hYr using fun j => (Y j).exists_reverse
  obtain ⟨Kr, hKr⟩ := K₁.exists_reverse
  obtain ⟨k, s₂, t₂, β, Z, K₂, β0, β1, hYZ, hKK₂, hZ, hK₂⟩ :=
    exists_pull (fun j => (hY j).reverse (hYr j)) (closed_reverse hK₁ hKr)
  choose Zr hZr using fun j => (Z j).exists_reverse
  obtain ⟨K₂r, hK₂r⟩ := K₂.exists_reverse
  have hq : lineMap q p₁ β = lineMap p q (1 - β * (1 - α)) := by
    rw [hp₁]; simp only [lineMap_apply_module']; module
  refine ⟨k, t₂, s₂, p₁, lineMap q p₁ β, Zr, K₂r,
    ⟨α, 1 - β * (1 - α), α0, by nlinarith, by nlinarith, rfl, hq⟩,
    fun j => Relation.EqvGen.trans _ _ _ (hXY j) ((hYZ j).reverse (hYr j).symm (hZr j)),
    Relation.EqvGen.trans _ _ _ hKK₁ (hKK₂.reverse hKr.symm hK₂r),
    closed_reverse hK₂ hK₂r, fun j => ?_⟩
  have e : {e : E × E | (e.2, e.1) ∈ {e : E × E | (e.2, e.1) ∈ R j ∪ {(p, p₁)}} ∪
      {(q, lineMap q p₁ β)}} = R j ∪ {(p, p₁), (lineMap q p₁ β, q)} := by
    ext ⟨a, b⟩
    simp only [mem_setOf_eq, mem_union, mem_singleton_iff, mem_insert_iff, Prod.mk.injEq]
    tauto
  exact e ▸ (hZ j).reverse (hZr j)

/-! ## Contracting the arc -/

/-- **The arc inside `[p, q]` can be made as small as we like.** The host is `N`, with edges `R` and
`(p, q)`. -/
theorem carries {p' q' : E} {R₀ : Set (E × E)} (hX : ArcSplit X R₀ s t p' q' φ c)
    (hP : Placed p q p' q')
    (hR : ∀ e ∈ R, ∀ x ∈ segment ℝ e.1 e.2, c ≤ φ x ∧ (x ∈ segment ℝ p q → x = p ∨ x = q))
    (hR₀ : R₀ = R ∪ {(p, p'), (q', q)}) {N : PolygonalLink ℝ E} (hpR : (p, q) ∉ R)
    (hN : N.dedges = insert (p, q) R) {P : ArcClass E} (hK : P.mem s t p' q') :
    Carries X P N.dedges p q p' := by
  have hpq : (p, q) ∈ N.dedges := by rw [hN]; exact Or.inl rfl
  have hne := dedges_ne hpq
  have hNR : N.dedges \ {(p, q)} = R := by rw [hN]; exact insert_diff_self_of_notMem hpR
  have bd : ∀ x y : E, Bornology.IsBounded (segment ℝ x y) := fun x y => by
    rw [← convexHull_pair]
    exact (Set.Finite.isCompact_convexHull (𝕜 := ℝ) ((finite_singleton y).insert x)).isBounded
  obtain ⟨C, hC, hsub⟩ := (Bornology.isBounded_iUnion.2 fun i => bd (s i) (t i)).subset_ball_lt 0 p'
  intro ε hε
  set κ : ℝ := min 1 (ε / C)
  have hκ : 0 < κ := lt_min one_pos (div_pos hε hC)
  have hκ1 : κ ≤ 1 := min_le_left _ _
  have hκC : κ * C ≤ ε := by
    have : κ ≤ ε / C := min_le_right _ _
    rwa [le_div_iff₀ hC] at this
  let g : unitInterval → E →ᵃ[ℝ] E := fun θ => homothety p' (1 - θ.1 * (1 - κ))
  have g0 : ∀ x, g 0 x = x := fun x => by simp [g]
  have r := ratio_mem hκ hκ1
  have pos : ∀ θ : unitInterval, 0 < 1 - θ.1 * (1 - κ) := fun θ => hκ.trans_le (r θ).1
  have gp : ∀ θ, g θ p' = p' := fun θ => homothety_apply_same _ _
  have T : ∀ θ, IsTangle (fun i => g θ (s i)) (fun i => g θ (t i)) (g θ p') (g θ q') := fun θ =>
    hX.tangle.map (g θ) (homothety_injective (pos θ).ne' _) (homothety_plane (pos θ) _)
  have Pl : ∀ θ, Placed p q (g θ p') (g θ q') := fun θ => by
    obtain ⟨α, β, h0, h1, h2, e1, e2⟩ := hP
    have h3 := pos θ
    have h4 := (r θ).2
    refine ⟨α, α + (1 - θ.1 * (1 - κ)) * (β - α), h0, by nlinarith, by nlinarith,
      (gp θ).trans e1, ?_⟩
    simp only [g, homothety_apply, vsub_eq_sub, vadd_eq_add]
    rw [e1, e2]; simp only [lineMap_apply_module']; module
  have inner : ∀ θ x, x = g θ p' ∨ x = g θ q' → x ∈ openSegment ℝ p q := fun θ x hx => by
    obtain ⟨α, β, h0, h1, h2, e1, e2⟩ := Pl θ
    rcases hx with rfl | rfl
    · exact mem_openSegment_iff_lineMap.2 ⟨α, ⟨h0, by linarith⟩, e1.symm⟩
    · exact mem_openSegment_iff_lineMap.2 ⟨β, ⟨by linarith, h2⟩, e2.symm⟩
  have D : ∀ θ, ∀ (e : Others N p q) i, Disjoint (segment ℝ e.1.1 e.1.2)
      (segment ℝ (g θ (s i)) (g θ (t i))) := fun θ e i => by
    rw [Set.disjoint_left]
    intro x hx hx'
    obtain ⟨h1, h2⟩ := hR e.1 (hNR ▸ e.2) x hx
    simp only [g] at hx'
    rw [image_homothety] at hx'
    obtain ⟨y, hy, rfl⟩ := hx'
    have h3 := apply_homothety (κ := 1 - θ.1 * (1 - κ)) hX.hp y
    have h4 := (hX.arc i y hy).1
    have h5 := pos θ
    have h6 : y = p' ∨ y = q' := (hX.arc i y hy).2 (by nlinarith)
    have h7 := inner θ (g θ y) (h6.imp (congrArg _) (congrArg _))
    obtain ⟨n1, n2, -⟩ := openSegment_facts hne h7
    exact (h2 (openSegment_subset_segment ℝ _ _ h7)).elim n1 n2
  have S : ∀ θ, EdgeSystem ℝ
      (IsTangle.insS (fun e : Others N p q => e.1.1) p (fun i => g θ (s i)) (g θ q'))
      (IsTangle.insT (fun e : Others N p q => e.1.2) q (fun i => g θ (t i)) (g θ p')) := fun θ =>
    (T θ).edgeSystem_ins (hostSystem hpq) (Pl θ) (D θ)
  obtain ⟨X', eX'⟩ := (S 1).exists_link
  have e1 : (1 : ℝ) - (1 : unitInterval).1 * (1 - κ) = κ := by simp
  refine ⟨n, _, _, _, _, X', T 1, Pl 1, fun i => ?_, ?_, ?_,
    P.move g g0 (fun x => straight_homothety p' x κ) (fun θ => homothety_injective (pos θ).ne' _) T hK⟩
  · intro x hx
    simp only [g, e1] at hx
    rw [image_homothety] at hx
    obtain ⟨y, hy, rfl⟩ := hx
    have h1 : dist y p' < C := hsub (mem_iUnion.2 ⟨i, hy⟩)
    rw [mem_ball, dist_eq_norm, homothety_apply, vsub_eq_sub, vadd_eq_add, add_sub_cancel_right,
      norm_smul, Real.norm_eq_abs, abs_of_pos hκ, ← dist_eq_norm]
    exact (mul_lt_mul_of_pos_left h1 hκ).trans_le hκC
  · refine EdgeSystem.deltaEquiv_of_straight
      (fun θ => IsTangle.insS (fun e : Others N p q => e.1.1) p (fun i => g θ (s i)) (g θ q'))
      (fun θ => IsTangle.insT (fun e : Others N p q => e.1.2) q (fun i => g θ (t i)) (g θ p'))
      ?_ ?_ S ?_ eX'
    · rintro (j | i | o)
      · exact straight_const _
      · exact straight_homothety p' _ κ
      · cases o
        · exact straight_homothety p' q' κ
        · exact straight_const _
    · rintro (j | i | o)
      · exact straight_const _
      · exact straight_homothety p' _ κ
      · cases o
        · exact straight_const _
        · exact straight_homothety p' p' κ
    · rw [hX.eq, hR₀, IsTangle.edgeSet_ins, ← edgeSet_others N p q, hNR]
      simp only [g0]
      exact union_right_comm _ _ _
  · rw [eX', IsTangle.edgeSet_ins, insEdges, ← edgeSet_others N p q]

end ArcSplit

/-- A segment between `p` and `q` cannot meet the plane only in `p` and `q`. -/
lemma not_flat (hp : φ p = c) (hq : φ q = c) {x y : E} (hxy : x ≠ y) (hx' : x = p ∨ x = q)
    (hy' : y = p ∨ y = q) (H : ∀ z ∈ segment ℝ x y, φ z = c → z = p ∨ z = q) : False := by
  have hx : φ x = c := by rcases hx' with rfl | rfl <;> assumption
  have hy : φ y = c := by rcases hy' with rfl | rfl <;> assumption
  have hm := ArcSplit.mid x y
  obtain ⟨m1, m2, -⟩ := openSegment_facts hxy hm
  have hm' := openSegment_subset_segment ℝ _ _ hm
  rcases H _ hm' (apply_segment hx hy hm') with g | g <;> rcases hx' with rfl | rfl <;>
    rcases hy' with rfl | rfl
  all_goals first
    | exact hxy rfl
    | exact m1 g
    | exact m2 g

/-- **The lower part of a split link as an arc.** The arc is chosen before the upper part. -/
theorem exists_arcSplit {M₁ : PolygonalLink ℝ E} {A : Set (E × E)} (hpq : p ≠ q) (hp : φ p = c)
    (hq : φ q = c) (hA : ∀ e ∈ A, ∀ x ∈ segment ℝ e.1 e.2, φ x ≤ c ∧ (φ x = c → x = p ∨ x = q))
    (e₁ : M₁.dedges = insert (q, p) A) :
    ∃ (n : ℕ) (s t : Fin n → E), IsClosedArc M₁ s t p q ∧ ∀ (M : PolygonalLink ℝ E)
      (B : Set (E × E)), (∀ e ∈ B, ∀ x ∈ segment ℝ e.1 e.2, c ≤ φ x ∧ (φ x = c → x = p ∨ x = q)) →
      M.dedges = A ∪ B → ArcSplit M B s t p q φ c := by
  have hqA : (q, p) ∉ A := fun h => not_flat hp hq hpq.symm (Or.inr rfl) (Or.inl rfl)
    fun z hz => (hA _ h z hz).2
  have hAf : A.Finite := M₁.dedges_finite.subset (by rw [e₁]; exact subset_insert _ _)
  haveI := hAf.to_subtype
  obtain ⟨n, ⟨f⟩⟩ := Finite.exists_equiv_fin A
  let s : Fin n → E := fun i => (f.symm i).1.1
  let t : Fin n → E := fun i => (f.symm i).1.2
  have hst : edgeSet s t = A := by
    ext x
    constructor
    · rintro ⟨i, rfl⟩; exact (f.symm i).2
    · intro hx
      exact ⟨f ⟨x, hx⟩, by simp [s, t]⟩
  have hK : IsClosedArc M₁ s t p q := by
    show M₁.dedges = _
    rw [e₁, hst]
  have hinj : Function.Injective fun i => (s i, t i) := fun i j h =>
    f.symm.injective (Subtype.ext h)
  refine ⟨n, s, t, hK, fun M B hB e => ?_⟩
  refine ⟨?_, hp, hq, fun i => hA _ (f.symm i).2, fun e he x hx => ?_, by rw [e, hst, union_comm]⟩
  · refine edgeSystem_of_dedges M₁ ?_ ((IsTangle.edgeSet_closed s t p q).trans hK.symm)
    rintro (_ | i) (_ | j) h
    · rfl
    · exact absurd ((show (q, p) = (s j, t j) from h) ▸ (f.symm j).2) hqA
    · exact absurd ((show (s i, t i) = (q, p) from h) ▸ (f.symm i).2) hqA
    · exact congrArg some (hinj h)
  · exact ⟨(hB e he x hx).1, fun h => (hB e he x hx).2 (apply_segment hp hq h)⟩

/-- **A split link is its second summand with a small arc on it, whose closure is the first
summand.** -/
theorem PlaneSplit.hosts {M M₁ M₂ : PolygonalLink ℝ E} (h : PlaneSplit M M₁ M₂) :
    Hosts M M₁ M₂ := by
  obtain ⟨φ, c, p, q, A, B, hpq, hp, hq, hA, hB, e, e₁, e₂⟩ := h
  have hpB : (p, q) ∉ B := fun h => not_flat hp hq hpq (Or.inl rfl) (Or.inr rfl)
    fun z hz => (hB _ h z hz).2
  obtain ⟨n, s, t, hK, H⟩ := exists_arcSplit hpq hp hq hA e₁
  replace H := H M B hB e
  obtain ⟨m, s', t', p', q', Y, K', hP, hY, hK', hcl, hS⟩ := ArcSplit.exists_placed (ι := Unit) (fun _ => H) hK
  have hC := (hS ()).carries hP H.rest rfl hpB e₂ (P := .closure M₁) ⟨K', hK', hcl⟩
  refine ⟨p, q, p', by rw [e₂]; exact Or.inl rfl, ?_, fun ε hε => ?_⟩
  · obtain ⟨α, β, h0, h1, h2, rfl, -⟩ := hP
    exact mem_openSegment_iff_lineMap.2 ⟨α, ⟨h0, by linarith⟩, rfl⟩
  · obtain ⟨n, s, t, p, q, K, hT, hP, hb, h1, h2, h3⟩ := hC ε hε
    exact ⟨n, s, t, p, q, K, hT, hP, hb, Relation.EqvGen.trans _ _ _ (hY ()) h1, h2, h3⟩

/-- **The unknot is neutral for the connected sum.** Any connected sum of `L₁` with the unknot is
the link type of `L₁`. -/
theorem IsConnectedSum.deltaEquiv_of_unknot {L L₁ : PolygonalLink ℝ (Fin 3 → ℝ)}
    (h : IsConnectedSum L L₁ unknot) : DeltaEquiv L L₁ := by
  obtain ⟨M, M₁, M₂, h0, h1, h2, hs⟩ := h
  obtain ⟨a, b, z, hab, hz, H⟩ := (hosts_iff_of_deltaEquiv h2).2 hs.hosts
  exact Relation.EqvGen.trans _ _ _ h0 (Relation.EqvGen.trans _ _ _ (H.unknot hab hz)
    (Relation.EqvGen.symm _ _ h1))

end QOU.MathlibExt.PL
