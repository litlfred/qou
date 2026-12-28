import CompactQuantumMetrics.OqSU2FundamentalMaps
import Mathlib.CategoryTheory.Quotient
import Mathlib.CategoryTheory.Limits.Shapes.IsTerminal

/-!
# Universes over `O_q(SU(2))`: lifts of a base map, and terminal objects up to gauge

`𝓑` is a category of base spaces, `R` a commutative ring, `q` a unit of `R` with `q² − 1` a unit. An object
of `Universe 𝓑 q` is an object of `𝓑` that carries the Hopf algebra `O_q(SU(2))` over `R` with its
fundamental comodule and volume form. A morphism is a pair: a morphism of `𝓑`, and an algebra map of
`O_q(SU(2))` that preserves the fundamental comodule and its volume form
(`FundamentalMaps.PreservesFundamental`). Such an algebra map is a map of bialgebras and preserves the
Haar functional.

* `exists_lift`: every morphism of `𝓑` lifts, with the identity of `O_q(SU(2))` over it.
* `lifts_gauge_equivalent`: any two lifts of the same morphism differ by conjugation by a point of the
  automorphism group of the fibre functor.
* `not_isTerminal`: no object is terminal, because conjugation by `χ_q` is a second endomorphism of every
  object over the identity of its base.
* `isTerminalGauge`: in the quotient by those conjugations, an object over a terminal object of `𝓑` is
  terminal.

`DescartesTheorem.descartes_universes` applies this to the curves of genus 4 with a faithful action of `S₅`.
-/

set_option autoImplicit false

open CategoryTheory QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 QOU.AlgebraicSubstrate.OqSU2.FundamentalMaps

universe u v w

namespace QOU.BringsSurface.UniverseGaugeCategory

/-- An object of `𝓑` that carries `O_q(SU(2))`. -/
structure Universe (𝓑 : Type u) {R : Type w} [CommRing R] (q : Rˣ) where
  /-- The base. -/
  base : 𝓑

variable {𝓑 : Type u} [Category.{v} 𝓑] {R : Type w} [CommRing R] {q : Rˣ}

/-- A morphism of universes: a morphism of the bases, and an algebra map of `O_q(SU(2))` that preserves the
fundamental comodule and its volume form. -/
structure Universe.Hom (X Y : Universe 𝓑 q) where
  /-- The map of the bases. -/
  onBase : X.base ⟶ Y.base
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

instance : Category (Universe 𝓑 q) where
  Hom := Universe.Hom
  id X := ⟨𝟙 X.base, AlgHom.id R _, preserves_id⟩
  comp f g := ⟨f.onBase ≫ g.onBase, g.onAlg.comp f.onAlg, preserves_comp f.preserves g.preserves⟩
  id_comp f := by cases f; congr 1; exact Category.id_comp _
  comp_id f := by cases f; congr 1; exact Category.comp_id _
  assoc f g h := by cases f; cases g; cases h; congr 1; exact Category.assoc _ _ _

/-- Two morphisms are gauge equivalent when they have the same map of the bases and their algebra maps
differ by conjugation by a point of the automorphism group of the fibre functor. -/
def gaugeRel : HomRel (Universe 𝓑 q) := fun _ _ f f' =>
  f.onBase = f'.onBase ∧ ∃ g : Rˣ, f'.onAlg = (gaugeConj q g).comp f.onAlg

/-- Every map of the bases lifts to a morphism. -/
theorem exists_lift (X Y : Universe 𝓑 q) (m : X.base ⟶ Y.base) :
    ∃ f : X ⟶ Y, Universe.Hom.onBase f = m :=
  ⟨⟨m, AlgHom.id R _, preserves_id⟩, rfl⟩

/-- Any two lifts of the same map of the bases are gauge equivalent. -/
theorem lifts_gauge_equivalent {X Y : Universe 𝓑 q} (f f' : X ⟶ Y)
    (h : Universe.Hom.onBase f = Universe.Hom.onBase f') : gaugeRel f f' := by
  obtain ⟨g, hg⟩ := (preservesFundamental_iff q hq.out _).mp (Universe.Hom.preserves f)
  obtain ⟨g', hg'⟩ := (preservesFundamental_iff q hq.out _).mp (Universe.Hom.preserves f')
  exact ⟨h, g' * g⁻¹, by rw [hg, hg', gaugeConj_mul, inv_mul_cancel_right]⟩

/-- **No object is terminal.** Every object has two endomorphisms over the identity of its base: the
identity, and conjugation by `χ_q`. -/
theorem not_isTerminal [Nontrivial R] (X : Universe 𝓑 q) : IsEmpty (Limits.IsTerminal X) := by
  refine ⟨fun hX => ?_⟩
  let f : X ⟶ X := ⟨𝟙 X.base, gaugeConj q q, (preservesFundamental_iff q hq.out _).mpr ⟨q, rfl⟩⟩
  exact gaugeConj_ne_id q hq.out (congrArg Universe.Hom.onAlg (hX.hom_ext f (𝟙 X)))

/-- **Up to gauge, an object over a terminal base is terminal.** -/
def isTerminalGauge (Y : Universe 𝓑 q) (hY : Limits.IsTerminal Y.base) :
    Limits.IsTerminal ((Quotient.functor (gaugeRel (𝓑 := 𝓑) (q := q))).obj Y) := by
  refine Limits.IsTerminal.ofUniqueHom (fun X => (Quotient.functor gaugeRel).map
    (⟨hY.from X.as.base, AlgHom.id R _, preserves_id⟩ : X.as ⟶ Y)) fun X f => ?_
  obtain ⟨f, rfl⟩ := (Quotient.functor (gaugeRel (𝓑 := 𝓑) (q := q))).map_surjective f
  exact CategoryTheory.Quotient.sound _ (lifts_gauge_equivalent _ _ (hY.hom_ext _ _))

end QOU.BringsSurface.UniverseGaugeCategory
