/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.LinkDiagram.Regular

set_option autoImplicit false

/-!
# Short edges at the crossings

`IsRegularProj.exists_fine`: a link with a regular projection has the same point set and the same type as a link with short edges at
the crossings (`PolygonalLink.Fine`). On both sides of each point over a double point a new vertex is put on the edge.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set Equiv MathlibExt.LinkDiagram

lemma dist_pr (u v : Fin 3 → ℝ) : dist (pr u) (pr v) ≤ dist u v :=
  max_le (dist_le_pi_dist u v 0) (dist_le_pi_dist u v 1)

lemma exists_uniform {α : Type*} {Z : Set α} (hZ : Z.Finite) (P : α → ℝ → Prop)
    (mono : ∀ z ε δ, δ ≤ ε → P z ε → P z δ) (h : ∀ z ∈ Z, ∃ ε > 0, P z ε) : ∃ ε > 0, ∀ z ∈ Z, P z ε := by
  induction Z, hZ using Set.Finite.induction_on with
  | empty => exact ⟨1, one_pos, fun z hz => hz.elim⟩
  | @insert x Z _ _ ih =>
    obtain ⟨ε, h1, h2⟩ := ih fun z hz => h z (Or.inr hz)
    obtain ⟨δ, h3, h4⟩ := h x (Or.inl rfl)
    refine ⟨min ε δ, lt_min h1 h3, ?_⟩
    rintro z (rfl | hz)
    · exact mono _ _ _ (min_le_right _ _) h4
    · exact mono _ _ _ (min_le_left _ _) (h2 z hz)

namespace PolygonalLink

lemma dist_at' (f : (Fin 3 → ℝ) × (Fin 3 → ℝ)) (s t : ℝ) : dist (at' f s) (at' f t) = |s - t| * dist f.1 f.2 := by
  rw [dist_eq_norm, dist_eq_norm, ← Real.norm_eq_abs, ← norm_smul, ← norm_neg]
  congr 1; unfold at'; module

lemma segment_params {f : (Fin 3 → ℝ) × (Fin 3 → ℝ)} (hf : f.1 ≠ f.2) {s₁ s₂ t : ℝ} (h : s₁ ≤ s₂)
    (hx : at' f t ∈ segment ℝ (at' f s₁) (at' f s₂)) : s₁ ≤ t ∧ t ≤ s₂ := by
  obtain ⟨r, r0, r1, e⟩ := exists_at' (f := (at' f s₁, at' f s₂)) hx
  have : t = s₁ + r * (s₂ - s₁) := at'_injective hf (by rw [e]; unfold at'; module)
  constructor <;> nlinarith

variable {L : PolygonalLink ℝ (Fin 3 → ℝ)}

lemma exists_vtx {e : (Fin 3 → ℝ) × (Fin 3 → ℝ)} (he : e ∈ L.dedges) : ∃ p, e = (L.vert p, L.vert (L.succ p)) := by
  obtain ⟨i, j, rfl⟩ := he; exact ⟨⟨i, j⟩, rfl⟩

lemma exists_vtx' {x y : Fin 3 → ℝ} (he : (x, y) ∈ L.dedges) : ∃ p, x = L.vert p := by
  obtain ⟨p, hp⟩ := exists_vtx he; exact ⟨p, congrArg Prod.fst hp⟩

/-- The distance of the double points from each other and from the edges, and of the two points over them. -/
lemma IsRegularProj.exists_gap (hL : L.IsRegularProj) : ∃ ε > 0, ∀ z ∈ L.doublePoints,
    (∀ z' ∈ L.doublePoints, z' ≠ z → ε ≤ dist z z') ∧
    (∀ p, ∀ w ∈ L.seg p, dist (pr w) z < ε → ∃ x ∈ L.seg p, pr x = z) ∧
    ∀ x ∈ L.carrier, ∀ y ∈ L.carrier, x ≠ y → pr x = z → pr y = z → ε ≤ |x 2 - y 2| := by
  refine exists_uniform hL.finite_doublePoints _ (fun z ε δ hδ h =>
    ⟨fun z' h1 h2 => hδ.trans (h.1 z' h1 h2), fun p w hw h1 => h.2.1 p w hw (h1.trans_le hδ),
      fun x hx y hy h1 h2 h3 => hδ.trans (h.2.2 x hx y hy h1 h2 h3)⟩) fun z hz => ?_
  obtain ⟨ε₁, a1, a2⟩ := exists_uniform hL.finite_doublePoints (fun z' ε => z' ≠ z → ε ≤ dist z z')
    (fun _ _ _ hδ h h' => hδ.trans (h h')) fun z' _ => by
      by_cases h : z' = z
      · exact ⟨1, one_pos, fun h' => absurd h h'⟩
      · exact ⟨dist z z', dist_pos.2 (Ne.symm h), fun _ => le_rfl⟩
  obtain ⟨ε₂, b1, b2⟩ := exists_uniform (Set.finite_univ (α := L.Vtx))
    (fun p ε => ∀ w ∈ L.seg p, dist (pr w) z < ε → ∃ x ∈ L.seg p, pr x = z)
    (fun _ _ _ hδ h w hw h1 => h w hw (h1.trans_le hδ)) fun p _ => by
      by_cases h : z ∈ segment ℝ (L.pt p) (L.pt (L.succ p))
      · exact ⟨1, one_pos, fun _ _ _ => exists_pr h⟩
      · have hc : IsClosed (segment ℝ (L.pt p) (L.pt (L.succ p))) := by
          rw [segment_eq_image]
          exact (isCompact_Icc.image (by fun_prop)).isClosed
        obtain ⟨ε, h1, h2⟩ := Metric.isOpen_iff.1 hc.isOpen_compl z h
        exact ⟨ε, h1, fun w hw hd => absurd (pr_mem_segment hw) (h2 hd)⟩
  obtain ⟨x, hx, y, hy, hxy, h1, h2⟩ := hz
  have h12 := h1.trans h2.symm
  have h3 : x 2 ≠ y 2 := fun e => hxy (by rw [← above_pr x, ← above_pr y, h12, e])
  refine ⟨min (min ε₁ ε₂) |x 2 - y 2|, lt_min (lt_min a1 b1) (abs_pos.2 (sub_ne_zero.2 h3)),
    fun z' hz' h => ((min_le_left _ _).trans (min_le_left _ _)).trans (a2 z' hz' h),
    fun p w hw h => b2 p (mem_univ _) w hw (h.trans_le ((min_le_left _ _).trans (min_le_right _ _))),
    fun x' hx' y' hy' hxy' e1 e2 => (min_le_right _ _).trans ?_⟩
  rcases hL.two hx hy hx' hxy h12 (e1.trans h1.symm) with rfl | rfl <;>
    rcases hL.two hx hy hy' hxy h12 (e2.trans h1.symm) with rfl | rfl
  · exact absurd rfl hxy'
  · exact le_rfl
  · rw [abs_sub_comm]
  · exact absurd rfl hxy'

/-- **Short edges at the crossings**, with the new vertices off a finite set of the plane. -/
theorem IsRegularProj.exists_fine_off (hL : L.IsRegularProj) {B : Set (ℝ × ℝ)} (hB : B.Finite) :
    ∃ L' : PolygonalLink ℝ (Fin 3 → ℝ), DeltaEquiv L L' ∧ L'.carrier = L.carrier ∧ L'.Fine ∧
      (∀ v : L'.Vtx, L'.pt v ∉ B ∨ ∃ p, L'.vert v = L.vert p) ∧
      (∀ p, (∃ v, L'.vert v = L.vert p) ∧ ∀ v w, ∀ z ∈ L'.doublePoints, z ∈ segment ℝ (L'.pt v) (L'.pt (L'.succ v)) →
        z ∈ segment ℝ (L'.pt w) (L'.pt (L'.succ w)) → L.pt p ∉ L'.hull₂ v w) ∧
      ∀ v : L'.Vtx, ∃ (q : L.Vtx) (s₁ s₂ : ℝ), 0 ≤ s₁ ∧ s₁ < s₂ ∧ s₂ ≤ 1 ∧
        L'.vert v = at' (L.vert q, L.vert (L.succ q)) s₁ ∧ L'.vert (L'.succ v) = at' (L.vert q, L.vert (L.succ q)) s₂ := by
  obtain ⟨ε, hε, gap⟩ := hL.exists_gap
  -- the vertices are away from the double points
  obtain ⟨ε₂, hε₂, gap₂⟩ := exists_uniform hL.finite_doublePoints (fun z ε => ∀ p : L.Vtx, ε ≤ dist (L.pt p) z)
    (fun _ _ _ hδ h p => hδ.trans (h p)) fun z hz => by
      have hne : ∀ p, L.pt p ≠ z := fun p e => by
        obtain ⟨x, hx, y, hy, hxy, k1, k2⟩ := hz
        exact hxy ((hL.vtx hx p (k1.trans e.symm)).trans (hL.vtx hy p (k2.trans e.symm)).symm)
      obtain ⟨ε, h1, h2⟩ := exists_uniform (Set.finite_univ (α := L.Vtx)) (fun p ε => ε ≤ dist (L.pt p) z) (fun _ _ _ hδ h => hδ.trans h)
        fun p _ => ⟨_, dist_pos.2 (hne p), le_rfl⟩
      exact ⟨ε, h1, fun p => h2 p (mem_univ _)⟩
  set η := min ε ε₂ / 3 with hη
  have hη0 : 0 < η := div_pos (lt_min hε hε₂) (by norm_num)
  have hηε : 3 * η ≤ ε := by rw [hη, mul_div_cancel₀ _ (by norm_num : (3 : ℝ) ≠ 0)]; exact min_le_left _ _
  have hηε₂ : 3 * η ≤ ε₂ := by rw [hη, mul_div_cancel₀ _ (by norm_num : (3 : ℝ) ≠ 0)]; exact min_le_right _ _
  -- the points over the double points
  set Z : Set (Fin 3 → ℝ) := {x | x ∈ L.carrier ∧ pr x ∈ L.doublePoints} with hZ
  have hZf : Z.Finite := by
    refine (hL.finite_doublePoints.biUnion (t := fun z => {x | x ∈ L.carrier ∧ pr x = z}) fun z hz => ?_).subset
      fun x hx => mem_biUnion hx.2 ⟨hx.1, rfl⟩
    obtain ⟨x, hx, y, hy, hxy, h1, h2⟩ := hz
    refine (Set.toFinite {x, y}).subset fun w hw => ?_
    exact hL.two hx hy hw.1 hxy (h1.trans h2.symm) (hw.2.trans h1.symm)
  have other : ∀ x ∈ Z, ∃ y ∈ L.carrier, x ≠ y ∧ pr x = pr y := by
    rintro x ⟨hx, a, ha, b, hb, hab, h1, h2⟩
    by_cases h : x = a
    · exact ⟨b, hb, h ▸ hab, h2.symm⟩
    · exact ⟨a, ha, h, h1.symm⟩
  have hnear : ∀ x ∈ Z, ∃ (f : (Fin 3 → ℝ) × (Fin 3 → ℝ)) (t δ : ℝ),
      (∃ p : L.Vtx, f = (L.vert p, L.vert (L.succ p))) ∧ 0 < δ ∧ 0 < t - δ ∧ t + δ < 1 ∧
      x = at' f t ∧ δ * dist f.1 f.2 < η ∧ pr (at' f (t - δ)) ∉ B ∧ pr (at' f (t + δ)) ∉ B := by
    intro x hx
    obtain ⟨y, hy, hxy, e⟩ := other x hx
    obtain ⟨p, hp⟩ := exists_seg hx.1
    obtain ⟨t, t0, t1, ht⟩ := exists_at' (f := (L.vert p, L.vert (L.succ p))) hp
    have hv := hL.ne_vert hx.1 hy hxy e
    have t0' : 0 < t := lt_of_le_of_ne t0 fun h => hv p (by rw [ht, ← h, at'_zero]; rfl)
    have t1' : t < 1 := lt_of_le_of_ne t1 fun h => hv (L.succ p) (by rw [ht, h, at'_one]; rfl)
    have hd : 0 < dist (L.vert p) (L.vert (L.succ p)) := dist_pos.2 (vert_ne p)
    set d := dist (L.vert p) (L.vert (L.succ p))
    set m := min (min t (1 - t)) (η / d) with hm
    have hm0 : 0 < m := lt_min (lt_min t0' (by linarith)) (div_pos hη0 hd)
    have m1 : m ≤ t := (min_le_left _ _).trans (min_le_left _ _)
    have m2 : m ≤ 1 - t := (min_le_left _ _).trans (min_le_right _ _)
    have m3 : m * d ≤ η := (le_div_iff₀ hd).1 (min_le_right _ _)
    -- the forbidden values are finitely many
    have hinj : Function.Injective fun s => pr (at' (L.vert p, L.vert (L.succ p)) s) := fun s s' h => by
      have h1 : (s - s') • (L.pt (L.succ p) - L.pt p) = 0 := by
        have h2 := sub_eq_zero.2 h
        rw [← h2]; simp only [at', pt, map_add, map_smul]; module
      exact sub_eq_zero.1 ((eq_zero_or_eq_zero_of_smul_eq_zero h1).resolve_right (sub_ne_zero.2 (hL.pt_ne p).symm))
    have hF : ({r | pr (at' (L.vert p, L.vert (L.succ p)) (t - r)) ∈ B} ∪ {r | pr (at' (L.vert p, L.vert (L.succ p)) (t + r)) ∈ B}).Finite :=
      (hB.preimage ((hinj.comp fun a b h => by simpa using h).injOn)).union
        (hB.preimage ((hinj.comp fun a b h => by simpa using h).injOn))
    obtain ⟨r, ⟨r0, r1⟩, hr⟩ := ((Ioo_infinite hm0).diff hF).nonempty
    have hrd : r * d < η := (mul_lt_mul_of_pos_right r1 hd).trans_le m3
    exact ⟨_, t, r, ⟨p, rfl⟩, r0, by linarith, by linarith, ht, hrd, fun h => hr (Or.inl h), fun h => hr (Or.inr h)⟩
  choose! f t δ hfp hδ0 hl hr hxt hδη hB1 hB2 using hnear
  have hfn : ∀ x ∈ Z, (f x).1 ≠ (f x).2 := fun x hx => by
    obtain ⟨p, hp⟩ := hfp x hx; rw [hp]; exact vert_ne _
  have hdist : ∀ x ∈ Z, ∀ s, dist (at' (f x) s) x = |s - t x| * dist (f x).1 (f x).2 := fun x hx s => by
    rw [← dist_at']; exact congrArg _ (hxt x hx)
  set S : Set (Fin 3 → ℝ) := ⋃ x ∈ Z, {at' (f x) (t x - δ x), at' (f x) (t x + δ x)} with hS
  have hSf : S.Finite := hZf.biUnion fun x _ => Set.toFinite _
  have hSp : ∀ s ∈ S, ∃ x ∈ Z, ∃ p, s ∈ L.seg p ∧ x ∈ L.seg p ∧ s ≠ x ∧ dist s x < η := by
    intro s hs
    obtain ⟨x, hx, hs⟩ := mem_iUnion₂.1 hs
    have h0 := hδ0 x hx
    have h1 := hl x hx
    have h2 := hr x hx
    have h3 := hδη x hx
    have h4 := hfn x hx
    obtain ⟨p, hp⟩ := hfp x hx
    have hseg : ∀ s, 0 ≤ s → s ≤ 1 → at' (f x) s ∈ L.seg p := fun s h0 h1 => by
      have := at'_mem (f x) h0 h1; rw [hp] at this ⊢; exact this
    refine ⟨x, hx, p, ?_, (hxt x hx).symm ▸ hseg (t x) (by linarith) (by linarith), ?_, ?_⟩
    · rcases hs with rfl | rfl <;> exact hseg _ (by linarith) (by linarith)
    · rcases hs with rfl | rfl <;> intro e <;> have := at'_injective h4 (e.trans (hxt x hx)) <;> linarith
    · rcases hs with rfl | rfl <;> rw [hdist x hx]
      · rwa [sub_sub_cancel_left, abs_neg, abs_of_pos h0]
      · rwa [add_sub_cancel_left, abs_of_pos h0]
  have hSL : S ⊆ L.carrier := fun s hs => by
    obtain ⟨x, -, p, h, -⟩ := hSp s hs; exact seg_sub _ h
  -- the new vertices are not over double points
  have hSd : ∀ s ∈ S, pr s ∉ L.doublePoints := by
    intro s hs hd
    obtain ⟨x, hx, p, h1, hxp, h2, h3⟩ := hSp s hs
    have h4 : pr s ≠ pr x := fun e => h2 (hL.inj h1 hxp e)
    have h5 := (gap _ hx.2).1 _ hd h4
    have h6 := dist_pr s x
    rw [dist_comm] at h5; linarith
  obtain ⟨M, g1, g2, g3, g4, g5⟩ := L.exists_vertices hSf hSL
  have hreg : M.IsRegularProj := by
    refine ⟨fun x hx y hy z hz => hL.1 x (g2 ▸ hx) y (g2 ▸ hy) z (g2 ▸ hz), fun i j x hx h => ?_⟩
    rw [g2] at hx
    have hv : (M.comp i).v j ∈ L.carrier := g2 ▸ seg_sub (L := M) ⟨i, j⟩ (left_mem _)
    rcases g5 _ (mem_dedges_vert (L := M) ⟨i, j⟩) with h1 | ⟨y, h1⟩
    · by_contra hne
      exact hSd _ h1 ⟨_, hv, x, hx, Ne.symm hne, rfl, h⟩
    · obtain ⟨q, hq⟩ := exists_vtx' h1
      change (M.comp i).v j = _ at hq
      rw [hq]; exact hL.vtx hx q (h.trans (congrArg pr hq))
  -- each new edge is a part of an old one
  have part : ∀ v : M.Vtx, ∃ (q : L.Vtx) (s₁ s₂ : ℝ), 0 ≤ s₁ ∧ s₁ < s₂ ∧ s₂ ≤ 1 ∧
      M.vert v = at' (L.vert q, L.vert (L.succ q)) s₁ ∧ M.vert (M.succ v) = at' (L.vert q, L.vert (L.succ q)) s₂ := by
    intro v
    obtain ⟨e, he, s₁, s₂, h1, h2, h3, h4⟩ := g3 _ (mem_dedges_vert v)
    obtain ⟨q, rfl⟩ := exists_vtx he
    exact ⟨q, s₁, s₂, h1, h2, h3, congrArg Prod.fst h4, congrArg Prod.snd h4⟩
  have sub : ∀ (v : M.Vtx) (q : L.Vtx) (s₁ s₂ : ℝ), 0 ≤ s₁ → s₁ < s₂ → s₂ ≤ 1 →
      M.vert v = at' (L.vert q, L.vert (L.succ q)) s₁ → M.vert (M.succ v) = at' (L.vert q, L.vert (L.succ q)) s₂ →
      M.seg v ⊆ L.seg q := by
    intro v q s₁ s₂ h0 h1 h2 e1 e2
    unfold seg; rw [e1, e2]
    exact (convex_segment _ _).segment_subset (at'_mem (_, _) h0 (h1.le.trans h2)) (at'_mem (_, _) (h0.trans h1.le) h2)
  have hSv : ∀ s ∈ S, ∃ q : M.Vtx, s = M.vert q := fun s hs => by
    obtain ⟨y, hy⟩ := g4 s hs; exact exists_vtx' hy
  -- a new vertex on an edge is an end of this edge
  have ends : ∀ s ∈ S, ∀ v : M.Vtx, s ∈ M.seg v → s = M.vert v ∨ s = M.vert (M.succ v) := by
    intro s hs v hv
    obtain ⟨q, rfl⟩ := hSv s hs
    by_cases hqv : v = q
    · exact Or.inl (by rw [hqv])
    · rcases seg_meet hqv hv (left_mem q) with ⟨e, -⟩ | ⟨-, e⟩
      · exact Or.inr (by rw [e])
      · exact Or.inl e
  -- the edges at the crossings are short
  have near : ∀ (v : M.Vtx) x, x ∈ Z → x ∈ M.seg v → dist (M.vert v) x < η ∧ dist (M.vert (M.succ v)) x < η := by
    intro v x hx hxv
    obtain ⟨q, s₁, s₂, h0, h1, h2, e1, e2⟩ := part v
    obtain ⟨y, hy, hxy, e⟩ := other x hx
    have hxt' := hxt x hx
    have k0 := hδ0 x hx
    have k1 := hl x hx
    have k2 := hr x hx
    have hfn := hfn x hx
    obtain ⟨p, hp⟩ := hfp x hx
    have hxp : x ∈ L.seg p := by
      have := at'_mem (f x) (t := t x) (by linarith) (by linarith)
      rw [← hxt x hx, hp] at this; exact this
    obtain rfl : q = p := hL.seg_eq hy hxy e (sub v q s₁ s₂ h0 h1 h2 e1 e2 hxv) hxp
    rw [← hp] at e1 e2
    have hst : s₁ ≤ t x ∧ t x ≤ s₂ := by
      refine segment_params hfn h1.le ?_
      rw [← hxt', ← e1, ← e2]; exact hxv
    have m1 : t x - δ x ≤ s₁ := by
      by_contra hc
      have hc := not_le.1 hc
      have hs : at' (f x) (t x - δ x) ∈ S := mem_iUnion₂.2 ⟨x, hx, Or.inl rfl⟩
      have hm : at' (f x) (t x - δ x) ∈ M.seg v := by
        unfold seg; rw [e1, e2]; exact mem_segment_at' hc.le (by linarith)
      rcases ends _ hs v hm with h | h
      · rw [e1] at h; exact hc.ne' (at'_injective hfn h)
      · rw [e2] at h; have := at'_injective hfn h; linarith
    have m2 : s₂ ≤ t x + δ x := by
      by_contra hc
      have hc := not_le.1 hc
      have hs : at' (f x) (t x + δ x) ∈ S := mem_iUnion₂.2 ⟨x, hx, Or.inr rfl⟩
      have hm : at' (f x) (t x + δ x) ∈ M.seg v := by
        unfold seg; rw [e1, e2]; exact mem_segment_at' (by linarith) hc.le
      rcases ends _ hs v hm with h | h
      · rw [e1] at h; have := at'_injective hfn h; linarith
      · rw [e2] at h; exact hc.ne (at'_injective hfn h)
    have hD : 0 ≤ dist (f x).1 (f x).2 := dist_nonneg
    have hbd : δ x * dist (f x).1 (f x).2 < η := hδη x hx
    have key : ∀ s, |s - t x| ≤ δ x → dist (at' (f x) s) x < η := fun s h => by
      rw [hdist x hx]; exact (mul_le_mul_of_nonneg_right h hD).trans_lt hbd
    rw [e1, e2]
    exact ⟨key _ (abs_le.2 ⟨by linarith, by linarith⟩), key _ (abs_le.2 ⟨by linarith, by linarith⟩)⟩
  have inZ : ∀ {v w : M.Vtx} {x y}, x ∈ M.seg v → y ∈ M.seg w → pr x = pr y → x ≠ y → x ∈ Z ∧ y ∈ Z := by
    intro v w x y hx hy h hxy
    have hx' := g2 ▸ seg_sub v hx
    have hy' := g2 ▸ seg_sub w hy
    exact ⟨⟨hx', x, hx', y, hy', hxy, rfl, h.symm⟩, ⟨hy', x, hx', y, hy', hxy, h, rfl⟩⟩
  have ball : ∀ {v w : M.Vtx} {x y}, x ∈ M.seg v → y ∈ M.seg w → pr x = pr y → x ≠ y →
      M.hull₂ v w ⊆ Metric.ball (pr x) η := by
    intro v w x y hx hy h hxy
    obtain ⟨z1, z2⟩ := inZ hx hy h hxy
    refine convexHull_min ?_ (convex_ball _ _)
    rintro _ (rfl | rfl | rfl | rfl)
    · exact (dist_pr _ _).trans_lt (near v x z1 hx).1
    · exact (dist_pr _ _).trans_lt (near v x z1 hx).2
    · rw [h]; exact (dist_pr _ _).trans_lt (near w y z2 hy).1
    · rw [h]; exact (dist_pr _ _).trans_lt (near w y z2 hy).2
  -- one half of `clean`
  have half : ∀ {v w u : M.Vtx} {x y z}, x ∈ M.seg v → y ∈ M.seg w → pr x = pr y → x ≠ y → u ≠ v →
      z ∈ M.seg u → pr z ∈ M.hull₂ v w → (∀ q, M.seg u ⊆ L.seg q → x ∈ L.seg q → pr z = M.pt v ∨ pr z = M.pt (M.succ v)) := by
    intro v w u x y z hx hy h hxy huv hz hzh q hq hxq
    obtain ⟨z1, z2⟩ := inZ hx hy h hxy
    obtain ⟨q', s₁, s₂, h0, h1, h2, e1, e2⟩ := part v
    have hsub := sub v q' s₁ s₂ h0 h1 h2 e1 e2
    obtain rfl : q' = q := hL.seg_eq z2.1 hxy h (hsub hx) hxq
    -- the point lies on the line of the edge
    have hline : side (M.pt v) (M.pt (M.succ v)) (pr z) = 0 := by
      obtain ⟨r, -, -, hr⟩ := exists_at' (f := (L.vert q', L.vert (L.succ q'))) (hq hz)
      unfold pt; rw [e1, e2, hr]
      unfold side at'
      simp only [map_add, map_smul, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring
    have hside : side (M.pt v) (M.pt (M.succ v)) (M.pt (M.succ w)) ≠ 0 := by
      rcases hreg.crosses hx hy hxy h with h | h
      exacts [h.hd.ne', h.hb.ne]
    have hy' : pr x ∈ segment ℝ (M.pt w) (M.pt (M.succ w)) := h ▸ pr_mem_segment hy
    have := hull_line (pr_mem_segment hx) hy' hside hzh hline
    obtain ⟨z', hz', e⟩ := exists_pr this
    obtain rfl : z' = z := hL.inj (hsub hz') (hq hz) e
    rcases seg_meet huv hz hz' with ⟨-, e⟩ | ⟨e, e'⟩
    · exact Or.inl (congrArg pr e)
    · exact Or.inr (by rw [e', e]; rfl)
  have hoff : ∀ v : M.Vtx, M.pt v ∉ B ∨ ∃ p, M.vert v = L.vert p := fun v => by
    rcases g5 _ (mem_dedges_vert v) with h1 | ⟨y, h1⟩
    · left
      obtain ⟨x, hx, hs⟩ := mem_iUnion₂.1 h1
      unfold pt
      rcases hs with h | h
      · change M.vert v = _ at h; rw [h]; exact hB1 x hx
      · change M.vert v = _ at h; rw [h]; exact hB2 x hx
    · exact Or.inr (exists_vtx' h1)
  have hold : ∀ p, (∃ v, M.vert v = L.vert p) ∧ ∀ v w, ∀ z ∈ M.doublePoints, z ∈ segment ℝ (M.pt v) (M.pt (M.succ v)) →
      z ∈ segment ℝ (M.pt w) (M.pt (M.succ w)) → L.pt p ∉ M.hull₂ v w := by
    refine fun p => ⟨?_, fun v w z hz h1 h2 hp => ?_⟩
    · obtain ⟨v, hv⟩ := exists_seg (L := M) (g2.symm ▸ seg_sub p (left_mem p))
      obtain ⟨q, s₁, s₂, h0, h1, h2, e1, e2⟩ := part v
      have hne : (L.vert q, L.vert (L.succ q)).1 ≠ (L.vert q, L.vert (L.succ q)).2 := vert_ne q
      have hpq := sub v q s₁ s₂ h0 h1 h2 e1 e2 hv
      have par : ∀ r, L.vert p = at' (L.vert q, L.vert (L.succ q)) r → s₁ ≤ r ∧ r ≤ s₂ := fun r hr => by
        refine segment_params hne h1.le ?_
        rw [← hr, ← e1, ← e2]; exact hv
      have hcase : L.vert p = L.vert q ∨ L.vert p = L.vert (L.succ q) := by
        by_cases h : p = q
        · exact Or.inl (by rw [h])
        · rcases seg_meet h (left_mem p) hpq with ⟨-, h⟩ | ⟨h, -⟩
          exacts [Or.inl h, Or.inr (by rw [h])]
      rcases hcase with h | h
      · have h3 := (par 0 (by rw [h, at'_zero])).1
        exact ⟨v, by rw [e1, le_antisymm h3 h0, at'_zero, h]⟩
      · have h3 := (par 1 (by rw [h, at'_one])).2
        exact ⟨M.succ v, by rw [e2, le_antisymm h2 h3, at'_one, h]⟩
    · have hz' : z ∈ L.doublePoints := by
        unfold doublePoints at hz ⊢; rw [← g2]; exact hz
      have nr : ∀ v, z ∈ segment ℝ (M.pt v) (M.pt (M.succ v)) → dist (M.pt v) z < η ∧ dist (M.pt (M.succ v)) z < η := fun v h => by
        obtain ⟨X, hX, rfl⟩ := exists_pr h
        obtain ⟨a1, a2⟩ := near v X ⟨g2 ▸ seg_sub v hX, hz'⟩ hX
        exact ⟨(dist_pr _ _).trans_lt a1, (dist_pr _ _).trans_lt a2⟩
      have hb : M.hull₂ v w ⊆ Metric.ball z η := by
        refine convexHull_min ?_ (convex_ball _ _)
        rintro _ (rfl | rfl | rfl | rfl)
        exacts [(nr v h1).1, (nr v h1).2, (nr w h2).1, (nr w h2).2]
      have h3 := Metric.mem_ball.1 (hb hp)
      have h4 := gap₂ z hz' p
      linarith
  refine ⟨M, g1, g2, ⟨hreg, ?_, ?_, ?_⟩, hoff, hold, part⟩
  · intro v w x y hx hy h hlt
    have hxy : x ≠ y := fun e => hlt.ne (by rw [e])
    obtain ⟨z1, z2⟩ := inZ hx hy h hxy
    have g := (gap _ z1.2).2.2 x z1.1 y z2.1 hxy rfl h.symm
    rw [abs_of_neg (by linarith)] at g
    have hd : ∀ {a b : Fin 3 → ℝ}, dist a b < η → b 2 - η < a 2 ∧ a 2 < b 2 + η := fun {a b} h => by
      have := (dist_le_pi_dist a b 2).trans_lt h
      rw [Real.dist_eq, abs_lt] at this
      constructor <;> linarith
    have a1 := hd (near v x z1 hx).1
    have a2 := hd (near v x z1 hx).2
    have a3 := hd (near w y z2 hy).1
    have a4 := hd (near w y z2 hy).2
    refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
  · intro v w x y hx hy h hxy u huv huw z hz hz'
    obtain ⟨z1, z2⟩ := inZ hx hy h hxy
    obtain ⟨z', hzu, rfl⟩ := exists_pr hz'
    obtain ⟨q, s₁, s₂, h0, h1, h2, e1, e2⟩ := part u
    have hsub := sub u q s₁ s₂ h0 h1 h2 e1 e2
    obtain ⟨x', hx', e⟩ := (gap _ z1.2).2.1 q z' (hsub hzu)
      ((Metric.mem_ball.1 (ball hx hy h hxy hz)).trans (by linarith))
    rcases hL.two z1.1 z2.1 (seg_sub q hx') hxy h e with rfl | rfl
    · exact (half hx hy h hxy huv hzu hz q hsub hx').imp_right Or.inl
    · have hz2 : pr z' ∈ M.hull₂ w v := by
        have : M.hull₂ w v = M.hull₂ v w := by
          unfold hull₂; congr 1; ext a; simp only [mem_insert_iff, mem_singleton_iff]; tauto
        rw [this]; exact hz
      exact Or.inr (Or.inr (half hy hx h.symm hxy.symm huw hzu hz2 q hsub hx'))
  · intro v w x y v' w' x' y' hx hy h hxy hx' hy' h' hxy' hne
    obtain ⟨z1, -⟩ := inZ hx hy h hxy
    obtain ⟨z1', -⟩ := inZ hx' hy' h' hxy'
    have g := (gap _ z1.2).1 _ z1'.2 hne.symm
    refine Set.disjoint_left.2 fun a h1 h2 => ?_
    have k1 := Metric.mem_ball.1 (ball hx hy h hxy h1)
    have k2 := Metric.mem_ball.1 (ball hx' hy' h' hxy' h2)
    have := dist_triangle_left (pr x) (pr x') a
    linarith

/-- **A link with a regular projection has a subdivision with short edges at the crossings.** -/
theorem IsRegularProj.exists_fine (hL : L.IsRegularProj) :
    ∃ L' : PolygonalLink ℝ (Fin 3 → ℝ), DeltaEquiv L L' ∧ L'.carrier = L.carrier ∧ L'.Fine :=
  let ⟨L', h1, h2, h3, _⟩ := hL.exists_fine_off finite_empty
  ⟨L', h1, h2, h3⟩

end PolygonalLink

end QOU.MathlibExt.PL
