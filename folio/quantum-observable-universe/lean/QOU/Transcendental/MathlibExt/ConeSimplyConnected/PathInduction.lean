import QOU.Transcendental.MathlibExt.ConeSimplyConnected.EndSectionEq

/-!
# ConeSimplyConnected: `path_induction`

* `path_induction`: a property of paths in the mapping cone holds, if it holds for the paths in
  `Y`, in `V` and in the cylinder.

Archimedean step: T3 `path_induction`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

variable {f g} {b : FundamentalGroupoid (doubleCylinder f g)} (W : ∀ y : Y, b ⟶ ⟨incl f g y⟩)

variable (hW : ∀ (y y' : Y) (γ : Path y y'), W y ≫ pathClass (γ.map (incl f g).hom.continuous) = W y')

variable (f g) in
/-- A property of paths in the mapping cone holds, if it holds for the paths in
`Y`, in `V` and in the cylinder. -/
theorem path_induction {P : ∀ p q : doubleCylinder f g, Path p q → Prop} (hP : PathClosed P)
    (h₁ : ∀ (y y' : Y) (γ : Path y y'), P _ _ (γ.map (incl f g).hom.continuous))
    (h₂ : ∀ (z z' : X × I) (δ : Path z z'), P _ _ (δ.map (cyl f g).hom.continuous))
    (h₃ : ∀ (v v' : V) (γ : Path v v'), P _ _ (γ.map (inr f g).hom.continuous)) (p q : doubleCylinder f g) (γ : Path p q) : P p q γ := by
  have main (ρ : C(I × I, I)) (r₀ : ∀ s, ρ (s, 0) = 0) (r₁ : ∀ s, ρ (s, 1) = 1)
      (r : ∀ t, ρ (0, t) = t) {p q : doubleCylinder f g} (γ : Path p q)
      (far : ∀ {x y} (β : Path x y), (∀ t, β t = slideAt f g ρ r₀ r₁ 1 (γ t)) → P _ _ β) :
      P _ _ γ := by
    let G : C(I × I, doubleCylinder f g) := ⟨fun w => slideAt f g ρ r₀ r₁ w.1 (γ w.2),
      (continuous_slide f g ρ r₀ r₁).comp (by fun_prop : Continuous fun w : I × I => (w.1, γ w.2))⟩
    have track (p : doubleCylinder f g) (u v : I) {x y : doubleCylinder f g} (β : Path x y)
        (hβ : ∀ s, β s = slideAt f g ρ r₀ r₁ (seg u v s) p) : P _ _ β := by
      rcases exists_point f g p with ⟨⟨x, t⟩, rfl⟩ | ⟨y, rfl⟩ | ⟨v, rfl⟩
      · have c : Continuous fun s => ((x, ρ (s, t)) : X × I) := by fun_prop
        exact PathClosed.congr (fun s => ((hβ s).trans (slide_cyl f g ρ r₀ r₁ x t _)).symm)
          (h₂ _ _ ((seg u v).map c))
      · exact PathClosed.congr (fun s => ((hβ s).trans (slide_incl f g ρ r₀ r₁ y _)).symm)
          (h₁ _ _ (Path.refl y))
      · exact PathClosed.congr (fun s => ((hβ s).trans (slide_inr f g ρ r₀ r₁ v _)).symm)
          (h₃ _ _ (Path.refl v))
    refine hP.square G γ (fun t => slide_zero f g ρ r₀ r₁ r _) (track (γ 0) 0 1 _ fun s => rfl)
      (far _ fun t => ?_) (track (γ 1) 1 0 _ fun s => rfl)
    change slideAt f g ρ r₀ r₁ 1 (γ (seg 0 1 t)) = _
    rw [seg_zero_one]
  refine hP.all (fun b : Bool => bif b then lower f g else upper f g) ?_ ?_ ?_ p q γ
  · rintro (_ | _)
    · exact isOpen_upper f g
    · exact isOpen_lower f g
  · refine Set.eq_univ_of_forall fun p => Set.mem_iUnion.mpr ?_
    rcases (lower_union_upper f g).symm ▸ Set.mem_univ p with h | h
    · exact ⟨true, h⟩
    · exact ⟨false, h⟩
  · rintro (_ | _) x x' γ hγ
    · refine main up up_zero_right up_one_right up_zero_left γ fun β hβ => ?_
      have hr (t) : β t ∈ Set.range (inr f g) := by
        rw [hβ]
        exact mem_range_inr ((height_slide f g _ _ _ _ _).trans (up_one_left (hγ ⟨t, rfl⟩)))
      choose r hr using hr
      have c : Continuous r := (isClosedEmbedding_inr f g).isInducing.continuous_iff.mpr
        (β.continuous.congr fun t => (hr t).symm)
      exact PathClosed.congr hr (h₃ _ _ (⟨⟨r, c⟩, rfl, rfl⟩ : Path (r 0) (r 1)))
    · refine main down down_zero_right down_one_right down_zero_left γ fun β hβ => ?_
      have hr (t) : β t ∈ Set.range (incl f g) := by
        rw [hβ]
        exact mem_range_incl ((height_slide f g _ _ _ _ _).trans (down_one_left (hγ ⟨t, rfl⟩)))
      choose r hr using hr
      have c : Continuous r := (isClosedEmbedding_incl f g).isInducing.continuous_iff.mpr
        (β.continuous.congr fun t => (hr t).symm)
      exact PathClosed.congr hr (h₁ _ _ (⟨⟨r, c⟩, rfl, rfl⟩ : Path (r 0) (r 1)))

end TopCat.doubleCylinder
