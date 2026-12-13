import QOU.Core.FunctorialQOUModelsAndNaturality
import QOU.PreTranscription.T0ChiralityPullback

/-!
# Causal vacuum presheaf on a QU, and chirality descent on its models

Owner ruling 2026-12-13 (card "QU site, QU-model axioms"; "pullback as far as you can on each.
lean prove all"). This file attaches the two new axioms to the Lean structures, as extensions, so
that existing instances of `RingFreeQuantumUniverse` and `QUModel` are untouched:

* `RingFreeQuantumUniverse.CausalVacuum U α` — QU axiom (4): a presheaf of commutative monoids on a
  causal prefix lattice `α` (stage `a` holds the closed diagrams available at `a`).
* `QUModel.CausalChirality M V α` — model condition (3): a presheaf of commutative rings keeping the
  loop value `δ` (axiom (R)), whose monoid presheaf receives the QU presheaf of `V` by a natural
  family of monoid maps, and whose chirality roots glue (axiom (G)).

Proved: the units of the QU presheaf map naturally to units of the ring presheaf
(`unitsMap_res`); each root is a unit with inverse its partner (`rootUnit_partner`); and ring
gluing gives both forms of descent (`descent_of_ring_gluing`). The prefix lattice and the stage
presheaf are data here: the base structures carry no causal order of their own.
-/

set_option autoImplicit false

namespace QOU.Core.FunctorialModels

open QOU.PreTranscription.T0PrefixCausalSite
open QOU.PreTranscription.T0CausalChiralitySheaf
open QOU.PreTranscription.T0ChiralityPullback

universe u v u' v' w ua va

/-- **QU axiom (4).** A causal vacuum presheaf on a quantum universe: closed diagrams on causal
prefixes, as a presheaf of commutative monoids. -/
structure RingFreeQuantumUniverse.CausalVacuum (U : RingFreeQuantumUniverse.{u, v})
    (α : Type ua) [DistribLattice α] [OrderBot α] where
  /-- The stage presheaf of closed diagrams. -/
  presheaf : MonoidPresheaf.{ua, va} α

/-- **QU-model condition (3).** Chirality descent on a model, over the QU axiom (4). -/
structure QUModel.CausalChirality {R : Type w} [CommRing R] (M : QUModel.{u, v, u', v', w} R)
    (α : Type ua) [DistribLattice α] [OrderBot α] where
  /-- QU axiom (4) on the base universe. -/
  qu : RingFreeQuantumUniverse.CausalVacuum.{u, v, ua, va} M.base α
  /-- Axiom (R): transcribed vacuum rings on causal prefixes, keeping `δ`. -/
  vac : VacuumPresheaf.{ua, va} α
  /-- The QU stage monoids map to the transcribed vacuum rings. -/
  transcribe : ∀ a, qu.presheaf.mon a →* vac.ring a
  /-- ... naturally in restriction (the ring presheaf's monoid presheaf receives (4)). -/
  transcribe_res : ∀ {a b : α} (h : a ≤ b) (x : qu.presheaf.mon b),
    transcribe a (qu.presheaf.res h x) = vac.res h (transcribe b x)
  /-- Axiom (G): chirality roots glue. -/
  descent : vac.ChiralityDescent

namespace QUModel.CausalChirality

variable {R : Type w} [CommRing R] {M : QUModel.{u, v, u', v', w} R}
  {α : Type ua} [DistribLattice α] [OrderBot α]
  (X : QUModel.CausalChirality.{u, v, u', v', w, ua, va} M α)

/-- Units of the QU stage monoids map to units of the transcribed vacuum rings. -/
def unitsMap (a : α) : (X.qu.presheaf.mon a)ˣ →* (X.vac.ring a)ˣ :=
  Units.map (X.transcribe a)

/-- The units map is natural in restriction: QU-level chirality data transcribes compatibly. -/
theorem unitsMap_res {a b : α} (h : a ≤ b) (x : (X.qu.presheaf.mon b)ˣ) :
    X.unitsMap a (X.qu.presheaf.units.res h x) =
      X.vac.toMonoidPresheaf.units.res h (X.unitsMap b x) :=
  Units.ext (X.transcribe_res h x.1)

/-- Each chirality root on the model is a unit with inverse its partner root. -/
theorem rootUnit_partner {a : α} (x : X.vac.Root a) :
    X.vac.rootUnit (X.vac.partner x) = (X.vac.rootUnit x)⁻¹ :=
  X.vac.rootUnit_partner x

/-- The roots glue (axiom (G)), as a theorem about the structure. -/
theorem roots_binaryGluing : X.vac.roots.BinaryGluing := X.descent.glue

end QUModel.CausalChirality

/-- Ring gluing of a vacuum presheaf gives axiom (G) together with unit gluing at QU level, so any
model whose transcribed vacuum rings glue carries `CausalChirality` with no further hypothesis. -/
theorem descent_of_ring_gluing {α : Type ua} [DistribLattice α] [OrderBot α]
    (V : VacuumPresheaf.{ua, va} α) (hG : V.toPresheaf.BinaryGluing) :
    V.ChiralityDescent ∧ V.toMonoidPresheaf.units.BinaryGluing :=
  V.descent_both_levels hG

/-- Build condition (3) from a ring-gluing vacuum presheaf. -/
def QUModel.CausalChirality.ofRingGluing {R : Type w} [CommRing R]
    (M : QUModel.{u, v, u', v', w} R) {α : Type ua} [DistribLattice α] [OrderBot α]
    (V : VacuumPresheaf.{ua, va} α) (hG : V.toPresheaf.BinaryGluing) :
    QUModel.CausalChirality.{u, v, u', v', w, ua, va} M α where
  qu := ⟨V.toMonoidPresheaf⟩
  vac := V
  transcribe _ := MonoidHom.id _
  transcribe_res _ _ := rfl
  descent := V.chiralityDescent_of_ring_gluing hG

end QOU.Core.FunctorialModels
