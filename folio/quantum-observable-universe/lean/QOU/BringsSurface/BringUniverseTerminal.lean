import QOU.BringsSurface.DescartesTheorem
import QOU.BringsSurface.QuantumGroupMaps
import Mathlib.CategoryTheory.Quotient

/-!
# The Bring universe is terminal up to gauge, and not terminal on the nose

`k` is an algebraically closed field of characteristic zero, `R` a commutative ring, `q` a unit of `R` with
`q² − 1` a unit. An object of `BringUniverse k q` is a curve of genus 4 over `k` with a faithful action of
`S₅`, carrying the Hopf algebra `O_q(SU(2))` over `R` with its fundamental comodule and volume form. A
morphism is a pair: a non-constant `S₅`-equivariant map of curves, and an algebra map of `O_q(SU(2))` that
preserves the fundamental comodule and its volume form (`QuantumGroupMaps.PreservesFundamental`). Such an
algebra map is automatically a map of bialgebras and preserves the Haar functional.

* `exists_lift`: every equivariant map of base curves lifts to a morphism, with the identity of
  `O_q(SU(2))` over it.
* `lifts_gauge_equivalent`: any two lifts of the same map differ by conjugation by a point of the
  automorphism group of the fibre functor.
* `not_isTerminal`: no object is terminal, because conjugation by `χ_q` is a second endomorphism of every
  object over the identity of its curve. So the hypothesis of `DescartesTheorem.descartes`, that every
  equivariant isomorphism lifts to exactly one morphism, fails for this category.
* `isTerminal_gauge`: in the quotient by those conjugations every object is terminal.
* `descartes_universes`: these statements together with the classification of the base curves.

This is about universes whose Hopf algebra is `O_q(SU(2))`. That the data of Bring's surface satisfy the
remaining conditions on a quantum observable universe is not proved here.
-/

set_option autoImplicit false

open CategoryTheory QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open RiemannRoch QOU.BringsSurface.DescartesTheorem QOU.BringsSurface.QuantumGroupMaps

universe u v w

namespace QOU.BringsSurface.BringUniverseTerminal

/-- A curve of genus 4 with a faithful action of `S₅`, carrying `O_q(SU(2))`. -/
structure BringUniverse (k : Type u) [Field k] {R : Type w} [CommRing R] (q : Rˣ) where
  /-- The base curve. -/
  base : SymmetricFiveCurve.{u, v} k

variable {k : Type u} [Field k] {R : Type w} [CommRing R] {q : Rˣ}

/-- A morphism of universes: a non-constant equivariant map of base curves, and an algebra map of
`O_q(SU(2))` that preserves the fundamental comodule and its volume form. -/
structure BringUniverse.Hom (X Y : BringUniverse.{u, v, w} k q) where
  /-- The map of base curves. -/
  onBase : X.base.Map Y.base
  /-- The map of coordinate algebras. -/
  onAlg : OqSU2 R q →ₐ[R] OqSU2 R q
  /-- It preserves the fundamental comodule and its volume form. -/
  preserves : PreservesFundamental q onAlg

theorem preserves_id : PreservesFundamental q (AlgHom.id R (OqSU2 R q)) :=
  ⟨1, 0, 0, 1, by simp, by simp, by simp, by simp, by simp⟩

variable [hq : Fact (IsUnit ((q : R) ^ 2 - 1))]

theorem preserves_comp {φ ψ : OqSU2 R q →ₐ[R] OqSU2 R q} (hφ : PreservesFundamental q φ)
    (hψ : PreservesFundamental q ψ) : PreservesFundamental q (ψ.comp φ) := by
  obtain ⟨g, rfl⟩ := (preservesFundamental_iff q hq.out φ).mp hφ
  obtain ⟨h, rfl⟩ := (preservesFundamental_iff q hq.out ψ).mp hψ
  exact (preservesFundamental_iff q hq.out _).mpr ⟨h * g, gaugeConj_mul q h g⟩

instance : Category (BringUniverse.{u, v, w} k q) where
  Hom := BringUniverse.Hom
  id X := ⟨⟨AlgHom.id k _, fun _ _ => rfl⟩, AlgHom.id R _, preserves_id⟩
  comp f g := ⟨⟨f.onBase.hom.comp g.onBase.hom, fun π x => by
      simp only [AlgHom.comp_apply, g.onBase.equivariant, f.onBase.equivariant]⟩,
    g.onAlg.comp f.onAlg, preserves_comp f.preserves g.preserves⟩
  id_comp _ := rfl
  comp_id _ := rfl
  assoc _ _ _ := rfl

/-- Two morphisms are gauge equivalent when they have the same map of base curves and their algebra maps
differ by conjugation by a point of the automorphism group of the fibre functor. -/
def gaugeRel : HomRel (BringUniverse.{u, v, w} k q) := fun _ _ f f' =>
  f.onBase = f'.onBase ∧ ∃ g : Rˣ, f'.onAlg = (gaugeConj q g).comp f.onAlg

/-- Every equivariant map of base curves lifts to a morphism. -/
theorem exists_lift (X Y : BringUniverse.{u, v, w} k q) (m : X.base.Map Y.base) :
    ∃ f : X ⟶ Y, BringUniverse.Hom.onBase f = m :=
  ⟨⟨m, AlgHom.id R _, preserves_id⟩, rfl⟩

/-- Any two lifts of the same map of base curves are gauge equivalent. -/
theorem lifts_gauge_equivalent {X Y : BringUniverse.{u, v, w} k q} (f f' : X ⟶ Y)
    (h : BringUniverse.Hom.onBase f = BringUniverse.Hom.onBase f') : gaugeRel f f' := by
  obtain ⟨g, hg⟩ := (preservesFundamental_iff q hq.out _).mp (BringUniverse.Hom.preserves f)
  obtain ⟨g', hg'⟩ := (preservesFundamental_iff q hq.out _).mp (BringUniverse.Hom.preserves f')
  exact ⟨h, g' * g⁻¹, by rw [hg, hg', gaugeConj_mul, inv_mul_cancel_right]⟩

/-- **No object is terminal.** Every object has two endomorphisms over the identity of its curve: the
identity, and conjugation by `χ_q`. -/
theorem not_isTerminal [Nontrivial R] (X : BringUniverse.{u, v, w} k q) :
    IsEmpty (Limits.IsTerminal X) := by
  refine ⟨fun hX => ?_⟩
  let f : X ⟶ X := ⟨⟨AlgHom.id k _, fun _ _ => rfl⟩, gaugeConj q q,
    (preservesFundamental_iff q hq.out _).mpr ⟨q, rfl⟩⟩
  exact gaugeConj_ne_id q hq.out (congrArg BringUniverse.Hom.onAlg (hX.hom_ext f (𝟙 X)))

/-- **Up to gauge every object is terminal**, in particular a universe over Bring's surface. -/
theorem isTerminal_gauge [IsAlgClosed k] [CharZero k] (Y : BringUniverse.{u, v, w} k q) :
    Nonempty (Limits.IsTerminal ((Quotient.functor (gaugeRel (k := k) (q := q))).obj Y)) := by
  have hex : ∀ X : Quotient (gaugeRel (k := k) (q := q)),
      Nonempty (X ⟶ (Quotient.functor gaugeRel).obj Y) := fun X => by
    obtain ⟨m, -, -⟩ := existsUnique_map X.as.base Y.base
    obtain ⟨f, -⟩ := exists_lift X.as Y m
    exact ⟨(Quotient.functor gaugeRel).map f⟩
  refine Nonempty.map (fun F => Limits.IsTerminal.ofUniqueHom F fun X f' => ?_) (Classical.nonempty_pi.mpr hex)
  generalize F X = f
  obtain ⟨f, rfl⟩ := (Quotient.functor (gaugeRel (k := k) (q := q))).map_surjective f
  obtain ⟨f', rfl⟩ := (Quotient.functor (gaugeRel (k := k) (q := q))).map_surjective f'
  obtain ⟨m, -, huniq⟩ := existsUnique_map X.as.base Y.base
  exact CategoryTheory.Quotient.sound _ (lifts_gauge_equivalent _ _ ((huniq _).trans (huniq _).symm))

/-- **The Descartes theorem for universes over `O_q(SU(2))`.** (1) Every curve of genus 4 with a faithful
`S₅`-action is Bring's curve, by exactly one equivariant isomorphism. (2) Every equivariant map of base
curves lifts to a morphism, any two lifts are gauge equivalent, and every object is terminal in the category
of gauge classes. (3) No object is terminal in the category itself. -/
theorem descartes_universes [IsAlgClosed k] [CharZero k] [Nontrivial R] :
    (∀ X Y : SymmetricFiveCurve.{u, v} k,
      (∃! e : Y.K ≃ₐ[k] X.K, ∀ π x, e (Y.ρ π x) = X.ρ π (e x)) ∧
        ∃ z : Fin 5 → X.K, IsBring k z ∧ ∀ π i j, X.ρ π (z i / z j) = z (π i) / z (π j)) ∧
    ((∀ (X Y : BringUniverse.{u, v, w} k q) (m : X.base.Map Y.base),
        ∃ f : X ⟶ Y, BringUniverse.Hom.onBase f = m) ∧
      (∀ (X Y : BringUniverse.{u, v, w} k q) (f f' : X ⟶ Y),
        BringUniverse.Hom.onBase f = BringUniverse.Hom.onBase f' → gaugeRel f f') ∧
      ∀ Y : BringUniverse.{u, v, w} k q,
        Nonempty (Limits.IsTerminal ((Quotient.functor (gaugeRel (k := k) (q := q))).obj Y))) ∧
    ∀ X : BringUniverse.{u, v, w} k q, IsEmpty (Limits.IsTerminal X) :=
  ⟨descartes_base_curve, ⟨exists_lift, fun _ _ => lifts_gauge_equivalent, isTerminal_gauge⟩,
    not_isTerminal⟩

end QOU.BringsSurface.BringUniverseTerminal
