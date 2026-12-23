/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.Markov.PathFinal
import QOU.BraidsAndKnots.Braiding.WordAlexander

set_option autoImplicit false

/-!
# Link types are braids up to Markov equivalence

The nonempty links in `ℝ³` up to Δ-equivalence, with the closure of braids, form a `LinkModel`
(`linkTypes`). The two classical theorems hold for it:

* `markovTheorem_linkTypes` — two braids have the same closed link exactly when they are Markov
  equivalent;
* `alexanderTheorem_linkTypes` — every nonempty link is the closure of a braid.

So closure is a bijection from braids up to Markov equivalence to link types
(`braidClosureEquiv`), and an invariant of links is the same thing as a function on braids that is
unchanged by the Markov moves (`linkInvariantEquiv`).

A braid here has at least one strand, so the empty link is not a closure; that is why the model asks
for a component.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.BraidKnot QOU.LinkCarrier
open QOU.MathlibExt.Braid (BraidGroup)

/-- The number of components of a link class. -/
def LinkClass.card : LinkClass → ℕ :=
  Quotient.lift (fun L => L.k) fun _ _ h => DeltaEquiv.card_eq h

@[simp] theorem LinkClass.card_mk (L : PolygonalLink ℝ (Fin 3 → ℝ)) :
    LinkClass.card ⟦L⟧ = L.k := rfl

/-- Every braid word on `m + 1` strands is read from a free-group word. -/
theorem exists_toBraidWord {m : ℕ} (w : BraidWord (m + 1)) :
    ∃ L : List (Fin m × Bool), toBraidWord L = w :=
  ⟨w.map fun c => (⟨c.gen.val, by have := c.gen.isLt; omega⟩, c.positive), by
    simp [toBraidWord, letter, Function.comp_def]⟩

/-- The closure of every braid word on `m + 1` strands is the closure of a braid. -/
theorem exists_braidLink_eq {m : ℕ} (w : BraidWord (m + 1)) :
    ∃ b : Braid m, braidLink m b = ⟦closureLink w⟧ := by
  obtain ⟨L, rfl⟩ := exists_toBraidWord w
  exact ⟨_, braidLink_mk L⟩

/-- A closed braid has a component. -/
theorem card_braidLink_pos (a : AnyBraid) : 0 < LinkClass.card (braidLink a.1 a.2) := by
  obtain ⟨m, b⟩ := a
  obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective b
  rw [← FreeGroup.mk_toWord (x := g), braidLink_mk, LinkClass.card_mk, closureLink_k,
    Finset.card_pos]
  refine ⟨0, ?_⟩
  simp only [reps, Finset.mem_filter, Finset.mem_univ, true_and]
  exact fun s _ => Fin.zero_le s

/-- **The link types**: nonempty links in `ℝ³` up to Δ-equivalence, with the closure of braids. -/
noncomputable def linkTypes : LinkModel where
  carrier := {c : LinkClass // 0 < c.card}
  close a := ⟨braidLink a.1 a.2, card_braidLink_pos a⟩

/-- **Markov's theorem**: two braids have the same closed link exactly when they are Markov
equivalent. -/
theorem markovTheorem_linkTypes : MarkovTheorem linkTypes := fun a b =>
  Subtype.ext_iff.trans (markov a b)

/-- **Alexander's theorem**: every nonempty link is the closure of a braid. -/
theorem alexanderTheorem_linkTypes : AlexanderTheorem linkTypes := by
  rintro ⟨c, hc⟩
  obtain ⟨L, rfl⟩ := Quotient.exists_rep c
  obtain ⟨n, w, h⟩ := exists_closureLink L
  cases n with
  | zero =>
    have h0 : (closureLink w).k = 0 := by
      rw [closureLink_k, Finset.card_eq_zero]
      exact Finset.eq_empty_of_isEmpty _
    rw [LinkClass.card_mk, h.card_eq, h0] at hc
    exact absurd hc (lt_irrefl _)
  | succ m =>
    obtain ⟨b, hb⟩ := exists_braidLink_eq w
    exact ⟨⟨m, b⟩, Subtype.ext (hb.trans (Quotient.sound h).symm)⟩

/-- **Closure is a bijection from braids up to Markov equivalence to link types.** -/
noncomputable def braidClosureEquiv : BraidClosure ≃ linkTypes.carrier :=
  closureEquiv linkTypes markovTheorem_linkTypes alexanderTheorem_linkTypes

@[simp] theorem braidClosureEquiv_close (a : AnyBraid) :
    braidClosureEquiv (close a) = linkTypes.close a := rfl

/-- **Link invariants are Markov-invariant functions on braids.** -/
noncomputable def linkInvariantEquiv (α : Type*) :
    (linkTypes.carrier → α) ≃
      {f : AnyBraid → α // ∀ a b, QOU.LinkCarrier.MarkovEquiv a b → f a = f b} where
  toFun F := ⟨fun a => F (linkTypes.close a), fun a b h =>
    congrArg F ((markovTheorem_linkTypes a b).2 h)⟩
  invFun f x := Quot.lift f.1 (fun a b h => f.2 a b (.rel _ _ h)) (braidClosureEquiv.symm x)
  left_inv F := by
    funext x
    obtain ⟨a, rfl⟩ := alexanderTheorem_linkTypes x
    show Quot.lift (fun a => F (linkTypes.close a)) _ (braidClosureEquiv.symm (linkTypes.close a)) = _
    rw [← braidClosureEquiv_close, Equiv.symm_apply_apply]
    rfl
  right_inv f := by
    apply Subtype.ext
    funext a
    show Quot.lift f.1 _ (braidClosureEquiv.symm (linkTypes.close a)) = f.1 a
    rw [← braidClosureEquiv_close, Equiv.symm_apply_apply]
    rfl

/-- **Markov's theorem for the Artin braid groups of the library.** -/
theorem library_markov {m n : ℕ} (a : BraidGroup m) (b : BraidGroup n) :
    braidLink m ((libraryEquiv m).symm a) = braidLink n ((libraryEquiv n).symm b) ↔
      MarkovMoves.MarkovEquiv _root_.PLDiagram.artinBraidTower ⟨m, a⟩ ⟨n, b⟩ :=
  library_markov_of_isotopyInvariant isotopyInvariant a b

end QOU.MathlibExt.PL.GeomBraid
