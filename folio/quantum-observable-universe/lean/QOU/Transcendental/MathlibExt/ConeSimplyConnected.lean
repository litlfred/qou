import QOU.Transcendental.MathlibExt.EdgeLoops
import QOU.Transcendental.MathlibExt.PlusHomology

/-!
# The plus construction of a perfect group is simply connected

* `TopCat.mappingCone.simplyConnectedSpace`: let `X` be path connected, and suppose that the points of
  `Y` can be joined to a base point of the mapping cone of `f : X ⟶ Y` compatibly with all paths of
  `Y`. Then the mapping cone is simply connected.
* `plusSpace.simplyConnectedSpace`: if `P` is perfect, `BP⁺` is simply connected.
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace TopCat.mappingCone

variable {X Y : TopCat.{u}} (f : X ⟶ Y)

/-- The vertical line over a point. -/
noncomputable def column (x : X) : C(I, mappingCone f) :=
  ⟨fun t => cyl f (x, t), (cyl f).hom.continuous.comp (by fun_prop : Continuous fun t : I => (x, t))⟩

variable {f} {b : FundamentalGroupoid (mappingCone f)} (W : ∀ y : Y, b ⟶ ⟨incl f y⟩)

/-- The choice of paths on the cylinder. -/
noncomputable def cylSection (z : X × I) : b ⟶ ⟨cyl f z⟩ :=
  W (f z.1) ≫ eqToHom (fg_congr (cyl_zero_apply f z.1).symm) ≫ mapClass (column f z.1) 0 z.2

variable (hW : ∀ (y y' : Y) (γ : Path y y'), W y ≫ pathClass (γ.map (incl f).hom.continuous) = W y')

include hW in
theorem cylSection_comp {z z' : X × I} (δ : Path z z') :
    cylSection W z ≫ pathClass (δ.map (cyl f).hom.continuous) = cylSection W z' := by
  let G : C(I × I, mappingCone f) := ⟨fun w => cyl f ((δ w.2).1, w.1 * (δ w.2).2), by
    refine (cyl f).hom.continuous.comp (Continuous.prodMk (by fun_prop) ?_)
    exact Continuous.subtype_mk ((continuous_subtype_val.comp continuous_fst).mul
      (continuous_subtype_val.comp (by fun_prop : Continuous fun w : I × I => (δ w.2).2))) _⟩
  have side (u : I) {z : X × I} (hz : δ u = z) : mapClass G (0, u) (1, u) =
      eqToHom (fg_congr (by change cyl f _ = column f z.1 0; rw [hz, zero_mul]; rfl)) ≫
        mapClass (column f z.1) 0 z.2 ≫
        eqToHom (fg_congr (by change cyl f z = cyl f _; rw [hz, one_mul])) := by
    subst hz
    let L : C(I, mappingCone f) := ⟨fun s => G (s, u), G.continuous.comp (by fun_prop)⟩
    have cm : Continuous fun s : I => (s * (δ u).2 : I) := Continuous.subtype_mk
      (continuous_subtype_val.mul continuous_const) _
    have h₁ := SSet.eq_conj (mapClass_map G L ⟨fun s => (s, u), by fun_prop⟩ (fun s => rfl) 0 1).symm
    have h₂ := mapClass_map (column f (δ u).1) L ⟨fun s : I => (s * (δ u).2 : I), cm⟩
      (fun s => rfl) 0 1
    refine h₁.trans ?_
    rw [h₂]
    change _ ≫ (_ ≫ mapClass (column f (δ u).1) (0 * (δ u).2) (1 * (δ u).2) ≫ _) ≫ _ = _
    rw [mapClass_congr (column f (δ u).1) (zero_mul _) (one_mul _)]
    simp
  have hsq := (mapClass_comp G (0, 0) (1, 0) (1, 1)).trans (mapClass_comp G (0, 0) (0, 1) (1, 1)).symm
  have right := mapClass_eq G ((Path.refl 1).prod (seg 0 1))
  rw [pathClass_congr (γ' := δ.map (cyl f).hom.continuous) (fun t => by
      change cyl f ((δ (seg 0 1 t)).1, 1 * (δ (seg 0 1 t)).2) = cyl f (δ t)
      rw [one_mul, seg_zero_one]) (by change cyl f _ = _; rw [one_mul, δ.source])
      (by change cyl f _ = _; rw [one_mul, δ.target])] at right
  let γ := (δ.map continuous_fst).map f.hom.continuous
  have left := mapClass_eq G ((Path.refl 0).prod (seg 0 1))
  rw [pathClass_congr (γ' := γ.map (incl f).hom.continuous) (fun t => by
      change cyl f ((δ (seg 0 1 t)).1, 0 * (δ (seg 0 1 t)).2) = incl f (f (δ t).1)
      rw [zero_mul, seg_zero_one, cyl_zero_apply])
      (by change cyl f _ = incl f (f z.1); rw [zero_mul, δ.source, cyl_zero_apply])
      (by change cyl f _ = incl f (f z'.1); rw [zero_mul, δ.target, cyl_zero_apply])] at left
  rw [← right, ← left, side 0 δ.source, side 1 δ.target] at hsq
  have hγ := hW _ _ γ
  rw [cylSection, cylSection, ← hγ]
  simp only [Category.assoc]
  refine congrArg (W (f z.1) ≫ ·) ?_
  have e₀ : G (0, 0) = incl f (f z.1) := by
    change cyl f _ = _; rw [zero_mul, δ.source, cyl_zero_apply]
  have e₁ : cyl f z' = G (1, 1) := by
    change _ = cyl f _; rw [one_mul, δ.target]
  rw [← cancel_epi (eqToHom (fg_congr e₀)), ← cancel_mono (eqToHom (fg_congr e₁))]
  simpa using hsq

theorem cylSection_zero (x : X) :
    cylSection W (x, 0) = W (f x) ≫ eqToHom (fg_congr (cyl_zero_apply f x).symm) := by
  rw [cylSection, mapClass_self]
  exact congrArg (W (f x) ≫ ·) (Category.comp_id _)

/-- The choice of paths at the cone point. -/
noncomputable def ptSection (x : X) : b ⟶ ⟨pt f⟩ :=
  cylSection W (x, 1) ≫ eqToHom (fg_congr (cyl_one_apply f x))

include hW in
theorem ptSection_eq [PathConnectedSpace X] (x x' : X) : ptSection W x = ptSection W x' := by
  let δ : Path (x, (1 : I)) (x', 1) := (PathConnectedSpace.somePath x x').prod (Path.refl 1)
  have h := cylSection_comp W hW δ
  rw [pathClass_congr (γ' := Path.refl (pt f)) (fun t => cyl_one_apply f _) (cyl_one_apply f x)
    (cyl_one_apply f x'), pathClass_refl] at h
  rw [ptSection, ptSection, ← h]
  simp

variable (f) in
/-- A property of paths in the mapping cone holds, if it holds for the paths in `Y` and in the
cylinder and for the constant paths. -/
theorem path_induction {P : ∀ p q : mappingCone f, Path p q → Prop} (hP : PathClosed P)
    (h₁ : ∀ (y y' : Y) (γ : Path y y'), P _ _ (γ.map (incl f).hom.continuous))
    (h₂ : ∀ (z z' : X × I) (δ : Path z z'), P _ _ (δ.map (cyl f).hom.continuous))
    (h₃ : ∀ p, P p p (Path.refl p)) (p q : mappingCone f) (γ : Path p q) : P p q γ := by
  have main (ρ : C(I × I, I)) (r₀ : ∀ s, ρ (s, 0) = 0) (r₁ : ∀ s, ρ (s, 1) = 1)
      (r : ∀ t, ρ (0, t) = t) {p q : mappingCone f} (γ : Path p q)
      (far : ∀ {x y} (β : Path x y), (∀ t, β t = slideAt f ρ r₀ r₁ 1 (γ t)) → P _ _ β) :
      P _ _ γ := by
    let G : C(I × I, mappingCone f) := ⟨fun w => slideAt f ρ r₀ r₁ w.1 (γ w.2),
      (continuous_slide f ρ r₀ r₁).comp (by fun_prop : Continuous fun w : I × I => (w.1, γ w.2))⟩
    have track (p : mappingCone f) (u v : I) {x y : mappingCone f} (β : Path x y)
        (hβ : ∀ s, β s = slideAt f ρ r₀ r₁ (seg u v s) p) : P _ _ β := by
      rcases exists_point f p with ⟨⟨x, t⟩, rfl⟩ | ⟨y, rfl⟩ | rfl
      · have c : Continuous fun s => ((x, ρ (s, t)) : X × I) := by fun_prop
        exact PathClosed.congr (fun s => ((hβ s).trans (slide_cyl f ρ r₀ r₁ x t _)).symm)
          (h₂ _ _ ((seg u v).map c))
      · exact PathClosed.congr (fun s => ((hβ s).trans (slide_incl f ρ r₀ r₁ y _)).symm) (h₃ _)
      · exact PathClosed.congr (fun s => ((hβ s).trans (slide_pt f ρ r₀ r₁ _)).symm) (h₃ _)
    refine hP.square G γ (fun t => slide_zero f ρ r₀ r₁ r _) (track (γ 0) 0 1 _ fun s => rfl)
      (far _ fun t => ?_) (track (γ 1) 1 0 _ fun s => rfl)
    change slideAt f ρ r₀ r₁ 1 (γ (seg 0 1 t)) = _
    rw [seg_zero_one]
  refine hP.all (fun b : Bool => bif b then lower f else upper f) ?_ ?_ ?_ p q γ
  · rintro (_ | _)
    · exact isOpen_upper f
    · exact isOpen_lower f
  · refine Set.eq_univ_of_forall fun p => Set.mem_iUnion.mpr ?_
    rcases (lower_union_upper f).symm ▸ Set.mem_univ p with h | h
    · exact ⟨true, h⟩
    · exact ⟨false, h⟩
  · rintro (_ | _) x x' γ hγ
    · refine main up up_zero_right up_one_right up_zero_left γ fun β hβ => ?_
      refine PathClosed.congr (fun t => ?_) (h₃ (pt f))
      exact ((hβ t).trans (eq_pt ((height_slide f _ _ _ _ _).trans
        (up_one_left (hγ ⟨t, rfl⟩))))).symm
    · refine main down down_zero_right down_one_right down_zero_left γ fun β hβ => ?_
      have hr (t) : β t ∈ Set.range (incl f) := by
        rw [hβ]
        exact mem_range_incl ((height_slide f _ _ _ _ _).trans (down_one_left (hγ ⟨t, rfl⟩)))
      choose r hr using hr
      have c : Continuous r := (isClosedEmbedding_incl f).isInducing.continuous_iff.mpr
        (β.continuous.congr fun t => (hr t).symm)
      exact PathClosed.congr hr (h₁ _ _ (⟨⟨r, c⟩, rfl, rfl⟩ : Path (r 0) (r 1)))

include W hW in
/-- If the points of `Y` can be joined to a base point of the mapping cone compatibly with the paths of
`Y`, and `X` is path connected, then the mapping cone is simply connected. -/
theorem simplyConnectedSpace [PathConnectedSpace X] : SimplyConnectedSpace (mappingCone f) := by
  obtain ⟨x₀⟩ := (inferInstance : Nonempty X)
  let S := Σ z : mappingCone f, (b ⟶ (⟨z⟩ : FundamentalGroupoid (mappingCone f)))
  have ext {z z' : mappingCone f} (g : b ⟶ ⟨z⟩) (g' : b ⟶ ⟨z'⟩) (h : z = z')
      (e : g ≫ eqToHom (fg_congr h) = g') : (⟨z, g⟩ : S) = ⟨z', g'⟩ := by
    subst h; simp at e; rw [e]
  let G : mappingCone f → S := descFun f (fun z => ⟨cyl f z, cylSection W z⟩)
    (fun y => ⟨incl f y, W y⟩) ⟨pt f, ptSection W x₀⟩
    (fun x => ext _ _ (cyl_zero_apply f x) (by rw [cylSection_zero]; simp))
    (fun x => ext _ _ (cyl_one_apply f x) (ptSection_eq W hW x x₀))
  have hp (p) : (G p).1 = p := by
    rcases exists_point f p with ⟨z, rfl⟩ | ⟨y, rfl⟩ | rfl
    · exact congrArg Sigma.fst (descFun_cyl f ..)
    · exact congrArg Sigma.fst (descFun_incl f ..)
    · exact congrArg Sigma.fst (descFun_pt f ..)
  let w (p) : b ⟶ ⟨p⟩ := (G p).2 ≫ eqToHom (fg_congr (hp p))
  have hw {p} (g : b ⟶ ⟨p⟩) (e : G p = ⟨p, g⟩) : w p = g := by
    have h : ∀ (s : S) (_ : s = ⟨p, g⟩) (h : s.1 = p), s.2 ≫ eqToHom (fg_congr h) = g := by
      rintro _ rfl h; simp
    exact h _ e (hp p)
  refine simplyConnectedSpace_of_section b.as w fun p q γ => path_induction f
    (P := fun p q γ => w p ≫ pathClass γ = w q) ⟨?_, ?_⟩ ?_ ?_ ?_ p q γ
  · intro x y γ γ' h e
    rw [← e, pathClass_eq_iff.mpr h.symm]
  · intro x y z γ γ' e e'
    rw [pathClass_trans, ← Category.assoc, e, e']
  · intro y y' γ
    rw [hw (W y) (descFun_incl f ..), hw (W y') (descFun_incl f ..)]
    exact hW y y' γ
  · intro z z' δ
    rw [hw _ (descFun_cyl f ..), hw _ (descFun_cyl f ..)]
    exact cylSection_comp W hW δ
  · intro p
    rw [pathClass_refl, Category.comp_id]

end TopCat.mappingCone

namespace classifyingSpace

variable (G : Type u) [Group G]

theorem subsingleton_vertex : Subsingleton ((nerve (SingleObj G)) _⦋0⦌) :=
  ⟨fun _ _ => (groupHomology.barEquiv G 0).injective (Subsingleton.elim _ _)⟩

instance : PathConnectedSpace (classifyingSpace G) :=
  SSet.pathConnectedSpace (subsingleton_vertex G) ((groupHomology.barEquiv G 0).symm 1)

end classifyingSpace

namespace plusSpace

variable {P : Type u} [Group P]

open TopCat

/-- An edge of `BP` that comes from the acyclic cover is null-homotopic in `BP⁺`. -/
theorem edge_null (x : (nerve (SingleObj P)) _⦋1⦌)
    (hx : groupHomology.bar x 0 ∈ (AcyclicCover.proj P).range) :
    ∃ h, mapClass (SSet.along (incl P).hom x) (vertices 1 0) (vertices 1 1) = eqToHom h := by
  obtain ⟨a, ha⟩ := hx
  let f := classifyingSpace.map (AcyclicCover.proj P)
  let z := (groupHomology.barEquiv (AcyclicCover P) 1).symm fun _ => a
  have hz : (nerveMap (SingleObj.mapHom _ _ (AcyclicCover.proj P))).app _ z = x := by
    refine groupHomology.bar_injective ?_
    rw [groupHomology.bar_map]
    funext i
    have : groupHomology.bar z = fun _ => a :=
      (groupHomology.barEquiv (AcyclicCover P) 1).apply_symm_apply _
    rw [Function.comp_apply, this, Subsingleton.elim i 0, ha]
  have val (t) : (incl P) (SSet.pointOf x t) = mappingCone.cyl f (SSet.pointOf z t, 0) := by
    rw [mappingCone.cyl_zero_apply]
    refine congrArg (incl P) ?_
    rw [← hz]
    exact (SSet.toTop_map_pointOf _ z t).symm
  let p := SSet.pointOf z (vertices 1 0)
  have h₁ : SSet.pointOf z (vertices 1 1) = p := by
    have h₀ := classifyingSpace.subsingleton_vertex (AcyclicCover P)
    let x₀ := (groupHomology.barEquiv (AcyclicCover P) 0).symm 1
    exact (SSet.pointOf_vertices h₀ x₀ z 1).trans (SSet.pointOf_vertices h₀ x₀ z 0).symm
  let δ := PathConnectedSpace.somePath (vertices.{u} 1 0) (vertices 1 1)
  let G : C(I × I, mappingCone f) :=
    ⟨fun w => mappingCone.cyl f (SSet.pointOf z (δ w.2), w.1),
      (mappingCone.cyl f).hom.continuous.comp (((SSet.charMap z).hom.continuous.comp
        (δ.continuous.comp continuous_snd)).prodMk continuous_fst)⟩
  have col (u : I) (hu : SSet.pointOf z (δ u) = p) (s t : I) : mapClass G (s, u) (t, u) =
      eqToHom (fg_congr (by change mappingCone.cyl f _ = mappingCone.column f p s; rw [hu]; rfl)) ≫
        mapClass (mappingCone.column f p) s t ≫
        eqToHom (fg_congr (by change mappingCone.column f p t = mappingCone.cyl f _; rw [hu]; rfl)) := by
    have := SSet.eq_conj (mapClass_map G (mappingCone.column f p) ⟨fun s => (s, u), by fun_prop⟩
      (fun s => congrArg (fun q => mappingCone.cyl f (q, s)) hu.symm) s t).symm
    exact this
  have far : ∃ h, mapClass G (1, 0) (1, 1) = eqToHom h :=
    ⟨_, mapClass_const G ((Path.refl 1).prod (seg 0 1)) fun t =>
      (mappingCone.cyl_one_apply f _).trans (mappingCone.cyl_one_apply f _).symm⟩
  have near : ∃ h, mapClass G (0, 0) (0, 1) = eqToHom h := by
    obtain ⟨h, e⟩ := far
    rw [← mapClass_comp G (0, 0) (1, 0) (0, 1), ← mapClass_comp G (1, 0) (1, 1) (0, 1), e,
      col 0 (by rw [δ.source]) 0 1, col 1 (by rw [δ.target, h₁]) 1 0]
    have := mapClass_comp (mappingCone.column f p) 0 1 0
    rw [mapClass_self] at this
    refine ⟨?_, ?_⟩
    · exact fg_congr (by
        change mappingCone.cyl f (SSet.pointOf z (δ 0), 0) = mappingCone.cyl f (SSet.pointOf z (δ 1), 0)
        rw [δ.source, δ.target, h₁])
    · simp [reassoc_of% this]
  obtain ⟨h, e⟩ := near
  have main := pathClass_congr (γ := δ.map (SSet.along (incl P).hom x).continuous)
    (γ' := ((Path.refl 0).prod (seg 0 1)).map G.continuous) (fun t => by
      change (incl P) (SSet.pointOf x (δ t)) =
        mappingCone.cyl f (SSet.pointOf z (δ (seg 0 1 t)), 0)
      rw [seg_zero_one, val]) (by
      change (incl P) (SSet.pointOf x (vertices 1 0)) = mappingCone.cyl f (SSet.pointOf z (δ 0), 0)
      rw [δ.source, val]) (by
      change (incl P) (SSet.pointOf x (vertices 1 1)) = mappingCone.cyl f (SSet.pointOf z (δ 1), 0)
      rw [δ.target, val])
  rw [mapClass_eq, mapClass_eq, e, eqToHom_trans, eqToHom_trans] at main
  exact ⟨_, main⟩

/-- **The plus construction of a perfect group is simply connected.** -/
theorem simplyConnectedSpace (hP : commutator P = ⊤) : SimplyConnectedSpace (plusSpace P) := by
  have hr := AcyclicCover.range_proj_eq_top_iff.mpr hP
  obtain ⟨W, hW⟩ := SSet.exists_section (incl P).hom (classifyingSpace.subsingleton_vertex P)
    ((groupHomology.barEquiv P 0).symm 1)
    fun x => edge_null x (hr ▸ Subgroup.mem_top _)
  exact mappingCone.simplyConnectedSpace (f := classifyingSpace.map (AcyclicCover.proj P)) W hW

end plusSpace
