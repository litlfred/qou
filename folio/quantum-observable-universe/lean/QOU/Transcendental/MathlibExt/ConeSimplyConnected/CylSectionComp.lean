import QOU.Transcendental.MathlibExt.EdgeLoops
import QOU.Transcendental.MathlibExt.PlusHomology

/-!
# ConeSimplyConnected: `cylSection_comp`

* `column`: the vertical line over a point.
* `cylSection`: the choice of paths on the cylinder.
* `cylSection_comp`

Archimedean step: T3 `cylSection_comp`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

/-- The vertical line over a point. -/
noncomputable def column (x : X) : C(I, doubleCylinder f g) :=
  ⟨fun t => cyl f g (x, t), (cyl f g).hom.continuous.comp (by fun_prop : Continuous fun t : I => (x, t))⟩

variable {f g} {b : FundamentalGroupoid (doubleCylinder f g)} (W : ∀ y : Y, b ⟶ ⟨incl f g y⟩)

/-- The choice of paths on the cylinder. -/
noncomputable def cylSection (z : X × I) : b ⟶ ⟨cyl f g z⟩ :=
  W (f z.1) ≫ eqToHom (fg_congr (cyl_zero_apply f g z.1).symm) ≫ mapClass (column f g z.1) 0 z.2

variable (hW : ∀ (y y' : Y) (γ : Path y y'), W y ≫ pathClass (γ.map (incl f g).hom.continuous) = W y')

include hW in
theorem cylSection_comp {z z' : X × I} (δ : Path z z') :
    cylSection W z ≫ pathClass (δ.map (cyl f g).hom.continuous) = cylSection W z' := by
  let G : C(I × I, doubleCylinder f g) := ⟨fun w => cyl f g ((δ w.2).1, w.1 * (δ w.2).2), by
    refine (cyl f g).hom.continuous.comp (Continuous.prodMk (by fun_prop) ?_)
    exact Continuous.subtype_mk ((continuous_subtype_val.comp continuous_fst).mul
      (continuous_subtype_val.comp (by fun_prop : Continuous fun w : I × I => (δ w.2).2))) _⟩
  have side (u : I) {z : X × I} (hz : δ u = z) : mapClass G (0, u) (1, u) =
      eqToHom (fg_congr (by change cyl f g _ = column f g z.1 0; rw [hz, zero_mul]; rfl)) ≫
        mapClass (column f g z.1) 0 z.2 ≫
        eqToHom (fg_congr (by change cyl f g z = cyl f g _; rw [hz, one_mul])) := by
    subst hz
    let L : C(I, doubleCylinder f g) := ⟨fun s => G (s, u), G.continuous.comp (by fun_prop)⟩
    have cm : Continuous fun s : I => (s * (δ u).2 : I) := Continuous.subtype_mk
      (continuous_subtype_val.mul continuous_const) _
    have h₁ := SSet.eq_conj (mapClass_map G L ⟨fun s => (s, u), by fun_prop⟩ (fun s => rfl) 0 1).symm
    have h₂ := mapClass_map (column f g (δ u).1) L ⟨fun s : I => (s * (δ u).2 : I), cm⟩
      (fun s => rfl) 0 1
    refine h₁.trans ?_
    rw [h₂]
    change _ ≫ (_ ≫ mapClass (column f g (δ u).1) (0 * (δ u).2) (1 * (δ u).2) ≫ _) ≫ _ = _
    rw [mapClass_congr (column f g (δ u).1) (zero_mul _) (one_mul _)]
    simp
  have hsq := (mapClass_comp G (0, 0) (1, 0) (1, 1)).trans (mapClass_comp G (0, 0) (0, 1) (1, 1)).symm
  have right := mapClass_eq G ((Path.refl 1).prod (seg 0 1))
  rw [pathClass_congr (γ' := δ.map (cyl f g).hom.continuous) (fun t => by
      change cyl f g ((δ (seg 0 1 t)).1, 1 * (δ (seg 0 1 t)).2) = cyl f g (δ t)
      rw [one_mul, seg_zero_one]) (by change cyl f g _ = _; rw [one_mul, δ.source])
      (by change cyl f g _ = _; rw [one_mul, δ.target])] at right
  let γ := (δ.map continuous_fst).map f.hom.continuous
  have left := mapClass_eq G ((Path.refl 0).prod (seg 0 1))
  rw [pathClass_congr (γ' := γ.map (incl f g).hom.continuous) (fun t => by
      change cyl f g ((δ (seg 0 1 t)).1, 0 * (δ (seg 0 1 t)).2) = incl f g (f (δ t).1)
      rw [zero_mul, seg_zero_one, cyl_zero_apply])
      (by change cyl f g _ = incl f g (f z.1); rw [zero_mul, δ.source, cyl_zero_apply])
      (by change cyl f g _ = incl f g (f z'.1); rw [zero_mul, δ.target, cyl_zero_apply])] at left
  rw [← right, ← left, side 0 δ.source, side 1 δ.target] at hsq
  have hγ := hW _ _ γ
  rw [cylSection, cylSection, ← hγ]
  simp only [Category.assoc]
  refine congrArg (W (f z.1) ≫ ·) ?_
  have e₀ : G (0, 0) = incl f g (f z.1) := by
    change cyl f g _ = _; rw [zero_mul, δ.source, cyl_zero_apply]
  have e₁ : cyl f g z' = G (1, 1) := by
    change _ = cyl f g _; rw [one_mul, δ.target]
  rw [← cancel_epi (eqToHom (fg_congr e₀)), ← cancel_mono (eqToHom (fg_congr e₁))]
  simpa using hsq

end TopCat.doubleCylinder
