import QOU.Transcendental.MathlibExt.EdgeLoops
import QOU.Transcendental.MathlibExt.PlusHomology

/-!
# The plus construction of a perfect group is simply connected

* `TopCat.doubleCylinder.path_induction`: paths in a double mapping cylinder are products of paths in
  the two ends and in the cylinder.
* `TopCat.doubleCylinder.simplyConnectedSpace`: a criterion for a double mapping cylinder to be simply
  connected, and `TopCat.mappingCone.simplyConnectedSpace` for the mapping cone.
* `plusSpace.simplyConnectedSpace`: if `P` is perfect, `BP⁺` is simply connected.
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

theorem cylSection_zero (x : X) :
    cylSection W (x, 0) = W (f x) ≫ eqToHom (fg_congr (cyl_zero_apply f g x).symm) := by
  rw [cylSection, mapClass_self]
  exact congrArg (W (f x) ≫ ·) (Category.comp_id _)

/-- The choice of paths at the end of the cylinder. -/
noncomputable def endSection (x : X) : b ⟶ ⟨inr f g (g x)⟩ :=
  cylSection W (x, 1) ≫ eqToHom (fg_congr (cyl_one_apply f g x))

include hW in
theorem endSection_eq {x x' : X} (δ : Path x x') (h : g x = g x')
    (hδ : ∀ t, g (δ t) = g x) :
    endSection (g := g) W x ≫ eqToHom (fg_congr (congrArg (inr f g) h)) = endSection W x' := by
  have e := cylSection_comp (g := g) W hW (δ.prod (Path.refl 1))
  rw [pathClass_congr (γ' := Path.refl (inr f g (g x)))
    (fun t => (cyl_one_apply f g _).trans (congrArg (inr f g) (hδ t))) (cyl_one_apply f g x)
    ((cyl_one_apply f g x').trans (congrArg (inr f g) h.symm)), pathClass_refl] at e
  rw [endSection, endSection, ← e]
  simp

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

include W hW in
/-- **The double mapping cylinder is simply connected**, if the points of `Y` and of `V` can be joined
to a base point, compatibly with the paths of `Y`, the paths of `V` and the cylinder. -/
theorem simplyConnectedSpace (W' : ∀ v : V, b ⟶ ⟨inr f g v⟩)
    (hW' : ∀ (v v' : V) (γ : Path v v'), W' v ≫ pathClass (γ.map (inr f g).hom.continuous) = W' v')
    (hX : ∀ x, endSection W x = W' (g x)) : SimplyConnectedSpace (doubleCylinder f g) := by
  let S := Σ z : doubleCylinder f g, (b ⟶ (⟨z⟩ : FundamentalGroupoid (doubleCylinder f g)))
  have ext {z z' : doubleCylinder f g} (a : b ⟶ ⟨z⟩) (a' : b ⟶ ⟨z'⟩) (h : z = z')
      (e : a ≫ eqToHom (fg_congr h) = a') : (⟨z, a⟩ : S) = ⟨z', a'⟩ := by
    subst h; simp at e; rw [e]
  let G : doubleCylinder f g → S := descFun f g (fun z => ⟨cyl f g z, cylSection W z⟩)
    (fun y => ⟨incl f g y, W y⟩) (fun v => ⟨inr f g v, W' v⟩)
    (fun x => ext _ _ (cyl_zero_apply f g x) (by rw [cylSection_zero]; simp))
    (fun x => ext _ _ (cyl_one_apply f g x) (hX x))
  have hp (p) : (G p).1 = p := by
    rcases exists_point f g p with ⟨z, rfl⟩ | ⟨y, rfl⟩ | ⟨v, rfl⟩
    · exact congrArg Sigma.fst (descFun_cyl f g ..)
    · exact congrArg Sigma.fst (descFun_incl f g ..)
    · exact congrArg Sigma.fst (descFun_inr f g ..)
  let w (p) : b ⟶ ⟨p⟩ := (G p).2 ≫ eqToHom (fg_congr (hp p))
  have hw {p} (a : b ⟶ ⟨p⟩) (e : G p = ⟨p, a⟩) : w p = a := by
    have h : ∀ (s : S) (_ : s = ⟨p, a⟩) (h : s.1 = p), s.2 ≫ eqToHom (fg_congr h) = a := by
      rintro _ rfl h; simp
    exact h _ e (hp p)
  refine simplyConnectedSpace_of_section b.as w fun p q γ => path_induction f g
    (P := fun p q γ => w p ≫ pathClass γ = w q) ⟨?_, ?_⟩ ?_ ?_ ?_ p q γ
  · intro x y γ γ' h e
    rw [← e, pathClass_eq_iff.mpr h.symm]
  · intro x y z γ γ' e e'
    rw [pathClass_trans, ← Category.assoc, e, e']
  · intro y y' γ
    rw [hw (W y) (descFun_incl f g ..), hw (W y') (descFun_incl f g ..)]
    exact hW y y' γ
  · intro z z' δ
    rw [hw _ (descFun_cyl f g ..), hw _ (descFun_cyl f g ..)]
    exact cylSection_comp W hW δ
  · intro v v' γ
    rw [hw (W' v) (descFun_inr f g ..), hw (W' v') (descFun_inr f g ..)]
    exact hW' v v' γ

/-- The first criterion with the choice of paths in `V` left out: it is enough that `g` is surjective,
that two points of `X` with the same image in `V` are joined by a path on which `g` is constant, and
that the paths of `V` are constant. -/
theorem simplyConnectedSpace_of_fibers (W : ∀ y : Y, b ⟶ ⟨incl f g y⟩)
    (hW : ∀ (y y' : Y) (γ : Path y y'), W y ≫ pathClass (γ.map (incl f g).hom.continuous) = W y')
    (hg : Function.Surjective g)
    (fib : ∀ x x', g x = g x' → ∃ δ : Path x x', ∀ t, g (δ t) = g x)
    (const : ∀ (v v' : V) (γ : Path v v') t, γ t = v) : SimplyConnectedSpace (doubleCylinder f g) := by
  choose s hs using hg
  refine simplyConnectedSpace W hW
    (fun v => endSection W (s v) ≫ eqToHom (fg_congr (congrArg (inr f g) (hs v)))) (fun v v' γ => ?_)
    fun x => ?_
  · obtain rfl : v = v' := (const v v' γ 1).symm.trans γ.target
    have h : γ.map (inr f g).hom.continuous = Path.refl _ :=
      Path.ext (funext fun t => congrArg (inr f g) (const _ _ γ t))
    exact (congrArg (_ ≫ ·) ((congrArg pathClass h).trans (pathClass_refl _))).trans
      (Category.comp_id _)
  · obtain ⟨δ, hδ⟩ := fib (s (g x)) x (hs _)
    exact (endSection_eq W hW δ (hs _) hδ).symm

variable (f g) in
/-- A loop of `X` on which `g` is constant is null-homotopic in the double mapping cylinder. -/
theorem loop_null (δ : C(I, X)) (hδ : δ 1 = δ 0) (hg : ∀ t, g (δ t) = g (δ 0)) :
    ∃ h, mapClass (((incl f g).hom.comp f.hom).comp δ) 0 1 = eqToHom h := by
  let G : C(I × I, doubleCylinder f g) := ⟨fun w => cyl f g (δ w.2, w.1),
    (cyl f g).hom.continuous.comp ((δ.continuous.comp continuous_snd).prodMk continuous_fst)⟩
  have col (u : I) (hu : δ u = δ 0) (s t : I) : mapClass G (s, u) (t, u) =
      eqToHom (fg_congr (by change cyl f g _ = column f g (δ 0) s; rw [hu]; rfl)) ≫
        mapClass (column f g (δ 0)) s t ≫
        eqToHom (fg_congr (by change column f g (δ 0) t = cyl f g _; rw [hu]; rfl)) :=
    (SSet.eq_conj (mapClass_map G (column f g (δ 0)) ⟨fun s => (s, u), by fun_prop⟩
      (fun s => congrArg (fun q => cyl f g (q, s)) hu.symm) s t).symm)
  obtain ⟨h, e⟩ : ∃ h, mapClass G (1, 0) (1, 1) = eqToHom h :=
    ⟨_, mapClass_const G ((Path.refl 1).prod (seg 0 1)) fun t =>
      (cyl_one_apply f g _).trans ((congrArg (inr f g) (hg _)).trans (cyl_one_apply f g (δ 0)).symm)⟩
  have near : ∃ h, mapClass G (0, 0) (0, 1) = eqToHom h := by
    rw [← mapClass_comp G (0, 0) (1, 0) (0, 1), ← mapClass_comp G (1, 0) (1, 1) (0, 1), e,
      col 0 rfl 0 1, col 1 hδ 1 0]
    have := mapClass_comp (column f g (δ 0)) 0 1 0
    rw [mapClass_self] at this
    exact ⟨fg_congr (by change cyl f g (δ 0, 0) = cyl f g (δ 1, 0); rw [hδ]),
      by simp [reassoc_of% this]⟩
  obtain ⟨h', e'⟩ := near
  refine ⟨?_, (mapClass_map G (((incl f g).hom.comp f.hom).comp δ) ⟨fun t => (0, t), by fun_prop⟩
    (fun t => (cyl_zero_apply f g (δ t)).symm) 0 1).trans ?_⟩
  · exact fg_congr (congrArg (fun x => incl f g (f x)) hδ.symm)
  · change _ ≫ mapClass G (0, 0) (0, 1) ≫ _ = _
    rw [e']; simp

variable (f g) in
/-- An edge that comes from a simplicial set `K` over `X`, with equal ends and constant in `V`, is
null-homotopic in the double mapping cylinder. -/
theorem edge_null {K L : SSet.{u}} (k : SSet.toTop.obj K ⟶ X) (l : SSet.toTop.obj L ⟶ Y)
    (φ : K ⟶ L) (e : k ≫ f = SSet.toTop.map φ ≫ l) (z : K _⦋1⦌)
    (hz : k (SSet.pointOf z (vertices 1 1)) = k (SSet.pointOf z (vertices 1 0)))
    (hg : ∀ t, g (k (SSet.pointOf z t)) = g (k (SSet.pointOf z (vertices 1 0)))) :
    ∃ h, mapClass (SSet.along (l ≫ incl f g).hom (φ.app _ z)) (vertices 1 0) (vertices 1 1) =
      eqToHom h := by
  let ε := PathConnectedSpace.somePath (vertices.{u} 1 0) (vertices 1 1)
  let δ : C(I, X) := (k.hom.comp (SSet.charMap z).hom).comp ε
  have d (t) : δ t = k (SSet.pointOf z (ε t)) := rfl
  obtain ⟨h, H⟩ := loop_null f g δ (by rw [d, d, ε.source, ε.target, hz])
    (fun t => by rw [d, d, hg, ε.source])
  have main := mapClass_map (SSet.along (l ≫ incl f g).hom (φ.app _ z))
    (((incl f g).hom.comp f.hom).comp δ) ε (fun t => by
      refine congrArg (incl f g) ((ConcreteCategory.congr_hom e (SSet.pointOf z (ε t))).trans ?_)
      exact congrArg l (SSet.toTop_map_pointOf φ z (ε t))) 0 1
  rw [H] at main
  have m₁ := SSet.eq_eqToHom main.symm
  refine ⟨_, SSet.eq_eqToHom ((mapClass_congr (SSet.along (l ≫ incl f g).hom (φ.app _ z))
    ε.source ε.target).symm.trans m₁)⟩

end TopCat.doubleCylinder

namespace TopCat.mappingCone

variable {X Y : TopCat.{u}} {f : X ⟶ Y}

open doubleCylinder

/-- If the points of `Y` can be joined to a base point of the mapping cone compatibly with the paths of
`Y`, and `X` is path connected, then the mapping cone is simply connected. -/
theorem simplyConnectedSpace [PathConnectedSpace X] {b : FundamentalGroupoid (mappingCone f)}
    (W : ∀ y : Y, b ⟶ ⟨incl f y⟩) (hW : ∀ (y y' : Y) (γ : Path y y'),
      W y ≫ pathClass (γ.map (incl f).hom.continuous) = W y') :
    SimplyConnectedSpace (mappingCone f) := by
  obtain ⟨x₀⟩ := (inferInstance : Nonempty X)
  have sub (v v' : (⊤_ TopCat.{u} : TopCat.{u})) : v = v' :=
    (homeoOfIso terminalIsoPUnit).injective rfl
  let e (v v') : (⟨inr f (terminal.from X) v⟩ : FundamentalGroupoid (mappingCone f)) = ⟨inr f _ v'⟩ :=
    fg_congr (congrArg _ (sub v v'))
  refine doubleCylinder.simplyConnectedSpace W hW
    (fun v => endSection W x₀ ≫ eqToHom (e _ v)) (fun v v' γ => ?_) fun x => ?_
  · obtain rfl := sub v v'
    have h : γ.map (inr f (terminal.from X)).hom.continuous = Path.refl _ :=
      Path.ext (funext fun t => congrArg (inr f (terminal.from X)) (sub _ _))
    exact (congrArg (_ ≫ ·) ((congrArg pathClass h).trans (pathClass_refl _))).trans
      (Category.comp_id _)
  · exact (endSection_eq W hW (PathConnectedSpace.somePath x₀ x) (sub _ _) fun _ => sub _ _).symm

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
  let z := (groupHomology.barEquiv (AcyclicCover P) 1).symm fun _ => a
  have hz : (nerveMap (SingleObj.mapHom _ _ (AcyclicCover.proj P))).app _ z = x := by
    refine groupHomology.bar_injective ?_
    rw [groupHomology.bar_map]
    funext i
    have : groupHomology.bar z = fun _ => a :=
      (groupHomology.barEquiv (AcyclicCover P) 1).apply_symm_apply _
    rw [Function.comp_apply, this, Subsingleton.elim i 0, ha]
  have h₀ := classifyingSpace.subsingleton_vertex (AcyclicCover P)
  let x₀ := (groupHomology.barEquiv (AcyclicCover P) 0).symm 1
  subst hz
  exact doubleCylinder.edge_null (classifyingSpace.map (AcyclicCover.proj P)) (terminal.from _)
    (𝟙 _) (𝟙 _) (nerveMap (SingleObj.mapHom _ _ (AcyclicCover.proj P))) rfl z
    ((SSet.pointOf_vertices h₀ x₀ z 1).trans (SSet.pointOf_vertices h₀ x₀ z 0).symm)
    fun _ => (homeoOfIso terminalIsoPUnit).injective rfl

/-- **The plus construction of a perfect group is simply connected.** -/
theorem simplyConnectedSpace (hP : commutator P = ⊤) : SimplyConnectedSpace (plusSpace P) := by
  have hr := AcyclicCover.range_proj_eq_top_iff.mpr hP
  obtain ⟨W, hW⟩ := SSet.exists_section (incl P).hom (classifyingSpace.subsingleton_vertex P)
    ((groupHomology.barEquiv P 0).symm 1)
    fun x => edge_null x (hr ▸ Subgroup.mem_top _)
  exact mappingCone.simplyConnectedSpace (f := classifyingSpace.map (AcyclicCover.proj P)) W hW

end plusSpace
