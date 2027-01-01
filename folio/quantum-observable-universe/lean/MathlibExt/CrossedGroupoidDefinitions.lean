import MathlibExt.CrossedGroupoidEquivalence

/-!
# The definitions of crossed groupoids and descent data, in the words of the source

`CrossedGroupoid`, `CrossedGroupoid.Hom` and `Descent` are structures. The theorems below spell out
what they contain, condition by condition, as Yekutieli states it.

* `crossedGroupoid_laws`: the twisting is an action of `G₁` on `G₂`; the feedback carries it to the
  adjoint action of `G₁`; and the twisting by `D(a)` is conjugation by `a`.
* `hom_laws`: a morphism is a functor on 1-morphisms and a homomorphism on 2-morphisms that respects
  the twistings and the feedbacks.
* `exists_descent_iff`: `(x, g, a)` is a descent datum exactly when the two cocycle conditions hold.

The source composes from right to left. So its `g ∘ h ∘ g⁻¹` is `inv g ≫ h ≫ g`.

-- Ref: [yekutieli2014-descent] A. Yekutieli, *Combinatorial descent data for gerbes*, Section 1
-/

set_option autoImplicit false

open CategoryTheory

namespace MathlibExt.CrossedGroupoid

universe u v w

/-- **Yekutieli, the definition of a crossed groupoid.** The twisting is an action of the groupoid
`G₁` on the groups `G₂(x)`. (i) The feedback is equivariant: `D(Ad(g)(a)) = g ∘ D(a) ∘ g⁻¹`.
(ii) `Ad(D(a))` is the conjugation by `a`, as an automorphism of `G₂(x)`.

Cited result: arxiv-1109.1919v3#definition:1.2 -/
theorem crossedGroupoid_laws (G : CrossedGroupoid.{u, v, w}) :
    (∀ x : G.Ob, G.tw (𝟙 x) = MulEquiv.refl (G.two x)) ∧
    (∀ {x y z : G.Ob} (g : x ⟶ y) (h : y ⟶ z), G.tw (g ≫ h) = (G.tw g).trans (G.tw h)) ∧
    (∀ {x y : G.Ob} (g : x ⟶ y) (a : G.two x), dd (G.tw g a) = inv g ≫ dd a ≫ g) ∧
    ∀ (x : G.Ob) (a : G.two x), G.tw (dd a) = MulAut.conj a :=
  ⟨fun x => MulEquiv.ext (G.tw_id x), fun g h => MulEquiv.ext (G.tw_comp g h), dd_tw,
    fun _ a => MulEquiv.ext fun b => by rw [tw_dd, MulAut.conj_apply]⟩

/-- **Yekutieli, the definition of a morphism of crossed groupoids.** It is a functor on `G₁` and a
family of homomorphisms on `G₂` over the same map of objects, and it respects the twistings and the
feedbacks. Such morphisms are the morphisms of a category, with the composition on both parts.

Cited result: arxiv-1109.1919v3#definition:1.4 -/
theorem hom_laws {G H K : CrossedGroupoid.{u, v, w}} (Φ : G ⟶ H) (Ψ : H ⟶ K) :
    (∀ {x y : G.Ob} (g : x ⟶ y) (a : G.two x),
      Hom.two Φ y (G.tw g a) = H.tw ((Hom.F Φ).map g) (Hom.two Φ x a)) ∧
    (∀ {x : G.Ob} (a : G.two x), (Hom.F Φ).map (dd a) = dd (Hom.two Φ x a)) ∧
    Hom.F (Φ ≫ Ψ) = Hom.F Φ ⋙ Hom.F Ψ ∧
    ∀ (x : G.Ob) (a : G.two x), Hom.two (Φ ≫ Ψ) x a = Hom.two Ψ _ (Hom.two Φ x a) :=
  ⟨Hom.two_tw Φ, Hom.map_dd Φ, rfl, fun _ _ => rfl⟩

/-- **Yekutieli, the definition of a combinatorial descent datum** in a cosimplicial crossed
groupoid `G`. Let `x` be an object of `G⁰`, `g : x₍₀₎ → x₍₁₎` a 1-morphism of `G¹` and `a` a
2-morphism of `G²` at `x₍₀₎`. Then `(x, g, a)` is a descent datum if and only if

* (i) `g₀₂⁻¹ ∘ g₁₂ ∘ g₀₁ = D(a)` on the triangle, and
* (ii) `a₀₁₃⁻¹ a₀₂₃ a₀₁₂ = Ad(g₀₁⁻¹)(a₁₂₃)` on the tetrahedron.

Cited result: arxiv-1109.1919v3#definition:1.5 -/
theorem exists_descent_iff (G : SimplexCategory ⥤ CrossedGroupoid.{u, v, w})
    (x : (G.obj simplexFaces.o₀).Ob) (g : pt G simplexFaces.v₀ x ⟶ pt G simplexFaces.v₁ x)
    (a : (G.obj simplexFaces.o₂).two (pt G simplexFaces.p₀ x)) :
    (∃ d : Descent simplexFaces G, d.x = x ∧ HEq d.g g ∧ HEq d.a a) ↔
      g₀₁ g ≫ g₁₂ g ≫ inv (g₀₂ g) = dd a ∧
      (a₀₁₃ a)⁻¹ * a₀₂₃ a * a₀₁₂ a =
        (G.obj simplexFaces.o₃).tw (inv (ar simplexFaces.t₀₁₂ rfl rfl (g₀₁ g))) (a₁₂₃ a) := by
  constructor
  · rintro ⟨⟨x', g', a', h, h'⟩, hx, hg, ha⟩
    subst hx
    obtain rfl := eq_of_heq hg
    obtain rfl := eq_of_heq ha
    exact ⟨h, h'⟩
  · exact fun h => ⟨⟨x, g, a, h.1, h.2⟩, rfl, HEq.rfl, HEq.rfl⟩

end MathlibExt.CrossedGroupoid
