import QOU.Transcendental.MathlibExt.EdgeLoops
import QOU.Transcendental.MathlibExt.SingularKan
import MathlibExt.PlusConstruction

/-!
# Loops and one-dimensional spheres of the singular simplicial set

`TopCat.arc γ` is the singular simplex of dimension `1` given by a loop `γ`. Its class in `SSet.KanPi`
depends on the homotopy class of `γ` only, every class is of this form, the class is trivial only if
`γ` is null-homotopic, and `arc` turns products of loops into products.
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} {Z : TopCat.{u}} {z : Z}

theorem coord_le_one (t : simplex.{u} n) (i : Fin (n + 1)) : t.down.1 i ≤ 1 := by
  have h : ∑ i : Fin (n + 1), t.down.1 i = 1 := t.down.2
  rw [← h]; exact Finset.single_le_sum (f := fun i => t.down.1 i) (fun _ _ => bot_le) (Finset.mem_univ i)

/-- A coordinate, as a point of the interval. -/
def coordI (i : Fin (n + 1)) : C(simplex.{u} n, I) :=
  ⟨fun t => ⟨t.down.1 i, NNReal.coe_nonneg _, coord_le_one t i⟩,
    Continuous.subtype_mk (NNReal.continuous_coe.comp (continuous_coord i)) _⟩

theorem coordI_apply (i : Fin (n + 1)) (t : simplex.{u} n) : (coordI i t : ℝ) = t.down.1 i := rfl

theorem coord_one_dim (t : simplex.{u} 1) : (t.down.1 0 : ℝ) + t.down.1 1 = 1 := by
  have h : ∑ i : Fin 2, t.down.1 i = 1 := t.down.2
  rw [Fin.sum_univ_two] at h
  exact_mod_cast h

/-- The point of the segment with given first coordinate. -/
def segPoint (s : I) : simplex.{u} 1 := ⟨⟨![⟨s, s.2.1⟩, ⟨1 - s, sub_nonneg.mpr s.2.2⟩], by
  change ∑ i : Fin 2, _ = _
  rw [Fin.sum_univ_two]
  exact Subtype.ext (add_sub_cancel (s : ℝ) 1)⟩⟩

theorem coordI_segPoint (s : I) : coordI 0 (segPoint.{u} s) = s := rfl

theorem segPoint_coordI (t : simplex.{u} 1) : segPoint (coordI 0 t) = t := hom_ext_coord fun i => by
  have h := coord_one_dim t
  fin_cases i
  · rfl
  · exact Subtype.ext (sub_eq_iff_eq_add'.mpr h.symm)

theorem continuous_segPoint : Continuous segPoint.{u} := by
  refine continuous_uliftUp.comp (Continuous.subtype_mk (continuous_pi fun i => ?_) _)
  fin_cases i
  · exact Continuous.subtype_mk continuous_subtype_val _
  · exact Continuous.subtype_mk (continuous_const.sub continuous_subtype_val) _

theorem coordI_eq_of_boundary (t : simplex.{u} 1) (i : Fin 2) (h : t.down.1 i = 0) :
    coordI 0 t = 0 ∨ coordI 0 t = 1 := by
  have e := coord_one_dim t
  fin_cases i
  · exact Or.inl (Subtype.ext (congrArg NNReal.toReal h))
  · refine Or.inr (Subtype.ext ?_)
    have h : (t.down.1 1 : ℝ) = 0 := congrArg NNReal.toReal h
    rwa [h, add_zero] at e

theorem path_boundary (γ : Path z z) (t : simplex.{u} 1) (i : Fin 2) (h : t.down.1 i = 0) :
    γ (coordI 0 t) = z := by
  rcases coordI_eq_of_boundary t i h with h | h
  · rw [h, γ.source]
  · rw [h, γ.target]

/-- The one-dimensional sphere given by a loop. -/
def arc (γ : Path z z) : Sphere (singVertex z) 0 :=
  ⟨mkSing (γ.toContinuousMap.comp (coordI 0)), fun i => sing_ext fun t =>
    path_boundary γ _ i (push_δ_self i t)⟩

theorem mk_arc_eq {γ γ' : Path z z} (h : γ.Homotopic γ') : KanPi.mk (arc γ) = KanPi.mk (arc γ') := by
  obtain ⟨F⟩ := h
  refine mk_eq_of_homotopy ⟨fun w => F (w.1, coordI 0 w.2), F.continuous.comp
    (continuous_fst.prodMk ((coordI 0).continuous.comp continuous_snd))⟩ (fun t => F.apply_zero _)
    (fun t => F.apply_one _) fun s t i ht => ?_
  change F (s, coordI 0 t) = z
  rcases coordI_eq_of_boundary t i ht with h | h
  · rw [h]; exact F.source s
  · rw [h]; exact F.target s

theorem arc_surjective (a : Sphere (singVertex z) 0) : ∃ γ : Path z z, arc γ = a := by
  have b (t : simplex.{u} 1) (i : Fin 2) (h : t.down.1 i = 0) : ofSing a.1 t = z := by
    have := congrArg (fun b => ofSing b (dropCoord i ⟨t, h⟩)) (a.2 i)
    have : ofSing a.1 (push (SimplexCategory.δ i) (dropCoord i ⟨t, h⟩)) = z := this
    rwa [push_dropCoord] at this
  refine ⟨⟨⟨fun s => ofSing a.1 (segPoint s), (ofSing a.1).hom.continuous.comp continuous_segPoint⟩,
    b _ 0 rfl, b _ 1 (Subtype.ext (sub_self (1 : ℝ)))⟩, Subtype.ext (sing_ext fun t => ?_)⟩
  exact congrArg (ofSing a.1) (segPoint_coordI t)

/-- The parameter for the triangle of a product of two loops. -/
noncomputable def midPoint : C(simplex.{u} 2, I) := ⟨fun t => ⟨t.down.1 0 + t.down.1 1 / 2, by positivity, by
    have h : ∑ i : Fin 3, t.down.1 i = 1 := t.down.2
    rw [Fin.sum_univ_three] at h
    have h : (t.down.1 0 : ℝ) + t.down.1 1 + t.down.1 2 = 1 := by exact_mod_cast h
    linarith [NNReal.coe_nonneg (t.down.1 1), NNReal.coe_nonneg (t.down.1 2)]⟩,
  Continuous.subtype_mk ((NNReal.continuous_coe.comp (continuous_coord _)).add
    ((NNReal.continuous_coe.comp (continuous_coord _)).div_const 2)) _⟩

theorem arc_trans (p q : Path z z) : Sphere.IsProd (arc p) (arc q) (arc (q.trans p)) := by
  refine ⟨mkSing ((q.trans p).toContinuousMap.comp midPoint), fun j => sing_ext fun t => ?_⟩
  have e := coord_one_dim t
  have c (i : Fin 3) (l : Fin 2) (k : Fin 3) (h : i.succAbove l = k) :
      (push (SimplexCategory.δ i) t).down.1 k = t.down.1 l := h ▸ push_δ_succAbove i t l
  have c₀ := NNReal.coe_nonneg (t.down.1 0)
  have c₁ := NNReal.coe_nonneg (t.down.1 1)
  change (q.trans p) (midPoint (push (SimplexCategory.δ j) t)) = _
  fin_cases j
  · have h : (midPoint (push (SimplexCategory.δ (0 : Fin 3)) t) : ℝ) = t.down.1 0 / 2 := by
      change ((push (SimplexCategory.δ (0 : Fin 3)) t).down.1 0 : ℝ) +
        (push (SimplexCategory.δ (0 : Fin 3)) t).down.1 1 / 2 = _
      rw [push_δ_self, c 0 0 1 rfl, NNReal.coe_zero, zero_add]
    refine (Path.trans_apply q p _).trans ((dif_pos (by change (midPoint (push (SimplexCategory.δ (0 : Fin 3)) t) : ℝ) ≤ _; rw [h]; linarith)).trans
      (congrArg q (Subtype.ext ?_)))
    change 2 * (midPoint (push (SimplexCategory.δ (0 : Fin 3)) t) : ℝ) = t.down.1 0
    rw [h]; ring
  · refine congrArg (q.trans p) (Subtype.ext ?_)
    change ((push (SimplexCategory.δ (1 : Fin 3)) t).down.1 0 : ℝ) +
      (push (SimplexCategory.δ (1 : Fin 3)) t).down.1 1 / 2 = t.down.1 0
    rw [push_δ_self, c 1 0 0 rfl, NNReal.coe_zero, zero_div, add_zero]
  · have h : (midPoint (push (SimplexCategory.δ (2 : Fin 3)) t) : ℝ) =
        t.down.1 0 + t.down.1 1 / 2 := by
      change ((push (SimplexCategory.δ (2 : Fin 3)) t).down.1 0 : ℝ) +
        (push (SimplexCategory.δ (2 : Fin 3)) t).down.1 1 / 2 = _
      rw [c 2 0 0 rfl, c 2 1 1 rfl]
    by_cases h' : (midPoint (push (SimplexCategory.δ (2 : Fin 3)) t) : ℝ) ≤ 1 / 2
    · have e₀ : (t.down.1 0 : ℝ) = 0 := by rw [h] at h'; linarith
      refine (Path.trans_apply q p _).trans ((dif_pos h').trans ?_)
      have a₁ : (⟨2 * (midPoint (push (SimplexCategory.δ (2 : Fin 3)) t) : ℝ),
          (unitInterval.mul_pos_mem_iff zero_lt_two).2 ⟨(midPoint (push (SimplexCategory.δ (2 : Fin 3)) t)).2.1, h'⟩⟩ : I) = 1 :=
        Subtype.ext (by change 2 * (midPoint (push (SimplexCategory.δ (2 : Fin 3)) t) : ℝ) = 1; rw [h]; linarith)
      refine (congrArg q a₁).trans (q.target.trans ?_)
      exact (path_boundary p t 0 (Subtype.ext e₀)).symm
    · refine (Path.trans_apply q p _).trans ((dif_neg h').trans (congrArg p (Subtype.ext ?_)))
      change 2 * (midPoint (push (SimplexCategory.δ (2 : Fin 3)) t) : ℝ) - 1 = t.down.1 0
      rw [h]; linarith

theorem mapClass_arc (γ : Path z z) : ∃ h h', mapClass (ofSing (arc γ).1).hom
    (segPoint 0) (segPoint 1) = eqToHom h ≫ pathClass γ ≫ eqToHom h' := by
  let δ : Path (segPoint.{u} 0) (segPoint 1) := ⟨⟨segPoint, continuous_segPoint⟩, rfl, rfl⟩
  have h₁ : (ofSing (arc γ).1).hom (segPoint 0) = z := γ.source
  have h₂ : (ofSing (arc γ).1).hom (segPoint 1) = z := γ.target
  have := pathClass_congr (γ := δ.map (ofSing (arc γ).1).hom.continuous) (γ' := γ) (fun _ => rfl)
    h₁ h₂
  exact ⟨_, _, (mapClass_eq (ofSing (arc γ).1).hom δ).symm.trans this⟩

/-- A loop with trivial class is null-homotopic. -/
theorem homotopic_of_mk_arc {γ : Path z z} (h : KanPi.mk (arc γ) = 1) : γ.Homotopic (Path.refl z) := by
  obtain ⟨w, hw⟩ := (KanPi.mk_eq (b := 1)).mp h
  let g : C(simplex.{u} 2, Z) := (ofSing w).hom
  let m (j : Fin 3) : C(simplex.{u} 1, simplex.{u} 2) :=
    (SimplexCategory.toTop.map (SimplexCategory.δ j)).hom
  have hm (j : Fin 3) (t) : ofSing (Sphere.four 1 1 (arc γ) 1 (j : ℕ)).1 t = g (m j t) :=
    (congrArg (fun b => ofSing b t) (hw j)).symm
  have co (j k : Fin 3) (s t : simplex.{u} 1)
      (h : ∀ l, (push (SimplexCategory.δ j) s).down.1 l = (push (SimplexCategory.δ k) t).down.1 l) :
      m j s = m k t := hom_ext_coord h
  have c (i : Fin 3) (l : Fin 2) (k : Fin 3) (h : i.succAbove l = k) (t : simplex.{u} 1) :
      (push (SimplexCategory.δ i) t).down.1 k = t.down.1 l := h ▸ push_δ_succAbove i t l
  have s₀ : (segPoint.{u} 0).down.1 0 = 0 := rfl
  have s₁ : (segPoint.{u} 1).down.1 1 = 0 := Subtype.ext (sub_self (1 : ℝ))
  have s₀' : (segPoint.{u} 0).down.1 1 = 1 := Subtype.ext (sub_zero (1 : ℝ))
  have s₁' : (segPoint.{u} 1).down.1 0 = 1 := rfl
  have p₂ : m 0 (segPoint 0) = m 1 (segPoint 0) := co _ _ _ _ fun l => by
    fin_cases l
    · exact (push_δ_self 0 _).trans ((c 1 0 0 rfl _).trans s₀).symm
    · exact ((c 0 0 1 rfl _).trans s₀).trans (push_δ_self 1 _).symm
    · exact (c 0 1 2 rfl _).trans (c 1 1 2 rfl _).symm
  have p₁ : m 2 (segPoint 0) = m 0 (segPoint 1) := co _ _ _ _ fun l => by
    fin_cases l
    · exact ((c 2 0 0 rfl _).trans s₀).trans (push_δ_self 0 _).symm
    · exact ((c 2 1 1 rfl _).trans s₀').trans ((c 0 0 1 rfl _).trans s₁').symm
    · exact (push_δ_self 2 _).trans ((c 0 1 2 rfl _).trans s₁).symm
  have p₀ : m 2 (segPoint 1) = m 1 (segPoint 1) := co _ _ _ _ fun l => by
    fin_cases l
    · exact (c 2 0 0 rfl _).trans (c 1 0 0 rfl _).symm
    · exact ((c 2 1 1 rfl _).trans s₁).trans (push_δ_self 1 _).symm
    · exact (push_δ_self 2 _).trans ((c 1 1 2 rfl _).trans s₁).symm
  let T (a b : simplex.{u} 2) : Prop := ∃ h, mapClass g a b = eqToHom h
  have T_eq {a b} (h : a = b) : T a b := by
    subst h; exact ⟨rfl, mapClass_self g a⟩
  have T_trans {a b c} : T a b → T b c → T a c := fun ⟨h, e⟩ ⟨h', e'⟩ =>
    ⟨h.trans h', by rw [← mapClass_comp g a b c, e, e', eqToHom_trans]⟩
  have T_symm {a b} : T a b → T b a := fun ⟨h, e⟩ => ⟨h.symm, by
    rw [← cancel_epi (eqToHom h), ← e, mapClass_comp, mapClass_self, e, eqToHom_trans, eqToHom_refl]⟩
  have T_const (j : Fin 3) (h : (Sphere.four 1 1 (arc γ) 1 (j : ℕ)) = 1) (a b) : T (m j a) (m j b) := by
    have : ∀ t, g (m j t) = z := fun t => by rw [← hm, h]; rfl
    exact ⟨_, mapClass_const g ((PathConnectedSpace.somePath a b).map (m j).continuous)
      fun t => (this _).trans (this _).symm⟩
  obtain ⟨e, he⟩ : T (m 2 (segPoint 0)) (m 2 (segPoint 1)) :=
    T_trans (T_eq p₁) (T_trans (T_symm (T_const 0 rfl _ _)) (T_trans (T_eq p₂)
      (T_trans (T_const 1 rfl _ _) (T_eq p₀.symm))))
  obtain ⟨h₁, h₂, H⟩ := mapClass_arc γ
  have M := mapClass_map g (ofSing (arc γ).1).hom (m 2) (hm 2) (segPoint 0) (segPoint 1)
  rw [he, eqToHom_trans, eqToHom_trans, H] at M
  exact pathClass_eq_iff.mp ((eq_eqToHom M).trans (eqToHom_refl _ _))

end TopCat
