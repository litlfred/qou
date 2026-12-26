import MathlibExt.FibredGerbe.Defs

/-!
# The gerbe of torsors under a sheaf of groups

`C` is a category with a Grothendieck topology `J`, and `𝒩` is a presheaf of groups on `C`.

An `𝒩`-torsor over `T : C` is given here by its fibres `Fib s` over the arrows `s : U ⟶ T`, that
is, as a presheaf on the slice `C/T`. Restriction along `h : V ⟶ U` takes the equation
`h ≫ s = s'` as an argument, so no transport along equalities of arrows is needed.

* `Torsor J 𝒩 T`: a `J`-sheaf on `C/T` with a free and transitive action of `𝒩` on every fibre,
  and locally nonempty.
* `Torsor.Hom f x y`: an `𝒩`-equivariant map of fibres over `f : S ⟶ T`.
* `torsors J 𝒩`: these form a category fibred in groupoids. Pullback is restriction along `f`, and
  every morphism is cartesian because a torsor morphism is bijective on each fibre, locally and
  then by gluing.

-- Ref: J. Giraud, *Cohomologie non abélienne*, Springer 1971, Chap. III §1 (torsors) and
--   Chap. IV §2.5 (the gerbe of torsors).
-- Ref: [yekutieli2010] §2, arXiv:0801.0083.
-/

set_option autoImplicit false

universe t w v u

namespace MathlibExt.FibredGerbe

open CategoryTheory Opposite

variable {C : Type u} [Category.{v} C]

/-- **An `𝒩`-torsor over `T`.** A presheaf on `C/T`, given by its fibres `Fib s` over the arrows
`s : U ⟶ T`, which is a `J`-sheaf, with a free and transitive action of `𝒩` on every fibre, and
locally nonempty. -/
structure Torsor (J : GrothendieckTopology C) (𝒩 : Cᵒᵖ ⥤ GrpCat.{w}) (T : C) where
  /-- The fibre over `s : U ⟶ T`. -/
  Fib : ∀ {U : C}, (U ⟶ T) → Type t
  /-- Restriction along `h : V ⟶ U`. -/
  res : ∀ {U V : C} (h : V ⟶ U) {s : U ⟶ T} {s' : V ⟶ T}, h ≫ s = s' → Fib s → Fib s'
  res_id : ∀ {U : C} {s : U ⟶ T} (e : 𝟙 U ≫ s = s) (a : Fib s), res (𝟙 U) e a = a
  res_res : ∀ {U V W : C} (h : V ⟶ U) (k : W ⟶ V) {s : U ⟶ T} {s' : V ⟶ T} {s'' : W ⟶ T}
    (e : h ≫ s = s') (e' : k ≫ s' = s'') (a : Fib s),
    res k e' (res h e a) = res (k ≫ h) (by rw [Category.assoc, e, e']) a
  /-- The action of `𝒩`. -/
  smul : ∀ {U : C} {s : U ⟶ T}, 𝒩.obj (op U) → Fib s → Fib s
  one_smul : ∀ {U : C} {s : U ⟶ T} (a : Fib s), smul 1 a = a
  mul_smul : ∀ {U : C} {s : U ⟶ T} (m n : 𝒩.obj (op U)) (a : Fib s),
    smul (m * n) a = smul m (smul n a)
  res_smul : ∀ {U V : C} (h : V ⟶ U) {s : U ⟶ T} {s' : V ⟶ T} (e : h ≫ s = s')
    (n : 𝒩.obj (op U)) (a : Fib s), res h e (smul n a) = smul (𝒩.map h.op n) (res h e a)
  /-- The action is free and transitive on every fibre. -/
  regular : ∀ {U : C} {s : U ⟶ T} (a b : Fib s), ∃! n : 𝒩.obj (op U), smul n a = b
  /-- Every fibre is locally nonempty. -/
  locally : ∀ {U : C} (s : U ⟶ T), ∃ R ∈ J U, ∀ ⦃V : C⦄ (g : V ⟶ U), R g → Nonempty (Fib (g ≫ s))
  /-- The sheaf condition on `C/T`. -/
  glue : ∀ {U : C} (s : U ⟶ T) (R : Sieve U), R ∈ J U →
    ∀ b : ∀ ⦃V : C⦄ (g : V ⟶ U), R g → Fib (g ≫ s),
      (∀ ⦃V V' : C⦄ (g : V ⟶ U) (hg : R g) (k : V' ⟶ V) (hk : R (k ≫ g)),
        res k (Category.assoc k g s).symm (b g hg) = b (k ≫ g) hk) →
      ∃! a : Fib s, ∀ ⦃V : C⦄ (g : V ⟶ U) (hg : R g), res g rfl a = b g hg

namespace Torsor

variable {J : GrothendieckTopology C} {𝒩 : Cᵒᵖ ⥤ GrpCat.{w}} {T : C}
  (P : Torsor.{t} J 𝒩 T)

/-- Restriction does not depend on how the arrow is written. -/
theorem res_congr {U V : C} {h h' : V ⟶ U} (hh : h = h') {s : U ⟶ T} {s' : V ⟶ T}
    (e : h ≫ s = s') (e' : h' ≫ s = s') (a : P.Fib s) : P.res h e a = P.res h' e' a := by
  subst hh; rfl

/-- Two restrictions in a row are one restriction, however the arrows are written. -/
theorem res_res' {U V W : C} (h : V ⟶ U) (k : W ⟶ V) (m : W ⟶ U) (hm : k ≫ h = m) {s : U ⟶ T}
    {s' : V ⟶ T} {s'' : W ⟶ T} (e : h ≫ s = s') (e' : k ≫ s' = s'') (e'' : m ≫ s = s'')
    (a : P.Fib s) : P.res k e' (P.res h e a) = P.res m e'' a := by
  rw [P.res_res]; exact P.res_congr hm _ _ a

/-- Restricting to `s'` is restricting to `s''` and then moving along `s'' = s'`. -/
theorem res_eq_res_res {U V : C} (h : V ⟶ U) {s : U ⟶ T} {s' s'' : V ⟶ T} (e : h ≫ s = s')
    (e₁ : h ≫ s = s'') (e₂ : 𝟙 V ≫ s'' = s') (a : P.Fib s) :
    P.res h e a = P.res (𝟙 V) e₂ (P.res h e₁ a) :=
  (P.res_res' h (𝟙 V) h (Category.id_comp h) e₁ e₂ e a).symm

theorem res_id' {U : C} (h : U ⟶ U) (hh : h = 𝟙 U) {s : U ⟶ T} (e : h ≫ s = s) (a : P.Fib s) :
    P.res h e a = a := by
  subst hh; exact P.res_id e a

/-- Two elements of a fibre whose restrictions to a covering sieve agree are equal. -/
theorem ext_of_res {U : C} {s : U ⟶ T} {R : Sieve U} (hR : R ∈ J U) {a b : P.Fib s}
    (H : ∀ ⦃V : C⦄ (g : V ⟶ U), R g → P.res g rfl a = P.res g rfl b) : a = b := by
  obtain ⟨c, -, hc⟩ := P.glue s R hR (fun _ g _ => P.res g rfl a) (fun _ _ g _ k _ => by
    rw [P.res_res])
  exact (hc a fun _ _ _ => rfl).trans (hc b fun _ g hg => (H g hg).symm).symm

/-- A morphism of `𝒩`-torsors over `f : S ⟶ T`: an equivariant map of fibres, compatible with
restriction. -/
@[ext]
structure Hom {S : C} (f : S ⟶ T) (x : Torsor.{t} J 𝒩 S) (y : Torsor.{t} J 𝒩 T) where
  map : ∀ {U : C} (s : U ⟶ S), x.Fib s → y.Fib (s ≫ f)
  map_res : ∀ {U V : C} (h : V ⟶ U) (s : U ⟶ S) (s' : V ⟶ S) (e : h ≫ s = s') (a : x.Fib s),
    map s' (x.res h e a) = y.res h (by rw [← e, Category.assoc]) (map s a)
  map_smul : ∀ {U : C} (s : U ⟶ S) (n : 𝒩.obj (op U)) (a : x.Fib s),
    map s (x.smul n a) = y.smul n (map s a)

namespace Hom

variable {P} {S : C} {f : S ⟶ T} {x : Torsor.{t} J 𝒩 S} {y : Torsor.{t} J 𝒩 T}

/-- A morphism of torsors is injective on every fibre. -/
theorem map_injective (b : Hom f x y) {U : C} (s : U ⟶ S) {a a' : x.Fib s}
    (H : b.map s a = b.map s a') : a = a' := by
  obtain ⟨n, hn, -⟩ := x.regular a a'
  have h1 : y.smul n (b.map s a) = y.smul 1 (b.map s a) := by
    rw [← b.map_smul, hn, y.one_smul, H]
  obtain ⟨m, -, hm⟩ := y.regular (b.map s a) (b.map s a)
  have hn1 : n = 1 := (hm n (h1.trans (y.one_smul _))).trans (hm 1 (y.one_smul _)).symm
  rw [← hn, hn1, x.one_smul]

/-- On a fibre that is nonempty, a morphism of torsors is surjective. -/
theorem map_surjective_of_nonempty (b : Hom f x y) {U : C} (s : U ⟶ S) (a₀ : x.Fib s)
    (u : y.Fib (s ≫ f)) : ∃ a, b.map s a = u := by
  obtain ⟨n, hn, -⟩ := y.regular (b.map s a₀) u
  exact ⟨x.smul n a₀, by rw [b.map_smul, hn]⟩

/-- **A morphism of torsors is bijective on every fibre.** Preimages exist locally, where the
fibre of `x` is nonempty, and they glue because they are unique. -/
theorem map_surjective (b : Hom f x y) {U : C} (s : U ⟶ S) (u : y.Fib (s ≫ f)) :
    ∃ a, b.map s a = u := by
  obtain ⟨R, hR, hne⟩ := x.locally s
  have loc : ∀ ⦃V : C⦄ (g : V ⟶ U), R g →
      ∃ a : x.Fib (g ≫ s), b.map (g ≫ s) a = y.res g (Category.assoc g s f).symm u :=
    fun _ g hg => b.map_surjective_of_nonempty _ (hne g hg).some _
  choose c hc using loc
  obtain ⟨a, ha, -⟩ := x.glue s R hR c (fun V V' g hg k hk => by
    apply b.map_injective
    rw [b.map_res, hc, hc, y.res_res' g k (k ≫ g) rfl])
  refine ⟨a, y.ext_of_res hR fun V g hg => ?_⟩
  have e₁ : g ≫ s ≫ f = (g ≫ s) ≫ f := (Category.assoc g s f).symm
  rw [y.res_eq_res_res g rfl e₁ (by rw [Category.id_comp, e₁]),
    y.res_eq_res_res g rfl e₁ (by rw [Category.id_comp, e₁]) u, ← b.map_res g s (g ≫ s) rfl,
    ha g hg, hc]

variable (x) in
/-- The identity morphism. -/
def id : Hom (𝟙 S) x x where
  map s a := x.res (𝟙 _) (by simp) a
  map_res h s s' e a := by rw [x.res_res, x.res_res]; exact x.res_congr (by simp) _ _ a
  map_smul s n a := by rw [x.res_smul]; simp

/-- Composition over `f ≫ g = h`. -/
def comp {R : C} {f : R ⟶ S} {g : S ⟶ T} {h : R ⟶ T} (e : f ≫ g = h) {x : Torsor.{t} J 𝒩 R}
    {y : Torsor.{t} J 𝒩 S} {z : Torsor.{t} J 𝒩 T} (a : Hom f x y) (b : Hom g y z) : Hom h x z where
  map s c := z.res (𝟙 _) (by rw [Category.id_comp, Category.assoc, e]) (b.map (s ≫ f) (a.map s c))
  map_res k s s' e' c := by
    rw [a.map_res, b.map_res k (s ≫ f) (s' ≫ f) (by rw [← e', Category.assoc]), z.res_res,
      z.res_res]
    exact z.res_congr (by simp) _ _ _
  map_smul s n c := by rw [a.map_smul, b.map_smul, z.res_smul]; simp

theorem ext' {a a' : Hom f x y} (H : ∀ {U : C} (s : U ⟶ S) (c : x.Fib s), a.map s c = a'.map s c) :
    a = a' :=
  Hom.ext (by funext U s c; exact H s c)

variable {R : C} {f : R ⟶ S} {g : S ⟶ T} {h : R ⟶ T} {x : Torsor.{t} J 𝒩 R}
  {y : Torsor.{t} J 𝒩 S} {z : Torsor.{t} J 𝒩 T}

theorem comp_map (e : f ≫ g = h) (a : Hom f x y) (b : Hom g y z) {U : C} (s : U ⟶ R)
    (c : x.Fib s) :
    (comp e a b).map s c
      = z.res (𝟙 _) (by rw [Category.id_comp, Category.assoc, e]) (b.map (s ≫ f) (a.map s c)) :=
  rfl

/-- **Every morphism of torsors is cartesian.** -/
theorem lift (e : f ≫ g = h) (b : Hom g y z) (c : Hom h x z) : ∃! a : Hom f x y, comp e a b = c := by
  have E : ∀ {U : C} (s : U ⟶ R), 𝟙 U ≫ s ≫ h = (s ≫ f) ≫ g := fun s => by
    rw [Category.id_comp, Category.assoc, e]
  choose m hm using fun {U : C} (s : U ⟶ R) (w : x.Fib s) =>
    b.map_surjective (s ≫ f) (z.res (𝟙 U) (E s) (c.map s w))
  let a : Hom f x y :=
    { map := fun s w => m s w
      map_res := fun {U V} k s s' e' w => by
        apply b.map_injective
        rw [hm, b.map_res k (s ≫ f) (s' ≫ f) (by rw [← e', Category.assoc]), hm, c.map_res,
          z.res_res, z.res_res]
        exact z.res_congr (by simp) _ _ _
      map_smul := fun s n w => by
        apply b.map_injective
        rw [hm, b.map_smul, hm, c.map_smul, z.res_smul]
        simp }
  have key : ∀ a' : Hom f x y, comp e a' b = c ↔ a' = a := by
    intro a'
    constructor
    · rintro rfl
      refine ext' fun s w => b.map_injective _ ?_
      show _ = b.map (s ≫ f) (m s w)
      rw [hm, comp_map, z.res_res' _ _ (𝟙 _) (by simp), z.res_id' _ rfl]
      simp
    · rintro rfl
      refine ext' fun s w => ?_
      rw [comp_map]
      show z.res _ _ (b.map (s ≫ f) (m s w)) = _
      rw [hm, z.res_res' _ _ (𝟙 _) (by simp), z.res_id' _ rfl]
      simp
  exact ⟨a, (key a).2 rfl, fun a' h' => (key a').1 h'⟩

end Hom

/-- The restriction of a torsor over `T` along `f : S ⟶ T`. -/
def restrict {S : C} (f : S ⟶ T) : Torsor.{t} J 𝒩 S where
  Fib s := P.Fib (s ≫ f)
  res h _ _ e a := P.res h (by rw [← e, Category.assoc]) a
  res_id e a := P.res_id _ a
  res_res h k _ _ _ e e' a := P.res_res _ _ _ _ a
  smul n a := P.smul n a
  one_smul a := P.one_smul a
  mul_smul m n a := P.mul_smul m n a
  res_smul h _ _ e n a := P.res_smul h _ n a
  regular a b := P.regular a b
  locally s := by
    obtain ⟨R, hR, h⟩ := P.locally (s ≫ f)
    exact ⟨R, hR, fun V g hg => by rw [Category.assoc]; exact h g hg⟩
  glue s R hR b hb := by
    obtain ⟨a, ha, hu⟩ := P.glue (s ≫ f) R hR
      (fun V g hg => P.res (𝟙 V) (by simp) (b g hg)) (fun V V' g hg k hk => by
        dsimp only
        rw [← hb g hg k hk, P.res_res, P.res_res]; exact P.res_congr (by simp) _ _ _)
    refine ⟨a, fun V g hg => ?_, fun a' ha' => hu a' fun V g hg => ?_⟩
    · show P.res g _ a = b g hg
      rw [P.res_eq_res_res g _ rfl (by simp), ha g hg, P.res_res' _ _ (𝟙 V) (by simp),
        P.res_id' _ rfl]
      simp
    · rw [← ha' g hg, P.res_res]; exact P.res_congr (by simp) _ _ _

/-- The projection from the restriction. -/
def restrictHom {S : C} (f : S ⟶ T) : Hom f (P.restrict f) P where
  map _ a := a
  map_res _ _ _ _ _ := rfl
  map_smul _ _ _ := rfl

end Torsor

variable (J) (𝒩 : Cᵒᵖ ⥤ GrpCat.{w})

/-- **The fibred groupoid of `𝒩`-torsors.** -/
def torsors : FibredGroupoid C where
  Obj T := Torsor.{t} J 𝒩 T
  Hom f x y := Torsor.Hom f x y
  id x := Torsor.Hom.id x
  comp := @fun _ _ _ _ _ _ e _ _ _ a b => Torsor.Hom.comp e a b
  id_comp := @fun _ _ _ _ _ y a => Torsor.Hom.ext' fun s c => by
    simp only [Torsor.Hom.comp_map, Torsor.Hom.id]
    rw [a.map_res, y.res_res' _ _ (𝟙 _) (by simp), y.res_id' _ rfl]
    simp
  comp_id := @fun _ _ _ _ _ y a => Torsor.Hom.ext' fun s c => by
    simp only [Torsor.Hom.comp_map, Torsor.Hom.id]
    rw [y.res_res' _ _ (𝟙 _) (by simp), y.res_id' _ rfl]
    simp
  assoc := @fun _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ w a b c => Torsor.Hom.ext' fun s d => by
    simp only [Torsor.Hom.comp_map]
    rw [c.map_res, w.res_res, w.res_res]
  pull f y := ⟨y.restrict f, ⟨y.restrictHom f⟩⟩
  lift := @fun _ _ _ _ _ _ e _ _ _ b c => Torsor.Hom.lift e b c

end MathlibExt.FibredGerbe
