import CompactQuantumMetrics.UniversesOverHopfAlgebras
import Mathlib.CategoryTheory.Limits.Shapes.IsTerminal
import QOU.BringsSurface.UniverseGaugeCategory
import QOU.MathlibExt.BringGenus.SymmetricFive
import QOU.MathlibExt.RiemannHurwitz.EqualGenus

/-!
# The Descartes theorem

A smooth projective curve over an algebraically closed field `k` of characteristic zero is given by its
function field. `SymmetricFiveCurve k` is a curve of genus 4 with a faithful action of `S₅`.

* `descartes_base_curve`: any two such curves are isomorphic, compatibly with `S₅`, in exactly one way;
  each has five homogeneous coordinates that satisfy Bring's equations, generate the function field and
  are permuted by `S₅`. So each of them is Bring's curve.
* `descartes`: the same, together with terminality. Let `𝒞` be a category whose objects have a base curve
  of this kind and whose morphisms lie over non-constant `S₅`-equivariant maps of base curves, and
  suppose that every `S₅`-equivariant isomorphism of base curves lifts to exactly one morphism. Then
  every object of `𝒞`, in particular the Bring QOU, is terminal.

* `descartes_universes`: the same for universes over `O_q(SU(2))`, without the hypothesis on lifts. Every
  equivariant map of base curves lifts to a morphism, uniquely up to conjugation by a point of the
  automorphism group of the fibre functor. So every object is terminal up to such conjugations, and none is
  terminal without them: for these universes the hypothesis of `descartes` on lifts fails.

A non-constant map `X → Y` of curves is a `k`-homomorphism from the function field of `Y` to that of `X`.
It is an isomorphism by the Riemann–Hurwitz formula (`RiemannRoch.bijective_of_genus_eq`).

-- Ref: [riera-rodriguez-1992] Riera, Rodríguez, The period matrix of Bring's curve, p. 3.
LaTeX label: `thm:descartes`
-/

set_option autoImplicit false

open Polynomial Equiv CategoryTheory RiemannRoch RiemannRoch.Hyperelliptic

universe u v w w'

namespace QOU.BringsSurface.DescartesTheorem

/-- A curve of genus 4 over `k` with a faithful action of `S₅`, given by its function field, a finite
separable extension of `k(x)`. -/
structure SymmetricFiveCurve (k : Type u) [Field k] where
  /-- The function field. -/
  K : Type v
  [field : Field K]
  [algebra : Algebra k K]
  [algebraPoly : Algebra k[X] K]
  [algebraRat : Algebra (RatFunc k) K]
  [tower₁ : IsScalarTower k[X] (RatFunc k) K]
  [tower₂ : IsScalarTower k k[X] K]
  [tower₃ : IsScalarTower k (RatFunc k) K]
  [finite : FiniteDimensional (RatFunc k) K]
  [separable : Algebra.IsSeparable (RatFunc k) K]
  /-- The genus is four. -/
  genus_eq : genus k K = 4
  /-- The action of `S₅`. -/
  ρ : Perm (Fin 5) →* (K ≃ₐ[k] K)
  /-- The action is faithful. -/
  faithful : Function.Injective ρ

namespace SymmetricFiveCurve

attribute [instance] field algebra algebraPoly algebraRat tower₁ tower₂ tower₃ finite separable

variable {k : Type u} [Field k]

/-- A non-constant equivariant map of curves `X → Y`. -/
structure Map (X Y : SymmetricFiveCurve.{u, v} k) where
  /-- The map on function fields. -/
  hom : Y.K →ₐ[k] X.K
  /-- It commutes with `S₅`. -/
  equivariant : ∀ π x, hom (Y.ρ π x) = X.ρ π (hom x)

/-- The curves of genus 4 with a faithful action of `S₅`, with their non-constant equivariant maps. -/
instance : Category (SymmetricFiveCurve.{u, v} k) where
  Hom := Map
  id X := ⟨AlgHom.id k X.K, fun _ _ => rfl⟩
  comp f g := ⟨f.hom.comp g.hom, fun π x => by
    simp only [AlgHom.comp_apply, g.equivariant, f.equivariant]⟩
  id_comp _ := rfl
  comp_id _ := rfl
  assoc _ _ _ := rfl

end SymmetricFiveCurve

variable {k : Type u} [Field k] [IsAlgClosed k] [CharZero k]

/-- **Every curve of genus 4 with a faithful `S₅`-action is Bring's curve**, by exactly one equivariant
isomorphism. -/
theorem descartes_base_curve (X Y : SymmetricFiveCurve.{u, v} k) :
    (∃! e : Y.K ≃ₐ[k] X.K, ∀ π x, e (Y.ρ π x) = X.ρ π (e x)) ∧
      ∃ z : Fin 5 → X.K, IsBring k z ∧ ∀ π i j, X.ρ π (z i / z j) = z (π i) / z (π j) :=
  ⟨existsUnique_equivariant Y.genus_eq X.genus_eq Y.faithful X.faithful,
    exists_isBring_of_perm_five X.genus_eq X.faithful⟩

/-- There is exactly one non-constant equivariant map between two such curves, and it is an
isomorphism. -/
theorem existsUnique_map (X Y : SymmetricFiveCurve.{u, v} k) :
    ∃ m : X.Map Y, Function.Bijective m.hom ∧ ∀ m' : X.Map Y, m' = m := by
  obtain ⟨e, he, huniq⟩ := (descartes_base_curve X Y).1
  refine ⟨⟨(e : Y.K →ₐ[k] X.K), he⟩, e.bijective, fun m' => ?_⟩
  have hb : Function.Bijective m'.hom := bijective_of_genus_eq (Y.genus_eq.trans X.genus_eq.symm)
    (by rw [X.genus_eq]; norm_num) m'.hom
  have h1 : AlgEquiv.ofBijective m'.hom hb = e := huniq _ m'.equivariant
  obtain ⟨f, hf⟩ := m'
  congr 1
  exact AlgHom.ext fun x => DFunLike.congr_fun h1 x

/-- **The Descartes theorem.** (1) Every curve of genus 4 with a faithful `S₅`-action is Bring's curve, by
exactly one equivariant isomorphism. (2) If the morphisms of a category lie over non-constant equivariant
maps of such base curves, and every equivariant isomorphism lifts to exactly one morphism, then each
object is terminal. -/
theorem descartes :
    (∀ X Y : SymmetricFiveCurve.{u, v} k,
      (∃! e : Y.K ≃ₐ[k] X.K, ∀ π x, e (Y.ρ π x) = X.ρ π (e x)) ∧
        ∃ z : Fin 5 → X.K, IsBring k z ∧ ∀ π i j, X.ρ π (z i / z j) = z (π i) / z (π j)) ∧
    ∀ (𝒞 : Type w) [Category.{w'} 𝒞] (base : 𝒞 → SymmetricFiveCurve.{u, v} k)
      (under : ∀ {A B : 𝒞}, (A ⟶ B) → (base A).Map (base B)),
      (∀ {A B : 𝒞} (m : (base A).Map (base B)), Function.Bijective m.hom →
        ∃! f : A ⟶ B, under f = m) →
      ∀ B : 𝒞, Nonempty (Limits.IsTerminal B) := by
  refine ⟨descartes_base_curve, fun 𝒞 _ base under hlift B => ?_⟩
  have key : ∀ A : 𝒞, ∃! _f : A ⟶ B, True := fun A => by
    obtain ⟨m, hm, huniq⟩ := existsUnique_map (base A) (base B)
    obtain ⟨f, -, hf⟩ := hlift m hm
    exact ⟨f, trivial, fun g _ => hf g (huniq _)⟩
  choose f _ hf using key
  exact ⟨Limits.IsTerminal.ofUniqueHom f fun A g => hf A g trivial⟩

/-- Among these curves every object is terminal. -/
theorem isTerminal_curve (Y : SymmetricFiveCurve.{u, v} k) : Nonempty (Limits.IsTerminal Y) := by
  choose m _ hm using fun X : SymmetricFiveCurve.{u, v} k => existsUnique_map X Y
  exact ⟨Limits.IsTerminal.ofUniqueHom m fun X f => hm X f⟩

open MathlibExt.FundamentalComoduleMaps in
/-- **Terminal universes over any bialgebras.** A universe over a family of bialgebras is terminal up to
gauge if and only if every member of the family receives a map from its bialgebra, unique up to conjugation
by a point (`QOU.AlgebraicSubstrate.UniversesOverHopfAlgebras.universes_over_hopf_algebras`). -/
theorem isTerminal_universe_iff {R : Type w} [CommRing R] {F : Family.{w, v, v, w'} R}
    (Y : Pair (SymmetricFiveCurve.{u, v} k) F) :
    Nonempty (Limits.IsTerminal ((Quotient.functor gaugeRel).obj Y)) ↔
      ∀ a : F.ι, (∃ φ : (F.H Y.idx).A →ₐ[R] (F.H a).A, F.IsMap φ) ∧ F.GaugeRigid Y.idx a :=
  AlgebraicSubstrate.UniversesOverHopfAlgebras.isTerminal_gauge_iff_of_base isTerminal_curve Y

open UniverseGaugeCategory in
/-- **The Descartes theorem for universes over `O_q(SU(2))`.** (1) Every curve of genus 4 with a faithful
`S₅`-action is Bring's curve, by exactly one equivariant isomorphism. (2) Every equivariant map of base
curves lifts to a morphism, any two lifts are gauge equivalent, and every object is terminal in the category
of gauge classes. (3) No object is terminal in the category itself. -/
theorem descartes_universes {R : Type w} [CommRing R] [Nontrivial R] {q : Rˣ}
    [Fact (IsUnit ((q : R) ^ 2 - 1))] :
    (∀ X Y : SymmetricFiveCurve.{u, v} k,
      (∃! e : Y.K ≃ₐ[k] X.K, ∀ π x, e (Y.ρ π x) = X.ρ π (e x)) ∧
        ∃ z : Fin 5 → X.K, IsBring k z ∧ ∀ π i j, X.ρ π (z i / z j) = z (π i) / z (π j)) ∧
    ((∀ (X Y : Universe (SymmetricFiveCurve.{u, v} k) q) (m : X.base ⟶ Y.base),
        ∃ f : X ⟶ Y, Universe.Hom.onBase f = m) ∧
      (∀ (X Y : Universe (SymmetricFiveCurve.{u, v} k) q) (f f' : X ⟶ Y),
        Universe.Hom.onBase f = Universe.Hom.onBase f' → gaugeRel f f') ∧
      ∀ Y : Universe (SymmetricFiveCurve.{u, v} k) q,
        Nonempty (Limits.IsTerminal ((Quotient.functor gaugeRel).obj Y))) ∧
    ∀ X : Universe (SymmetricFiveCurve.{u, v} k) q, IsEmpty (Limits.IsTerminal X) :=
  ⟨descartes_base_curve, ⟨exists_lift, fun _ _ => lifts_gauge_equivalent,
    fun Y => (isTerminal_curve Y.base).map (isTerminalGauge Y)⟩, not_isTerminal⟩

end QOU.BringsSurface.DescartesTheorem
