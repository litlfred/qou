import MathlibExt.FibredGerbe.Defs

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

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
        try dsimp only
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

/-- The element of `𝒩(U)` carrying `a` to `b`. -/
noncomputable def quot {U : C} {s : U ⟶ T} (a b : P.Fib s) : 𝒩.obj (op U) :=
  (P.regular a b).exists.choose

theorem quot_smul {U : C} {s : U ⟶ T} (a b : P.Fib s) : P.smul (P.quot a b) a = b :=
  (P.regular a b).exists.choose_spec

theorem quot_eq {U : C} {s : U ⟶ T} {a b : P.Fib s} {n : 𝒩.obj (op U)} (h : P.smul n a = b) :
    P.quot a b = n :=
  (P.regular a b).unique (P.quot_smul a b) h

theorem quot_res {U V : C} (h : V ⟶ U) {s : U ⟶ T} {s' : V ⟶ T} (e : h ≫ s = s')
    (a b : P.Fib s) : P.quot (P.res h e a) (P.res h e b) = 𝒩.map h.op (P.quot a b) :=
  P.quot_eq (by rw [← P.res_smul, P.quot_smul])

theorem quot_smul_right {U : C} {s : U ⟶ T} (a b : P.Fib s) (m : 𝒩.obj (op U)) :
    P.quot a (P.smul m b) = m * P.quot a b :=
  P.quot_eq (by rw [P.mul_smul, P.quot_smul])

/-- The isomorphism `x|_V ≅ y|_V` carrying a section `p` of `x` to a section `q` of `y`. -/
noncomputable def homOfSections (x y : Torsor.{t} J 𝒩 T) {V : C} (g : V ⟶ T) (p : x.Fib g)
    (q : y.Fib g) : Hom g (x.restrict g) y where
  map s w := y.smul (x.quot (x.res s rfl p) w) (y.res s rfl q)
  map_res k s s' e w := by
    have hp : x.res s' rfl p = (x.restrict g).res k e (x.res s rfl p) := by
      show _ = x.res k _ (x.res s rfl p)
      rw [x.res_res]; exact x.res_congr e.symm _ _ _
    have hq : y.res s' rfl q = y.res k (by rw [← e, Category.assoc]) (y.res s rfl q) := by
      rw [y.res_res]; exact y.res_congr e.symm _ _ _
    rw [hp, hq, y.res_smul]
    show y.smul (x.quot (x.res k _ _) (x.res k _ _)) _ = _
    rw [x.quot_res]
  map_smul s n w := by
    show y.smul (x.quot _ (x.smul n w)) _ = _
    rw [x.quot_smul_right, y.mul_smul]

/-- Two restrictions along identities are one. -/
theorem res_one_one {U : C} {s s' s'' : U ⟶ T} (e : 𝟙 U ≫ s = s') (e' : 𝟙 U ≫ s' = s'')
    (e'' : 𝟙 U ≫ s = s'') (a : P.Fib s) : P.res (𝟙 U) e' (P.res (𝟙 U) e a) = P.res (𝟙 U) e'' a :=
  P.res_res' _ _ _ (Category.id_comp _) _ _ _ a

section Prestack

variable {S : C} {f : S ⟶ T} {x : Torsor.{t} J 𝒩 S} {y : Torsor.{t} J 𝒩 T} {R : Sieve S}
  (b : ∀ {V : C} (g : V ⟶ S), R g → ∀ u : Torsor.{t} J 𝒩 V, Hom g u x → Hom (g ≫ f) u y)
  (hb : ∀ {V V' : C} (g : V ⟶ S) (hg : R g) (k : V' ⟶ V) (hk : R (k ≫ g))
    (u : Torsor.{t} J 𝒩 V) (u' : Torsor.{t} J 𝒩 V') (c : Hom k u' u) (a : Hom g u x),
    b (k ≫ g) hk u' (Hom.comp rfl c a) = Hom.comp (Category.assoc _ _ _).symm c (b g hg u a))

/-- The value of the glued morphism on a section over an arrow of `R`. -/
def glueVal {W : C} (r : W ⟶ S) (hr : R r) (w : x.Fib r) : y.Fib (r ≫ f) :=
  y.res (𝟙 W) (by simp) ((b r hr (x.restrict r) (x.restrictHom r)).map (𝟙 W) (x.res (𝟙 W) rfl w))

include hb in
/-- `b` at any morphism is computed by `glueVal`. -/
theorem b_map_eq {V W : C} (g : V ⟶ S) (hg : R g) (u : Torsor.{t} J 𝒩 V) (a : Hom g u x)
    (t' : W ⟶ V) (ht : R (t' ≫ g)) (c : u.Fib t') :
    (b g hg u a).map t' c = y.res (𝟙 W) (by simp) (glueVal b (t' ≫ g) ht (a.map t' c)) := by
  obtain ⟨c₁, hc₁, -⟩ := Hom.lift (rfl : t' ≫ g = t' ≫ g) a (x.restrictHom (t' ≫ g))
  have H := hb g hg t' ht u (x.restrict (t' ≫ g)) c₁ a
  rw [hc₁] at H
  have hd : c₁.map (𝟙 W) (x.res (𝟙 W) rfl (a.map t' c)) = u.res (𝟙 W) (by simp) c := by
    apply a.map_injective
    have h1 := congrArg (fun m : Hom (t' ≫ g) (x.restrict (t' ≫ g)) x =>
      m.map (𝟙 W) (x.res (𝟙 W) rfl (a.map t' c))) hc₁
    try simp only [Hom.comp_map] at h1
    rw [a.map_res (𝟙 W) t' (𝟙 W ≫ t') rfl c]
    have h2 := congrArg (x.res (𝟙 W) (by simp : 𝟙 W ≫ 𝟙 W ≫ t' ≫ g = (𝟙 W ≫ t') ≫ g)) h1
    rw [x.res_one_one, x.res_id' _ rfl] at h2
    rw [h2]
    exact x.res_one_one _ _ _ _
    all_goals simp
  dsimp only [glueVal]
  rw [H, Hom.comp_map, hd, (b g hg u a).map_res (𝟙 W) t' (𝟙 W ≫ t') rfl c, y.res_one_one,
    y.res_one_one, y.res_one_one, y.res_id' _ rfl]
  all_goals simp

theorem glueVal_congr {W : C} (r r' : W ⟶ S) (h : r = r') (hr : R r) (hr' : R r') (w : x.Fib r) :
    glueVal b r hr w
      = y.res (𝟙 W) (by subst h; simp) (glueVal b r' hr' (x.res (𝟙 W) (by subst h; simp) w)) := by
  subst h
  rw [x.res_id' _ rfl, y.res_id' _ rfl]

include hb in
theorem glueVal_res {W W' : C} (r : W ⟶ S) (hr : R r) (h : W' ⟶ W) (hr' : R (h ≫ r))
    (w : x.Fib r) :
    y.res h (Category.assoc h r f).symm (glueVal b r hr w) = glueVal b (h ≫ r) hr' (x.res h rfl w) := by
  have e₁ : h ≫ r ≫ f = (h ≫ r) ≫ f := (Category.assoc h r f).symm
  dsimp only [glueVal]
  rw [y.res_res' (𝟙 W) h h (Category.comp_id h) _ _ (by simp),
    y.res_eq_res_res h _ (by simp : h ≫ 𝟙 W ≫ r ≫ f = h ≫ r ≫ f) (by simp),
    ← (b r hr (x.restrict r) (x.restrictHom r)).map_res h (𝟙 W) h (Category.comp_id h),
    b_map_eq b hb r hr (x.restrict r) (x.restrictHom r) h hr']
  show y.res (𝟙 W') _ (y.res (𝟙 W') _ (glueVal b (h ≫ r) hr' (x.res h _ (x.res (𝟙 W) rfl w)))) = _
  rw [y.res_one_one, x.res_res' (𝟙 W) h h (Category.comp_id h) _ _ rfl, y.res_id' _ rfl]
  dsimp only [glueVal]
  all_goals simp

theorem glueVal_smul {W : C} (r : W ⟶ S) (hr : R r) (n : 𝒩.obj (op W)) (w : x.Fib r) :
    glueVal b r hr (x.smul n w) = y.smul n (glueVal b r hr w) := by
  dsimp only [glueVal]
  rw [x.res_smul]
  erw [Hom.map_smul]
  rw [y.res_smul]
  simp

include hb in
theorem glue_compat {U : C} (s : U ⟶ S) (w : x.Fib s) ⦃W W' : C⦄ (k : W ⟶ U)
    (hk : (R.pullback s) k) (k' : W' ⟶ W) (hk' : (R.pullback s) (k' ≫ k)) :
    y.res k' (Category.assoc k' k (s ≫ f)).symm
        (y.res (𝟙 W) (by simp) (glueVal b (k ≫ s) hk (x.res k rfl w)))
      = y.res (𝟙 W') (by simp) (glueVal b ((k' ≫ k) ≫ s) hk' (x.res (k' ≫ k) rfl w)) := by
  rw [y.res_res' (𝟙 W) k' k' (Category.comp_id k') _ _ (by simp),
    y.res_eq_res_res k' _ (Category.assoc k' (k ≫ s) f).symm (by simp),
    glueVal_res b hb (k ≫ s) hk k' (by simpa using hk'),
    glueVal_congr b (k' ≫ k ≫ s) ((k' ≫ k) ≫ s) (by simp) _ hk', y.res_one_one,
    x.res_res' k k' (k' ≫ k) rfl _ _ (by simp),
    x.res_res' (k' ≫ k) (𝟙 W') (k' ≫ k) (Category.id_comp _) _ _ rfl]

include hb in
/-- The value of the glued morphism. -/
noncomputable def glueElt (hR : R ∈ J S) {U : C} (s : U ⟶ S) (w : x.Fib s) : y.Fib (s ≫ f) :=
  (y.glue (s ≫ f) (R.pullback s) (J.pullback_stable s hR)
    (fun W k hk => y.res (𝟙 W) (by simp) (glueVal b (k ≫ s) hk (x.res k rfl w)))
    (glue_compat b hb s w)).exists.choose

theorem glueElt_spec (hR : R ∈ J S) {U : C} (s : U ⟶ S) (w : x.Fib s) ⦃W : C⦄ (k : W ⟶ U)
    (hk : R (k ≫ s)) :
    y.res k rfl (glueElt b hb hR s w)
      = y.res (𝟙 W) (by simp) (glueVal b (k ≫ s) hk (x.res k rfl w)) :=
  (y.glue (s ≫ f) (R.pullback s) (J.pullback_stable s hR)
    (fun W k hk => y.res (𝟙 W) (by simp) (glueVal b (k ≫ s) hk (x.res k rfl w)))
    (glue_compat b hb s w)).exists.choose_spec k hk

theorem eq_glueElt (hR : R ∈ J S) {U : C} (s : U ⟶ S) (w : x.Fib s) (v : y.Fib (s ≫ f))
    (hv : ∀ ⦃W : C⦄ (k : W ⟶ U) (hk : R (k ≫ s)),
      y.res k rfl v = y.res (𝟙 W) (by simp) (glueVal b (k ≫ s) hk (x.res k rfl w))) :
    v = glueElt b hb hR s w :=
  (y.glue (s ≫ f) (R.pullback s) (J.pullback_stable s hR)
    (fun W k hk => y.res (𝟙 W) (by simp) (glueVal b (k ≫ s) hk (x.res k rfl w)))
    (glue_compat b hb s w)).unique hv (glueElt_spec b hb hR s w)

include hb in
/-- **The glued morphism.** -/
noncomputable def glueHom (hR : R ∈ J S) : Hom f x y where
  map s w := glueElt b hb hR s w
  map_res := fun {U V} h s s' e w => by
    symm
    apply eq_glueElt
    intro W k hk
    have hk' : R ((k ≫ h) ≫ s) := by rw [Category.assoc, e]; exact hk
    rw [y.res_res, y.res_eq_res_res (k ≫ h) _ rfl, glueElt_spec b hb hR s w (k ≫ h) hk',
      glueVal_congr b ((k ≫ h) ≫ s) (k ≫ s') (by rw [Category.assoc, e]) hk' hk, y.res_one_one,
      y.res_one_one, x.res_res' (k ≫ h) (𝟙 W) (k ≫ h) (Category.id_comp _),
      x.res_res' h k (k ≫ h) rfl]
    all_goals simp [← e]
  map_smul s n w := by
    symm
    apply eq_glueElt
    intro W k hk
    rw [y.res_smul, glueElt_spec b hb hR s w k hk, x.res_smul, glueVal_smul, y.res_smul]
    simp

theorem glueElt_eq (hR : R ∈ J S) {W : C} (r : W ⟶ S) (hr : R r) (w : x.Fib r) :
    glueElt b hb hR r w = y.res (𝟙 W) (by simp) (glueVal b r hr w) := by
  have h1 := glueElt_spec b hb hR r w (𝟙 W) (by simpa using hr)
  rw [glueVal_congr b (𝟙 W ≫ r) r (by simp) _ hr, y.res_one_one, x.res_one_one,
    x.res_id' _ rfl] at h1
  have h2 := congrArg (y.res (𝟙 W) (by simp : 𝟙 W ≫ 𝟙 W ≫ r ≫ f = r ≫ f)) h1
  rw [y.res_one_one, y.res_id' _ rfl, y.res_one_one] at h2
  · exact h2
  all_goals simp

/-- Any morphism with the gluing property is computed by `glueVal` on `R`. -/
theorem map_eq_glueVal (m : Hom f x y)
    (hm : ∀ {V : C} (g : V ⟶ S) (hg : R g) (u : Torsor.{t} J 𝒩 V) (a : Hom g u x),
      Hom.comp rfl a m = b g hg u a) {W : C} (r : W ⟶ S) (hr : R r) (w : x.Fib r) :
    m.map r w = y.res (𝟙 W) (by simp) (glueVal b r hr w) := by
  dsimp only [glueVal]
  rw [← hm r hr (x.restrict r) (x.restrictHom r), Hom.comp_map]
  erw [m.map_res (𝟙 W) r (𝟙 W ≫ r) rfl w]
  rw [y.res_one_one, y.res_one_one, y.res_one_one, y.res_id' _ rfl]
  all_goals simp

omit hb in
/-- Two morphisms agreeing over the arrows of a covering sieve are equal. -/
theorem Hom.ext_on (hR : R ∈ J S) (m₁ m₂ : Hom f x y)
    (H : ∀ {W : C} (r : W ⟶ S), R r → ∀ w : x.Fib r, m₁.map r w = m₂.map r w) : m₁ = m₂ :=
  Hom.ext' fun s w => y.ext_of_res (J.pullback_stable s hR) fun W k hk => by
    rw [y.res_eq_res_res k rfl (Category.assoc k s f).symm (by simp),
      y.res_eq_res_res k rfl (Category.assoc k s f).symm (by simp) (m₂.map s w),
      ← m₁.map_res k s (k ≫ s) rfl, ← m₂.map_res k s (k ≫ s) rfl, H _ hk]

include hb in
/-- **Morphisms of torsors glue.** -/
theorem exists_unique_glue (hR : R ∈ J S) :
    ∃! m : Hom f x y, ∀ {V : C} (g : V ⟶ S) (hg : R g) (u : Torsor.{t} J 𝒩 V) (a : Hom g u x),
      Hom.comp rfl a m = b g hg u a := by
  refine ⟨glueHom b hb hR, fun {V} g hg u a => ?_, fun m hm => ?_⟩
  · refine Hom.ext' fun t' c => ?_
    rw [Hom.comp_map, b_map_eq b hb g hg u a t' (R.downward_closed hg t')]
    show y.res _ _ (glueElt b hb hR (t' ≫ g) (a.map t' c)) = _
    rw [glueElt_eq b hb hR _ (R.downward_closed hg t'), y.res_one_one]
  · refine Hom.ext_on hR _ _ fun r hr w => ?_
    rw [map_eq_glueVal b m hm r hr w]
    show _ = glueElt b hb hR r w
    rw [glueElt_eq b hb hR r hr]

end Prestack

variable (J 𝒩) in
/-- **The trivial torsor** over `T`: every fibre is `𝒩(U)`, acted on by left multiplication. -/
def trivial (h𝒩 : Presheaf.IsSheaf J (𝒩 ⋙ forget GrpCat)) (T : C) : Torsor.{w} J 𝒩 T where
  Fib {U} _ := 𝒩.obj (op U)
  res h _ _ _ n := 𝒩.map h.op n
  res_id _ n := by simp
  res_res h k _ _ _ _ _ n := by simp
  smul m n := m * n
  one_smul n := one_mul n
  mul_smul m n a := mul_assoc m n a
  res_smul h _ _ _ m n := map_mul _ m n
  regular a b := ⟨b * a⁻¹, by simp, fun m hm => by rw [← hm]; simp⟩
  locally {U} _ := ⟨⊤, J.top_mem U, fun _ _ _ => ⟨1⟩⟩
  glue {U} _ R hR b hb := by
    have H := (isSheaf_iff_isSheaf_of_type J (𝒩 ⋙ forget GrpCat)).mp h𝒩 R hR
    have hc : Presieve.FamilyOfElements.Compatible (P := 𝒩 ⋙ forget GrpCat)
        (fun _ g hg => b g hg) := by
      rw [Presieve.compatible_iff_sieveCompatible]
      intro V V' g k hg
      exact (hb g hg k (R.downward_closed hg k)).symm
    obtain ⟨a, ha, hu⟩ := H _ hc
    exact ⟨a, fun _ g hg => ha g hg, fun a' ha' => hu a' fun _ g hg => ha' g hg⟩

end Torsor

variable (J) (𝒩 : Cᵒᵖ ⥤ GrpCat.{w})

/-- **The fibred groupoid of `𝒩`-torsors.** -/
def torsors : FibredGroupoid.{max u v w (t + 1), max u v t} C where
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

/-- **Any two torsors are locally isomorphic.** -/
theorem torsors_locallyConnected {T : C} (x y : (torsors.{t} J 𝒩).Obj T) :
    ∃ R ∈ J T, ∀ ⦃V : C⦄ (g : V ⟶ T), R g →
      ∃ z : (torsors.{t} J 𝒩).Obj V, Nonempty ((torsors.{t} J 𝒩).Hom g z x) ∧
        Nonempty ((torsors.{t} J 𝒩).Hom g z y) := by
  obtain ⟨R₁, h₁, H₁⟩ := Torsor.locally x (𝟙 T)
  obtain ⟨R₂, h₂, H₂⟩ := Torsor.locally y (𝟙 T)
  refine ⟨R₁ ⊓ R₂, J.intersection_covering h₁ h₂, fun V g hg => ?_⟩
  obtain ⟨p⟩ := H₁ g hg.1
  obtain ⟨q⟩ := H₂ g hg.2
  exact ⟨Torsor.restrict x g, ⟨Torsor.restrictHom x g⟩,
    ⟨Torsor.homOfSections x y g (x.res (𝟙 V) (by simp) p) (y.res (𝟙 V) (by simp) q)⟩⟩

/-- **Torsors exist locally**: the trivial torsor, when `𝒩` is a sheaf of groups. -/
theorem torsors_locallyNonempty (h𝒩 : Presheaf.IsSheaf J (𝒩 ⋙ forget GrpCat)) (T : C) :
    ∃ R ∈ J T, ∀ ⦃V : C⦄ (g : V ⟶ T), R g → Nonempty ((torsors.{w} J 𝒩).Obj V) :=
  ⟨⊤, J.top_mem T, fun V _ _ => ⟨Torsor.trivial J 𝒩 h𝒩 V⟩⟩

/-- **Torsors form a prestack**: morphisms glue. -/
theorem torsors_isPrestack : (torsors.{t} J 𝒩).IsPrestack J :=
  fun _ _ _ _ hR b hb => Torsor.exists_unique_glue b hb hR

end MathlibExt.FibredGerbe
