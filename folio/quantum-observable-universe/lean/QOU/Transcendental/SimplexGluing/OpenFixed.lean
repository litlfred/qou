import QOU.Transcendental.SimplexGluing.EdgeBump
import QOU.Transcendental.SimplexGluing.EdgeStrip
import QOU.Transcendental.SimplexGluing.Unfold

/-!
# SimplexGluing: opening a pinched edge that a folding fixes

* `exists_open_fixed`: a folded product over a surface may be pinched along an edge, or along a part of it. If the
  folding of the bottom exchanges the two triangles at this edge and fixes the edge, and the height is positive
  inside the triangles, then the height can be raised near the edge, and nowhere lowered, without changing the
  space.

Archimedean step: T3 `exists_open_fixed`
-/

set_option autoImplicit false

open Topology Set

namespace QOU.Core.SimplexGluing

open Point

/-- **A pinched edge on a folding line is opened.** -/
theorem exists_open_fixed {S Z : Type*} [Finite S] [DecidableEq S] [TopologicalSpace Z] {E : Glue S (Fin 3)}
    (hS : E.IsSurf) {μ : S → Point (Fin 3) ℝ 2 → Z} (hμ : IsMarked μ) (hE : Respects ℝ E μ)
    (hp : ∀ s, IsProperMap (μ s)) {φ : S → S} {τ : S → Equiv.Perm (Fin 3)}
    (hφ : ∀ s, φ (φ s) = s ∧ τ (φ s) = (τ s)⁻¹) {s₀ : S} {k₀ : Fin 3} (h01 : s₀ ≠ φ s₀)
    (he : E s₀ k₀ (φ s₀) (τ s₀)) {h : Z → ℝ} (ch : Continuous h) (h0 : ∀ z, 0 ≤ h z)
    (hin : ∀ s a, (∀ i, 0 < a.coord i) → 0 < h (μ s a)) (r : Z → Z → Prop) :
    ∃ h' : Z → ℝ, Continuous h' ∧ (∀ z, h z ≤ h' z) ∧
      (∀ a, a.coord k₀ = 0 → (∀ i, i ≠ k₀ → 0 < a.coord i) → 0 < h' (μ s₀ a)) ∧
      ∃ e : Folded h (foldOf μ φ fun s a => a.map (τ s)) r ≃ Folded h' (foldOf μ φ fun s a => a.map (τ s)) r,
        Continuous e ∧ Continuous e.symm := by
  have hcoord : ∀ i, Continuous fun p : Point (Fin 3) ℝ 2 => p.coord i := fun i =>
    (continuous_apply i).comp continuous_induced_dom
  have hmap : ∀ σ : Equiv.Perm (Fin 3), Continuous fun p : Point (Fin 3) ℝ 2 => p.map σ := fun σ =>
    continuous_induced_rng.2 (continuous_pi fun i => hcoord (σ.symm i))
  have minv : ∀ (σ : Equiv.Perm (Fin 3)) (a : Point (Fin 3) ℝ 2), (a.map σ).map σ⁻¹ = a := fun σ a =>
    Point.ext (funext fun i => congrArg a.coord (σ.symm_apply_apply i))
  have minv' : ∀ (σ : Equiv.Perm (Fin 3)) (a : Point (Fin 3) ℝ 2), (a.map σ⁻¹).map σ = a := fun σ a =>
    Point.ext (funext fun i => congrArg a.coord (σ.apply_symm_apply i))
  -- The function that is positive on the strip.
  let w : Fin 3 → Point (Fin 3) ℝ 2 → ℝ := fun k a =>
    ∏ i ∈ Finset.univ.erase k, a.coord i - a.coord k * (1 - a.coord k) ^ 2
  let F : Fin 3 → Point (Fin 3) ℝ 2 → ℝ := fun k a => max 0 (w k a)
  have cF : ∀ k, Continuous (F k) := fun k => continuous_const.max
    ((continuous_finset_prod _ fun i _ => hcoord i).sub
      ((hcoord k).mul ((continuous_const.sub (hcoord k)).pow 2)))
  have F0 : ∀ k i a, i ≠ k → a.coord i = 0 → F k a = 0 := fun k i a hi ha => by
    refine max_eq_left ?_
    change ∏ i ∈ Finset.univ.erase k, a.coord i - _ ≤ 0
    rw [Finset.prod_eq_zero (Finset.mem_erase.2 ⟨hi, Finset.mem_univ _⟩) ha, zero_sub]
    exact neg_nonpos.2 (mul_nonneg (a.nonneg k) (sq_nonneg _))
  have Fσ : ∀ k (σ : Equiv.Perm (Fin 3)) a, F (σ k) (a.map σ) = F k a := fun k σ a => by
    have : ∏ i ∈ Finset.univ.erase (σ k), (a.map σ).coord i = ∏ i ∈ Finset.univ.erase k, a.coord i := by
      refine (Finset.prod_bij (fun i _ => σ i) (fun i hi => ?_) (fun i _ j _ e => σ.injective e)
        (fun j hj => ?_) fun i _ => (map_coord σ a i).symm).symm
      · exact Finset.mem_erase.2 ⟨fun e => (Finset.mem_erase.1 hi).1 (σ.injective e), Finset.mem_univ _⟩
      · refine ⟨σ.symm j, Finset.mem_erase.2 ⟨fun e => (Finset.mem_erase.1 hj).1 ?_, Finset.mem_univ _⟩,
          σ.apply_symm_apply j⟩
        rw [← e]; exact (σ.apply_symm_apply j).symm
    change max 0 (_ - (a.map σ).coord (σ k) * (1 - (a.map σ).coord (σ k)) ^ 2) = _
    rw [this, map_coord]
  have Fnn : ∀ k a, 0 ≤ F k a := fun k a => le_max_left _ _
  obtain ⟨g, cg, hg⟩ := exists_bump hS hμ hE hp h01 he cF F0 Fσ
  obtain ⟨P, ⟨hP1, hP2, hP3⟩, P1, P2⟩ := exists_strip k₀
  have hP := IsClosedEmbedding.of_continuous_injective_isClosedMap hP1 hP2 hP3
  have g0 : ∀ z, 0 ≤ g z := fun z => by
    obtain ⟨s, a, rfl⟩ := hμ.surj z
    rw [hg]; split_ifs <;> [exact Fnn _ _; exact Fnn _ _; exact le_rfl]
  have gs₀ : ∀ a, g (μ s₀ a) = F k₀ a := fun a => by rw [hg, if_pos rfl]
  have gs₁ : ∀ a, g (μ (φ s₀) (a.map (τ s₀))) = F k₀ a := fun a => by
    rw [hg, if_neg h01.symm, if_pos rfl, Fσ]
  have gP : ∀ u ∈ Icc (0 : ℝ) 1, ∀ d, F k₀ (P u d) = 0 → u = 1 := fun u hu d e => by
    obtain ⟨-, -, h1, h2⟩ := P1 u hu d
    have h3 : w k₀ (P u d) ≤ 0 := by rw [← e]; exact le_max_right _ _
    exact h2.1 (le_antisymm h1 (sub_nonpos.1 h3))
  have Pg : ∀ a, 0 < F k₀ a → ∃ u ∈ Icc (0 : ℝ) 1, ∃ d, P u d = a := fun a ha => by
    refine P2 a ?_
    have : 0 < w k₀ a := by
      rcases max_choice 0 (w k₀ a) with e | e
      · exact absurd ha (by change ¬0 < max 0 _; rw [e]; exact lt_irrefl _)
      · exact ha.trans_eq e
    exact (sub_pos.1 this).le
  have edge : ∀ a, a.coord k₀ = 0 → μ s₀ a = μ (φ s₀) (a.map (τ s₀)) := fun a ha => hE _ _ _ _ he a ha
  have cPu : ∀ d, ∀ u ∈ Icc (0 : ℝ) 1, u ≠ 0 → ∀ i, 0 < (P u d).coord i := fun d u hu hne i => by
    by_cases hi : i = k₀
    · rw [hi]; exact ((P u d).nonneg _).lt_of_ne fun e => hne ((P1 u hu d).1.1 e.symm)
    · exact (P1 u hu d).2.1 i hi
  -- The two halves of the strip.
  let κ : ℝ → Ioo (0 : ℝ) 1 → Z := fun t d =>
    if 0 ≤ t then μ s₀ (P t d) else μ (φ s₀) ((P (-t) d).map (τ s₀))
  have κp : ∀ t d, 0 ≤ t → κ t d = μ s₀ (P t d) := fun t d ht => if_pos ht
  have κn : ∀ t d, 0 ≤ t → κ (-t) d = μ (φ s₀) ((P t d).map (τ s₀)) := fun t d ht => by
    rcases ht.eq_or_lt with rfl | h
    · rw [neg_zero, κp 0 d le_rfl]
      exact edge _ ((P1 0 ⟨le_rfl, zero_le_one⟩ d).1.2 rfl)
    · change (if 0 ≤ -t then _ else μ (φ s₀) ((P (- -t) d).map (τ s₀))) = _
      rw [if_neg (by linarith), neg_neg]
  have sgn : ∀ t ∈ Icc (-1 : ℝ) 1, (0 ≤ t ∧ t ∈ Icc (0 : ℝ) 1) ∨ ∃ u ∈ Icc (0 : ℝ) 1, t = -u ∧ 0 < u :=
    fun t ht => by
      rcases le_or_gt 0 t with h | h
      · exact .inl ⟨h, h, ht.2⟩
      · exact .inr ⟨-t, ⟨by linarith, by linarith [ht.1]⟩, by ring, by linarith⟩
  have mI : ∀ u ∈ Icc (0 : ℝ) 1, u ∈ Icc (-1 : ℝ) 1 ∧ -u ∈ Icc (-1 : ℝ) 1 := fun u hu =>
    ⟨⟨by linarith [hu.1], hu.2⟩, by linarith [hu.2], by linarith [hu.1]⟩
  have gκ : ∀ u ∈ Icc (0 : ℝ) 1, ∀ d, g (κ u d) = F k₀ (P u d) ∧ g (κ (-u) d) = F k₀ (P u d) := fun u hu d =>
    ⟨by rw [κp u d hu.1, gs₀], by rw [κn u d hu.1, gs₁]⟩
  -- Points of the same or of different halves.
  have inj₀ : ∀ {s a a'}, s = s₀ → (∀ i, i ≠ k₀ → 0 < a.coord i) → μ s a = μ s a' → a = a' := by
    rintro s a a' rfl ha e
    rcases hS.rel (hS.rel_of_eq hμ hE e) with e | ⟨k, ρ, h1, h2, -⟩
    · exact (Prod.mk.inj e).2
    · dsimp only at h1 h2
      obtain rfl : k = k₀ := by by_contra hk; exact (ha k hk).ne' h2
      exact absurd (hS.unique h1 he).1 h01
  have inj₁ : ∀ {a a' : Point (Fin 3) ℝ 2}, (∀ i, i ≠ k₀ → 0 < a.coord i) → μ s₀ a = μ (φ s₀) (a'.map (τ s₀)) →
      a = a' ∧ a.coord k₀ = 0 := by
    intro a a' ha e
    rcases hS.rel (hS.rel_of_eq hμ hE e) with e | ⟨k, ρ, h1, h2, h3⟩
    · exact absurd (Prod.mk.inj e).1 h01
    · dsimp only at h1 h2 h3
      obtain rfl : k = k₀ := by by_contra hk; exact (ha k hk).ne' h2
      obtain ⟨-, rfl⟩ := hS.unique h1 he
      refine ⟨?_, h2⟩
      rw [← minv (τ s₀) a, ← h3, minv]
  have inj₂ : ∀ {a a' : Point (Fin 3) ℝ 2}, (∀ i, i ≠ k₀ → 0 < a.coord i) →
      μ (φ s₀) (a.map (τ s₀)) = μ (φ s₀) (a'.map (τ s₀)) → a = a' := by
    intro a a' ha e
    have he' := hS.symm he
    rcases hS.rel (hS.rel_of_eq hμ hE e) with e | ⟨k, ρ, h1, h2, -⟩
    · have := congrArg (fun x => x.map (τ s₀)⁻¹) (Prod.mk.inj e).2
      (try dsimp only at this)
      rwa [minv, minv] at this
    · dsimp only at h1 h2
      have hk : k = τ s₀ k₀ := by
        by_contra hk
        refine (ha ((τ s₀).symm k) fun e => hk ?_).ne' h2
        rw [← e]; exact ((τ s₀).apply_symm_apply k).symm
      rw [hk] at h1
      exact absurd (hS.unique h1 he').1.symm h01
  have injP : ∀ {u u' d d'}, u ∈ Icc (0 : ℝ) 1 → u' ∈ Icc (0 : ℝ) 1 → P u d = P u' d' → u = u' ∧ d = d' := by
    intro u u' d d' hu hu' e
    have := @hP.injective (⟨u, hu⟩, d) (⟨u', hu'⟩, d') e
    exact ⟨congrArg (fun x => (x.1 : ℝ)) this, congrArg (fun x => x.2) this⟩
  have hκ : IsClosedEmbedding fun x : Icc (-1 : ℝ) 1 × Ioo (0 : ℝ) 1 => κ x.1 x.2 := by
    have cv : ∀ ε : ℝ, Continuous fun x : Icc (-1 : ℝ) 1 × Ioo (0 : ℝ) 1 =>
        ((projIcc 0 1 zero_le_one (ε * x.1) : Icc (0 : ℝ) 1), x.2) := fun ε =>
      (continuous_projIcc.comp (continuous_const.mul (continuous_subtype_val.comp continuous_fst))).prodMk
        continuous_snd
    have pj : ∀ u (hu : u ∈ Icc (0 : ℝ) 1), (projIcc 0 1 zero_le_one u : Icc (0 : ℝ) 1) = ⟨u, hu⟩ := fun u hu =>
      projIcc_of_mem _ hu
    refine .of_continuous_injective_isClosedMap ?_ ?_ ?_
    · have : (fun x : Icc (-1 : ℝ) 1 × Ioo (0 : ℝ) 1 => κ x.1 x.2) = fun x =>
          if 0 ≤ (x.1 : ℝ) then μ s₀ (P (projIcc 0 1 zero_le_one (1 * x.1) : Icc (0 : ℝ) 1) x.2)
          else μ (φ s₀) ((P (projIcc 0 1 zero_le_one (-1 * x.1) : Icc (0 : ℝ) 1) x.2).map (τ s₀)) := by
        funext ⟨⟨t, ht⟩, d⟩
        rcases sgn t ht with ⟨h, h'⟩ | ⟨u, hu, rfl, h⟩
        · dsimp only; rw [if_pos h, one_mul, pj t h', κp t d h]
        · dsimp only
          rw [if_neg (by linarith), neg_one_mul, neg_neg, pj u hu, κn u d hu.1]
      rw [this]
      refine Continuous.if_le ((hp _).continuous.comp (hP.continuous.comp (cv 1)))
        ((hp _).continuous.comp ((hmap _).comp (hP.continuous.comp (cv (-1))))) continuous_const
        (continuous_subtype_val.comp continuous_fst) fun x hx => ?_
      rw [← hx, mul_zero, mul_zero, pj 0 ⟨le_rfl, zero_le_one⟩]
      exact edge _ ((P1 0 ⟨le_rfl, zero_le_one⟩ _).1.2 rfl)
    · rintro ⟨⟨t, ht⟩, d⟩ ⟨⟨t', ht'⟩, d'⟩ e
      dsimp only at e
      suffices h : t = t' ∧ d = d' by
        obtain ⟨rfl, rfl⟩ := h; rfl
      rcases sgn t ht with ⟨h, hu⟩ | ⟨u, hu, rfl, h⟩ <;> rcases sgn t' ht' with ⟨h', hu'⟩ | ⟨u', hu', rfl, h'⟩
      · rw [κp t d h, κp t' d' h'] at e
        exact injP hu hu' (inj₀ rfl (P1 t hu d).2.1 e)
      · rw [κp t d h, κn u' d' hu'.1] at e
        obtain ⟨e1, e2⟩ := inj₁ (P1 t hu d).2.1 e
        have := (injP hu hu' e1).1
        have := (P1 t hu d).1.1 e2
        linarith
      · rw [κn u d hu.1, κp t' d' h'] at e
        obtain ⟨e1, e2⟩ := inj₁ (P1 t' hu' d').2.1 e.symm
        have := (injP hu' hu e1).1
        have := (P1 t' hu' d').1.1 e2
        linarith
      · rw [κn u d hu.1, κn u' d' hu'.1] at e
        obtain ⟨rfl, rfl⟩ := injP hu hu' (inj₂ (P1 u hu d).2.1 e)
        exact ⟨rfl, rfl⟩
    · intro D hD
      let j : ∀ ε : ℝ, Icc (0 : ℝ) 1 × Ioo (0 : ℝ) 1 → ℝ × Ioo (0 : ℝ) 1 := fun ε x => (ε * x.1, x.2)
      have jm : ∀ (x : Icc (0 : ℝ) 1 × Ioo (0 : ℝ) 1), (1 : ℝ) * x.1 ∈ Icc (-1 : ℝ) 1 ∧
          (-1 : ℝ) * x.1 ∈ Icc (-1 : ℝ) 1 := fun x => by
        rw [one_mul, neg_one_mul]; exact mI _ x.1.2
      have c1 : Continuous fun x : Icc (0 : ℝ) 1 × Ioo (0 : ℝ) 1 => ((⟨_, (jm x).1⟩ : Icc (-1 : ℝ) 1), x.2) :=
        ((continuous_const.mul (continuous_subtype_val.comp continuous_fst)).subtype_mk _).prodMk continuous_snd
      have c2 : Continuous fun x : Icc (0 : ℝ) 1 × Ioo (0 : ℝ) 1 => ((⟨_, (jm x).2⟩ : Icc (-1 : ℝ) 1), x.2) :=
        ((continuous_const.mul (continuous_subtype_val.comp continuous_fst)).subtype_mk _).prodMk continuous_snd
      have k1 := (hp s₀).isClosedMap _ (hP.isClosedMap _ (hD.preimage c1))
      have k2 := (hp (φ s₀)).isClosedMap _ ((hP.isClosedMap _ (hD.preimage c2)).preimage (hmap (τ s₀)⁻¹))
      convert k1.union k2 using 1
      ext z
      constructor
      · rintro ⟨⟨⟨t, ht⟩, d⟩, hx, rfl⟩
        rcases sgn t ht with ⟨h, hu⟩ | ⟨u, hu, rfl, h⟩
        · refine .inl ⟨P t d, ⟨(⟨t, hu⟩, d), ?_, rfl⟩, (κp t d h).symm⟩
          change ((⟨1 * t, _⟩ : Icc (-1 : ℝ) 1), d) ∈ D
          have : (⟨1 * t, (jm (⟨t, hu⟩, d)).1⟩ : Icc (-1 : ℝ) 1) = ⟨t, ht⟩ := Subtype.ext (one_mul t)
          rw [this]; exact hx
        · refine .inr ⟨(P u d).map (τ s₀), ⟨(⟨u, hu⟩, d), ?_, (minv _ _).symm⟩, (κn u d hu.1).symm⟩
          change ((⟨-1 * u, _⟩ : Icc (-1 : ℝ) 1), d) ∈ D
          have : (⟨-1 * u, (jm (⟨u, hu⟩, d)).2⟩ : Icc (-1 : ℝ) 1) = ⟨-u, ht⟩ := Subtype.ext (neg_one_mul u)
          rw [this]; exact hx
      · rintro (⟨_, ⟨⟨⟨u, hu⟩, d⟩, hx, rfl⟩, rfl⟩ | ⟨a, ⟨⟨⟨u, hu⟩, d⟩, hx, e⟩, rfl⟩)
        · refine ⟨_, hx, ?_⟩
          change κ (1 * u) d = _
          rw [one_mul, κp u d hu.1]
        · refine ⟨_, hx, ?_⟩
          change κ (-1 * u) d = _
          rw [neg_one_mul, κn u d hu.1]
          have : P u d = a.map (τ s₀)⁻¹ := e
          rw [this, minv']
  have tφ : ∀ a : Point (Fin 3) ℝ 2, (a.map (τ s₀)).map (τ (φ s₀)) = a := fun a => by rw [(hφ s₀).2, minv]
  -- The folding keeps `g`, and is `t ↦ -t` on the strip.
  have on : ∀ s a, 0 < g (μ s a) → ∃ u ∈ Icc (0 : ℝ) 1, ∃ d, (μ s a = κ u d ∧ μ (φ s) (a.map (τ s)) = κ (-u) d) ∨
      (μ s a = κ (-u) d ∧ μ (φ s) (a.map (τ s)) = κ u d) := by
    intro s a hs
    rw [hg] at hs
    split_ifs at hs with c1 c2
    · obtain ⟨u, hu, d, rfl⟩ := Pg a hs
      exact ⟨u, hu, d, .inl ⟨by rw [κp u d hu.1, c1], by rw [κn u d hu.1, c1]⟩⟩
    · have := Fσ (τ s₀ k₀) (τ s₀)⁻¹ a
      rw [show (τ s₀)⁻¹ (τ s₀ k₀) = k₀ from (τ s₀).symm_apply_apply k₀] at this
      obtain ⟨u, hu, d, e⟩ := Pg (a.map (τ s₀)⁻¹) (by rw [this]; exact hs)
      have ea : a = (P u d).map (τ s₀) := by rw [e, minv']
      refine ⟨u, hu, d, .inr ⟨by rw [κn u d hu.1, c2, ea], ?_⟩⟩
      rw [κp u d hu.1, c2, ea, tφ, (hφ s₀).1]
    · exact absurd hs (lt_irrefl _)
  have ce : ∀ z, 0 ≤ h z + g z := fun z => add_nonneg (h0 z) (g0 z)
  have posκ : ∀ t ∈ Icc (-1 : ℝ) 1, ∀ d, t ≠ 0 → 0 < h (κ t d) := fun t ht d hne => by
    rcases sgn t ht with ⟨h, hu⟩ | ⟨u, hu, rfl, h⟩
    · rw [κp t d h]; exact hin _ _ (cPu d t hu hne)
    · rw [κn u d hu.1]; exact hin _ _ fun i => cPu d u hu h.ne' _
  obtain ⟨e, c1, c2⟩ := exists_unfold hκ (C := {z | g z = 0}) (isClosed_eq cg continuous_const)
    (fun z => by
      obtain ⟨s, a, rfl⟩ := hμ.surj z
      rcases (g0 (μ s a)).eq_or_lt with e | e
      · exact .inl e.symm
      · obtain ⟨u, hu, d, h | h⟩ := on s a e
        · exact .inr ⟨u, (mI u hu).1, d, h.1.symm⟩
        · exact .inr ⟨-u, (mI u hu).2, d, h.1.symm⟩)
    (fun t ht d hz => by
      rcases sgn t ht with ⟨h, hu⟩ | ⟨u, hu, rfl, h⟩
      · rw [abs_of_nonneg h]; exact gP t hu d ((gκ t hu d).1.symm.trans hz)
      · rw [abs_neg, abs_of_nonneg hu.1]; exact gP u hu d ((gκ u hu d).2.symm.trans hz))
    (ch.fun_add cg) ch ce h0
    (fun t ht d => by
      by_cases hne : t = 0
      · have hz : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
        have h1 : 0 < g (κ t d) := by
          rw [hne, (gκ 0 hz d).1]
          exact (Fnn _ _).lt_of_ne fun e => zero_ne_one (gP 0 hz d e.symm)
        have := h0 (κ t d)
        linarith
      · have := posκ t ht d hne
        have := g0 (κ t d)
        linarith)
    (fun z hz => by have : g z = 0 := hz; rw [this, add_zero]) posκ
    (r₀ := foldOf μ φ fun s a => a.map (τ s))
    (fun t ht d => by
      rcases sgn t ht with ⟨h, hu⟩ | ⟨u, hu, rfl, h⟩
      · exact ⟨s₀, P t d, κp t d h, κn t d h⟩
      · rw [neg_neg]
        exact ⟨φ s₀, (P u d).map (τ s₀), κn u d hu.1, by dsimp only; rw [tφ, (hφ s₀).1, κp u d hu.1]⟩)
    (by
      rintro _ _ ⟨s, a, rfl, rfl⟩
      rcases (g0 (μ s a)).eq_or_lt with e | e
      · rcases (g0 (μ (φ s) (a.map (τ s)))).eq_or_lt with e' | e'
        · exact .inl ⟨e.symm, e'.symm⟩
        · obtain ⟨u, hu, d, h⟩ := on _ _ e'
          rw [(hφ s).1, (hφ s).2, minv] at h
          rcases h with h | h
          · exact .inr ⟨-u, (mI u hu).2, d, h.2, by rw [neg_neg]; exact h.1⟩
          · exact .inr ⟨u, (mI u hu).1, d, h.2, h.1⟩
      · obtain ⟨u, hu, d, h | h⟩ := on s a e
        · exact .inr ⟨u, (mI u hu).1, d, h⟩
        · exact .inr ⟨-u, (mI u hu).2, d, h.1, by rw [neg_neg]; exact h.2⟩) r
  refine ⟨fun z => h z + g z, ch.add cg, fun z => le_add_of_nonneg_right (g0 z), fun a hk ha => ?_, e, c1, c2⟩
  have h1 : 0 < g (μ s₀ a) := by
    rw [gs₀]
    refine lt_max_of_lt_right ?_
    change 0 < ∏ i ∈ Finset.univ.erase k₀, a.coord i - _
    rw [hk, zero_mul, sub_zero]
    exact Finset.prod_pos fun i hi => ha i (Finset.mem_erase.1 hi).1
  have := h0 (μ s₀ a)
  dsimp only; linarith

end QOU.Core.SimplexGluing
