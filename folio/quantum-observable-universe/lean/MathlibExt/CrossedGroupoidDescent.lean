import MathlibExt.CrossedGroupoid

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Combinatorial descent data

Descent data and gauge transformations in a cosimplicial crossed groupoid, after Yekutieli. Only four levels and the injective
maps between them are used, so `G` is any functor to crossed groupoids from a category `J` with chosen objects and maps `Faces J`
that satisfy the identities of the simplex category in dimensions `0` to `3`. For the simplex category itself see
`simplexFaces`.

* `Descent`: triples `(x, g, a)` with `g₀₂⁻¹ g₁₂ g₀₁ = D(a)` and `a₀₁₃⁻¹ a₀₂₃ a₀₁₂ = Ad(g₀₁⁻¹)(a₁₂₃)`.
* `IsGauge`: gauge transformations. `gauge_equivalence`: they give an equivalence relation.
* `exists_transport`: a partial gauge transformation carries a descent datum along (Lemma 2.5 of the source).

**Why the computations are short.** All identities are moved to the group of 2-morphisms at the vertex `0`, where they are
identities in a group (`gauge_cocycle`).

-- Ref: [yekutieli2014-descent] A. Yekutieli, *Combinatorial descent data for gerbes*, §§1–2.
-/

set_option autoImplicit false

open CategoryTheory

namespace MathlibExt

universe u v w u' v'

namespace CrossedGroupoid

/-! ## Computations in one crossed groupoid -/

section Local

variable {G : CrossedGroupoid.{u, v, w}}

/-- `f₁ ∘ g ∘ D(c) ∘ f₀⁻¹`. -/
def gaugeOne {x₀ x₁ y₀ y₁ : G.Ob} (f₀ : x₀ ⟶ y₀) (f₁ : x₁ ⟶ y₁) (g : x₀ ⟶ x₁) (c : G.two x₀) : y₀ ⟶ y₁ :=
  Groupoid.inv f₀ ≫ dd c ≫ g ≫ f₁

/-- `Ad(f₀)(c₀₂⁻¹ a Ad(g₀₁⁻¹)(c₁₂) c₀₁)`. -/
def gaugeTwo {x₀ x₁ y₀ : G.Ob} (f₀ : x₀ ⟶ y₀) (g₀₁ : x₀ ⟶ x₁) (c₀₁ c₀₂ : G.two x₀) (c₁₂ : G.two x₁) (a : G.two x₀) :
    G.two y₀ :=
  G.tw f₀ (c₀₂⁻¹ * a * G.tw (Groupoid.inv g₀₁) c₁₂ * c₀₁)

/-- The first condition is kept. -/
theorem gauge_boundary {x₀ x₁ x₂ y₀ y₁ y₂ : G.Ob} (f₀ : x₀ ⟶ y₀) (f₁ : x₁ ⟶ y₁) (f₂ : x₂ ⟶ y₂) (g₀₁ : x₀ ⟶ x₁) (g₁₂ : x₁ ⟶ x₂)
    (g₀₂ : x₀ ⟶ x₂) (c₀₁ c₀₂ : G.two x₀) (c₁₂ : G.two x₁) (a : G.two x₀) (h : g₀₁ ≫ g₁₂ ≫ inv g₀₂ = dd a) :
    gaugeOne f₀ f₁ g₀₁ c₀₁ ≫ gaugeOne f₁ f₂ g₁₂ c₁₂ ≫ inv (gaugeOne f₀ f₂ g₀₂ c₀₂) = dd (gaugeTwo f₀ g₀₁ c₀₁ c₀₂ c₁₂ a) := by
  have h' : g₁₂ = inv g₀₁ ≫ dd a ≫ g₀₂ := by rw [← h]; simp
  subst h'
  simp [gaugeOne, gaugeTwo]

/-- The second condition is kept. -/
theorem gauge_cocycle {x₀ x₁ x₂ y₀ y₁ : G.Ob} (f₀ : x₀ ⟶ y₀) (f₁ : x₁ ⟶ y₁) (g₀₁ : x₀ ⟶ x₁) (g₁₂ : x₁ ⟶ x₂)
    (g₀₂ : x₀ ⟶ x₂) (c₀₁ c₀₂ c₀₃ : G.two x₀) (c₁₂ c₁₃ : G.two x₁) (c₂₃ : G.two x₂) (a₀₁₂ a₀₁₃ a₀₂₃ : G.two x₀) (a₁₂₃ : G.two x₁)
    (h : g₀₁ ≫ g₁₂ ≫ inv g₀₂ = dd a₀₁₂) (k : a₀₁₃⁻¹ * a₀₂₃ * a₀₁₂ = G.tw (inv g₀₁) a₁₂₃) :
    (gaugeTwo f₀ g₀₁ c₀₁ c₀₃ c₁₃ a₀₁₃)⁻¹ * gaugeTwo f₀ g₀₂ c₀₂ c₀₃ c₂₃ a₀₂₃ * gaugeTwo f₀ g₀₁ c₀₁ c₀₂ c₁₂ a₀₁₂ =
      G.tw (inv (gaugeOne f₀ f₁ g₀₁ c₀₁)) (gaugeTwo f₁ g₁₂ c₁₂ c₁₃ c₂₃ a₁₂₃) := by
  have h' : g₁₂ = inv g₀₁ ≫ dd a₀₁₂ ≫ g₀₂ := by rw [← h]; simp
  obtain ⟨A, rfl⟩ : ∃ A, a₁₂₃ = G.tw g₀₁ A := ⟨G.tw (inv g₀₁) a₁₂₃, by simp⟩
  obtain ⟨C, rfl⟩ : ∃ C, c₂₃ = G.tw g₀₂ C := ⟨G.tw (inv g₀₂) c₂₃, by simp⟩
  obtain ⟨C₂, rfl⟩ : ∃ C, c₁₂ = G.tw g₀₁ C := ⟨G.tw (inv g₀₁) c₁₂, by simp⟩
  obtain ⟨C₃, rfl⟩ : ∃ C, c₁₃ = G.tw g₀₁ C := ⟨G.tw (inv g₀₁) c₁₃, by simp⟩
  subst h'
  simp only [tw_inv_tw] at k
  subst k
  simp only [gaugeOne, gaugeTwo, Groupoid.inv_eq_inv, IsIso.inv_comp, IsIso.inv_inv, tw_comp, map_mul, map_inv, tw_inv_tw, tw_inv_dd,
    mul_inv_rev, inv_inv]
  simp only [mul_assoc, mul_inv_cancel_left]

/-- Two gauge transformations in a row, first condition. -/
theorem gaugeOne_gaugeOne {x₀ x₁ y₀ y₁ z₀ z₁ : G.Ob} (f₀ : x₀ ⟶ y₀) (f₁ : x₁ ⟶ y₁) (f₀' : y₀ ⟶ z₀) (f₁' : y₁ ⟶ z₁) (g : x₀ ⟶ x₁)
    (c : G.two x₀) (c' : G.two y₀) :
    gaugeOne f₀' f₁' (gaugeOne f₀ f₁ g c) c' = gaugeOne (f₀ ≫ f₀') (f₁ ≫ f₁') g (c * G.tw (inv f₀) c') := by
  simp [gaugeOne]

/-- Two gauge transformations in a row, second condition. -/
theorem gaugeTwo_gaugeTwo {x₀ x₁ y₀ y₁ z₀ : G.Ob} (f₀ : x₀ ⟶ y₀) (f₁ : x₁ ⟶ y₁) (f₀' : y₀ ⟶ z₀) (g₀₁ : x₀ ⟶ x₁)
    (c₀₁ c₀₂ : G.two x₀) (c₁₂ : G.two x₁) (c₀₁' c₀₂' : G.two y₀) (c₁₂' : G.two y₁) (a : G.two x₀) :
    gaugeTwo f₀' (gaugeOne f₀ f₁ g₀₁ c₀₁) c₀₁' c₀₂' c₁₂' (gaugeTwo f₀ g₀₁ c₀₁ c₀₂ c₁₂ a) =
      gaugeTwo (f₀ ≫ f₀') g₀₁ (c₀₁ * G.tw (inv f₀) c₀₁') (c₀₂ * G.tw (inv f₀) c₀₂') (c₁₂ * G.tw (inv f₁) c₁₂') a := by
  simp [gaugeOne, gaugeTwo, mul_assoc]

theorem gaugeOne_id {x₀ x₁ : G.Ob} (g : x₀ ⟶ x₁) : gaugeOne (𝟙 _) (𝟙 _) g (1 : G.two x₀) = g := by simp [gaugeOne]

theorem gaugeTwo_id {x₀ x₁ : G.Ob} (g : x₀ ⟶ x₁) (a : G.two x₀) : gaugeTwo (𝟙 x₀) g 1 1 1 a = a := by simp [gaugeTwo]

/-- Changing `f` by a 2-morphism `v`, first condition. -/
theorem gaugeOne_homotopy {x₀ x₁ y₀ y₁ : G.Ob} (f₀ : x₀ ⟶ y₀) (f₁ : x₁ ⟶ y₁) (g : x₀ ⟶ x₁) (c v₀ : G.two x₀) (v₁ : G.two x₁) :
    gaugeOne (dd v₀ ≫ f₀) (dd v₁ ≫ f₁) g (G.tw (inv g) v₁⁻¹ * c * v₀) = gaugeOne f₀ f₁ g c := by
  simp [gaugeOne]

/-- Changing `f` by a 2-morphism `v`, second condition. -/
theorem gaugeTwo_homotopy {x₀ x₁ x₂ y₀ : G.Ob} (f₀ : x₀ ⟶ y₀) (g₀₁ : x₀ ⟶ x₁) (g₁₂ : x₁ ⟶ x₂) (g₀₂ : x₀ ⟶ x₂)
    (c₀₁ c₀₂ v₀ : G.two x₀) (c₁₂ v₁ : G.two x₁) (v₂ : G.two x₂) (a : G.two x₀) (h : g₀₁ ≫ g₁₂ ≫ inv g₀₂ = dd a) :
    gaugeTwo (dd v₀ ≫ f₀) g₀₁ (G.tw (inv g₀₁) v₁⁻¹ * c₀₁ * v₀) (G.tw (inv g₀₂) v₂⁻¹ * c₀₂ * v₀)
      (G.tw (inv g₁₂) v₂⁻¹ * c₁₂ * v₁) a = gaugeTwo f₀ g₀₁ c₀₁ c₀₂ c₁₂ a := by
  have h' : g₁₂ = inv g₀₁ ≫ dd a ≫ g₀₂ := by rw [← h]; simp
  subst h'
  simp [gaugeTwo, mul_assoc]

/-- Both sides of the second condition have the same boundary. -/
theorem dd_cocycle {x₀ x₁ x₂ x₃ : G.Ob} (g₀₁ : x₀ ⟶ x₁) (g₁₂ : x₁ ⟶ x₂) (g₀₂ : x₀ ⟶ x₂) (g₀₃ : x₀ ⟶ x₃) (g₁₃ : x₁ ⟶ x₃)
    (g₂₃ : x₂ ⟶ x₃) (a₀₁₂ a₀₁₃ a₀₂₃ : G.two x₀) (a₁₂₃ : G.two x₁) (h₀₁₂ : g₀₁ ≫ g₁₂ ≫ inv g₀₂ = dd a₀₁₂)
    (h₀₁₃ : g₀₁ ≫ g₁₃ ≫ inv g₀₃ = dd a₀₁₃) (h₀₂₃ : g₀₂ ≫ g₂₃ ≫ inv g₀₃ = dd a₀₂₃) (h₁₂₃ : g₁₂ ≫ g₂₃ ≫ inv g₁₃ = dd a₁₂₃) :
    dd (a₀₁₃⁻¹ * a₀₂₃ * a₀₁₂) = dd (G.tw (inv g₀₁) a₁₂₃) := by
  simp [← h₀₁₂, ← h₀₁₃, ← h₀₂₃, ← h₁₂₃]

end Local

/-! ## The faces of a triangle and a tetrahedron -/

/-- The four levels and the injective maps between them that a descent datum uses. -/
structure Faces (J : Type u') [Category.{v'} J] where
  /-- The four levels. -/
  (o₀ o₁ o₂ o₃ : J)
  /-- The vertices of the edge. -/
  (v₀ v₁ : o₀ ⟶ o₁)
  /-- The edges of the triangle. -/
  (e₀₁ e₀₂ e₁₂ : o₁ ⟶ o₂)
  /-- The faces of the tetrahedron. -/
  (t₀₁₂ t₀₁₃ t₀₂₃ t₁₂₃ : o₂ ⟶ o₃)
  h₀ : v₀ ≫ e₀₂ = v₀ ≫ e₀₁
  h₁ : v₀ ≫ e₁₂ = v₁ ≫ e₀₁
  h₂ : v₁ ≫ e₁₂ = v₁ ≫ e₀₂
  k₀₁ : e₀₁ ≫ t₀₁₃ = e₀₁ ≫ t₀₁₂
  k₀₂ : e₀₁ ≫ t₀₂₃ = e₀₂ ≫ t₀₁₂
  k₁₂ : e₀₁ ≫ t₁₂₃ = e₁₂ ≫ t₀₁₂
  k₀₃ : e₀₂ ≫ t₀₂₃ = e₀₂ ≫ t₀₁₃
  k₁₃ : e₀₂ ≫ t₁₂₃ = e₁₂ ≫ t₀₁₃
  k₂₃ : e₁₂ ≫ t₁₂₃ = e₁₂ ≫ t₀₂₃

section Diagram

variable {J : Type u'} [Category.{v'} J]

/-! ## Images of objects and morphisms under a map of levels -/

section Images

variable (G : J ⥤ CrossedGroupoid.{u, v, w}) {o i j k : J}

/-- The image `x_p` of an object. -/
def pt (p : o ⟶ j) (x : (G.obj o).Ob) : (G.obj j).Ob := Hom.ob (G.map p) x

theorem ob_pt (p : o ⟶ j) (α : j ⟶ k) (r : o ⟶ k) (h : p ≫ α = r) (x : (G.obj o).Ob) : Hom.ob (G.map α) (pt G p x) = pt G r x := by
  subst h; exact (congrArg (fun Θ => Hom.ob Θ x) (G.map_comp p α)).symm

variable {G} {x y z : (G.obj o).Ob}

/-- The image of a 1-morphism between images of objects. -/
def ar (α : j ⟶ k) {p q : o ⟶ j} {p' q' : o ⟶ k} (hp : p ≫ α = p') (hq : q ≫ α = q') (g : pt G p x ⟶ pt G q y) :
    pt G p' x ⟶ pt G q' y := Hom.arr (G.map α) (ob_pt G p α p' hp x) (ob_pt G q α q' hq y) g

/-- The image of a 2-morphism at an image of an object. -/
def ce (α : j ⟶ k) {p : o ⟶ j} {p' : o ⟶ k} (hp : p ≫ α = p') : (G.obj j).two (pt G p x) →* (G.obj k).two (pt G p' x) :=
  Hom.cel (G.map α) (ob_pt G p α p' hp x)

/-- The image `f_p` of a 1-morphism. -/
def vert (p : o ⟶ j) (f : x ⟶ y) : pt G p x ⟶ pt G p y := Hom.arr (G.map p) rfl rfl f

/-- The image `v_p` of a 2-morphism. -/
def vtwo (p : o ⟶ j) : (G.obj o).two x →* (G.obj j).two (pt G p x) := Hom.cel (G.map p) rfl

section
variable (α : j ⟶ k) {p q r : o ⟶ j} {p' q' r' : o ⟶ k} (hp : p ≫ α = p') (hq : q ≫ α = q') (hr : r ≫ α = r')

@[simp] theorem ar_comp (f : pt G p x ⟶ pt G q y) (g : pt G q y ⟶ pt G r z) : ar α hp hr (f ≫ g) = ar α hp hq f ≫ ar α hq hr g :=
  Hom.arr_comp _ _ _ _ _ _

@[simp] theorem ar_inv (f : pt G p x ⟶ pt G q y) : ar α hq hp (inv f) = inv (ar α hp hq f) := Hom.arr_inv _ _ _ _

@[simp] theorem ar_dd (a : (G.obj j).two (pt G p x)) : ar α hp hp (dd a) = dd (ce α hp a) := Hom.arr_dd _ _ _

@[simp] theorem ce_tw (g : pt G p x ⟶ pt G q y) (a : (G.obj j).two (pt G p x)) :
    ce α hq ((G.obj j).tw g a) = (G.obj k).tw (ar α hp hq g) (ce α hp a) := Hom.cel_tw _ _ _ _ _

theorem ar_ar (β : i ⟶ j) (γ : i ⟶ k) (h : β ≫ α = γ) {s t : o ⟶ i} (hs : s ≫ β = p) (ht : t ≫ β = q) (ks : s ≫ γ = p') (kt : t ≫ γ = q')
    (g : pt G s x ⟶ pt G t y) : ar α hp hq (ar β hs ht g) = ar γ ks kt g :=
  Hom.arr_arr _ _ _ _ (by rw [← G.map_comp, h]) _ _ _ _ g

theorem ce_ce (β : i ⟶ j) (γ : i ⟶ k) (h : β ≫ α = γ) {s : o ⟶ i} (hs : s ≫ β = p) (ks : s ≫ γ = p')
    (a : (G.obj i).two (pt G s x)) : ce α hp (ce β hs a) = ce γ ks a :=
  Hom.cel_cel _ _ _ (by rw [← G.map_comp, h]) _ _ a

@[simp] theorem ar_vert (f : x ⟶ y) : ar α hp hp (vert p f) = vert p' f :=
  Hom.arr_arr _ _ _ _ (by rw [← G.map_comp, hp]) _ _ _ _ f

@[simp] theorem ce_vtwo (a : (G.obj o).two x) : ce α hp (vtwo p a) = vtwo p' a :=
  Hom.cel_cel _ _ _ (by rw [← G.map_comp, hp]) _ _ a

theorem ce_vtwo_inv (a : (G.obj o).two x) : ce α hp (vtwo p a)⁻¹ = (vtwo p' a)⁻¹ := by rw [map_inv, ce_vtwo]

@[simp] theorem vert_id : vert p (𝟙 x) = 𝟙 (pt G p x) := Hom.arr_id _ _

@[simp] theorem vert_comp (f : x ⟶ y) (g : y ⟶ z) : vert p (f ≫ g) = vert p f ≫ vert p g := Hom.arr_comp _ _ _ _ _ _

@[simp] theorem vert_inv (f : x ⟶ y) : vert p (inv f) = inv (vert p f) := Hom.arr_inv _ _ _ _

@[simp] theorem vert_dd (a : (G.obj o).two x) : vert p (dd a) = dd (vtwo p a) := Hom.arr_dd _ _ _

theorem ar_gaugeOne {x' y' : (G.obj o).Ob} (f₀ : pt G p x ⟶ pt G p x') (f₁ : pt G q y ⟶ pt G q y') (g : pt G p x ⟶ pt G q y)
    (c : (G.obj j).two (pt G p x)) :
    ar α hp hq (gaugeOne f₀ f₁ g c) = gaugeOne (ar α hp hp f₀) (ar α hq hq f₁) (ar α hp hq g) (ce α hp c) := by
  simp only [gaugeOne, Groupoid.inv_eq_inv]
  rw [ar_comp α hp hp hq, ar_comp α hp hp hq, ar_comp α hp hq hq, ar_inv, ar_dd]

theorem ce_gaugeTwo {x' : (G.obj o).Ob} (f₀ : pt G p x ⟶ pt G p x') (g : pt G p x ⟶ pt G q y) (c₀₁ c₀₂ : (G.obj j).two (pt G p x))
    (c₁₂ : (G.obj j).two (pt G q y)) (a : (G.obj j).two (pt G p x)) :
    ce α hp (gaugeTwo f₀ g c₀₁ c₀₂ c₁₂ a) =
      gaugeTwo (ar α hp hp f₀) (ar α hp hq g) (ce α hp c₀₁) (ce α hp c₀₂) (ce α hq c₁₂) (ce α hp a) := by
  simp only [gaugeTwo, Groupoid.inv_eq_inv]
  have h : ce α hp (c₀₂⁻¹ * a * (G.obj j).tw (inv g) c₁₂ * c₀₁) =
      (ce α hp c₀₂)⁻¹ * ce α hp a * (G.obj k).tw (inv (ar α hp hq g)) (ce α hq c₁₂) * ce α hp c₀₁ := by
    rw [map_mul, map_mul, map_mul, map_inv, ce_tw α hq hp, ar_inv]
  rw [ce_tw α hp hp, h]

end

end Images

/-! ## Descent data -/

variable (F : Faces J) (G : J ⥤ CrossedGroupoid.{u, v, w})

namespace Faces

/-- The vertices of the triangle. -/
abbrev p₀ : F.o₀ ⟶ F.o₂ := F.v₀ ≫ F.e₀₁
/-- The vertices of the triangle. -/
abbrev p₁ : F.o₀ ⟶ F.o₂ := F.v₁ ≫ F.e₀₁
/-- The vertices of the triangle. -/
abbrev p₂ : F.o₀ ⟶ F.o₂ := F.v₁ ≫ F.e₀₂
/-- The vertices of the tetrahedron. -/
abbrev q₀ : F.o₀ ⟶ F.o₃ := F.p₀ ≫ F.t₀₁₂
/-- The vertices of the tetrahedron. -/
abbrev q₁ : F.o₀ ⟶ F.o₃ := F.p₁ ≫ F.t₀₁₂
/-- The vertices of the tetrahedron. -/
abbrev q₂ : F.o₀ ⟶ F.o₃ := F.p₂ ≫ F.t₀₁₂
/-- The vertices of the tetrahedron. -/
abbrev q₃ : F.o₀ ⟶ F.o₃ := F.p₂ ≫ F.t₀₁₃

theorem p₀_013 : F.p₀ ≫ F.t₀₁₃ = F.q₀ := by simp only [Category.assoc, F.k₀₁]
theorem p₀_023 : F.p₀ ≫ F.t₀₂₃ = F.q₀ := by rw [p₀, Category.assoc, F.k₀₂, ← Category.assoc, F.h₀]
theorem p₀_123 : F.p₀ ≫ F.t₁₂₃ = F.q₁ := by rw [p₀, Category.assoc, F.k₁₂, ← Category.assoc, F.h₁]
theorem p₁_013 : F.p₁ ≫ F.t₀₁₃ = F.q₁ := by simp only [Category.assoc, F.k₀₁]
theorem p₁_023 : F.p₁ ≫ F.t₀₂₃ = F.q₂ := by simp only [Category.assoc, F.k₀₂]
theorem p₁_123 : F.p₁ ≫ F.t₁₂₃ = F.q₂ := by rw [p₁, Category.assoc, F.k₁₂, ← Category.assoc, F.h₂]
theorem p₂_023 : F.p₂ ≫ F.t₀₂₃ = F.q₃ := by simp only [Category.assoc, F.k₀₃]
theorem p₂_123 : F.p₂ ≫ F.t₁₂₃ = F.q₃ := by rw [p₂, Category.assoc, F.k₁₃, ← Category.assoc, F.h₂]

end Faces

variable {F G} in
/-- The edges `g₀₁`, `g₁₂`, `g₀₂` of the triangle. -/
abbrev g₀₁ {x y : (G.obj F.o₀).Ob} (g : pt G F.v₀ x ⟶ pt G F.v₁ y) : pt G F.p₀ x ⟶ pt G F.p₁ y := ar F.e₀₁ rfl rfl g

variable {F G} in
@[inherit_doc g₀₁]
abbrev g₁₂ {x y : (G.obj F.o₀).Ob} (g : pt G F.v₀ x ⟶ pt G F.v₁ y) : pt G F.p₁ x ⟶ pt G F.p₂ y := ar F.e₁₂ F.h₁ F.h₂ g

variable {F G} in
@[inherit_doc g₀₁]
abbrev g₀₂ {x y : (G.obj F.o₀).Ob} (g : pt G F.v₀ x ⟶ pt G F.v₁ y) : pt G F.p₀ x ⟶ pt G F.p₂ y := ar F.e₀₂ F.h₀ rfl g

variable {F G} in
/-- The faces `a₀₁₂`, `a₀₁₃`, `a₀₂₃`, `a₁₂₃` of the tetrahedron. -/
abbrev a₀₁₂ {x : (G.obj F.o₀).Ob} (a : (G.obj F.o₂).two (pt G F.p₀ x)) : (G.obj F.o₃).two (pt G F.q₀ x) := ce F.t₀₁₂ rfl a

variable {F G} in
@[inherit_doc a₀₁₂]
abbrev a₀₁₃ {x : (G.obj F.o₀).Ob} (a : (G.obj F.o₂).two (pt G F.p₀ x)) : (G.obj F.o₃).two (pt G F.q₀ x) := ce F.t₀₁₃ F.p₀_013 a

variable {F G} in
@[inherit_doc a₀₁₂]
abbrev a₀₂₃ {x : (G.obj F.o₀).Ob} (a : (G.obj F.o₂).two (pt G F.p₀ x)) : (G.obj F.o₃).two (pt G F.q₀ x) := ce F.t₀₂₃ F.p₀_023 a

variable {F G} in
@[inherit_doc a₀₁₂]
abbrev a₁₂₃ {x : (G.obj F.o₀).Ob} (a : (G.obj F.o₂).two (pt G F.p₀ x)) : (G.obj F.o₃).two (pt G F.q₁ x) := ce F.t₁₂₃ F.p₀_123 a

/-- **A combinatorial descent datum** `(x, g, a)`. -/
@[ext]
structure Descent where
  x : (G.obj F.o₀).Ob
  g : pt G F.v₀ x ⟶ pt G F.v₁ x
  a : (G.obj F.o₂).two (pt G F.p₀ x)
  /-- `g₀₂⁻¹ ∘ g₁₂ ∘ g₀₁ = D(a)`. -/
  boundary : g₀₁ g ≫ g₁₂ g ≫ inv (g₀₂ g) = dd a
  /-- `a₀₁₃⁻¹ a₀₂₃ a₀₁₂ = Ad(g₀₁⁻¹)(a₁₂₃)`. -/
  cocycle : (a₀₁₃ a)⁻¹ * a₀₂₃ a * a₀₁₂ a = (G.obj F.o₃).tw (inv (ar F.t₀₁₂ rfl rfl (g₀₁ g))) (a₁₂₃ a)

variable {F G}

/-- The first condition on a gauge transformation. -/
def gOne {x x' : (G.obj F.o₀).Ob} (g : pt G F.v₀ x ⟶ pt G F.v₁ x) (f : x ⟶ x') (c : (G.obj F.o₁).two (pt G F.v₀ x)) :
    pt G F.v₀ x' ⟶ pt G F.v₁ x' := gaugeOne (vert F.v₀ f) (vert F.v₁ f) g c

/-- The second condition on a gauge transformation. -/
def gTwo {x x' : (G.obj F.o₀).Ob} (g : pt G F.v₀ x ⟶ pt G F.v₁ x) (a : (G.obj F.o₂).two (pt G F.p₀ x)) (f : x ⟶ x')
    (c : (G.obj F.o₁).two (pt G F.v₀ x)) : (G.obj F.o₂).two (pt G F.p₀ x') :=
  gaugeTwo (vert F.p₀ f) (g₀₁ g) (ce F.e₀₁ rfl c) (ce F.e₀₂ F.h₀ c) (ce F.e₁₂ F.h₁ c) a

/-- **A gauge transformation** `(f, c)` from `d` to `d'`: `g' = f₍₁₎ ∘ g ∘ D(c) ∘ f₍₀₎⁻¹` and
`a' = Ad(f₍₀₎)(c₀₂⁻¹ a Ad(g₀₁⁻¹)(c₁₂) c₀₁)`. -/
def IsGauge (d d' : Descent F G) (f : d.x ⟶ d'.x) (c : (G.obj F.o₁).two (pt G F.v₀ d.x)) : Prop :=
  d'.g = gOne d.g f c ∧ d'.a = gTwo d.g d.a f c

/-- The image of `gOne` on an edge. -/
theorem ar_gOne {j : J} (α : F.o₁ ⟶ j) {p q : F.o₀ ⟶ j} (hp : F.v₀ ≫ α = p) (hq : F.v₁ ≫ α = q) {x x' : (G.obj F.o₀).Ob}
    (g : pt G F.v₀ x ⟶ pt G F.v₁ x) (f : x ⟶ x') (c : (G.obj F.o₁).two (pt G F.v₀ x)) :
    ar α hp hq (gOne g f c) = gaugeOne (vert p f) (vert q f) (ar α hp hq g) (ce α hp c) := by
  rw [gOne, ar_gaugeOne, ar_vert, ar_vert]

/-- The image of `gTwo` on a triangle. -/
theorem ce_gTwo {j : J} (β : F.o₂ ⟶ j) {p q : F.o₀ ⟶ j} (hp : F.p₀ ≫ β = p) (hq : F.p₁ ≫ β = q) (γ₀₁ γ₀₂ γ₁₂ : F.o₁ ⟶ j)
    (h₀₁ : F.e₀₁ ≫ β = γ₀₁) (h₀₂ : F.e₀₂ ≫ β = γ₀₂) (h₁₂ : F.e₁₂ ≫ β = γ₁₂) (k₀ : F.v₀ ≫ γ₀₁ = p) (k₁ : F.v₁ ≫ γ₀₁ = q)
    (k₀' : F.v₀ ≫ γ₀₂ = p) (k₁' : F.v₀ ≫ γ₁₂ = q) {x x' : (G.obj F.o₀).Ob} (g : pt G F.v₀ x ⟶ pt G F.v₁ x)
    (a : (G.obj F.o₂).two (pt G F.p₀ x)) (f : x ⟶ x') (c : (G.obj F.o₁).two (pt G F.v₀ x)) :
    ce β hp (gTwo g a f c) =
      gaugeTwo (vert p f) (ar γ₀₁ k₀ k₁ g) (ce γ₀₁ k₀ c) (ce γ₀₂ k₀' c) (ce γ₁₂ k₁' c) (ce β hp a) := by
  rw [gTwo, ce_gaugeTwo β hp hq, ar_vert, ce_ce β hp F.e₀₁ γ₀₁ h₀₁ rfl k₀, ce_ce β hp F.e₀₂ γ₀₂ h₀₂ F.h₀ k₀',
    ce_ce β hq F.e₁₂ γ₁₂ h₁₂ F.h₁ k₁', ar_ar β hp hq F.e₀₁ γ₀₁ h₀₁ rfl rfl k₀ k₁]

/-- The boundary condition of the image. -/
theorem boundary_gauge {x x' : (G.obj F.o₀).Ob} (g : pt G F.v₀ x ⟶ pt G F.v₁ x) (a : (G.obj F.o₂).two (pt G F.p₀ x))
    (h : g₀₁ g ≫ g₁₂ g ≫ inv (g₀₂ g) = dd a) (f : x ⟶ x') (c : (G.obj F.o₁).two (pt G F.v₀ x)) :
    g₀₁ (gOne g f c) ≫ g₁₂ (gOne g f c) ≫ inv (g₀₂ (gOne g f c)) = dd (gTwo g a f c) := by
  rw [g₀₁, g₁₂, g₀₂, ar_gOne, ar_gOne, ar_gOne]
  exact gauge_boundary _ _ _ _ _ _ _ _ _ _ h

namespace Faces

variable (F)

theorem r₀₁ : F.v₀ ≫ F.e₀₁ ≫ F.t₀₁₂ = F.q₀ := (Category.assoc _ _ _).symm
theorem r₀₁' : F.v₁ ≫ F.e₀₁ ≫ F.t₀₁₂ = F.q₁ := (Category.assoc _ _ _).symm
theorem r₀₂ : F.v₀ ≫ F.e₀₂ ≫ F.t₀₁₂ = F.q₀ := by rw [← Category.assoc, F.h₀]
theorem r₀₂' : F.v₁ ≫ F.e₀₂ ≫ F.t₀₁₂ = F.q₂ := (Category.assoc _ _ _).symm
theorem r₁₂ : F.v₀ ≫ F.e₁₂ ≫ F.t₀₁₂ = F.q₁ := by rw [← Category.assoc, F.h₁]
theorem r₁₂' : F.v₁ ≫ F.e₁₂ ≫ F.t₀₁₂ = F.q₂ := by rw [← Category.assoc, F.h₂]
theorem r₀₃ : F.v₀ ≫ F.e₀₂ ≫ F.t₀₁₃ = F.q₀ := by rw [← Category.assoc, F.h₀, F.p₀_013]
theorem r₀₃' : F.v₁ ≫ F.e₀₂ ≫ F.t₀₁₃ = F.q₃ := (Category.assoc _ _ _).symm
theorem r₁₃ : F.v₀ ≫ F.e₁₂ ≫ F.t₀₁₃ = F.q₁ := by rw [← Category.assoc, F.h₁, F.p₁_013]
theorem r₁₃' : F.v₁ ≫ F.e₁₂ ≫ F.t₀₁₃ = F.q₃ := by rw [← Category.assoc, F.h₂]
theorem r₂₃ : F.v₀ ≫ F.e₁₂ ≫ F.t₀₂₃ = F.q₂ := by rw [← Category.assoc, F.h₁, F.p₁_023]
theorem r₂₃' : F.v₁ ≫ F.e₁₂ ≫ F.t₀₂₃ = F.q₃ := by rw [← Category.assoc, F.h₂, F.p₂_023]

end Faces

/-- The four boundary conditions in the tetrahedron. -/
theorem boundary₀₁₂ {x : (G.obj F.o₀).Ob} (g : pt G F.v₀ x ⟶ pt G F.v₁ x) (a : (G.obj F.o₂).two (pt G F.p₀ x))
    (h : g₀₁ g ≫ g₁₂ g ≫ inv (g₀₂ g) = dd a) :
    ar (F.e₀₁ ≫ F.t₀₁₂) F.r₀₁ F.r₀₁' g ≫ ar (F.e₁₂ ≫ F.t₀₁₂) F.r₁₂ F.r₁₂' g ≫ inv (ar (F.e₀₂ ≫ F.t₀₁₂) F.r₀₂ F.r₀₂' g) =
      dd (a₀₁₂ a) := by
  rw [← ar_ar F.t₀₁₂ rfl rfl F.e₀₁ _ rfl rfl rfl, ← ar_ar F.t₀₁₂ rfl rfl F.e₁₂ _ rfl F.h₁ F.h₂,
    ← ar_ar F.t₀₁₂ rfl rfl F.e₀₂ _ rfl F.h₀ rfl, ← ar_inv, ← ar_comp, ← ar_comp, h, ar_dd]

@[inherit_doc boundary₀₁₂]
theorem boundary₀₁₃ {x : (G.obj F.o₀).Ob} (g : pt G F.v₀ x ⟶ pt G F.v₁ x) (a : (G.obj F.o₂).two (pt G F.p₀ x))
    (h : g₀₁ g ≫ g₁₂ g ≫ inv (g₀₂ g) = dd a) :
    ar (F.e₀₁ ≫ F.t₀₁₂) F.r₀₁ F.r₀₁' g ≫ ar (F.e₁₂ ≫ F.t₀₁₃) F.r₁₃ F.r₁₃' g ≫ inv (ar (F.e₀₂ ≫ F.t₀₁₃) F.r₀₃ F.r₀₃' g) =
      dd (a₀₁₃ a) := by
  rw [← ar_ar F.t₀₁₃ F.p₀_013 F.p₁_013 F.e₀₁ _ F.k₀₁ rfl rfl, ← ar_ar F.t₀₁₃ F.p₁_013 rfl F.e₁₂ _ rfl F.h₁ F.h₂,
    ← ar_ar F.t₀₁₃ F.p₀_013 rfl F.e₀₂ _ rfl F.h₀ rfl, ← ar_inv, ← ar_comp, ← ar_comp, h, ar_dd]

@[inherit_doc boundary₀₁₂]
theorem boundary₀₂₃ {x : (G.obj F.o₀).Ob} (g : pt G F.v₀ x ⟶ pt G F.v₁ x) (a : (G.obj F.o₂).two (pt G F.p₀ x))
    (h : g₀₁ g ≫ g₁₂ g ≫ inv (g₀₂ g) = dd a) :
    ar (F.e₀₂ ≫ F.t₀₁₂) F.r₀₂ F.r₀₂' g ≫ ar (F.e₁₂ ≫ F.t₀₂₃) F.r₂₃ F.r₂₃' g ≫ inv (ar (F.e₀₂ ≫ F.t₀₁₃) F.r₀₃ F.r₀₃' g) =
      dd (a₀₂₃ a) := by
  rw [← ar_ar F.t₀₂₃ F.p₀_023 F.p₁_023 F.e₀₁ _ F.k₀₂ rfl rfl, ← ar_ar F.t₀₂₃ F.p₁_023 F.p₂_023 F.e₁₂ _ rfl F.h₁ F.h₂,
    ← ar_ar F.t₀₂₃ F.p₀_023 F.p₂_023 F.e₀₂ _ F.k₀₃ F.h₀ rfl, ← ar_inv, ← ar_comp, ← ar_comp, h, ar_dd]

@[inherit_doc boundary₀₁₂]
theorem boundary₁₂₃ {x : (G.obj F.o₀).Ob} (g : pt G F.v₀ x ⟶ pt G F.v₁ x) (a : (G.obj F.o₂).two (pt G F.p₀ x))
    (h : g₀₁ g ≫ g₁₂ g ≫ inv (g₀₂ g) = dd a) :
    ar (F.e₁₂ ≫ F.t₀₁₂) F.r₁₂ F.r₁₂' g ≫ ar (F.e₁₂ ≫ F.t₀₂₃) F.r₂₃ F.r₂₃' g ≫ inv (ar (F.e₁₂ ≫ F.t₀₁₃) F.r₁₃ F.r₁₃' g) =
      dd (a₁₂₃ a) := by
  rw [← ar_ar F.t₁₂₃ F.p₀_123 F.p₁_123 F.e₀₁ _ F.k₁₂ rfl rfl, ← ar_ar F.t₁₂₃ F.p₁_123 F.p₂_123 F.e₁₂ _ F.k₂₃ F.h₁ F.h₂,
    ← ar_ar F.t₁₂₃ F.p₀_123 F.p₂_123 F.e₀₂ _ F.k₁₃ F.h₀ rfl, ← ar_inv, ← ar_comp, ← ar_comp, h, ar_dd]

/-- **Lemma 2.5**: a pair `(f, c)` that starts at the descent datum `d` carries it to a descent datum. -/
def transport (d : Descent F G) {x' : (G.obj F.o₀).Ob} (f : d.x ⟶ x') (c : (G.obj F.o₁).two (pt G F.v₀ d.x)) : Descent F G where
  x := x'
  g := gOne d.g f c
  a := gTwo d.g d.a f c
  boundary := boundary_gauge d.g d.a d.boundary f c
  cocycle := by
    have hc := d.cocycle
    rw [a₀₁₂, a₀₁₃, a₀₂₃, a₁₂₃,
      ce_gTwo F.t₀₁₃ F.p₀_013 F.p₁_013 _ _ _ F.k₀₁ rfl rfl F.r₀₁ F.r₀₁' F.r₀₃ F.r₁₃,
      ce_gTwo F.t₀₂₃ F.p₀_023 F.p₁_023 _ _ _ F.k₀₂ F.k₀₃ rfl F.r₀₂ F.r₀₂' F.r₀₃ F.r₂₃,
      ce_gTwo F.t₀₁₂ rfl rfl _ _ _ rfl rfl rfl F.r₀₁ F.r₀₁' F.r₀₂ F.r₁₂,
      ce_gTwo F.t₁₂₃ F.p₀_123 F.p₁_123 _ _ _ F.k₁₂ F.k₁₃ F.k₂₃ F.r₁₂ F.r₁₂' F.r₁₃ F.r₂₃,
      ar_ar F.t₀₁₂ rfl rfl F.e₀₁ _ rfl rfl rfl F.r₀₁ F.r₀₁', ar_gOne]
    rw [ar_ar F.t₀₁₂ rfl rfl F.e₀₁ _ rfl rfl rfl F.r₀₁ F.r₀₁'] at hc
    exact gauge_cocycle _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ (boundary₀₁₂ d.g d.a d.boundary) hc

theorem isGauge_transport (d : Descent F G) {x' : (G.obj F.o₀).Ob} (f : d.x ⟶ x') (c : (G.obj F.o₁).two (pt G F.v₀ d.x)) :
    IsGauge d (transport d f c) f c := ⟨rfl, rfl⟩

/-- **Lemma 2.5**, as in the source: given a partial gauge transformation to `(x', g')`, there is exactly one `a'`. -/
theorem existsUnique_transport (d : Descent F G) {x' : (G.obj F.o₀).Ob} (g' : pt G F.v₀ x' ⟶ pt G F.v₁ x') (f : d.x ⟶ x')
    (c : (G.obj F.o₁).two (pt G F.v₀ d.x)) (h : g' = gOne d.g f c) :
    ∃! a' : (G.obj F.o₂).two (pt G F.p₀ x'), ∃ d' : Descent F G, ∃ e : d'.x = x', HEq d'.g g' ∧ HEq d'.a a' ∧ IsGauge d d' (f ≫ eqToHom e.symm) c := by
  subst h
  refine ⟨gTwo d.g d.a f c, ⟨transport d f c, rfl, HEq.rfl, HEq.rfl, ?_⟩, ?_⟩
  · rw [eqToHom_refl, Category.comp_id]; exact isGauge_transport d f c
  · rintro a' ⟨d', rfl, -, h2, h3⟩
    rw [eqToHom_refl, Category.comp_id] at h3
    exact (eq_of_heq h2).symm.trans h3.2

/-- Gauge equivalence. -/
def GaugeEquiv (d d' : Descent F G) : Prop := ∃ f c, IsGauge d d' f c

theorem IsGauge.refl (d : Descent F G) : IsGauge d d (𝟙 _) 1 := by
  refine ⟨?_, ?_⟩
  · rw [gOne, vert_id, vert_id, gaugeOne_id]
  · rw [gTwo, vert_id, map_one, map_one, map_one, gaugeTwo_id]

/-- Two gauge transformations in a row. -/
theorem IsGauge.trans {d d' d'' : Descent F G} {f : d.x ⟶ d'.x} {c : (G.obj F.o₁).two (pt G F.v₀ d.x)} {f' : d'.x ⟶ d''.x}
    {c' : (G.obj F.o₁).two (pt G F.v₀ d'.x)} (h : IsGauge d d' f c) (h' : IsGauge d' d'' f' c') :
    IsGauge d d'' (f ≫ f') (c * (G.obj F.o₁).tw (inv (vert F.v₀ f)) c') := by
  obtain ⟨h1, h2⟩ := h
  obtain ⟨h1', h2'⟩ := h'
  refine ⟨?_, ?_⟩
  · rw [h1', h1, gOne, gOne, gOne, gaugeOne_gaugeOne, vert_comp, vert_comp]
  · rw [h2', h2, h1]
    simp only [gOne, gTwo, ar_gaugeOne, ar_vert, gaugeTwo_gaugeTwo, vert_comp, map_mul]
    rw [ce_tw F.e₀₁ rfl rfl, ce_tw F.e₀₂ F.h₀ F.h₀, ce_tw F.e₁₂ F.h₁ F.h₁]
    simp only [ar_inv, ar_vert]

/-- The inverse of a gauge transformation. -/
theorem IsGauge.symm {d d' : Descent F G} {f : d.x ⟶ d'.x} {c : (G.obj F.o₁).two (pt G F.v₀ d.x)} (h : IsGauge d d' f c) :
    IsGauge d' d (inv f) ((G.obj F.o₁).tw (vert F.v₀ f) c⁻¹) := by
  have h' := h.trans (isGauge_transport d' (inv f) ((G.obj F.o₁).tw (vert F.v₀ f) c⁻¹))
  rw [IsIso.hom_inv_id, tw_inv_tw, mul_inv_cancel] at h'
  have k := IsGauge.refl d
  exact ⟨k.1.trans h'.1.symm, k.2.trans h'.2.symm⟩

/-- **Proposition 1.7**: gauge equivalence is an equivalence relation.

Cited result: arxiv-1109.1919v3#proposition:1.7 -/
theorem gauge_equivalence : Equivalence (GaugeEquiv (F := F) (G := G)) :=
  ⟨fun d => ⟨_, _, IsGauge.refl d⟩, fun ⟨_, _, h⟩ => ⟨_, _, h.symm⟩, fun ⟨_, _, h⟩ ⟨_, _, h'⟩ => ⟨_, _, h.trans h'⟩⟩

/-- Changing `f` by a 2-morphism. -/
theorem IsGauge.homotopy {d d' : Descent F G} {f : d.x ⟶ d'.x} {c : (G.obj F.o₁).two (pt G F.v₀ d.x)} (h : IsGauge d d' f c)
    (v : (G.obj F.o₀).two d.x) :
    IsGauge d d' (dd v ≫ f) ((G.obj F.o₁).tw (inv d.g) (vtwo F.v₁ v)⁻¹ * c * vtwo F.v₀ v) := by
  refine ⟨?_, ?_⟩
  · rw [h.1, gOne, gOne, vert_comp, vert_comp, vert_dd, vert_dd, gaugeOne_homotopy]
  · rw [h.2, gTwo, gTwo, vert_comp, vert_dd]
    simp only [map_mul, ce_vtwo]
    rw [ce_tw F.e₀₁ rfl rfl, ce_tw F.e₀₂ rfl F.h₀, ce_tw F.e₁₂ F.h₂ F.h₁]
    rw [ar_inv, ar_inv, ar_inv, ce_vtwo_inv, ce_vtwo_inv, ce_vtwo_inv]
    exact (gaugeTwo_homotopy _ _ _ _ _ _ _ _ _ (vtwo F.p₂ v) _ d.boundary).symm

end Diagram

end CrossedGroupoid

end MathlibExt
