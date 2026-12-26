import QOU.Core.FoldedProduct
import QOU.Transcendental.SimplexGluing.IsotopicMaps

/-!
# SimplexGluing: a product with folded ends depends on the foldings only up to isotopy

* `exists_folded_isotopy`: let `f` and `g` be isotopic homeomorphisms from `Z` to `Y`. Then `Z × [0, 1]`, with its
  bottom folded by `r₀` and its top by `r₁`, is `Y × [0, 1]` with its bottom folded by `r₀`, carried over by `f`, and
  its top by `r₁`, carried over by `g`.

Archimedean step: T3 `exists_folded_isotopy`
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

/-- **The foldings matter only up to isotopy.** -/
theorem exists_folded_isotopy {Z Y : Type*} [TopologicalSpace Z] [TopologicalSpace Y] {f g : Z ≃ Y} (cf : Continuous f)
    (cf' : Continuous f.symm) (h : IsotopicMaps f g) (r₀ r₁ : Z → Z → Prop) :
    ∃ e : Folded (fun _ : Z => (1 : ℝ)) r₀ r₁ ≃ Folded (fun _ : Y => (1 : ℝ)) (fun y y' => r₀ (f.symm y) (f.symm y'))
        fun y y' => r₁ (g.symm y) (g.symm y'),
      Continuous e ∧ Continuous e.symm ∧
        (∀ z h h', e (Quot.mk _ ⟨(z, 0), h⟩) = Quot.mk _ ⟨(f z, 0), h'⟩) ∧
          ∀ z h h', e (Quot.mk _ ⟨(z, 1), h⟩) = Quot.mk _ ⟨(g z, 1), h'⟩ := by
  obtain ⟨Φ, c, c', h0, h1⟩ := h
  have h1' : ∀ z, g.symm (Φ 1 (f z)) = z := fun z => by rw [h1, g.symm_apply_apply]
  let F : Under (fun _ : Z => (1 : ℝ)) → Under (fun _ : Y => (1 : ℝ)) := fun x => ⟨(Φ x.1.2 (f x.1.1), x.1.2), x.2⟩
  let G : Under (fun _ : Y => (1 : ℝ)) → Under (fun _ : Z => (1 : ℝ)) := fun x =>
    ⟨(f.symm ((Φ x.1.2).symm x.1.1), x.1.2), x.2⟩
  have GF : ∀ x, G (F x) = x := fun x => Subtype.ext (Prod.ext (by
    change f.symm ((Φ x.1.2).symm (Φ x.1.2 (f x.1.1))) = x.1.1
    rw [Equiv.symm_apply_apply, f.symm_apply_apply]) rfl)
  have FG : ∀ x, F (G x) = x := fun x => Subtype.ext (Prod.ext (by
    change Φ x.1.2 (f (f.symm ((Φ x.1.2).symm x.1.1))) = x.1.1
    rw [f.apply_symm_apply, Equiv.apply_symm_apply]) rfl)
  have rel : ∀ x x', FoldRel (fun _ : Z => (1 : ℝ)) r₀ r₁ x x' ↔ FoldRel (fun _ : Y => (1 : ℝ))
      (fun y y' => r₀ (f.symm y) (f.symm y')) (fun y y' => r₁ (g.symm y) (g.symm y')) (F x) (F x') := by
    rintro ⟨⟨z, s⟩, hx⟩ ⟨⟨z', s'⟩, hx'⟩
    refine or_congr ⟨?_, ?_⟩ ⟨?_, ?_⟩
    · rintro ⟨a, b, d⟩
      refine ⟨?_, b, d⟩
      change r₀ (f.symm (Φ s (f z))) (f.symm (Φ s' (f z')))
      rw [show s = 0 from b, show s' = 0 from d, h0, h0, f.symm_apply_apply, f.symm_apply_apply]
      exact a
    · rintro ⟨a, b, d⟩
      refine ⟨?_, b, d⟩
      change r₀ (f.symm (Φ s (f z))) (f.symm (Φ s' (f z'))) at a
      rwa [show s = 0 from b, show s' = 0 from d, h0, h0, f.symm_apply_apply, f.symm_apply_apply] at a
    · rintro ⟨a, b, d⟩
      refine ⟨?_, b, d⟩
      change r₁ (g.symm (Φ s (f z))) (g.symm (Φ s' (f z')))
      rw [show s = 1 from b, show s' = 1 from d, h1', h1']
      exact a
    · rintro ⟨a, b, d⟩
      refine ⟨?_, b, d⟩
      change r₁ (g.symm (Φ s (f z))) (g.symm (Φ s' (f z'))) at a
      rwa [show s = 1 from b, show s' = 1 from d, h1', h1'] at a
  have cF : Continuous F := (((c.comp ((continuous_snd.comp continuous_subtype_val).prodMk
    (cf.comp (continuous_fst.comp continuous_subtype_val)))).prodMk
      (continuous_snd.comp continuous_subtype_val)).subtype_mk _)
  have cG : Continuous G := (((cf'.comp (c'.comp ((continuous_snd.comp continuous_subtype_val).prodMk
    (continuous_fst.comp continuous_subtype_val)))).prodMk
      (continuous_snd.comp continuous_subtype_val)).subtype_mk _)
  refine ⟨⟨Quot.map F fun x x' => (rel x x').1, Quot.map G fun x x' e => (rel _ _).2 (by rwa [FG, FG]), ?_, ?_⟩,
    continuous_quot_lift _ (continuous_quot_mk.comp cF), continuous_quot_lift _ (continuous_quot_mk.comp cG),
    fun z a b => ?_, fun z a b => ?_⟩
  · rintro ⟨x⟩; exact congrArg _ (GF x)
  · rintro ⟨x⟩; exact congrArg _ (FG x)
  · exact congrArg (Quot.mk _) (show F ⟨(z, 0), a⟩ = ⟨(f z, 0), b⟩ from Subtype.ext (Prod.ext (h0 _) rfl))
  · exact congrArg (Quot.mk _) (show F ⟨(z, 1), a⟩ = ⟨(g z, 1), b⟩ from Subtype.ext (Prod.ext (h1 _) rfl))

end QOU.Core.SimplexGluing
