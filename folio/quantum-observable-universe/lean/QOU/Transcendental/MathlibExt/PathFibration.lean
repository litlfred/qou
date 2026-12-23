import QOU.Transcendental.MathlibExt.SingularKan

/-!
# The path fibration

Let `Y` be a space with a base point `y`, and `P` the space of the paths that start at `y`.

* `TopCat.hornLifting_endpoint`: on singular simplicial sets, the end point `P ⟶ Y` is a Kan fibration.
* `TopCat.loopIso`: `KanPi` of `Y` in degree `n + 1` is `KanPi` of the loop space in degree `n`, as
  groups and naturally in `Y`.
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (Y : TopCat.{u}) (y : Y)

/-- The space of the paths that start at `y`. -/
abbrev pathSpace : TopCat.{u} := of {γ : C(I, Y) // γ 0 = y}

/-- The end point of a path. -/
def endpoint : pathSpace Y y ⟶ Y :=
  ofHom ⟨fun γ => γ.1 1, (continuous_eval_const (1 : I)).comp continuous_subtype_val⟩

/-- The constant path. -/
def constPath : pathSpace Y y := ⟨.const _ y, rfl⟩

variable {Y y}

/-- **Lifting of a simplex in `Y` with given lifts of all faces but one.** -/
theorem exists_path_lift (k : Fin (n + 2)) (w : C(simplex.{u} (n + 1), Y))
    (g : C(simplex.{u} (n + 1), pathSpace Y y))
    (hg : ∀ i, i ≠ k → ∀ t, (g (push (SimplexCategory.δ i) t)).1 1 = w (push (SimplexCategory.δ i) t)) :
    ∃ L : C(simplex.{u} (n + 1), pathSpace Y y), (∀ z, (L z).1 1 = w z) ∧
      ∀ i, i ≠ k → ∀ t, L (push (SimplexCategory.δ i) t) = g (push (SimplexCategory.δ i) t) := by
  let d (z : simplex.{u} (n + 1)) : ℝ≥0 := hornDist k z
  have hd : Continuous d := continuous_hornDist k
  let time (w : simplex.{u} (n + 1) × I) : ℝ≥0 := (1 + d w.1) * ⟨w.2, w.2.2.1⟩
  have ht : Continuous time := (continuous_const.add (hd.comp continuous_fst)).mul
    (Continuous.subtype_mk (continuous_subtype_val.comp continuous_snd) _)
  have hs : Continuous fun w : simplex.{u} (n + 1) × I => slide k w.1 (d w.1) :=
    (continuous_slide k).comp (continuous_fst.prodMk (hd.comp continuous_fst))
  let G : simplex.{u} (n + 1) × I → Y := fun v => if time v ≤ 1 then
    (g (slide k v.1 (d v.1))).1 (Set.projIcc 0 1 zero_le_one (time v : ℝ))
    else w (slide k v.1 (d v.1 - (time v - 1)))
  have end_eq (z : simplex.{u} (n + 1)) : (g (slide k z (d z))).1 1 = w (slide k z (d z)) := by
    obtain ⟨i, hi, h⟩ := slide_mem k z (le_refl (hornDist k z))
    have := hg i hi (dropCoord i ⟨_, h⟩)
    rwa [push_dropCoord] at this
  have hG : Continuous G := by
    refine Continuous.if_le ?_ ?_ ht continuous_const fun v hv => ?_
    · exact ContinuousEval.continuous_eval.comp ((continuous_subtype_val.comp (g.continuous.comp hs)).prodMk
        ((continuous_projIcc (h := zero_le_one' ℝ)).comp (NNReal.continuous_coe.comp ht)))
    · exact w.continuous.comp ((continuous_slide k).comp (continuous_fst.prodMk
        ((hd.comp continuous_fst).sub (ht.sub continuous_const))))
    · rw [hv, tsub_self, tsub_zero, ← end_eq]
      exact congrArg _ (Set.projIcc_right (h := zero_le_one))
  let L := (⟨G, hG⟩ : C(simplex.{u} (n + 1) × I, Y)).curry
  have hL (z) (t : I) : L z t = G (z, t) := rfl
  have t₀ (z) : time (z, 0) = 0 := mul_zero _
  have t₁ (z) : time (z, 1) = 1 + d z := mul_one _
  have L₀ (z) : L z 0 = y := by
    rw [hL]
    simp only [G]
    rw [t₀, if_pos zero_le_one]
    refine Eq.trans (congrArg _ ?_) (g (slide k z (d z))).2
    exact Set.projIcc_left (h := zero_le_one)
  refine ⟨⟨fun z => ⟨L z, L₀ z⟩, Continuous.subtype_mk L.continuous _⟩, fun z => ?_, fun i hi t => ?_⟩
  · change G (z, 1) = _
    simp only [G]
    rw [t₁]
    split_ifs with h
    · have h0 : d z = 0 := by simpa using h
      rw [h0, add_zero]
      refine Eq.trans (congrArg _ (Set.projIcc_right (h := zero_le_one))) ?_
      have := end_eq z
      rw [h0, slide_zero] at this
      rw [slide_zero]; exact this
    · rw [add_tsub_cancel_left, tsub_self, slide_zero]
  · have h0 : d (push (SimplexCategory.δ i) t) = 0 := hornDist_eq_zero k hi (push_δ_self i t)
    refine Subtype.ext (ContinuousMap.ext fun s => ?_)
    change G (push (SimplexCategory.δ i) t, s) = (g (push (SimplexCategory.δ i) t)).1 s
    have hs : time (push (SimplexCategory.δ i) t, s) = ⟨s, s.2.1⟩ := by
      simp only [time]; rw [h0, add_zero, one_mul]
    simp only [G]
    rw [hs, if_pos (show (⟨s, s.2.1⟩ : ℝ≥0) ≤ 1 from s.2.2), h0, slide_zero]
    exact congrArg _ (Set.projIcc_of_mem zero_le_one s.2)

/-- **The path fibration is a Kan fibration.** -/
instance hornLifting_endpoint : HornLifting (toSSet.map (endpoint Y y)) := by
  have key {n : ℕ} (k : Fin (n + 2)) (w : (toSSet.obj Y) _⦋n + 1⦌)
      (Z : Fin (n + 2) → (toSSet.obj (pathSpace Y y)) _⦋n⦌)
      (z : (toSSet.obj (pathSpace Y y)) _⦋n + 1⦌)
      (hz : ∀ i, i ≠ k → (toSSet.obj (pathSpace Y y)).δ i z = Z i)
      (hw : ∀ i, i ≠ k → (toSSet.obj Y).δ i w = (toSSet.map (endpoint Y y)).app _ (Z i)) :
      ∃ z' : (toSSet.obj (pathSpace Y y)) _⦋n + 1⦌, (toSSet.map (endpoint Y y)).app _ z' = w ∧
        ∀ i, i ≠ k → (toSSet.obj (pathSpace Y y)).δ i z' = Z i := by
    obtain ⟨L, hL, hL'⟩ := exists_path_lift k (ofSing w).hom (ofSing z).hom fun i hi t => by
      have h₁ := congrArg (fun s => ofSing s t) (hw i hi)
      have h₂ := congrArg (fun s => ofSing s t) (hz i hi)
      exact (congrArg (endpoint Y y) h₂).trans h₁.symm
    exact ⟨mkSing L, sing_ext hL, fun i hi => sing_ext fun t =>
      (hL' i hi t).trans (congrArg (fun s => ofSing s t) (hz i hi))⟩
  constructor
  · intro k hk v w hw
    obtain ⟨z, hz⟩ := HornFilling.fill_zero (X := toSSet.obj (pathSpace Y y)) ⟨k, hk⟩ v
    obtain ⟨z', h₁, h₂⟩ := key ⟨k, hk⟩ w (fun _ => v) z hz fun i hi =>
      (face_eq i.2 w).symm.trans (hw i i.2 fun h => hi (Fin.ext h))
    exact ⟨z', h₁, fun i hi hik => (face_eq hi z').trans (h₂ _ fun h => hik (congrArg Fin.val h))⟩
  · intro n k hk v hv w hw
    obtain ⟨z, hz⟩ := HornFilling.fill_face hk v hv
    obtain ⟨z', h₁, h₂⟩ := key ⟨k, hk⟩ w (fun i => v i) z
      (fun i hi => (face_eq i.2 z).symm.trans (hz i i.2 fun h => hi (Fin.ext h))) fun i hi =>
      (face_eq i.2 w).symm.trans (hw i i.2 fun h => hi (Fin.ext h))
    exact ⟨z', h₁, fun i hi hik => (face_eq hi z').trans (h₂ _ fun h => hik (congrArg Fin.val h))⟩

/-! ### The loop space as the fibre -/

variable (Y y) in
/-- The space of the loops at `y`. -/
abbrev loopSpace : TopCat.{u} := of (Path y y)

/-- The constant loop. -/
abbrev constLoop : loopSpace Y y := Path.refl y

variable (Y y) in
/-- A loop is a path that starts at `y`. -/
def loopIncl : loopSpace Y y ⟶ pathSpace Y y :=
  ofHom ⟨fun γ => ⟨γ.toContinuousMap, γ.source⟩, Continuous.subtype_mk continuous_induced_dom _⟩

/-- The base point of the singular simplicial set of the path space. -/
abbrev pathVertex : (toSSet.obj (pathSpace Y y)) _⦋0⦌ := singVertex (constPath Y y)

variable (Y y) in
/-- The singular simplicial set of the loop space, mapped to the fibre of the path fibration. -/
noncomputable def loopToFibre : toSSet.obj (loopSpace Y y) ⟶
    (fibre (toSSet.map (endpoint Y y)) ((toSSet.map (endpoint Y y)).app _ pathVertex) : SSet.{u}) where
  app m s := ⟨(toSSet.map (loopIncl Y y)).app m s, ULift.ext _ _ (TopCat.hom_ext
    (ContinuousMap.ext fun t => (show Path y y from ConcreteCategory.hom s.down t).target))⟩
  naturality _ _ _ := rfl

theorem loopToFibre_bijective (m : ℕ) : Function.Bijective ((loopToFibre Y y).app (op ⦋m⦌)) := by
  constructor
  · intro s s' h
    refine sing_ext fun t => Path.ext (funext fun r => ?_)
    have := congrArg (fun a => (show pathSpace Y y from ofSing a.1 t).1 r) h
    exact this
  · rintro ⟨z, hz⟩
    have e (t : simplex.{u} m) : (ofSing z t).1 1 = y :=
      congrArg (fun a : (toSSet.obj Y) _⦋m⦌ => ofSing a t) hz
    refine ⟨mkSing ⟨fun t => ⟨(ofSing z t).1, (ofSing z t).2, e t⟩, ?_⟩, rfl⟩
    exact continuous_induced_rng.mpr (continuous_subtype_val.comp (ofSing z).hom.continuous)

/-- The paths `r ↦ γ (s * r)` for the paths `γ` of a family. -/
def pathContractionAux {Z : Type u} [TopologicalSpace Z] (a : C(Z, pathSpace Y y)) :
    C((I × Z) × I, Y) :=
  ⟨fun w => (a w.1.2).1 (w.1.1 * w.2), ContinuousEval.continuous_eval.comp
    ((continuous_subtype_val.comp (a.continuous.comp (continuous_snd.comp continuous_fst))).prodMk
      (Continuous.subtype_mk ((continuous_subtype_val.comp (continuous_fst.comp continuous_fst)).mul
        (continuous_subtype_val.comp continuous_snd)) _))⟩

theorem pathContractionAux_zero {Z : Type u} [TopologicalSpace Z] (a : C(Z, pathSpace Y y))
    (w : I × Z) : (pathContractionAux a).curry w 0 = y := by
  change (a w.2).1 (w.1 * 0) = y
  rw [mul_zero]; exact (a w.2).2

/-- The contraction of a family of paths to the constant path. -/
def pathContraction {Z : Type u} [TopologicalSpace Z] (a : C(Z, pathSpace Y y)) :
    C(I × Z, pathSpace Y y) :=
  ⟨fun w => ⟨(pathContractionAux a).curry w, pathContractionAux_zero a w⟩,
    Continuous.subtype_mk (pathContractionAux a).curry.continuous _⟩

/-- The path space has trivial homotopy groups. -/
theorem subsingleton_kanPi_pathSpace (n : ℕ) :
    Subsingleton (KanPi (pathVertex (Y := Y) (y := y)) n) := by
  refine ⟨fun a b => ?_⟩
  suffices h : ∀ a : KanPi (pathVertex (Y := Y) (y := y)) n, a = 1 from (h a).trans (h b).symm
  intro a
  obtain ⟨a, rfl⟩ := KanPi.mk_surjective a
  let F := pathContraction (ofSing a.1).hom
  refine Eq.symm ((mk_eq_of_homotopy (a := (1 : Sphere pathVertex n)) (b := a) F
    (fun t => ?_) (fun t => ?_) fun s t i ht => ?_).trans rfl)
  · refine Subtype.ext (DFunLike.ext _ _ fun r => ?_)
    change (ofSing a.1 t).1 (0 * r) = y
    rw [zero_mul]; exact (ofSing a.1 t).2
  · refine Subtype.ext (DFunLike.ext _ _ fun r => ?_)
    change (ofSing a.1 t).1 (1 * r) = _
    rw [one_mul]
  · refine Subtype.ext (DFunLike.ext _ _ fun r => ?_)
    have h := congrArg (fun b => ofSing b (dropCoord i ⟨t, ht⟩)) (a.2 i)
    have h : ofSing a.1 (push (SimplexCategory.δ i) (dropCoord i ⟨t, ht⟩)) = constPath Y y := h
    rw [push_dropCoord] at h
    change (ofSing a.1 t).1 (s * r) = y
    rw [h]; rfl

variable (Y y) in
/-- The connecting homomorphism of the path fibration is bijective. -/
theorem boundary_endpoint_bijective (n : ℕ) : Function.Bijective
    (KanPi.boundary (toSSet.map (endpoint Y y)) pathVertex n) := by
  constructor
  · rw [← MonoidHom.ker_eq_bot_iff, exact_boundary_left, eq_bot_iff]
    rintro _ ⟨a, rfl⟩
    rw [(subsingleton_kanPi_pathSpace (n + 1)).elim a 1, map_one]; exact one_mem _
  · rw [← MonoidHom.range_eq_top, ← exact_boundary_right, eq_top_iff]
    exact fun a _ => (subsingleton_kanPi_pathSpace n).elim _ _

variable (Y y) in
/-- **The homotopy groups of the loop space.** -/
noncomputable def loopIso (n : ℕ) :
    KanPi (singVertex y) (n + 1) ≃* KanPi (singVertex (constLoop (Y := Y) (y := y))) n :=
  (MulEquiv.ofBijective _ (boundary_endpoint_bijective Y y n)).trans
    (MulEquiv.ofBijective (KanPi.map (loopToFibre Y y) (singVertex constLoop) n)
      (KanPi.map_bijective _ _ n loopToFibre_bijective)).symm

/-- A simplex of the path space with one free face gives a value of `loopIso`. -/
theorem loopIso_mk {n : ℕ} {s : Sphere (singVertex y) (n + 1)}
    {l : Sphere (singVertex (constLoop (Y := Y) (y := y))) n}
    (z : (toSSet.obj (pathSpace Y y)) _⦋n + 2⦌) (hz : (toSSet.map (endpoint Y y)).app _ z = s.1)
    (h : ∀ i < n + 2, face i z = pt pathVertex (n + 1))
    (h' : face (n + 2) z = (toSSet.map (loopIncl Y y)).app _ l.1) :
    loopIso Y y n (KanPi.mk s) = KanPi.mk l := by
  refine (MulEquiv.symm_apply_eq (MulEquiv.ofBijective (KanPi.map (loopToFibre Y y)
    (singVertex constLoop) n) (KanPi.map_bijective _ _ n loopToFibre_bijective))).mpr ?_
  exact KanPi.boundary_mk (p := toSSet.map (endpoint Y y)) (x := pathVertex)
    (b := Sphere.map (loopToFibre Y y) l) ⟨z, hz, h, h'⟩

theorem exists_loopIso_mk {n : ℕ} (s : Sphere (singVertex y) (n + 1)) :
    ∃ (l : Sphere (singVertex (constLoop (Y := Y) (y := y))) n)
      (z : (toSSet.obj (pathSpace Y y)) _⦋n + 2⦌), (toSSet.map (endpoint Y y)).app _ z = s.1 ∧
      (∀ i < n + 2, face i z = pt pathVertex (n + 1)) ∧
      face (n + 2) z = (toSSet.map (loopIncl Y y)).app _ l.1 := by
  obtain ⟨b, z, hz, h, h'⟩ := IsBoundary.exists (p := toSSet.map (endpoint Y y)) (x := pathVertex) s
  obtain ⟨l, hl⟩ := (loopToFibre_bijective (n + 1)).2 b.1
  refine ⟨⟨l, fun i => (loopToFibre_bijective n).1 ?_⟩, z, hz, h, h'.trans (congrArg _ hl).symm⟩
  rw [app_δ, hl, b.2]; rfl

/-! ### Naturality -/

variable {Z : TopCat.{u}} (f : Y ⟶ Z)

variable (y) in
/-- The map of path spaces. -/
def pathSpaceMap : pathSpace Y y ⟶ pathSpace Z (f y) :=
  ofHom ⟨fun γ => ⟨f.hom.comp γ.1, congrArg f γ.2⟩,
    Continuous.subtype_mk ((ContinuousMap.continuous_postcomp f.hom).comp continuous_subtype_val) _⟩

variable (y) in
/-- The map of loop spaces. -/
def loopSpaceMap : loopSpace Y y ⟶ loopSpace Z (f y) :=
  ofHom ⟨fun γ => γ.map f.hom.continuous,
    continuous_induced_rng.mpr ((ContinuousMap.continuous_postcomp f.hom).comp continuous_induced_dom)⟩

theorem loopIso_naturality (n : ℕ) (a : KanPi (singVertex y) (n + 1)) :
    loopIso Z (f y) n (KanPi.map (toSSet.map f) (singVertex y) (n + 1) a) =
      KanPi.map (toSSet.map (loopSpaceMap y f)) (singVertex constLoop) n (loopIso Y y n a) := by
  obtain ⟨s, rfl⟩ := KanPi.mk_surjective a
  obtain ⟨l, z, hz, h, h'⟩ := exists_loopIso_mk s
  rw [loopIso_mk z hz h h']
  refine loopIso_mk (l := Sphere.map (toSSet.map (loopSpaceMap y f)) l)
    ((toSSet.map (pathSpaceMap y f)).app _ z) ?_ (fun i hi => ?_) ?_
  · exact congrArg ((toSSet.map f).app _) hz
  · rw [← app_face, h i hi]; rfl
  · rw [← app_face, h']; rfl

end TopCat
