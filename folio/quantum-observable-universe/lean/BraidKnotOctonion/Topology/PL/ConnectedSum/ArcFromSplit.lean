/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.Basic
import BraidKnotOctonion.Topology.PL.ConnectedSum.Loosen
import BraidKnotOctonion.Topology.PL.ConnectedSum.Corner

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
small triangle at `p`. -/
theorem exists_near (h : ArcSplit X R s t p q φ c) {K : PolygonalLink ℝ E}
    (hK : IsClosedArc K s t p q) :
    ∃ (s' t' : Fin (n + 1) → E) (X' K' : PolygonalLink ℝ E) (μ : ℝ), DeltaEquiv X X' ∧
      ArcSplit X' R s' t' p q φ c ∧ DeltaEquiv K K' ∧ IsClosedArc K' s' t' p q ∧
      Near s' t' p q φ c 0 μ := by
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
  obtain ⟨X', hX, eX⟩ := X.exists_insert (h.mem_arc i₀) hxo
  obtain ⟨K', hK1, eK⟩ := K.exists_insert (show (s i₀, t i₀) ∈ K.dedges by
    rw [hK]; exact Or.inr ⟨i₀, rfl⟩) hxo
  have hK' : IsClosedArc K' (cutS s p i₀ x) (cutT t x) p q := by
    show K'.dedges = _
    rw [eK, hK, hA, insert_diff_of_notMem _ (by
      rintro e; exact h.s_ne_q i₀ (congrArg Prod.fst (show (q, p) = (s i₀, t i₀) from e)).symm),
      insert_union]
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
      · rw [h.s_inj (by simpa [cutS, hi, hj] using e)]
  have cq : ∀ i, cutS s p i₀ x i ≠ q := fun i => by
    refine Fin.cases h.tangle.ne (fun i => ?_) i
    by_cases hi : i = i₀
    · intro e
      have e : x = q := by simpa [cutS, hi] using e
      exact low.ne (e ▸ h.hq)
    · simpa [cutS, hi] using h.s_ne_q i
  refine ⟨cutS s p i₀ x, cutT t x, X', K', μ, hX, ⟨?_, h.hp, h.hq, ?_, h.rest, ?_⟩, hK1, hK', ?_⟩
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
  · rw [eX, h.eq, hA]
    have hR : (s i₀, t i₀) ∉ R := h.not_rest i₀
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
          · exact le_refl _
        exact hsub hy'
      obtain ⟨γ, hγ, rfl⟩ := mem_segment_iff_lineMap.1 hy
      have hxt : φ (t i) < φ x := by
        have e : φ x = (1 - τ) * φ p + τ * φ (t i) := apply_lineMap_lin φ p (t i) τ
        rw [h.hp] at e
        nlinarith
      rw [apply_lineMap_lin] at hle
      obtain rfl : γ = 0 := le_antisymm (by nlinarith) hγ.1
      exact lineMap_apply_zero _ _
    · have hy : y ∈ segment ℝ (s i) (t i) := by simpa [cutS, cutT, hi] using hy
      exact absurd (tri hy') (far i hi y hy)

/-! ## Pulling one end -/

/-- **The first end of the arc moves from `p` into the segment `[p, q]`.** -/
theorem exists_pull (h : ArcSplit X R s t p q φ c) {K : PolygonalLink ℝ E}
    (hK : IsClosedArc K s t p q) :
    ∃ (m : ℕ) (s' t' : Fin m → E) (α : ℝ) (Y K' : PolygonalLink ℝ E), 0 < α ∧ α < 1 ∧
      DeltaEquiv X Y ∧ DeltaEquiv K K' ∧
      ArcSplit Y (R ∪ {(p, lineMap p q α)}) s' t' (lineMap p q α) q φ c ∧
      IsClosedArc K' s' t' (lineMap p q α) q := by
  obtain ⟨s', t', X', K₁, μ, hX, h', hK1, hK₁, hn⟩ := h.exists_near hK
  -- a ratio close enough to `1`
  set κ : ℝ := (1 + μ)⁻¹ with hκdef
  have μ1 : (0 : ℝ) < 1 + μ := by linarith [hn.pos]
  have hκ : 0 < κ := inv_pos.2 μ1
  have hκμ : κ * (1 + μ) = 1 := inv_mul_cancel₀ μ1.ne'
  have hκ1 : κ < 1 := by nlinarith [hn.pos]
  have r := ratio_mem hκ hκ1.le
  have r' : ∀ θ : unitInterval, 1 ≤ (1 - θ.1 * (1 - κ)) * (1 + μ) := fun θ => by
    nlinarith [(r θ).1]
  obtain ⟨L, hL⟩ := (h'.loose_system hn hκ hκ1.le hκμ.ge).exists_link
  have hXL : DeltaEquiv X' L := by
    refine EdgeSystem.deltaEquiv_of_straight
      (fun θ => looseS R s' p q 0 (1 - θ.1 * (1 - κ))) (fun θ => looseT R t' q (1 - θ.1 * (1 - κ)))
      ?_ ?_ (fun θ => h'.loose_system hn (hκ.trans_le (r θ).1) (r θ).2 (r' θ)) ?_ ?_
    · rintro (e | i)
      · exact straight_const _
      · by_cases hi : i = 0
        · subst hi; simpa [looseS] using straight_const p
        · simpa [looseS, hi] using straight_homothety q (s' i) κ
    · rintro (e | i)
      · exact straight_const _
      · exact straight_homothety q (t' i) κ
    · rw [h'.eq]
      ext e
      have e1 : (1 : ℝ) - (0 : unitInterval).1 * (1 - κ) = 1 := by simp
      simp only [e1]
      have es : ∀ i, looseS R s' p q 0 1 (.inr i) = s' i := fun i => by
        by_cases hi : i = 0
        · subst hi; simpa [looseS] using hn.first.symm
        · simp [looseS, hi]
      have et : ∀ i, looseT R t' q 1 (.inr i) = t' i := fun i => by simp [looseT]
      constructor
      · rintro (he | ⟨i, rfl⟩)
        · exact ⟨.inl ⟨e, he⟩, rfl⟩
        · exact ⟨.inr i, Prod.ext (es i) (et i)⟩
      · rintro ⟨e | i, rfl⟩
        · exact Or.inl e.2
        · exact Or.inr ⟨i, (Prod.ext (es i) (et i)).symm⟩
    · have e1 : (1 : ℝ) - (1 : unitInterval).1 * (1 - κ) = κ := by simp
      simp only [e1]; exact hL
  obtain ⟨Y, hY, hYs⟩ := h'.exists_loose hn hκ hκ1 hκμ.ge hL
  have gp : homothety q κ p = lineMap p q (1 - κ) := by
    rw [homothety_apply, lineMap_apply_module', vsub_eq_sub, vadd_eq_add]; module
  rw [gp] at hYs
  obtain ⟨K₂, hK₂⟩ := hYs.exists_closed
  refine ⟨n + 1, _, _, 1 - κ, Y, K₂, by linarith, by linarith,
    Relation.EqvGen.trans _ _ _ hX (Relation.EqvGen.trans _ _ _ hXL hY),
    Relation.EqvGen.trans _ _ _ hK1 ?_, hYs, hK₂⟩
  exact h'.tangle.closed_homothety q hκ hκ1.le hK₁ (by
    rw [gp, homothety_apply_same]; exact hK₂)

end ArcSplit

end QOU.MathlibExt.PL
