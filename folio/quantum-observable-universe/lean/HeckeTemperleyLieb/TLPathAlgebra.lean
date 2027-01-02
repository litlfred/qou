import HeckeTemperleyLieb.TLPathProduct
import HeckeTemperleyLieb.TLGluedRibbon
import MathlibExt.CategoryTheory.Monoidal.PresheafAlgebra

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The closed paths of a graph as a presheaf with a product

Let `w a x = μ x / μ a` be the edge weights of an eigenvector of a finite graph on which the
negligible elements act by zero, and let `v` be a vertex. The closed functions fixed by the
idempotent of an object `X` of the Temperley–Lieb category form a `K`-module `Φ X`.

* `elems`: this module;
* `pathLin`: it is a `K`-linear presheaf on the Temperley–Lieb category `TLMonObj T hε`;
* `pathAlg`: cutting closed paths is a natural, associative and unital product.

So an object that represents `Φ` is an algebra (`PresheafAlgebra.Rep.monObj`): the internal
endomorphisms of the vertex `v` in the module category of the graph.

-- Ref: [kirillov-ostrik2002] https://arxiv.org/abs/math/0101219, §6
-- Ref: [ostrik2003] https://arxiv.org/abs/math/0111139, §3
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLPathPresheaf

open CategoryTheory MonoidalCategory Finset
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.MathlibExt.TemperleyLiebPath
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLGluedMonoidal QOU.HeckeTemperleyLieb.TLGluedBraided

variable {K : Type*} [CommRing K] {V : Type*} [Fintype V] [DecidableEq V] {A : V → V → Prop}
  [DecidableRel A] {w : V → V → K} {δ ε : K} {T : MarkovTower δ ε} (H : GraphAction T A w)
  (hε : δ * ε = 1) (v : V)

/-- The functions on the paths from `u` to `v` that are fixed by the idempotent of `X`. -/
def segs (u v : V) (X : TLMonObj T hε) : Submodule K (IPath A → K) where
  carrier := {l | Seg u v (X.X.a + 1) l ∧ gMap H hε X.p l = l}
  add_mem' := fun ha hb => ⟨closed_add ha.1 hb.1, by rw [map_add, ha.2, hb.2]⟩
  zero_mem' := ⟨closed_zero, map_zero _⟩
  smul_mem' := fun c _ h => ⟨closed_smul c h.1, by rw [map_smul, h.2]⟩

theorem gMap_mem {u : V} {X Y : TLMonObj T hε} (f : X ⟶ Y) {l : IPath A → K}
    (hl : l ∈ segs H hε u v Y) : gMap H hε f.f l ∈ segs H hε u v X :=
  ⟨closed_gMap H hε v f.f hl.1, by rw [← gMap_comp, f.comm_left]⟩

/-- **The presheaf of functions on the paths from `u` to `v`**, `K`-linear on the
Temperley–Lieb category. -/
noncomputable def segLin (u v : V) : LinPresheaf K (TLMonObj T hε) where
  obj X := segs H hε u v X
  res f := (gMap H hε f.f).restrict fun _ hl => gMap_mem H hε v f hl
  res_id x := Subtype.ext x.2.2
  res_comp f g z := Subtype.ext (gMap_comp H hε f.f g.f z.1)
  res_add f g y := Subtype.ext (LinearMap.congr_fun (gMap_add H hε f.f g.f) y.1)
  res_smul c f y := Subtype.ext (LinearMap.congr_fun (gMap_smul H hε c f.f) y.1)

/-- The closed functions fixed by the idempotent of `X`. -/
abbrev elems (X : TLMonObj T hε) : Submodule K (IPath A → K) := segs H hε v v X

/-- The presheaf of closed functions. -/
noncomputable abbrev pathLin : LinPresheaf K (TLMonObj T hε) := segLin H hε v v

variable {μ : V → Kˣ} (hμ : ∀ a x, A a x → w a x = ((μ x * (μ a)⁻¹ : Kˣ) : K))

include hμ in
theorem prod_mem {u : V} {X Y : TLMonObj T hε} {l m : IPath A → K} (hl : l ∈ segs H hε u v X)
    (hm : m ∈ elems H hε v Y) : prod (X.X.a + 1) l m ∈ segs H hε u v (X ⊗ Y) := by
  refine ⟨?_, ?_⟩
  · have := closed_prod hl.1 hm.1
    rwa [show X.X.a + 1 + (Y.X.a + 1) = (X ⊗ Y).X.a + 1 from ?_] at this
    show _ = X.X.a + Y.X.a + 1 + 1
    omega
  · exact (gMap_tensHom H hε hμ X.p Y.p hl.1 hm.1).trans (by rw [hl.2, hm.2])

/-- **Closed functions have a natural, associative and unital product.** -/
noncomputable def pathAlg : PresheafAlgebra (TLMonObj T hε) where
  obj X := elems H hε v X
  res f := (pathLin H hε v).res f
  res_id := (pathLin H hε v).res_id
  res_comp := (pathLin H hε v).res_comp
  mul {X Y} l m := ⟨prod (X.X.a + 1) l.1 m.1, prod_mem H hε v hμ l.2 m.2⟩
  one := ⟨eta K A v, closed_eta v, gMap_vacIdem H hε v⟩
  res_mul f g x y := Subtype.ext (gMap_tensHom H hε hμ f.f g.f x.2.1 y.2.1)
  assoc {X Y Z} x y z := Subtype.ext (by
    show gMap H hε (α_ X Y Z).hom.f (prod (X.X.a + 1) x.1 (prod (Y.X.a + 1) y.1 z.1)) =
      prod (X.X.a + Y.X.a + 1 + 1) (prod (X.X.a + 1) x.1 y.1) z.1
    rw [tlAssoc_hom_f, gMap_comp, gMap_eqToHom,
      show X.X.a + Y.X.a + 1 + 1 = X.X.a + 1 + (Y.X.a + 1) by omega, ← prod_assoc]
    have h := (prod_mem H hε v hμ (prod_mem H hε v hμ x.2 y.2) z.2).2
    have e : (X ⊗ Y).X.a + 1 = X.X.a + 1 + (Y.X.a + 1) := by
      show X.X.a + Y.X.a + 1 + 1 = _; omega
    rw [e] at h
    exact h)
  one_mul {X} x := Subtype.ext (by
    show gMap H hε (λ_ X).hom.f x.1 = prod 2 (eta K A v) x.1
    rw [tlLeftUnitor_hom_f, gMap_comp, x.2.2, gMap_uL H hε hμ _ x.2.1])
  mul_one {X} x := Subtype.ext (by
    show gMap H hε (ρ_ X).hom.f x.1 = prod (X.X.a + 1) x.1 (eta K A v)
    rw [tlRightUnitor_hom_f, gMap_comp, x.2.2, gMap_uR H hε _ x.2.1])

end QOU.HeckeTemperleyLieb.TLPathPresheaf
