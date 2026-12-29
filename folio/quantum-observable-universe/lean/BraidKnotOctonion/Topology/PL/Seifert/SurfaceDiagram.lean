/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.SheetIndex
import BraidKnotOctonion.Topology.PL.Seifert.SurfaceCount

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# A link diagram for the boundary of a Seifert surface

Let a connected Seifert surface with boundary `L` be in general position over the plane. Then `L` has a regular projection
(`Generic.isRegularProj`), and a subdivision of `L` with short edges at the crossings has a diagram for which the space of the colourings that vanish
on one edge has dimension at most `1 - χ` (`Generic.exists_diagram`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set MathlibExt.LinkDiagram PolygonalLink

namespace SeifertSurface

variable {L : PolygonalLink ℝ (Fin 3 → ℝ)} {S : SeifertSurface L}

/-- Each edge of the link is a boundary edge of a triangle. -/
lemma exists_dart (p : L.Vtx) : ∃ q : S.T × Fin 3, S.Bd q.1 q.2 ∧ S.pos (S.tri q.1 q.2) = L.vert p ∧ S.pos (S.tri q.1 (q.2 + 1)) = L.vert (L.succ p) := by
  have h := mem_dedges_vert p
  rw [S.boundary] at h
  obtain ⟨T, k, e, h'⟩ := h
  exact ⟨(T, k), fun T' l h => h' T' l (Prod.ext h.1 h.2), (congrArg Prod.fst e).symm, (congrArg Prod.snd e).symm⟩

lemma seg_of_eq {a b : Fin 3 → ℝ} {p : L.Vtx} (h : (a, b) = (L.vert p, L.vert (L.succ p))) : segment ℝ a b = L.seg p := by
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj h; rfl

lemma ln_eq (T : S.T) (k : Fin 3) (s : ℝ) : S.ln T k s = pr (at' (S.pos (S.tri T k), S.pos (S.tri T (k + 1))) s) := by
  simp only [ln, at', map_add, map_smul, P]

namespace Generic

variable (hS : S.Generic)
include hS

lemma ht_ln (T : S.T) (k : Fin 3) (s : ℝ) : S.ht T (S.ln T k s) = at' (S.pos (S.tri T k), S.pos (S.tri T (k + 1))) s 2 := by
  unfold ln
  rw [hS.ht_edge (by ring)]
  simp only [at', Pi.add_apply, Pi.smul_apply, smul_eq_mul]

/-- The point of the link over a vertex. -/
lemma eq_pos_of_pr {x : Fin 3 → ℝ} (hx : x ∈ L.carrier) {v : S.V} (h : pr x = S.P v) : x = S.pos v := by
  obtain ⟨p, hp⟩ := exists_seg hx
  obtain ⟨⟨T, k⟩, -, e1, e2⟩ := exists_dart (S := S) p
  unfold seg at hp
  rw [← e1, ← e2] at hp
  have h1 : S.P v ∈ segment ℝ (S.P (S.tri T k)) (S.P (S.tri T (k + 1))) := h ▸ pr_mem_segment hp
  have hne : pr (S.pos (S.tri T k)) ≠ pr (S.pos (S.tri T (k + 1))) := fun e => S.tri_ne T k (hS.P_injective e)
  have : v = S.tri T k ∨ v = S.tri T (k + 1) := by
    by_contra hc
    push_neg at hc
    exact hS.notMem_segment (S.tri_ne T k) hc.1 hc.2 h1
  rcases this with rfl | rfl
  · exact eq_of_pr_eq_of_mem_segment hne hp (left_mem_segment ℝ _ _) h
  · exact eq_of_pr_eq_of_mem_segment hne hp (right_mem_segment ℝ _ _) h

/-- **The boundary of a surface in general position has a regular projection.** -/
theorem isRegularProj : L.IsRegularProj := by
  refine ⟨fun x hx y hy z hz h1 h2 => ?_, fun i j x hx h => ?_⟩
  · by_cases hv : ∃ v, pr x = S.P v
    · obtain ⟨v, hv⟩ := hv
      exact Or.inl ((hS.eq_pos_of_pr hx hv).trans (hS.eq_pos_of_pr hy (h1 ▸ hv)).symm)
    · push_neg at hv
      have key : ∀ w ∈ L.carrier, ∃ a b, a ≠ b ∧ w ∈ segment ℝ (S.pos a) (S.pos b) := fun w hw => by
        obtain ⟨p, hp⟩ := exists_seg hw
        obtain ⟨⟨T, k⟩, -, e1, e2⟩ := exists_dart (S := S) p
        refine ⟨_, _, S.tri_ne T k, ?_⟩
        rw [e1, e2]; exact hp
      have same : ∀ {a b c d : S.V} {w w' : Fin 3 → ℝ}, a ≠ b → w ∈ segment ℝ (S.pos a) (S.pos b) → w' ∈ segment ℝ (S.pos c) (S.pos d) →
          s(a, b) = s(c, d) → pr w = pr w' → w = w' := by
        intro a b c d w w' hab hw hw' e h
        have hne : pr (S.pos a) ≠ pr (S.pos b) := fun e => hab (hS.P_injective e)
        rcases Sym2.eq_iff.1 e with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
        · exact eq_of_pr_eq_of_mem_segment hne hw hw' h
        · rw [segment_symm] at hw'; exact eq_of_pr_eq_of_mem_segment hne hw hw' h
      obtain ⟨a, b, hab, ha⟩ := key x hx
      obtain ⟨c, d, hcd, hc⟩ := key y hy
      obtain ⟨e, f, hef, he⟩ := key z hz
      rcases hS.eq_of_three hab hcd hef hv (pr_mem_segment ha) (h1 ▸ pr_mem_segment hc) (h2 ▸ pr_mem_segment he) with h | h | h
      · exact Or.inl (same hab ha hc h h1)
      · exact Or.inr (Or.inl (same hab ha he h h2))
      · exact Or.inr (Or.inr (same hcd hc he h (h1.symm.trans h2)))
  · obtain ⟨⟨T, k⟩, -, e1, -⟩ := exists_dart (S := S) ⟨i, j⟩
    change S.pos (S.tri T k) = (L.comp i).v j at e1
    rw [← e1] at h ⊢
    exact hS.eq_pos_of_pr hx h

/-- **A diagram of the boundary with an index and at most `1 - χ` independent colourings.** -/
theorem exists_diagram (hc : S.Connected) (hL : L.dedges.Nonempty) :
    ∃ (M : PolygonalLink ℝ (Fin 3 → ℝ)) (_ : Fintype M.doublePoints) (_ : DecidableEq M.doublePoints) (D : Shadow M.Vtx M.doublePoints)
      (ε : M.doublePoints → Bool), DeltaEquiv L M ∧ M.Fine ∧ D.Fits Finset.univ ε (fun p => M.vert p 2) ∧
      D.IsLift Finset.univ (fun p => M.vert p 2) M ∧ (∃ v₀, ∀ x, D.r v₀ ∉ D.hull x) ∧
      (∃ n, IsIndex D.σ D.a D.c n) ∧ ∀ (K : Type) [CommRing K] [IsDomain K] (v₀ : M.Vtx) [Module.Finite K (Col K D.σ D.a D.c ε v₀)],
        (Module.finrank K (Col K D.σ D.a D.c ε v₀) : ℤ) ≤ 1 - S.euler := by
  -- the points where an interior edge meets a boundary edge
  set B : Set (ℝ × ℝ) := {y | ∃ (e : S.IE) (q : S.T × Fin 3), S.Bd q.1 q.2 ∧ y ∈ S.ed e.1.1 e.1.2 ∧ y ∈ S.ed q.1 q.2} with hB
  have hne : ∀ (e : S.IE) (q : S.T × Fin 3), S.Bd q.1 q.2 → s(S.tri e.1.1 e.1.2, S.tri e.1.1 (e.1.2 + 1)) ≠ s(S.tri q.1 q.2, S.tri q.1 (q.2 + 1)) :=
    fun e q hq h => by
      obtain ⟨l, hl⟩ := e.exists_opp
      rcases dart_of_pair h with ⟨h1, h2⟩ | h1
      · exact hq e.op l (by rw [h1, h2]; exact hl)
      · exact hq _ _ h1.symm
  have hBf : B.Finite := hS.finite_Zs.subset fun y ⟨e, q, hq, h1, h2⟩ =>
    ⟨_, _, _, _, S.tri_ne _ _, S.tri_ne _ _, hne e q hq, openSegment_subset_segment ℝ _ _ h1, openSegment_subset_segment ℝ _ _ h2⟩
  have hreg := hS.isRegularProj
  obtain ⟨M, g1, g2, hM, goff, gold, part⟩ := hreg.exists_fine_off hBf
  haveI : Finite M.doublePoints := hM.reg.finite_doublePoints
  letI : Fintype M.doublePoints := Fintype.ofFinite _
  letI : DecidableEq M.doublePoints := Subtype.instDecidableEq
  obtain ⟨D, ε, hfit, hlift, hr, hσ, hx⟩ := hM.exists_shadow_vert
  -- the edges of the diagram on the edges of the triangles
  have hq : ∀ v : M.Vtx, ∃ (q : S.T × Fin 3) (s₁ s₂ : ℝ), S.Bd q.1 q.2 ∧ 0 ≤ s₁ ∧ s₁ < s₂ ∧ s₂ ≤ 1 ∧
      M.vert v = at' (S.pos (S.tri q.1 q.2), S.pos (S.tri q.1 (q.2 + 1))) s₁ ∧
      M.vert (M.succ v) = at' (S.pos (S.tri q.1 q.2), S.pos (S.tri q.1 (q.2 + 1))) s₂ := fun v => by
    obtain ⟨p, s₁, s₂, h0, h1, h2, e1, e2⟩ := part v
    obtain ⟨q, hb, e3, e4⟩ := exists_dart (S := S) p
    exact ⟨q, s₁, s₂, hb, h0, h1, h2, by rw [e3, e4]; exact e1, by rw [e3, e4]; exact e2⟩
  choose q s₁ s₂ hb h0 h1 h2 e1 e2 using hq
  have r1 : ∀ v, D.r v = S.ln (q v).1 (q v).2 (s₁ v) := fun v => by rw [hr, ln_eq, ← e1]; rfl
  have r2 : ∀ v, D.r (D.σ v) = S.ln (q v).1 (q v).2 (s₂ v) := fun v => by rw [hr, hσ, ln_eq, ← e2]; rfl
  have lnd : ∀ v s s', S.ln (q v).1 (q v).2 s = S.ln (q v).1 (q v).2 s' → s = s' := fun v s s' h => by
    have h3 : (s - s') • (S.P (S.tri (q v).1 ((q v).2 + 1)) - S.P (S.tri (q v).1 (q v).2)) = 0 := by
      have h2 := sub_eq_zero.2 h
      rw [← h2]; unfold ln; module
    exact sub_eq_zero.1 ((eq_zero_or_eq_zero_of_smul_eq_zero h3).resolve_right (sub_ne_zero.2 fun e => S.tri_ne _ _ (hS.P_injective e.symm)))
  have mem_ln : ∀ v s, s₁ v < s → s < s₂ v → S.ln (q v).1 (q v).2 s ∈ S.ed (q v).1 (q v).2 := fun v s a b =>
    ⟨1 - s, s, by linarith [h2 v], by linarith [h0 v], by ring, rfl⟩
  have seg_ln : ∀ v z, z ∈ openSegment ℝ (D.r v) (D.r (D.σ v)) → ∃ s, s₁ v < s ∧ s < s₂ v ∧ z = S.ln (q v).1 (q v).2 s := by
    rintro v z ⟨a, b, ha, hb', hab, rfl⟩
    refine ⟨a * s₁ v + b * s₂ v, ?_, ?_, by rw [r1, r2, ln_mix _ _ _ _ _ _ hab]⟩
    · have := mul_lt_mul_of_pos_left (h1 v) hb'
      have h3 : (a + b) * s₁ v = s₁ v := by rw [hab, one_mul]
      linarith
    · have := mul_lt_mul_of_pos_left (h1 v) ha
      have h3 : (a + b) * s₂ v = s₂ v := by rw [hab, one_mul]
      linarith
  have xa : ∀ x : M.doublePoints, x.1 ∈ openSegment ℝ (D.r (D.a x)) (D.r (D.σ (D.a x))) := fun x =>
    mem_openSegment_of_ne_left_right
      (fun e => (D.cross x).ha.ne' (e ▸ side_of_mem (hx x).2)) (fun e => (D.cross x).hb.ne (e ▸ side_of_mem (hx x).2)) (hx x).1
  have xc : ∀ x : M.doublePoints, x.1 ∈ openSegment ℝ (D.r (D.c x)) (D.r (D.σ (D.c x))) := fun x =>
    mem_openSegment_of_ne_left_right
      (fun e => (D.cross x).hc.ne (e ▸ side_of_mem (hx x).1)) (fun e => (D.cross x).hd.ne' (e ▸ side_of_mem (hx x).1)) (hx x).2
  -- the heights at the crossings
  have htv : ∀ v s, S.ht (q v).1 (S.ln (q v).1 (q v).2 s) = at' (S.pos (S.tri (q v).1 (q v).2), S.pos (S.tri (q v).1 ((q v).2 + 1))) s 2 := fun v s =>
    hS.ht_ln _ _ _
  have htm : ∀ v z, z ∈ openSegment ℝ (D.r v) (D.r (D.σ v)) → S.ht (q v).1 z ∈ openSegment ℝ (M.vert v 2) (M.vert (M.succ v) 2) := by
    rintro v z ⟨a, b, ha, hb', hab, rfl⟩
    refine ⟨a, b, ha, hb', hab, ?_⟩
    rw [ht_affine _ _ _ hab, r1, r2, htv, htv, ← e1, ← e2]; rfl
  -- the strand above is higher
  have hhigh : ∀ x : M.doublePoints, S.ht (q (und D.a D.c ε x)).1 x.1 < S.ht (q (ovr D.a D.c ε x)).1 x.1 := fun x => by
    have a1 := htm _ _ (xa x)
    have c1 := htm _ _ (xc x)
    have hf := hfit x (Finset.mem_univ x)
    have cl : ∀ {s t u v y z : ℝ}, Shadow.Under s t u v → y ∈ openSegment ℝ s t → z ∈ openSegment ℝ u v → y < z := by
      rintro s t u v y z ⟨k1, k2, k3, k4⟩ hy hz
      have m1 : y ≤ max s t := (convex_Iic (max s t)).openSegment_subset (le_max_left s t) (le_max_right s t) hy
      have m2 : min u v ≤ z := (convex_Ici (min u v)).openSegment_subset (min_le_left u v) (min_le_right u v) hz
      exact m1.trans_lt ((max_lt (lt_min k1 k2) (lt_min k3 k4)).trans_le m2)
    rw [hσ] at hf
    unfold und ovr
    cases he : ε x
    · exact cl (hf.2 he) a1 c1
    · exact cl (hf.1 he) c1 a1
  have xq : ∀ x : M.doublePoints, (q (D.a x)).1 ≠ (q (D.c x)).1 := fun x e => by
    have h := hhigh x
    unfold und ovr at h
    cases he : ε x <;> rw [he] at h <;> simp only [Bool.false_eq_true, if_false, if_true] at h <;> rw [e] at h <;> exact lt_irrefl _ h
  have on_ed : ∀ v z, z ∈ openSegment ℝ (D.r v) (D.r (D.σ v)) → z ∈ S.ed (q v).1 (q v).2 := fun v z hz => by
    obtain ⟨s, h3, h4, rfl⟩ := seg_ln v z hz; exact mem_ln v s h3 h4
  have xB : ∀ x : M.doublePoints, x.1 ∉ B := by
    rintro x ⟨e, q', hq', k1, -⟩
    have ka := on_ed _ _ (xa x)
    have kc := on_ed _ _ (xc x)
    rcases hS.eq_of_three (S.tri_ne _ _) (S.tri_ne _ _) (S.tri_ne _ _) (hS.ne_P_of_ed k1) (openSegment_subset_segment ℝ _ _ k1)
      (openSegment_subset_segment ℝ _ _ ka) (openSegment_subset_segment ℝ _ _ kc) with h | h | h
    · exact hne e _ (hb _) h
    · exact hne e _ (hb _) h
    · rcases dart_of_pair h with ⟨h, -⟩ | h
      · exact xq x h.symm
      · exact hb _ _ _ h
  have hsm : ∀ v, ∃ s, s₁ v < s ∧ s < s₂ v ∧ S.ln (q v).1 (q v).2 s ∉ B ∧
      ∀ x : M.doublePoints, (v = D.a x ∨ v = D.c x) → S.ln (q v).1 (q v).2 s = x.1 := fun v => by
    by_cases h : ∃ x : M.doublePoints, v = D.a x ∨ v = D.c x
    · obtain ⟨x, hv⟩ := h
      have hz : x.1 ∈ openSegment ℝ (D.r v) (D.r (D.σ v)) := by
        rcases hv with rfl | rfl
        exacts [xa x, xc x]
      obtain ⟨s, h3, h4, h5⟩ := seg_ln v _ hz
      refine ⟨s, h3, h4, h5 ▸ xB x, fun x' hv' => ?_⟩
      have : x = x' := by
        rcases hv with rfl | rfl <;> rcases hv' with h | h
        · exact D.a_injective h
        · exact absurd h (D.ac_ne' _ _)
        · exact absurd h.symm (D.ac_ne' _ _)
        · exact D.c_injective h
      rw [← h5, this]
    · push_neg at h
      have hF : {s | S.ln (q v).1 (q v).2 s ∈ B}.Finite := hBf.preimage fun s _ s' _ h => lnd v s s' h
      obtain ⟨s, ⟨h3, h4⟩, h5⟩ := ((Ioo_infinite (h1 v)).diff hF).nonempty
      exact ⟨s, h3, h4, h5, fun x hx => absurd hx (not_or.2 (h x))⟩
  choose sm k1 k2 k3 k4 using hsm
  obtain ⟨g, hg⟩ := exists_abv fun (f : M.Vtx × Bool) (T : S.T) =>
    ∃ p ∈ segment ℝ (S.ln (q f.1).1 (q f.1).2 (if f.2 then sm f.1 else s₁ f.1)) (S.ln (q f.1).1 (q f.1).2 (if f.2 then s₂ f.1 else sm f.1)),
      p ∈ S.Rg T ∧ S.ht T p < S.ht (q f.1).1 p
  let C : S.Cut (M.Vtx × Bool) :=
    { tr := fun f => (q f.1).1
      ix := fun f => (q f.1).2
      α := fun f => if f.2 then sm f.1 else s₁ f.1
      β := fun f => if f.2 then s₂ f.1 else sm f.1
      α_nonneg := fun f => by
        have := h0 f.1; have := k1 f.1
        split_ifs <;> linarith
      lt := fun f => by
        have := k1 f.1; have := k2 f.1
        split_ifs <;> linarith
      β_le := fun f => by
        have := h2 f.1; have := k2 f.1
        split_ifs <;> linarith
      bd := fun f => hb f.1
      cover := fun T k hbd x hx => by
        -- the point of the link over `x`
        obtain ⟨X, hX, rfl⟩ := exists_pr (openSegment_subset_segment ℝ _ _ hx)
        obtain ⟨p, hp⟩ := exists_vtx (mem_dedges_iff.2 ⟨(T, k), hbd, rfl, rfl⟩)
        have hXp : X ∈ L.seg p := by
          exact seg_of_eq hp ▸ hX
        obtain ⟨v, hv⟩ := exists_seg (L := M) (g2.symm ▸ seg_sub p hXp)
        have hv' := hv
        unfold seg at hv'
        rw [e1, e2] at hv'
        obtain ⟨a, b, ha, hb', hab, hX'⟩ := hv'
        have hs : X = at' (S.pos (S.tri (q v).1 (q v).2), S.pos (S.tri (q v).1 ((q v).2 + 1))) (a * s₁ v + b * s₂ v) := by
          rw [← hX']
          obtain rfl : a = 1 - b := by linarith
          unfold at'; module
        set r := a * s₁ v + b * s₂ v with hrd
        have r0 : s₁ v ≤ r := by
          have := mul_le_mul_of_nonneg_left (h1 v).le hb'
          have h3 : (a + b) * s₁ v = s₁ v := by rw [hab, one_mul]
          linarith
        have r3 : r ≤ s₂ v := by
          have := mul_le_mul_of_nonneg_left (h1 v).le ha
          have h3 : (a + b) * s₂ v = s₂ v := by rw [hab, one_mul]
          linarith
        -- it is on the same edge
        have hqv : q v = (T, k) := by
          obtain ⟨p', hp'⟩ := exists_vtx (mem_dedges_iff.2 ⟨q v, hb v, rfl, rfl⟩)
          have hXp' : X ∈ L.seg p' := by
            rw [← seg_of_eq hp', hs]
            exact at'_mem (_, _) ((h0 v).trans r0) (r3.trans (h2 v))
          have hXv : ∀ p : L.Vtx, X ≠ L.vert p := fun p e => by
            obtain ⟨⟨T', k'⟩, -, e3, -⟩ := exists_dart (S := S) p
            exact hS.ne_P_of_ed hx (S.tri T' k') (by rw [e, ← e3]; rfl)
          have hpp : p' = p := by
            by_contra h
            rcases seg_meet h hXp' hXp with ⟨-, h⟩ | ⟨-, h⟩ <;> exact hXv _ h
          subst hpp
          exact Bd.unique (q := q v) (q' := (T, k)) (hb v) hbd (S.pos_injective ((congrArg Prod.fst hp').trans (congrArg Prod.fst hp).symm))
        have hT : T = (q v).1 := by rw [hqv]
        have hk : k = (q v).2 := by rw [hqv]
        subst hT; subst hk
        have hXr : pr X = S.ln (q v).1 (q v).2 r := by rw [ln_eq, ← hs]
        have sg : ∀ {a b : ℝ}, a ≤ r → r ≤ b → a < b → S.ln (q v).1 (q v).2 r ∈ segment ℝ (S.ln (q v).1 (q v).2 a) (S.ln (q v).1 (q v).2 b) := by
          intro a b h3 h4 h5
          have h6 : b - a ≠ 0 := (sub_pos.2 h5).ne'
          refine ⟨(b - r) / (b - a), (r - a) / (b - a), div_nonneg (by linarith) (by linarith), div_nonneg (by linarith) (by linarith), ?_, ?_⟩
          · rw [← add_div, div_eq_one_iff_eq h6]; ring
          · rw [ln_mix _ _ _ _ _ _ (by rw [← add_div, div_eq_one_iff_eq h6]; ring)]
            congr 1
            rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, div_eq_iff h6]; ring
        rw [hXr]
        rcases le_total r (sm v) with h3 | h3
        · exact ⟨(v, false), rfl, rfl, sg r0 h3 (k1 v)⟩
        · exact ⟨(v, true), rfl, rfl, sg h3 r3 (k2 v)⟩
      abv := g
      abv_def := hg }
  have H : C.On D (fun v => S.ln (q v).1 (q v).2 (sm v)) ε :=
    { mid := ⟨fun v => by
          have h3 := sub_pos.2 (h1 v)
          have h4 : s₂ v - s₁ v ≠ 0 := h3.ne'
          refine ⟨(s₂ v - sm v) / (s₂ v - s₁ v), (sm v - s₁ v) / (s₂ v - s₁ v), div_pos (sub_pos.2 (k2 v)) h3, div_pos (sub_pos.2 (k1 v)) h3, ?_, ?_⟩
          · rw [← add_div, div_eq_one_iff_eq h4]; ring
          · rw [r1, r2, ln_mix _ _ _ _ _ _ (by rw [← add_div, div_eq_one_iff_eq h4]; ring)]
            congr 1
            rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, div_eq_iff h4]; ring,
        fun x => (k4 _ x (Or.inl rfl)).trans (k4 _ x (Or.inr rfl)).symm⟩
      tE := by
        rintro ⟨v, i⟩; cases i
        exacts [(r1 v).symm, rfl]
      hE := by
        rintro ⟨v, i⟩; cases i
        exacts [rfl, (r2 v).symm]
      same := fun _ => rfl
      top := fun v => by
        change S.ht (q v).1 _ = S.ht (q (D.σ v)).1 _
        have a1 : S.ht (q v).1 (D.r (D.σ v)) = M.vert (M.succ v) 2 := by rw [r2, htv, ← e2]
        have a2 : S.ht (q (D.σ v)).1 (D.r (D.σ v)) = M.vert (D.σ v) 2 := by rw [r1, htv, ← e1]
        rw [a1, a2, hσ]
      mid_ed := fun v => mem_ln v _ (k1 v) (k2 v)
      higher := fun x => by
        have : S.ln (q (ovr D.a D.c ε x)).1 (q (ovr D.a D.c ε x)).2 (sm (ovr D.a D.c ε x)) = x.1 := k4 _ x (by
          unfold ovr; cases ε x
          exacts [Or.inr rfl, Or.inl rfl])
        change S.ht (q (und D.a D.c ε x)).1 (S.ln _ _ _) < S.ht (q (ovr D.a D.c ε x)).1 (S.ln _ _ _)
        rw [this]; exact hhigh x }
  -- the ends of the strands are off the interior edges
  have hr' : ∀ v (e : S.IE), D.r v ∉ S.ed e.1.1 e.1.2 := fun v e he => by
    by_cases hP : ∃ w, D.r v = S.P w
    · obtain ⟨w, hw⟩ := hP; exact hS.ne_P_of_ed he w hw
    · push_neg at hP
      rcases goff v with h | ⟨p, hp⟩
      · refine h ⟨e, q v, hb v, by rw [← hr]; exact he, ?_⟩
        rw [← hr, r1]
        refine ⟨1 - s₁ v, s₁ v, by linarith [h1 v, h2 v], lt_of_le_of_ne (h0 v) fun h => hP (S.tri (q v).1 (q v).2) ?_, by ring, rfl⟩
        rw [r1, ← h]; simp [ln]
      · obtain ⟨⟨T', k'⟩, -, e3, -⟩ := exists_dart (S := S) p
        exact hP (S.tri T' k') (by rw [hr]; change pr (M.vert v) = _; rw [hp, ← e3]; rfl)
  have hm' : ∀ v (e : S.IE), S.ln (q v).1 (q v).2 (sm v) ∉ S.ed e.1.1 e.1.2 := fun v e he =>
    k3 v ⟨e, q v, hb v, he, mem_ln v _ (k1 v) (k2 v)⟩
  have hn : ∀ (e : S.IE) f, C.t f ∉ S.ed e.1.1 e.1.2 ∧ C.h f ∉ S.ed e.1.1 e.1.2 := fun e f => by
    rw [H.tE, H.hE]
    obtain ⟨v, i⟩ := f
    cases i
    exacts [⟨hr' v e, hm' v e⟩, ⟨hm' v e, hr' (D.σ v) e⟩]
  have hV : ∃ v₀, ∀ x, D.r v₀ ∉ D.hull x := by
    obtain ⟨e, he⟩ := hL
    obtain ⟨p, -⟩ := exists_vtx he
    obtain ⟨⟨v, hv⟩, h⟩ := gold p
    refine ⟨v, fun x hx' => h (D.a x) (D.c x) x.1 x.2 ?_ ?_ ?_⟩
    · have := (hx x).1; rw [hr, hσ] at this; exact this
    · have := (hx x).2; rw [hr, hσ] at this; exact this
    · unfold Shadow.hull at hx'
      rw [hr, hσ] at hx'
      have hvp : M.pt v = L.pt p := congrArg pr hv
      rw [← hvp]; exact hx'
  exact ⟨M, _, _, D, ε, g1, hM, hfit, hlift, hV, (H.strands hS).exists_index, fun K _ _ v₀ _ => H.finrank_le hS hn hc hL v₀⟩

end Generic

end SeifertSurface

end QOU.MathlibExt.PL
