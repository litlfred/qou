import QOU.Transcendental.SimplexGluing.CylinderChart
import QOU.Transcendental.SimplexGluing.EndCylinder
import QOU.Transcendental.SimplexGluing.Merge
import QOU.Transcendental.SimplexGluing.Paste

/-!
# SimplexGluing: the product over the surface at a folded end, with the arc taken away from the bottom

`Z` is glued from the four rectangles `EndTile s`, as in `exists_end_cylinder`, and `β` is its arc `m = 1`.

* `exists_end_surface`: `Z` is a cylinder without two points. And `Z × [0, 1]` without the arc `β` on the bottom is
  the cylinder times `[0, 1]` without two strands that start at the same point `P = (0, 0)` of the bottom. On the
  bottom this is given by the maps `T s`, and on the top by the homeomorphism of the surfaces.

Archimedean step: T3 `exists_end_surface`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- **The product over the surface at a folded end, with the arc taken away from the bottom.** -/
theorem exists_end_surface {Z : Type*} [TopologicalSpace Z] {G : Fin 4 → ℝ × ℝ → Z}
    (cG : ∀ s, Continuous fun d : {d : ℝ × ℝ // EndTile s d} => G s d)
    (hG : ∀ s, IsClosedMap fun d : {d : ℝ × ℝ // EndTile s d} => G s d) (hcov : ∀ z, ∃ s d, EndTile s d ∧ G s d = z)
    (hglue : ∀ s d s' d', EndTile s d → EndTile s' d' → EndGlue (s, d) (s', d') → G s d = G s' d')
    (hinj : ∀ s d s' d', EndTile s d → EndTile s' d' → G s d = G s' d' →
      (s, d) = (s', d') ∨ EndGlue (s, d) (s', d') ∨ EndGlue (s', d') (s, d)) :
    ∃ (T : Fin 4 → ℝ × ℝ → ℝ × ℝ) (f : Z ≃ {c : AddCircle (1 : ℝ) × ℝ // (-1 < c.2 ∧ c.2 < 1) ∧
        c ≠ (((9 / 32 : ℝ) : AddCircle (1 : ℝ)), 9 / 32) ∧ c ≠ (((-(1 / 16) : ℝ) : AddCircle (1 : ℝ)), -(1 / 16))})
      (e : {x : Z × ℝ // (0 ≤ x.2 ∧ x.2 ≤ 1) ∧
          (x.2 = 0 → ∀ s d, s = 0 ∨ s = 2 → EndTile s d → d.1 = 1 → G s d ≠ x.1)} ≃
        {x : (AddCircle (1 : ℝ) × ℝ) × ℝ // (0 ≤ x.2 ∧ x.2 ≤ 1) ∧ (-1 < x.1.2 ∧ x.1.2 < 1) ∧
          x.1 ≠ (((9 * x.2 / 32 : ℝ) : AddCircle (1 : ℝ)), 9 * x.2 / 32) ∧
          x.1 ≠ (((-(x.2 / 16) : ℝ) : AddCircle (1 : ℝ)), -(x.2 / 16))}),
      (∀ d, T 1 d = (d.1 + max (d.2 / 4 - d.1) 0 / 2 - max (d.2 / 4 - (1 - d.1)) 0 / 2,
        d.2 + max (min d.1 (1 - d.1) / 4 - d.2) 0 / 2)) ∧
      (∀ d, T 3 d = (d.1, -(d.2 + max (min d.1 (1 - d.1) / 4 - d.2) 0 / 2))) ∧
      (∀ d, T 0 d = (max (d.1 - 1) 0 + d.2 * max (1 - d.1) 0 / 8,
        max (1 - d.1) 0 + d.2 * max (min (d.1 - 1) (2 - d.1)) 0 / 8)) ∧
      (∀ d, T 2 d = (max (d.1 - 1) 0 - d.2 * max (1 - d.1) 0 / 8,
        max (1 - d.1) 0 - d.2 * max (min (d.1 - 1) (2 - d.1)) 0 / 8)) ∧
      Continuous f ∧ Continuous f.symm ∧ Continuous e ∧ Continuous e.symm ∧ (∀ x, (e x).1.2 = x.1.2) ∧
      (∀ x, x.1.2 = 1 → (e x).1.1 = (f x.1.1).1) ∧
      ∀ s d h, EndTile s d → (e ⟨(G s d, 0), h⟩).1.1 = (((T s d).1 : AddCircle (1 : ℝ)), (T s d).2) := by
  obtain ⟨T, cT, T0, T2, T1, T3, hrng, hsurj, hfib, hglueT⟩ := exists_end_tiling
  obtain ⟨f₀, cf, cf', hf₀⟩ := exists_end_cylinder cG hG hcov hglue hinj cT T0 T2 T1 T3 hrng hsurj hfib hglueT
  obtain ⟨χ, C, hχ, hC, hcovC, hCχ, hCχ', χn, χp, χ0⟩ := exists_cylinder_chart
  obtain ⟨m, cm, cm', m2, mtop, mid, -⟩ := exists_merge hχ hC hcovC hCχ
  let Cyl := {c : AddCircle (1 : ℝ) × ℝ // -1 < c.2 ∧ c.2 < 1}
  have tile₀ : ∀ {s : Fin 4} {d : ℝ × ℝ}, s = 0 ∨ s = 2 → (EndTile s d ↔
      (0 < d.1 ∧ d.1 < 2) ∧ (0 ≤ d.2 ∧ d.2 ≤ 1) ∧ (d.1 = 1 → d.2 < 1)) := fun {s d} hs => by
    have h : ¬(s = 1 ∨ s = 3) := by rcases hs with rfl | rfl <;> decide
    unfold EndTile; rw [if_neg h]
  have inj : ∀ {u v u' v' : ℝ}, |u| ≤ 1 → |v| ≤ 1 → |u'| ≤ 1 → |v'| ≤ 1 → χ u v = χ u' v' → u = u' ∧ v = v' := by
    intro u v u' v' h1 h2 h3 h4 e
    have := @hχ.injective (⟨u, abs_le.1 h1⟩, ⟨v, abs_le.1 h2⟩) (⟨u', abs_le.1 h3⟩, ⟨v', abs_le.1 h4⟩) e
    exact ⟨congrArg (fun x => x.1.1) this, congrArg (fun x => x.2.1) this⟩
  have n0 : |(0 : ℝ)| ≤ 1 := by rw [abs_zero]; exact zero_le_one
  have nh : |(1 / 2 : ℝ)| ≤ 1 := by rw [abs_of_nonneg] <;> norm_num
  have nh' : |(-(1 / 2) : ℝ)| ≤ 1 := by rw [abs_neg]; exact nh
  have χ00 : (χ 0 0).1 = (0, 0) := by
    rw [χn 0 0 n0 (by norm_num)]; norm_num
  -- The surface that is the target.
  let Y := {y : Cyl // y ≠ χ (1 / 2) 0 ∧ y ≠ χ (-(1 / 2)) 0}
  let A : Set Z := {z | ¬∀ s d, s = 0 ∨ s = 2 → EndTile s d → d.1 = 1 → G s d ≠ z}
  let B : Set Y := {y | ¬∀ u, |u| ≤ 1 / 2 → y.1 ≠ χ u 0}
  have hA : IsClosed A := by
    have a : ∀ s, IsClosed ((fun d : {d : ℝ × ℝ // EndTile s d} => G s d) '' {d | d.1.1 = 1}) := fun s =>
      hG s _ (isClosed_eq (continuous_fst.comp continuous_subtype_val) continuous_const)
    convert (a 0).union (a 2) using 1
    ext z
    constructor
    · intro h
      by_contra hn
      refine h fun s d hs hd h1 e => hn ?_
      rcases hs with rfl | rfl
      · exact .inl ⟨⟨d, hd⟩, h1, e⟩
      · exact .inr ⟨⟨d, hd⟩, h1, e⟩
    · rintro (⟨⟨d, hd⟩, h1, e⟩ | ⟨⟨d, hd⟩, h1, e⟩) h
      · exact h 0 d (.inl rfl) hd h1 e
      · exact h 2 d (.inr rfl) hd h1 e
  have hB : IsClosed B := by
    have a := hχ.isClosedMap {x | |x.1.1| ≤ 1 / 2 ∧ x.2.1 = 0}
      ((isClosed_le (continuous_abs.comp (continuous_subtype_val.comp continuous_fst)) continuous_const).inter
      (isClosed_eq (continuous_subtype_val.comp continuous_snd) continuous_const))
    convert a.preimage (continuous_subtype_val (p := fun y : Cyl => y ≠ χ (1 / 2) 0 ∧ y ≠ χ (-(1 / 2)) 0)) using 1
    ext y
    constructor
    · intro h
      by_contra hn
      refine h fun u hu e => hn ⟨(⟨u, abs_le.1 (hu.trans (by norm_num))⟩, ⟨0, abs_le.1 n0⟩), ⟨hu, rfl⟩, e.symm⟩
    · rintro ⟨⟨⟨u, _⟩, ⟨v, _⟩⟩, ⟨h1, h2⟩, h3⟩ h
      dsimp only at h1 h2 h3
      subst h2
      exact h u h1 h3.symm
  -- Level 0 of the merging map.
  let D₀ := {y : Y // y ∉ B}
  let E₀ := {c : AddCircle (1 : ℝ) × ℝ // (-1 < c.2 ∧ c.2 < 1) ∧ ¬(c.1 = 0 ∧ c.2 = 0)}
  have hD : ∀ y : D₀, (0 ≤ (0 : ℝ) ∧ (0 : ℝ) ≤ 1) ∧ (y.1.1 ≠ χ (1 / 2) 0 ∧ y.1.1 ≠ χ (-(1 / 2)) 0) ∧
      ((0 : ℝ) = 0 → ∀ u, |u| ≤ 1 / 2 → y.1.1 ≠ χ u 0) := fun y =>
    ⟨⟨le_rfl, zero_le_one⟩, y.1.2, fun _ => not_not.1 y.2⟩
  have hE : ∀ c : E₀, (0 ≤ (0 : ℝ) ∧ (0 : ℝ) ≤ 1) ∧ (⟨c.1, c.2.1⟩ : Cyl) ≠ χ (0 / 2) 0 ∧
      (⟨c.1, c.2.1⟩ : Cyl) ≠ χ (-(0 / 2)) 0 := fun c => by
    have : (⟨c.1, c.2.1⟩ : Cyl) ≠ χ 0 0 := fun h => c.2.2 <| by
      have := congrArg Subtype.val h
      rw [χ00] at this
      exact Prod.ext_iff.1 this
    rw [zero_div, neg_zero]
    exact ⟨⟨le_rfl, zero_le_one⟩, this, this⟩
  let M := {x : Cyl × ℝ // (0 ≤ x.2 ∧ x.2 ≤ 1) ∧ (x.1 ≠ χ (1 / 2) 0 ∧ x.1 ≠ χ (-(1 / 2)) 0) ∧
    (x.2 = 0 → ∀ u, |u| ≤ 1 / 2 → x.1 ≠ χ u 0)}
  let N := {x : Cyl × ℝ // (0 ≤ x.2 ∧ x.2 ≤ 1) ∧ x.1 ≠ χ (x.2 / 2) 0 ∧ x.1 ≠ χ (-(x.2 / 2)) 0}
  let a₀ : D₀ → M := fun y => ⟨(y.1.1, 0), hD y⟩
  let b₀ : E₀ → N := fun c => ⟨(⟨c.1, c.2.1⟩, 0), hE c⟩
  let i₀ : D₀ → E₀ := fun y => ⟨(m (a₀ y)).1.1.1, (m (a₀ y)).1.1.2, fun h => by
    obtain ⟨-, h1, -⟩ := (m (a₀ y)).2
    refine h1 (Subtype.ext ?_)
    rw [m2, zero_div, χ00]
    exact Prod.ext h.1 h.2⟩
  have level : ∀ c : E₀, (m.symm (b₀ c)).1.2 = 0 := fun c => by
    rw [← m2, m.apply_symm_apply]
  let j₀ : E₀ → D₀ := fun c => ⟨⟨(m.symm (b₀ c)).1.1, (m.symm (b₀ c)).2.2.1⟩,
    not_not.2 ((m.symm (b₀ c)).2.2.2 (level c))⟩
  have ci : Continuous i₀ := by
    have : Continuous a₀ :=
      Continuous.subtype_mk ((continuous_subtype_val.comp continuous_subtype_val).prodMk continuous_const) _
    exact Continuous.subtype_mk (continuous_subtype_val.comp (continuous_fst.comp (continuous_subtype_val.comp
      (cm.comp this)))) _
  have cj : Continuous j₀ := by
    have : Continuous b₀ := Continuous.subtype_mk ((continuous_subtype_val.subtype_mk _).prodMk continuous_const) _
    exact Continuous.subtype_mk (Continuous.subtype_mk (continuous_fst.comp (continuous_subtype_val.comp
      (cm'.comp this))) _) _
  have ij : ∀ c, i₀ (j₀ c) = c := fun c => by
    refine Subtype.ext ?_
    have : a₀ (j₀ c) = m.symm (b₀ c) := Subtype.ext (Prod.ext rfl (level c).symm)
    change (m (a₀ (j₀ c))).1.1.1 = c.1
    rw [this, m.apply_symm_apply]
  have ji : ∀ y, j₀ (i₀ y) = y := fun y => by
    refine Subtype.ext (Subtype.ext ?_)
    have : b₀ (i₀ y) = m (a₀ y) := Subtype.ext (Prod.ext rfl (m2 (a₀ y)).symm)
    change (m.symm (b₀ (i₀ y))).1.1 = y.1.1
    rw [this, m.symm_apply_apply]
  let f₁ : {z // z ∉ A} ≃ D₀ :=
    ⟨fun z => j₀ (f₀ ⟨z.1, not_not.1 z.2⟩), fun y => ⟨(f₀.symm (i₀ y)).1, not_not.2 (f₀.symm (i₀ y)).2⟩, fun z => by
      refine Subtype.ext ?_
      change (f₀.symm (i₀ (j₀ (f₀ ⟨z.1, not_not.1 z.2⟩)))).1 = z.1
      rw [ij, f₀.symm_apply_apply], fun y => by
      change j₀ (f₀ (f₀.symm (i₀ y))) = y
      rw [f₀.apply_symm_apply, ji]⟩
  -- Neighbourhoods of the two arcs.
  let W := {w : ℝ × ℝ // |w.1| < 1 / 2 ∧ |w.2| < 1}
  have W1 : ∀ w : W, |w.1.1| ≤ 1 := fun w => w.2.1.le.trans (by norm_num)
  have Wt : ∀ w : W, ∀ s, s = 0 ∨ s = 2 → EndTile s (1 + w.1.2 / 2, 2 * |w.1.1|) := fun w s hs => by
    obtain ⟨h1, h2⟩ := abs_lt.1 w.2.2
    have h3 := w.2.1
    exact (tile₀ hs).2 ⟨⟨by dsimp only; linarith, by dsimp only; linarith⟩,
      ⟨by positivity, by dsimp only; linarith⟩, fun _ => by dsimp only; linarith⟩
  let φ : W → Z := fun w => if 0 ≤ w.1.1 then G 0 (1 + w.1.2 / 2, 2 * |w.1.1|) else G 2 (1 + w.1.2 / 2, 2 * |w.1.1|)
  let ψ : W → Y := fun w => ⟨χ w.1.1 w.1.2, fun h => by
      have := (inj (W1 w) w.2.2.le nh n0 h).1
      have h' := w.2.1
      rw [this, abs_of_nonneg (by norm_num)] at h'
      exact lt_irrefl _ h', fun h => by
      have := (inj (W1 w) w.2.2.le nh' n0 h).1
      have h' := w.2.1
      rw [this, abs_neg, abs_of_nonneg (by norm_num)] at h'
      exact lt_irrefl _ h'⟩
  have mid0 : ∀ y, EndTile 0 (y, 0) → G 0 (y, 0) = G 2 (y, 0) := fun y h =>
    hglue _ _ _ _ h ((tile₀ (.inr rfl)).2 ((tile₀ (.inl rfl)).1 h)) (.mid y)
  have φ2 : ∀ w : W, w.1.1 ≤ 0 → φ w = G 2 (1 + w.1.2 / 2, 2 * |w.1.1|) := fun w h => by
    dsimp only [φ]
    split_ifs with h'
    · have e : 2 * |w.1.1| = 0 := by rw [le_antisymm h h', abs_zero, mul_zero]
      have := Wt w 0 (.inl rfl)
      rw [e] at this ⊢
      exact mid0 _ this
    · rfl
  have cφ : Continuous φ := by
    have c : ∀ s, s = 0 ∨ s = 2 → Continuous fun w : W => G s (1 + w.1.2 / 2, 2 * |w.1.1|) := fun s hs =>
      (cG s).comp (Continuous.subtype_mk (by fun_prop) fun w => Wt w s hs)
    refine Continuous.if_le (c 0 (.inl rfl)) (c 2 (.inr rfl)) continuous_const (by fun_prop) fun w h => ?_
    exact (if_pos h.le).symm.trans (φ2 w h.ge)
  -- Which points of the rectangles lie in the neighbourhood.
  have φG : ∀ (w : W) (s : Fin 4) (d : ℝ × ℝ), EndTile s d → φ w = G s d →
      w.1.2 = 2 * (d.1 - 1) ∧ ((s = 0 ∧ w.1.1 = d.2 / 2) ∨ (s = 2 ∧ w.1.1 = -(d.2 / 2))) := by
    intro w s d hd h
    have key : ∀ s₀, s₀ = 0 ∨ s₀ = 2 → G s₀ (1 + w.1.2 / 2, 2 * |w.1.1|) = G s d →
        (s = s₀ ∨ (s = 0 ∨ s = 2) ∧ w.1.1 = 0) ∧ d = (1 + w.1.2 / 2, 2 * |w.1.1|) := by
      intro s₀ hs₀ e
      have ht := Wt w s₀ hs₀
      have x1 : 2 * |w.1.1| < 1 := by linarith [w.2.1]
      have h0 : 2 * |w.1.1| = 0 → w.1.1 = 0 := fun h => abs_eq_zero.1 (by linarith)
      generalize 2 * |w.1.1| = x at e x1 h0 ht ⊢
      generalize 1 + w.1.2 / 2 = y at e ht ⊢
      rcases hinj _ _ _ _ ht hd e with e | e | e
      · obtain ⟨rfl, rfl⟩ := Prod.mk.inj e; exact ⟨.inl rfl, rfl⟩
      · rcases hs₀ with rfl | rfl
        · cases e with
          | mid => exact ⟨.inr ⟨.inr rfl, h0 rfl⟩, rfl⟩
        · cases e
      · rcases hs₀ with rfl | rfl
        · cases e with
          | left => exact absurd x1 (lt_irrefl _)
          | low => exact absurd x1 (lt_irrefl _)
        · cases e with
          | right => exact absurd x1 (lt_irrefl _)
          | loop => exact absurd x1 (lt_irrefl _)
          | mid => exact ⟨.inr ⟨.inl rfl, h0 rfl⟩, rfl⟩
    rcases le_total 0 w.1.1 with h' | h'
    · obtain ⟨h1, rfl⟩ := key 0 (.inl rfl) ((if_pos h').symm.trans h)
      refine ⟨by dsimp only; ring, ?_⟩
      dsimp only
      rw [abs_of_nonneg h']
      rcases h1 with rfl | ⟨rfl | rfl, h1⟩
      · exact .inl ⟨rfl, by ring⟩
      · exact .inl ⟨rfl, by ring⟩
      · exact .inr ⟨rfl, by rw [h1]; ring⟩
    · obtain ⟨h1, rfl⟩ := key 2 (.inr rfl) ((φ2 w h').symm.trans h)
      refine ⟨by dsimp only; ring, ?_⟩
      dsimp only
      rw [abs_of_nonpos h']
      rcases h1 with rfl | ⟨rfl | rfl, h1⟩
      · exact .inr ⟨rfl, by ring⟩
      · exact .inl ⟨rfl, by rw [h1]; ring⟩
      · exact .inr ⟨rfl, by ring⟩
  have Gφ : ∀ (w : W) (d : ℝ × ℝ), w.1.2 = 2 * (d.1 - 1) → 0 ≤ d.2 →
      (w.1.1 = d.2 / 2 → φ w = G 0 d) ∧ (w.1.1 = -(d.2 / 2) → φ w = G 2 d) := by
    rintro w ⟨a, b⟩ h1 h2
    dsimp only at h1 h2
    constructor
    · intro h
      dsimp only at h
      refine (if_pos (by rw [h]; linarith)).trans (congrArg (G 0) (Prod.ext ?_ ?_))
      · dsimp only; rw [h1]; ring
      · dsimp only; rw [h, abs_of_nonneg (by linarith)]; ring
    · intro h
      dsimp only at h
      refine (φ2 w (by rw [h]; linarith)).trans (congrArg (G 2) (Prod.ext ?_ ?_))
      · dsimp only; rw [h1]; ring
      · dsimp only; rw [h, abs_neg, abs_of_nonneg (by linarith)]; ring
  have iφ : Function.Injective φ := fun w w' h => by
    rcases le_total 0 w'.1.1 with h' | h'
    · obtain ⟨h1, h2⟩ := φG w 0 _ (Wt w' 0 (.inl rfl)) (h.trans (if_pos h'))
      refine Subtype.ext (Prod.ext ?_ (h1.trans (by ring)))
      rcases h2 with ⟨-, h2⟩ | ⟨h2, -⟩
      · rw [h2, abs_of_nonneg h']; ring
      · exact absurd h2 (by decide)
    · obtain ⟨h1, h2⟩ := φG w 2 _ (Wt w' 2 (.inr rfl)) (h.trans (φ2 w' h'))
      refine Subtype.ext (Prod.ext ?_ (h1.trans (by ring)))
      rcases h2 with ⟨h2, -⟩ | ⟨-, h2⟩
      · exact absurd h2 (by decide)
      · rw [h2, abs_of_nonpos h']; ring
  have oW : IsOpen {w : ℝ × ℝ | |w.1| < 1 / 2 ∧ |w.2| < 1} :=
    (isOpen_lt (continuous_abs.comp continuous_fst) continuous_const).inter
      (isOpen_lt (continuous_abs.comp continuous_snd) continuous_const)
  have closedZ : ∀ S : Set Z, (∀ s, IsClosed {d : {d : ℝ × ℝ // EndTile s d} | G s d ∈ S}) → IsClosed S := by
    intro S h
    have : S = ⋃ s, (fun d : {d : ℝ × ℝ // EndTile s d} => G s d) '' {d | G s d ∈ S} := by
      ext z
      constructor
      · intro hz
        obtain ⟨s, d, hd, rfl⟩ := hcov z
        exact mem_iUnion.2 ⟨s, ⟨d, hd⟩, hz, rfl⟩
      · intro hz
        obtain ⟨s, d, hd, rfl⟩ := mem_iUnion.1 hz
        exact hd
    rw [this]
    exact isClosed_iUnion_of_finite fun s => hG s _ (h s)
  have oφ : IsOpenMap φ := by
    intro U hU
    have oV : IsOpen (Subtype.val '' U : Set (ℝ × ℝ)) := oW.isOpenMap_subtype_val U hU
    refine isClosed_compl_iff.1 (closedZ _ fun s => ?_)
    by_cases h0 : s = 0
    · subst h0
      convert (oV.preimage (f := fun d : {d : ℝ × ℝ // EndTile 0 d} => (d.1.2 / 2, 2 * (d.1.1 - 1)))
        (by fun_prop)).isClosed_compl using 1
      ext ⟨d, hd⟩
      refine not_congr ⟨?_, ?_⟩
      · rintro ⟨w, hw, h⟩
        obtain ⟨h1, ⟨-, h2⟩ | ⟨h2, -⟩⟩ := φG w 0 d hd h
        · exact ⟨w, hw, Prod.ext h2 h1⟩
        · exact absurd h2 (by decide)
      · rintro ⟨w, hw, h⟩
        obtain ⟨h1, h2⟩ := Prod.ext_iff.1 h
        exact ⟨w, hw, (Gφ w d h2 ((tile₀ (.inl rfl)).1 hd).2.1.1).1 h1⟩
    · by_cases h2 : s = 2
      · subst h2
        convert (oV.preimage (f := fun d : {d : ℝ × ℝ // EndTile 2 d} => (-(d.1.2 / 2), 2 * (d.1.1 - 1)))
          (by fun_prop)).isClosed_compl using 1
        ext ⟨d, hd⟩
        refine not_congr ⟨?_, ?_⟩
        · rintro ⟨w, hw, h⟩
          obtain ⟨h1, ⟨h2, -⟩ | ⟨-, h2⟩⟩ := φG w 2 d hd h
          · exact absurd h2 (by decide)
          · exact ⟨w, hw, Prod.ext h2 h1⟩
        · rintro ⟨w, hw, h⟩
          obtain ⟨h1, h2⟩ := Prod.ext_iff.1 h
          exact ⟨w, hw, (Gφ w d h2 ((tile₀ (.inr rfl)).1 hd).2.1.1).2 h1⟩
      · convert isClosed_univ using 1
        refine eq_univ_of_forall fun d => ?_
        rintro ⟨w, -, h⟩
        rcases (φG w s d.1 d.2 h).2 with ⟨h, -⟩ | ⟨h, -⟩
        · exact h0 h
        · exact h2 h
  have oψ : IsOpenMap ψ := by
    intro U hU
    have oV : IsOpen (Subtype.val '' U : Set (ℝ × ℝ)) := oW.isOpenMap_subtype_val U hU
    have hV := hC.union (hχ.isClosedMap _ (oV.preimage (f := fun x : Icc (-1 : ℝ) 1 × Icc (-1 : ℝ) 1 =>
      ((x.1 : ℝ), (x.2 : ℝ))) (by fun_prop)).isClosed_compl)
    refine isClosed_compl_iff.1 ?_
    convert hV.preimage (continuous_subtype_val (p := fun y : Cyl => y ≠ χ (1 / 2) 0 ∧ y ≠ χ (-(1 / 2)) 0)) using 1
    ext y
    constructor
    · intro h
      refine (hcovC y.1).imp_right ?_
      rintro ⟨u, hu, v, hv, e⟩
      refine ⟨(⟨u, hu⟩, ⟨v, hv⟩), ?_, e⟩
      rintro ⟨w, hw, e'⟩
      obtain ⟨h1, h2⟩ := Prod.ext_iff.1 e'
      dsimp only at h1 h2
      exact h ⟨w, hw, Subtype.ext (by change χ w.1.1 w.1.2 = _; rw [h1, h2, e])⟩
    · rintro h ⟨w, hw, rfl⟩
      rcases h with h | ⟨⟨⟨u, hu⟩, ⟨v, hv⟩⟩, h1, h2⟩
      · exact hCχ' w.1.1 w.1.2 (w.2.1.trans (by norm_num)) w.2.2 h
      · obtain ⟨h3, h4⟩ := inj (abs_le.2 hu) (abs_le.2 hv) (W1 w) w.2.2.le h2
        exact h1 ⟨w, hw, Prod.ext h3.symm h4.symm⟩
  have iψ : Function.Injective ψ := fun w w' h => by
    obtain ⟨h1, h2⟩ := inj (W1 w) w.2.2.le (W1 w') w'.2.2.le (congrArg Subtype.val h)
    exact Subtype.ext (Prod.ext h1 h2)
  have cψ : Continuous ψ := by
    refine Continuous.subtype_mk ((hχ.continuous.comp (g := fun x : Icc (-1 : ℝ) 1 × Icc (-1 : ℝ) 1 => χ x.1 x.2)
      (f := fun w : W => (⟨w.1.1, abs_le.1 (W1 w)⟩, ⟨w.1.2, abs_le.1 w.2.2.le⟩)) ?_)) _
    exact (Continuous.subtype_mk (by fun_prop) _).prodMk (Continuous.subtype_mk (by fun_prop) _)
  have Aw : ∀ w, φ w ∈ A ↔ w.1.2 = 0 := by
    intro w
    constructor
    · intro h
      by_contra hn
      refine h fun s d _ hd h1 e => hn ?_
      rw [(φG w s d hd e.symm).1, h1]; ring
    · intro h h'
      rcases le_total 0 w.1.1 with h1 | h1
      · exact h' 0 _ (.inl rfl) (Wt w 0 (.inl rfl)) (by dsimp only; rw [h]; ring) (if_pos h1).symm
      · exact h' 2 _ (.inr rfl) (Wt w 2 (.inr rfl)) (by dsimp only; rw [h]; ring) (φ2 w h1).symm
  have Bw : ∀ w, ψ w ∈ B ↔ w.1.2 = 0 := by
    intro w
    constructor
    · intro h
      by_contra hn
      exact h fun u hu e => hn (inj (W1 w) w.2.2.le (hu.trans (by norm_num)) n0 e).2
    · intro h h'
      exact h' w.1.1 w.2.1.le (by change χ w.1.1 w.1.2 = _; rw [h])
  have Aφ : A ⊆ range φ := by
    intro z h
    by_contra hn
    refine h fun s d hs hd h1 e => hn ?_
    obtain ⟨-, ⟨h2, -⟩, h3⟩ := (tile₀ hs).1 hd
    have h3 := h3 h1
    have x1 : |d.2 / 2| < 1 / 2 := by rw [abs_of_nonneg (by linarith)]; linarith
    have x2 : |(0 : ℝ)| < 1 := by rw [abs_zero]; exact one_pos
    rcases hs with rfl | rfl
    · exact ⟨⟨(d.2 / 2, 0), x1, x2⟩, ((Gφ _ d (by dsimp only; rw [h1]; ring) h2).1 rfl).trans e⟩
    · exact ⟨⟨(-(d.2 / 2), 0), by rw [abs_neg]; exact x1, x2⟩,
        ((Gφ _ d (by dsimp only; rw [h1]; ring) h2).2 rfl).trans e⟩
  have Bψ : B ⊆ range ψ := by
    intro y h
    by_contra hn
    refine h fun u hu e => hn ?_
    have x1 : |u| < 1 / 2 := by
      refine lt_of_le_of_ne hu fun h' => ?_
      rcases abs_eq (by norm_num : (0 : ℝ) ≤ 1 / 2) |>.1 h' with rfl | rfl
      · exact y.2.1 e
      · exact y.2.2 e
    exact ⟨⟨(u, 0), x1, by rw [abs_zero]; exact one_pos⟩, Subtype.ext e.symm⟩
  -- Near the arcs the two maps agree.
  have hf : ∀ w (h : φ w ∉ A), (f₁ ⟨φ w, h⟩).1 = ψ w := by
    intro w h
    have h' : ψ w ∉ B := fun h' => h ((Aw w).2 ((Bw w).1 h'))
    suffices H : f₀ ⟨φ w, not_not.1 h⟩ = i₀ ⟨ψ w, h'⟩ by
      change (j₀ (f₀ ⟨φ w, _⟩)).1 = _
      rw [H, ji]
    refine Subtype.ext ?_
    obtain ⟨v1, v2⟩ := abs_lt.1 w.2.2
    obtain ⟨u1, u2⟩ := abs_lt.1 w.2.1
    have r : (i₀ ⟨ψ w, h'⟩).1 = (χ (|w.1.2| * w.1.1) w.1.2).1 := by
      have := mid w.1.1 w.1.2 0 (a₀ ⟨ψ w, h'⟩).2 w.2.1.le w.2.2.le
      rw [add_zero, min_eq_right w.2.2.le] at this
      exact congrArg Subtype.val this
    have r' : ∀ {a : ℝ}, |a * w.1.1| = |a| * |w.1.1| := abs_mul _ _
    have u3 := w.2.1.le
    have F : ∀ s d, s = 0 ∨ s = 2 → φ w = G s d → EndTile s d → d.1 ≠ 1 →
        (f₀ ⟨φ w, not_not.1 h⟩).1 = (((T s d).1 : AddCircle (1 : ℝ)), (T s d).2) := by
      intro s d _ e hd _
      have : ∀ z hz, z = G s d → (f₀ ⟨z, hz⟩).1 = (((T s d).1 : AddCircle (1 : ℝ)), (T s d).2) := by
        rintro z hz rfl
        exact hf₀ s d hz hd
      exact this _ _ e
    have v0 : w.1.2 ≠ 0 := fun e => h ((Aw w).2 e)
    have dn : 1 + w.1.2 / 2 ≠ 1 := fun e => v0 (by linarith)
    rw [r]
    rcases le_total 0 w.1.2 with hv | hv
    · have q : |(|w.1.2| * w.1.1)| ≤ w.1.2 / 2 := by
        rw [abs_mul, abs_abs, abs_of_nonneg hv]; nlinarith
      rw [χp _ _ w.2.2.le q, abs_of_nonneg hv]
      have m1 : max (1 + w.1.2 / 2 - 1) 0 = w.1.2 / 2 := by rw [max_eq_left (by linarith)]; ring
      have m3 : max (1 - (1 + w.1.2 / 2)) 0 = 0 := max_eq_right (by linarith)
      have m4 : max (min (1 + w.1.2 / 2 - 1) (2 - (1 + w.1.2 / 2))) 0 = w.1.2 / 2 := by
        rw [min_eq_left (by linarith), m1]
      rcases le_total 0 w.1.1 with hu | hu
      · rw [F 0 _ (.inl rfl) (if_pos hu) (Wt w 0 (.inl rfl)) dn, T0]
        dsimp only
        rw [m1, m3, m4, abs_of_nonneg hu]
        exact Prod.ext (congrArg (fun t : ℝ => (t : AddCircle (1 : ℝ))) (by ring)) (by dsimp only; ring)
      · rw [F 2 _ (.inr rfl) (φ2 w hu) (Wt w 2 (.inr rfl)) dn, T2]
        dsimp only
        rw [m1, m3, m4, abs_of_nonpos hu]
        exact Prod.ext (congrArg (fun t : ℝ => (t : AddCircle (1 : ℝ))) (by ring)) (by dsimp only; ring)
    · have q : |(|w.1.2| * w.1.1)| ≤ -w.1.2 / 2 := by
        rw [abs_mul, abs_abs, abs_of_nonpos hv]; nlinarith
      rw [χn _ _ w.2.2.le q, abs_of_nonpos hv]
      have m1 : max (1 + w.1.2 / 2 - 1) 0 = 0 := max_eq_right (by linarith)
      have m3 : max (1 - (1 + w.1.2 / 2)) 0 = -w.1.2 / 2 := by rw [max_eq_left (by linarith)]; ring
      have m4 : max (min (1 + w.1.2 / 2 - 1) (2 - (1 + w.1.2 / 2))) 0 = 0 := by
        rw [min_eq_left (by linarith), m1]
      rcases le_total 0 w.1.1 with hu | hu
      · rw [F 0 _ (.inl rfl) (if_pos hu) (Wt w 0 (.inl rfl)) dn, T0]
        dsimp only
        rw [m1, m3, m4, abs_of_nonneg hu]
        exact Prod.ext (congrArg (fun t : ℝ => (t : AddCircle (1 : ℝ))) (by ring)) (by dsimp only; ring)
      · rw [F 2 _ (.inr rfl) (φ2 w hu) (Wt w 2 (.inr rfl)) dn, T2]
        dsimp only
        rw [m1, m3, m4, abs_of_nonpos hu]
        exact Prod.ext (congrArg (fun t : ℝ => (t : AddCircle (1 : ℝ))) (by ring)) (by dsimp only; ring)
  have cf₁ : Continuous f₁ := cj.comp (cf.comp (Continuous.subtype_mk continuous_subtype_val _))
  have cf₁' : Continuous f₁.symm :=
    Continuous.subtype_mk (continuous_subtype_val.comp (cf'.comp ci)) _
  obtain ⟨g, cg, cg', g1, g2⟩ := exists_paste hA hB f₁ cf₁ cf₁' (.of_continuous_injective_isOpenMap cφ iφ oφ)
    (.of_continuous_injective_isOpenMap cψ iψ oψ) Aφ Bψ (fun w => (Aw w).trans (Bw w).symm) hf
  have gAB : ∀ z, g z ∈ B ↔ z ∈ A := by
    intro z
    by_cases h : z ∈ A
    · obtain ⟨w, rfl⟩ := Aφ h
      rw [g2]; exact (Bw w).trans (Aw w).symm
    · rw [g1 z h]
      exact ⟨fun h' => absurd h' (f₁ ⟨z, h⟩).2, fun h' => absurd h' h⟩
  -- The strands in coordinates.
  have s₁ : ∀ S : ℝ, 0 ≤ S → S ≤ 1 → (χ (S / 2) 0).1 = (((9 * S / 32 : ℝ) : AddCircle (1 : ℝ)), 9 * S / 32) ∧
      (χ (-(S / 2)) 0).1 = (((-(S / 16) : ℝ) : AddCircle (1 : ℝ)), -(S / 16)) := by
    intro S h h'
    obtain ⟨h1, h2⟩ := χ0 (S / 2) (by linarith) (by linarith)
    rw [h1, h2, show 9 * (S / 2) / 16 = 9 * S / 32 by ring, show S / 2 / 8 = S / 16 by ring]
    exact ⟨rfl, rfl⟩
  have hY : ∀ y : Cyl, (y ≠ χ (1 / 2) 0 ∧ y ≠ χ (-(1 / 2)) 0) ↔ y.1 ≠ (((9 / 32 : ℝ) : AddCircle (1 : ℝ)), 9 / 32) ∧
      y.1 ≠ (((-(1 / 16) : ℝ) : AddCircle (1 : ℝ)), -(1 / 16)) := by
    intro y
    obtain ⟨h1, h2⟩ := s₁ 1 zero_le_one le_rfl
    rw [mul_one] at h1
    exact and_congr (not_congr (by rw [← h1]; exact Subtype.ext_iff)) (not_congr (by rw [← h2]; exact Subtype.ext_iff))
  have hN : ∀ (y : Cyl) (S : ℝ), 0 ≤ S → S ≤ 1 → ((y ≠ χ (S / 2) 0 ∧ y ≠ χ (-(S / 2)) 0) ↔
      y.1 ≠ (((9 * S / 32 : ℝ) : AddCircle (1 : ℝ)), 9 * S / 32) ∧
        y.1 ≠ (((-(S / 16) : ℝ) : AddCircle (1 : ℝ)), -(S / 16))) := by
    intro y S h h'
    obtain ⟨h1, h2⟩ := s₁ S h h'
    exact and_congr (not_congr (by rw [← h1]; exact Subtype.ext_iff)) (not_congr (by rw [← h2]; exact Subtype.ext_iff))
  let f : Z ≃ {c : AddCircle (1 : ℝ) × ℝ // (-1 < c.2 ∧ c.2 < 1) ∧
      c ≠ (((9 / 32 : ℝ) : AddCircle (1 : ℝ)), 9 / 32) ∧ c ≠ (((-(1 / 16) : ℝ) : AddCircle (1 : ℝ)), -(1 / 16))} :=
    ⟨fun z => ⟨(g z).1.1, (g z).1.2, (hY _).1 (g z).2⟩, fun c => g.symm ⟨⟨c.1, c.2.1⟩, (hY _).2 c.2.2⟩,
      fun z => g.symm_apply_apply z, fun c => Subtype.ext (by
        change (g (g.symm ⟨⟨c.1, c.2.1⟩, (hY _).2 c.2.2⟩)).1.1 = c.1
        rw [g.apply_symm_apply])⟩
  let X₁ := {x : Z × ℝ // (0 ≤ x.2 ∧ x.2 ≤ 1) ∧
    (x.2 = 0 → ∀ s d, s = 0 ∨ s = 2 → EndTile s d → d.1 = 1 → G s d ≠ x.1)}
  let N₁ := {x : (AddCircle (1 : ℝ) × ℝ) × ℝ // (0 ≤ x.2 ∧ x.2 ≤ 1) ∧ (-1 < x.1.2 ∧ x.1.2 < 1) ∧
    x.1 ≠ (((9 * x.2 / 32 : ℝ) : AddCircle (1 : ℝ)), 9 * x.2 / 32) ∧
    x.1 ≠ (((-(x.2 / 16) : ℝ) : AddCircle (1 : ℝ)), -(x.2 / 16))}
  let α : X₁ → M := fun x => ⟨((g x.1.1).1, x.1.2), x.2.1, (g x.1.1).2, fun h =>
    not_not.1 (mt (gAB _).1 (not_not.2 (x.2.2 h)))⟩
  let α' : M → X₁ := fun x => ⟨(g.symm ⟨x.1.1, x.2.2.1⟩, x.1.2), x.2.1, fun h => by
    refine not_not.1 (mt (gAB _).2 ?_)
    rw [g.apply_symm_apply]
    exact not_not.2 (x.2.2.2 h)⟩
  let γ : N → N₁ := fun x => ⟨(x.1.1.1, x.1.2), x.2.1, x.1.1.2, (hN _ _ x.2.1.1 x.2.1.2).1 x.2.2⟩
  let γ' : N₁ → N := fun x => ⟨(⟨x.1.1, x.2.2.1⟩, x.1.2), x.2.1, (hN _ _ x.2.1.1 x.2.1.2).2 x.2.2.2⟩
  have cα : Continuous α := Continuous.subtype_mk ((continuous_subtype_val.comp
    (cg.comp (continuous_fst.comp continuous_subtype_val))).prodMk (continuous_snd.comp continuous_subtype_val)) _
  have cα' : Continuous α' := Continuous.subtype_mk ((cg'.comp (Continuous.subtype_mk
    (continuous_fst.comp continuous_subtype_val) _)).prodMk (continuous_snd.comp continuous_subtype_val)) _
  have cγ : Continuous γ := Continuous.subtype_mk ((continuous_subtype_val.comp
    (continuous_fst.comp continuous_subtype_val)).prodMk (continuous_snd.comp continuous_subtype_val)) _
  have cγ' : Continuous γ' := Continuous.subtype_mk ((Continuous.subtype_mk
    (continuous_fst.comp continuous_subtype_val) _).prodMk (continuous_snd.comp continuous_subtype_val)) _
  have αα' : ∀ x, α (α' x) = x := fun x => Subtype.ext (Prod.ext (by
    change (g (g.symm ⟨x.1.1, x.2.2.1⟩)).1 = _; rw [g.apply_symm_apply]) rfl)
  have α'α : ∀ x, α' (α x) = x := fun x => Subtype.ext (Prod.ext (g.symm_apply_apply x.1.1) rfl)
  let e : X₁ ≃ N₁ := ⟨fun x => γ (m (α x)), fun x => α' (m.symm (γ' x)),
    fun x => (congrArg α' (m.symm_apply_apply (α x))).trans (α'α x),
    fun x => by
      change γ (m (α (α' (m.symm (γ' x))))) = x
      rw [αα', m.apply_symm_apply]⟩
  refine ⟨T, f, e, T1, T3, T0, T2, ?_, ?_, cγ.comp (cm.comp cα), cα'.comp (cm'.comp cγ'), fun x => m2 _, ?_, ?_⟩
  · exact Continuous.subtype_mk (continuous_subtype_val.comp (continuous_subtype_val.comp cg)) _
  · exact cg'.comp (Continuous.subtype_mk (Continuous.subtype_mk continuous_subtype_val _) _)
  · intro x hx
    exact congrArg (fun x : Cyl × ℝ => x.1.1) (mtop (α x) (.inl hx))
  · intro s d h hd
    have hz : G s d ∉ A := not_not.2 (h.2 rfl)
    have : α ⟨(G s d, 0), h⟩ = a₀ (f₁ ⟨G s d, hz⟩) := Subtype.ext (Prod.ext (congrArg Subtype.val (g1 _ hz)) rfl)
    change (m (α ⟨(G s d, 0), h⟩)).1.1.1 = _
    rw [this]
    change (i₀ (j₀ (f₀ ⟨G s d, _⟩))).1 = _
    rw [ij]
    exact hf₀ s d _ hd

end QOU.Core.SimplexGluing
