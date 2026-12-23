import QOU.Transcendental.MathlibExt.SingularLoops.MapClassArc

/-!
# Loops and one-dimensional spheres of the singular simplicial set

`TopCat.arc γ` is the singular simplex of dimension `1` given by a loop `γ`. Its class in `SSet.KanPi`
depends on the homotopy class of `γ` only, every class is of this form, the class is trivial only if
`γ` is null-homotopic, and `arc` turns products of loops into products.

Archimedean step: T3 `homotopic_of_mk_arc`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} {Z : TopCat.{u}} {z : Z}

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
