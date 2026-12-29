import MathlibExt.CrossedGroupoidDescent
import Mathlib.CategoryTheory.IsomorphismClasses
import Mathlib.AlgebraicTopology.SimplexCategory.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases

/-!
# Weak equivalences of crossed groupoids and descent data

`descBar_bijective`: a weak equivalence of cosimplicial crossed groupoids induces a bijection between the gauge equivalence
classes of descent data (Yekutieli, Theorem 2.4).

* `WeakEquiv`: a morphism of crossed groupoids that is bijective on `π₀`, `π₁` and `π₂`. `WeakEquiv.full`, `WeakEquiv.faithful`
  and `WeakEquiv.two_inj` are the lifting properties that the proof uses (Lemma 2.6 of the source).
* `descMap`: the image of a descent datum, and `DescBar`, `descBarMap`: classes up to gauge equivalence.

**Why.** Onto: an object and a 1-morphism lift up to 1-morphisms and 2-morphisms; changing the given datum by these is a gauge
transformation, by `transport`. The 2-morphism `a` then lifts uniquely, since `π₁` is injective and `π₂` surjective, and its
second condition holds since both sides have the same boundary and the same image, and `π₂` is injective. One to one: lift the
gauge transformation in the same way.

-- Ref: [yekutieli2014-descent] A. Yekutieli, *Combinatorial descent data for gerbes*, §2.
-/

set_option autoImplicit false

open CategoryTheory

namespace MathlibExt

universe u v w u' v'

namespace CrossedGroupoid

section Homotopy

variable (G : CrossedGroupoid.{u, v, w}) {H : CrossedGroupoid.{u, v, w}}

/-- `π₀(G)`: isomorphism classes of objects. -/
def Pi0 : Type u := Quotient (isIsomorphicSetoid G.Ob)

instance range_normal (x : G.Ob) : (G.D x).range.Normal :=
  ⟨by rintro _ ⟨a, rfl⟩ g; exact ⟨(crossedModuleAt G x).act g a, (crossedModuleAt G x).equivariant g a⟩⟩

/-- `π₁(G, x) = Coker (D : G₂(x) → G₁(x))`. -/
abbrev Pi1 (x : G.Ob) : Type v := End x ⧸ (G.D x).range

/-- `π₂(G, x) = Ker (D : G₂(x) → G₁(x))`. -/
abbrev Pi2 (x : G.Ob) : Type w := (G.D x).ker

variable {G} (Φ : G ⟶ H)

/-- `π₀(Φ)`. -/
def pi0Map : Pi0 G → Pi0 H := Quotient.map (Hom.ob Φ) fun _ _ ⟨e⟩ => ⟨(Hom.F Φ).mapIso e⟩

/-- `π₁(Φ, x)`. -/
def pi1Map (x : G.Ob) : Pi1 G x →* Pi1 H (Hom.ob Φ x) :=
  QuotientGroup.map _ _ ((Hom.F Φ).mapEnd x) (by rintro _ ⟨a, rfl⟩; exact ⟨Hom.two Φ x a, (End.ext (Hom.map_dd Φ a)).symm⟩)

/-- `π₂(Φ, x)`. -/
def pi2Map (x : G.Ob) (a : Pi2 G x) : Pi2 H (Hom.ob Φ x) :=
  ⟨Hom.two Φ x a, End.ext (((Hom.map_dd Φ a.1).symm.trans
    (congrArg (fun e => (Hom.F Φ).map e.asHom) a.2)).trans ((Hom.F Φ).map_id x))⟩

/-- **A weak equivalence** of crossed groupoids. -/
structure WeakEquiv : Prop where
  pi0 : Function.Bijective (pi0Map Φ)
  pi1 : ∀ x, Function.Bijective (pi1Map Φ x)
  pi2 : ∀ x, Function.Bijective (pi2Map Φ x)

variable {Φ} (h : WeakEquiv Φ)

include h

/-- Every object is isomorphic to an image. -/
theorem WeakEquiv.ob_surj (y : H.Ob) : ∃ x, Nonempty (y ⟶ Hom.ob Φ x) := by
  obtain ⟨⟨x⟩, hx⟩ := h.pi0.2 (Quotient.mk _ y)
  obtain ⟨e⟩ := Quotient.exact hx
  exact ⟨x, ⟨e.inv⟩⟩

/-- Every 1-morphism between images is an image up to a 2-morphism. -/
theorem WeakEquiv.full {x y : G.Ob} {x' y' : H.Ob} (hx : Hom.ob Φ x = x') (hy : Hom.ob Φ y = y') (k : x' ⟶ y') :
    ∃ (g : x ⟶ y) (b : H.two x'), Hom.arr Φ hx hy g = dd b ≫ k := by
  subst hx hy
  obtain ⟨e⟩ := Quotient.exact (h.pi0.1 (Quotient.sound (s := isIsomorphicSetoid H.Ob) ⟨asIso k⟩ :
    pi0Map Φ (Quotient.mk _ x) = pi0Map Φ (Quotient.mk _ y)))
  let l : End (Hom.ob Φ x) := .of (k ≫ inv ((Hom.F Φ).map e.hom))
  obtain ⟨⟨m⟩, hm⟩ := (h.pi1 x).2 (QuotientGroup.mk l)
  obtain ⟨b, hb⟩ := QuotientGroup.eq.1 (hm : QuotientGroup.mk ((Hom.F Φ).mapEnd x m) = QuotientGroup.mk l)
  have hb' : l.asHom = dd b ≫ (Hom.F Φ).map m.asHom := congrArg End.asHom (eq_mul_of_inv_mul_eq hb.symm)
  refine ⟨m.asHom ≫ e.hom, b⁻¹, ?_⟩
  have h1 : k = dd b ≫ (Hom.F Φ).map m.asHom ≫ (Hom.F Φ).map e.hom := by
    rw [← Category.assoc, ← hb']; simp [l]
  rw [h1]
  simp [Hom.arr]

/-- A 1-morphism whose image is the boundary of `b` is a boundary, of a 2-morphism with image `b`. -/
theorem WeakEquiv.faithful {x : G.Ob} {x' : H.Ob} (hx : Hom.ob Φ x = x') (k : x ⟶ x) (b : H.two x')
    (hk : Hom.arr Φ hx hx k = dd b) : ∃ a : G.two x, Hom.cel Φ hx a = b ∧ dd a = k := by
  subst hx
  have hk' : (Hom.F Φ).map k = dd b := by simpa [Hom.arr] using hk
  have h1 : pi1Map Φ x (QuotientGroup.mk (End.of k)) = 1 :=
    (QuotientGroup.eq_one_iff _).2 ⟨b, End.ext hk'.symm⟩
  obtain ⟨a, ha⟩ := (QuotientGroup.eq_one_iff _).1 ((h.pi1 x).1 (h1.trans (map_one _).symm))
  have ha' : dd a = k := congrArg End.asHom ha
  have hz : H.D _ (b * (Hom.two Φ x a)⁻¹) = 1 := by
    refine End.ext ?_
    show dd (b * (Hom.two Φ x a)⁻¹) = 𝟙 _
    rw [dd_mul, dd_inv, ← Hom.map_dd, ha', hk', IsIso.inv_hom_id]
  obtain ⟨z, hz'⟩ := (h.pi2 x).2 ⟨_, hz⟩
  have hz'' : Hom.two Φ x z = b * (Hom.two Φ x a)⁻¹ := congrArg Subtype.val hz'
  refine ⟨z * a, ?_, ?_⟩
  · show Hom.two Φ x (z * a) = b
    rw [map_mul, hz'', inv_mul_cancel_right]
  · rw [dd_mul, ha', show dd (z : G.two x) = 𝟙 x from congrArg End.asHom z.2, Category.comp_id]

/-- 2-morphisms with equal boundaries and equal images are equal. -/
theorem WeakEquiv.two_inj {x : G.Ob} {x' : H.Ob} (hx : Hom.ob Φ x = x') {a b : G.two x} (h1 : dd a = dd b)
    (h2 : Hom.cel Φ hx a = Hom.cel Φ hx b) : a = b := by
  subst hx
  have hz : G.D x (a * b⁻¹) = 1 := by
    refine End.ext ?_
    show dd (a * b⁻¹) = 𝟙 x
    rw [dd_mul, dd_inv, h1, IsIso.inv_hom_id]
  have : (⟨_, hz⟩ : Pi2 G x) = 1 := (h.pi2 x).1 (Subtype.ext (by
    show Hom.two Φ x (a * b⁻¹) = Hom.two Φ x 1
    rw [map_mul, map_inv, show Hom.two Φ x a = Hom.two Φ x b from h2, mul_inv_cancel, map_one]))
  exact mul_inv_eq_one.1 (congrArg Subtype.val this)

end Homotopy

section Diagram

variable {J : Type u'} [Category.{v'} J] {G H : J ⥤ CrossedGroupoid.{u, v, w}} (Φ : G ⟶ H)

/-! ## The images under a natural transformation -/

section Images

variable {o j k : J}

theorem app_pt (p : o ⟶ j) (x : (G.obj o).Ob) : Hom.ob (Φ.app j) (pt G p x) = pt H p (Hom.ob (Φ.app o) x) :=
  congrArg (fun Θ => Hom.ob Θ x) (Φ.naturality p)

variable {x y z : (G.obj o).Ob}

/-- The image of a 1-morphism under `Φ`. -/
def na {p q : o ⟶ j} (g : pt G p x ⟶ pt G q y) : pt H p (Hom.ob (Φ.app o) x) ⟶ pt H q (Hom.ob (Φ.app o) y) :=
  Hom.arr (Φ.app j) (app_pt Φ p x) (app_pt Φ q y) g

/-- The image of a 2-morphism under `Φ`. -/
def nc {p : o ⟶ j} : (G.obj j).two (pt G p x) →* (H.obj j).two (pt H p (Hom.ob (Φ.app o) x)) :=
  Hom.cel (Φ.app j) (app_pt Φ p x)

variable {p q r : o ⟶ j}

theorem na_comp (f : pt G p x ⟶ pt G q y) (g : pt G q y ⟶ pt G r z) : na Φ (f ≫ g) = na Φ f ≫ na Φ g := Hom.arr_comp _ _ _ _ _ _

theorem na_inv (f : pt G p x ⟶ pt G q y) : na Φ (inv f) = inv (na Φ f) := Hom.arr_inv _ _ _ _

theorem na_dd (a : (G.obj j).two (pt G p x)) : na Φ (dd a) = dd (nc Φ a) := Hom.arr_dd _ _ _

theorem nc_tw (g : pt G p x ⟶ pt G q y) (a : (G.obj j).two (pt G p x)) :
    nc Φ ((G.obj j).tw g a) = (H.obj j).tw (na Φ g) (nc Φ a) := Hom.cel_tw _ _ _ _ _

theorem na_ar (α : j ⟶ k) {p' q' : o ⟶ k} (hp : p ≫ α = p') (hq : q ≫ α = q') (g : pt G p x ⟶ pt G q y) :
    na Φ (ar α hp hq g) = ar α hp hq (na Φ g) := by
  have e1 : Hom.ob (G.map α ≫ Φ.app k) (pt G p x) = pt H p' (Hom.ob (Φ.app o) x) :=
    (congrArg (Hom.ob (Φ.app k)) (ob_pt G p α p' hp x)).trans (app_pt Φ p' x)
  have e2 : Hom.ob (G.map α ≫ Φ.app k) (pt G q y) = pt H q' (Hom.ob (Φ.app o) y) :=
    (congrArg (Hom.ob (Φ.app k)) (ob_pt G q α q' hq y)).trans (app_pt Φ q' y)
  exact (Hom.arr_arr _ _ _ _ rfl _ _ e1 e2 g).trans (Hom.arr_arr _ _ _ _ (Φ.naturality α).symm _ _ e1 e2 g).symm

theorem nc_ce (α : j ⟶ k) {p' : o ⟶ k} (hp : p ≫ α = p') (a : (G.obj j).two (pt G p x)) :
    nc Φ (ce α hp a) = ce α hp (nc Φ a) := by
  have e1 : Hom.ob (G.map α ≫ Φ.app k) (pt G p x) = pt H p' (Hom.ob (Φ.app o) x) :=
    (congrArg (Hom.ob (Φ.app k)) (ob_pt G p α p' hp x)).trans (app_pt Φ p' x)
  exact (Hom.cel_cel _ _ _ rfl _ e1 a).trans (Hom.cel_cel _ _ _ (Φ.naturality α).symm _ e1 a).symm

theorem na_vert (f : x ⟶ y) : na Φ (vert p f) = vert p (Hom.arr (Φ.app o) rfl rfl f) :=
  (Hom.arr_arr _ _ _ _ rfl _ _ (app_pt Φ p x) (app_pt Φ p y) f).trans
    (Hom.arr_arr _ _ _ _ (Φ.naturality p).symm _ _ (app_pt Φ p x) (app_pt Φ p y) f).symm

theorem na_gaugeOne {x' y' : (G.obj o).Ob} (f₀ : pt G p x ⟶ pt G p x') (f₁ : pt G q y ⟶ pt G q y') (g : pt G p x ⟶ pt G q y)
    (c : (G.obj j).two (pt G p x)) : na Φ (gaugeOne f₀ f₁ g c) = gaugeOne (na Φ f₀) (na Φ f₁) (na Φ g) (nc Φ c) := by
  simp only [gaugeOne, Groupoid.inv_eq_inv]
  rw [na_comp, na_comp, na_comp, na_inv, na_dd]

theorem nc_gaugeTwo {x' : (G.obj o).Ob} (f₀ : pt G p x ⟶ pt G p x') (g : pt G p x ⟶ pt G q y) (c₀₁ c₀₂ : (G.obj j).two (pt G p x))
    (c₁₂ : (G.obj j).two (pt G q y)) (a : (G.obj j).two (pt G p x)) :
    nc Φ (gaugeTwo f₀ g c₀₁ c₀₂ c₁₂ a) = gaugeTwo (na Φ f₀) (na Φ g) (nc Φ c₀₁) (nc Φ c₀₂) (nc Φ c₁₂) (nc Φ a) := by
  simp only [gaugeTwo, Groupoid.inv_eq_inv]
  have h : nc Φ (c₀₂⁻¹ * a * (G.obj j).tw (inv g) c₁₂ * c₀₁) =
      (nc Φ c₀₂)⁻¹ * nc Φ a * (H.obj j).tw (inv (na Φ g)) (nc Φ c₁₂) * nc Φ c₀₁ := by
    rw [map_mul, map_mul, map_mul, map_inv, nc_tw, na_inv]
  rw [nc_tw, h]

end Images

variable {F : Faces J}

/-! ## The map on descent data -/

/-- The image of a descent datum. -/
def descMap (d : Descent F G) : Descent F H where
  x := Hom.ob (Φ.app F.o₀) d.x
  g := na Φ d.g
  a := nc Φ d.a
  boundary := by
    rw [g₀₁, g₁₂, g₀₂, ← na_ar, ← na_ar, ← na_ar, ← na_inv, ← na_comp, ← na_comp, d.boundary, na_dd]
  cocycle := by
    rw [a₀₁₂, a₀₁₃, a₀₂₃, a₁₂₃, g₀₁, ← nc_ce, ← nc_ce, ← nc_ce, ← nc_ce, ← na_ar, ← na_ar, ← na_inv, ← nc_tw, ← map_inv, ← map_mul,
      ← map_mul, d.cocycle]

theorem na_gOne {x x' : (G.obj F.o₀).Ob} (g : pt G F.v₀ x ⟶ pt G F.v₁ x) (f : x ⟶ x') (c : (G.obj F.o₁).two (pt G F.v₀ x)) :
    na Φ (gOne g f c) = gOne (na Φ g) (Hom.arr (Φ.app F.o₀) rfl rfl f) (nc Φ c) := by
  rw [gOne, na_gaugeOne, na_vert, na_vert]; rfl

theorem nc_gTwo {x x' : (G.obj F.o₀).Ob} (g : pt G F.v₀ x ⟶ pt G F.v₁ x) (a : (G.obj F.o₂).two (pt G F.p₀ x)) (f : x ⟶ x')
    (c : (G.obj F.o₁).two (pt G F.v₀ x)) :
    nc Φ (gTwo g a f c) = gTwo (na Φ g) (nc Φ a) (Hom.arr (Φ.app F.o₀) rfl rfl f) (nc Φ c) := by
  rw [gTwo, nc_gaugeTwo, na_vert, g₀₁, na_ar, nc_ce, nc_ce, nc_ce]; rfl

/-- The image respects gauge transformations. -/
theorem IsGauge.map {d d' : Descent F G} {f : d.x ⟶ d'.x} {c : (G.obj F.o₁).two (pt G F.v₀ d.x)} (h : IsGauge d d' f c) :
    IsGauge (descMap Φ d) (descMap Φ d') (Hom.arr (Φ.app F.o₀) rfl rfl f) (nc Φ c) :=
  ⟨(congrArg (na Φ) h.1).trans (na_gOne Φ _ _ _), (congrArg (nc Φ) h.2).trans (nc_gTwo Φ _ _ _ _)⟩

/-- **Descent data up to gauge equivalence.** -/
def DescBar (F : Faces J) (G : J ⥤ CrossedGroupoid.{u, v, w}) : Type _ := Quotient (⟨GaugeEquiv, gauge_equivalence⟩ : Setoid (Descent F G))

variable (F) in
/-- The induced map. -/
def descBarMap : DescBar F G → DescBar F H :=
  Quotient.map (descMap Φ) fun _ _ ⟨_, _, h⟩ => ⟨_, _, h.map Φ⟩

/-- Every descent datum is gauge equivalent to an image. -/
theorem descBarMap_surjective (h₀ : WeakEquiv (Φ.app F.o₀)) (h₁ : WeakEquiv (Φ.app F.o₁)) (h₂ : WeakEquiv (Φ.app F.o₂))
    (h₃ : WeakEquiv (Φ.app F.o₃)) : Function.Surjective (descBarMap Φ F) := by
  rintro ⟨d⟩
  obtain ⟨x, ⟨f⟩⟩ := h₀.ob_surj d.x
  obtain ⟨g, b, hg⟩ := h₁.full (app_pt Φ F.v₀ x) (app_pt Φ F.v₁ x) (gOne d.g f 1)
  let c : (H.obj F.o₁).two (pt H F.v₀ d.x) := (H.obj F.o₁).tw (inv (vert F.v₀ f)) b
  have hg' : na Φ g = gOne d.g f c := by
    refine hg.trans ?_
    simp [gOne, gaugeOne, c]
  have hB := boundary_gauge d.g d.a d.boundary f c
  rw [← hg'] at hB
  obtain ⟨a, ha, ha'⟩ := h₂.faithful (app_pt Φ F.p₀ x) (g₀₁ g ≫ g₁₂ g ≫ inv (g₀₂ g)) (gTwo d.g d.a f c) (by
    refine Eq.trans ?_ hB
    show na Φ _ = _
    rw [na_comp, na_comp, na_inv, g₀₁, g₁₂, g₀₂, na_ar, na_ar, na_ar])
  have ha₁ : nc Φ a = gTwo d.g d.a f c := ha
  have hc : (a₀₁₃ a)⁻¹ * a₀₂₃ a * a₀₁₂ a = (G.obj F.o₃).tw (inv (ar F.t₀₁₂ rfl rfl (g₀₁ g))) (a₁₂₃ a) := by
    refine h₃.two_inj (app_pt Φ F.q₀ x) ?_ ?_
    · rw [ar_ar F.t₀₁₂ rfl rfl F.e₀₁ _ rfl rfl rfl F.r₀₁ F.r₀₁']
      exact dd_cocycle _ _ _ _ _ _ _ _ _ _ (boundary₀₁₂ g a ha'.symm) (boundary₀₁₃ g a ha'.symm) (boundary₀₂₃ g a ha'.symm)
        (boundary₁₂₃ g a ha'.symm)
    · show nc Φ _ = nc Φ _
      have := (transport d f c).cocycle
      rw [show (transport d f c).a = nc Φ a from ha₁.symm, show (transport d f c).g = na Φ g from hg'.symm] at this
      rw [map_mul, map_mul, map_inv, nc_tw, na_inv, na_ar, g₀₁, na_ar, a₀₁₂, a₀₁₃, a₀₂₃, a₁₂₃, nc_ce, nc_ce, nc_ce, nc_ce]
      exact this
  refine ⟨Quotient.mk _ ⟨x, g, a, ha'.symm, hc⟩, Quotient.sound ?_⟩
  exact gauge_equivalence.symm ⟨f, c, hg', ha₁⟩

/-- Data with gauge equivalent images are gauge equivalent. -/
theorem descBarMap_injective (h₀ : WeakEquiv (Φ.app F.o₀)) (h₁ : WeakEquiv (Φ.app F.o₁)) (h₂ : WeakEquiv (Φ.app F.o₂)) :
    Function.Injective (descBarMap Φ F) := by
  rintro ⟨d⟩ ⟨d'⟩ hd
  obtain ⟨f, c, h⟩ := Quotient.exact hd
  obtain ⟨e, v, he⟩ := h₀.full rfl rfl f
  obtain ⟨c', k1, k2⟩ : ∃ c' : (H.obj F.o₁).two (pt H F.v₀ (Hom.ob (Φ.app F.o₀) d.x)),
      na Φ d'.g = gOne (na Φ d.g) (Hom.arr (Φ.app F.o₀) rfl rfl e) c' ∧
        nc Φ d'.a = gTwo (na Φ d.g) (nc Φ d.a) (Hom.arr (Φ.app F.o₀) rfl rfl e) c' := by
    rw [he]
    exact ⟨_, h.homotopy v⟩
  obtain ⟨t, ht, ht'⟩ := h₁.faithful (app_pt Φ F.v₀ d.x) (vert F.v₀ e ≫ d'.g ≫ inv (vert F.v₁ e) ≫ inv d.g) c' (by
    show na Φ _ = _
    rw [na_comp, na_comp, na_comp, na_inv, na_inv, na_vert, na_vert, k1]
    simp [gOne, gaugeOne])
  have ht₁ : nc Φ t = c' := ht
  subst ht₁
  have hg : d'.g = gOne d.g e t := by simp [gOne, gaugeOne, ht']
  refine Quotient.sound ⟨e, t, hg, h₂.two_inj (app_pt Φ F.p₀ d'.x) ?_ ?_⟩
  · rw [← d'.boundary, ← boundary_gauge d.g d.a d.boundary e t, hg]
  · exact k2.trans (nc_gTwo Φ _ _ _ _).symm

/-- **Yekutieli, Theorem 2.4**, for any diagram that has the levels and faces `F`: only the four levels matter. -/
theorem descBarMap_bijective (h₀ : WeakEquiv (Φ.app F.o₀)) (h₁ : WeakEquiv (Φ.app F.o₁)) (h₂ : WeakEquiv (Φ.app F.o₂))
    (h₃ : WeakEquiv (Φ.app F.o₃)) : Function.Bijective (descBarMap Φ F) :=
  ⟨descBarMap_injective Φ h₀ h₁ h₂, descBarMap_surjective Φ h₀ h₁ h₂ h₃⟩

end Diagram

/-! ## The simplex category -/

/-- The monotone map `{0, …, p} → {0, …, q}` with the given values. -/
def face {p q : ℕ} (f : Fin (p + 1) → Fin (q + 1)) (hf : Monotone f) : SimplexCategory.mk p ⟶ SimplexCategory.mk q :=
  SimplexCategory.mkHom ⟨f, hf⟩

/-- The faces of the simplex category: `(0)`, `(1)` in `Δ¹`, `(0,1)`, `(0,2)`, `(1,2)` in `Δ²`, and `(0,1,2)`, `(0,1,3)`, `(0,2,3)`,
`(1,2,3)` in `Δ³`. -/
def simplexFaces : Faces SimplexCategory where
  o₀ := SimplexCategory.mk 0
  o₁ := SimplexCategory.mk 1
  o₂ := SimplexCategory.mk 2
  o₃ := SimplexCategory.mk 3
  v₀ := face ![0] (by decide)
  v₁ := face ![1] (by decide)
  e₀₁ := face ![0, 1] (by decide)
  e₀₂ := face ![0, 2] (by decide)
  e₁₂ := face ![1, 2] (by decide)
  t₀₁₂ := face ![0, 1, 2] (by decide)
  t₀₁₃ := face ![0, 1, 3] (by decide)
  t₀₂₃ := face ![0, 2, 3] (by decide)
  t₁₂₃ := face ![1, 2, 3] (by decide)
  h₀ := by ext i; fin_cases i; rfl
  h₁ := by ext i; fin_cases i; rfl
  h₂ := by ext i; fin_cases i; rfl
  k₀₁ := by ext i; fin_cases i <;> rfl
  k₀₂ := by ext i; fin_cases i <;> rfl
  k₁₂ := by ext i; fin_cases i <;> rfl
  k₀₃ := by ext i; fin_cases i <;> rfl
  k₁₃ := by ext i; fin_cases i <;> rfl
  k₂₃ := by ext i; fin_cases i <;> rfl

/-- **Yekutieli, Theorem 2.4 (Theorem 0.1)**: a weak equivalence `Φ : G → H` of cosimplicial crossed groupoids induces a
bijection between the descent data in `G` and in `H` up to gauge equivalence.

Cited result: arxiv-1109.1919v3#theorem:0.1 -/
theorem descBar_bijective {G H : SimplexCategory ⥤ CrossedGroupoid.{u, v, w}} (Φ : G ⟶ H) (h : ∀ p, WeakEquiv (Φ.app p)) :
    Function.Bijective (descBarMap Φ simplexFaces) := descBarMap_bijective Φ (h _) (h _) (h _) (h _)

end CrossedGroupoid

end MathlibExt
