import Leitner2005.Thesis.DistPresentation

/-!
# Lemma 6.2.6: commutators of ordered words

In the presentation of Proposition 5.2.2 (`DistPresentationData`), extend
`π_<(η, ζ) = π̃(η, ζ)` (`η > ζ`, zero otherwise; `piGen`) to words by the bi-derivation laws

* `π̃(θ f, ζ) = θ π̃(f, ζ) + π_<(θ, ζ) f` (`piLeft`),
* `π̃(f, ζ g) = π̃(f, ζ) g + ζ π̃(f, g)` (`piW`).

**Lemma 6.2.6.** If every letter of `f` is at least every letter of `g`, then
`f g − g f ≡ π̃(f, g) (mod I)` (`commutator_lemma`).

The proof is by induction, first on `f` with `g` one letter, then on `g`. This is the proof of
the thesis with errata E6.14 (inequalities reversed) and E6.15 (the one-letter case uses the
left-slot law) applied.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Lemma 6.2.6.
-/

namespace Leitner2005.Thesis.DistCommutator

open UGB.GrobnerShirshov UGB.GrobnerShirshov.Diamond Leitner2005.DistPresentation

set_option linter.unusedSectionVars false

noncomputable section

variable {X : Type*} [DecidableEq X] {R : Type*} [CommRing R]
  {β : Type*} [LinearOrder β] [WellFoundedLT β] (P : DistPresentationData X R β)

/-- `π_<` on generators: `π̃(η, ζ)` when `η > ζ`, and `0` otherwise. -/
def piGen (η ζ : X) : MA X R := if P.rank ζ < P.rank η then P.πtilde η ζ else 0

/-- `π̃(f, ζ)` for a word `f` and a letter `ζ`, by the left-slot derivation law. -/
def piLeft : List X → X → MA X R
  | [], _ => 0
  | θ :: f, ζ => ofW [θ] * piLeft f ζ + piGen P θ ζ * ofW f

/-- `π̃(f, g)` for words `f`, `g`, by the right-slot derivation law. -/
def piW (f : List X) : List X → MA X R
  | [] => 0
  | ζ :: g => piLeft P f ζ * ofW g + ofW [ζ] * piW f g

/-- The quotient map `TX → TX / I`. -/
abbrev qmk : MA X R →ₐ[R] P.PresentedAlg := RingQuot.mkAlgHom R P.PresRel

lemma ofW_cons (x : X) (w : List X) : (ofW (x :: w) : MA X R) = ofW [x] * ofW w := by
  rw [← ofW_append]; rfl

/-- On generators with `η ≥ ζ`: `η ζ − ζ η ≡ π_<(η, ζ) (mod I)`. -/
lemma mk_comm_gen {η ζ : X} (h : P.rank ζ ≤ P.rank η) :
    qmk P (ofW [η]) * qmk P (ofW [ζ]) - qmk P (ofW [ζ]) * qmk P (ofW [η]) = qmk P (piGen P η ζ) := by
  rw [piGen]
  split_ifs with hlt
  · have hrel := RingQuot.mkAlgHom_rel R (DistPresentationData.PresRel.comm (P := P) η ζ hlt)
    rw [← map_mul, ← map_mul, ← ofW_append, ← ofW_append]
    change qmk P (ofW [η, ζ]) - qmk P (ofW [ζ, η]) = _
    rw [hrel, map_add]; abel
  · have : η = ζ := P.rank_inj (le_antisymm (not_lt.mp hlt) h)
    subst this
    rw [sub_self, map_zero]

/-- Lemma 6.2.6 with `g` a single letter. -/
lemma mk_comm_left (ζ : X) :
    ∀ f : List X, (∀ a ∈ f, P.rank ζ ≤ P.rank a) →
      qmk P (ofW f) * qmk P (ofW [ζ]) - qmk P (ofW [ζ]) * qmk P (ofW f) = qmk P (piLeft P f ζ)
  | [], _ => by rw [ofW_nil, map_one, one_mul, mul_one, sub_self, piLeft, map_zero]
  | θ :: f, hf => by
    have ih := mk_comm_left ζ f fun a ha => hf a (List.mem_cons_of_mem _ ha)
    have hθ := mk_comm_gen P (hf θ List.mem_cons_self)
    rw [piLeft, map_add, map_mul, map_mul, ← ih, ← hθ, ofW_cons, map_mul]
    simp only [mul_sub, sub_mul, mul_assoc]
    abel

/-- **Lemma 6.2.6.** If `min(f) ≥ max(g)`, then `f g − g f ≡ π̃(f, g) (mod I)`. -/
theorem commutator_lemma (f : List X) :
    ∀ g : List X, (∀ a ∈ f, ∀ b ∈ g, P.rank b ≤ P.rank a) →
      qmk P (ofW f * ofW g - ofW g * ofW f) = qmk P (piW P f g)
  | [], _ => by rw [ofW_nil, mul_one, one_mul, sub_self, piW]
  | ζ :: g, hfg => by
    have ih := commutator_lemma f g fun a ha b hb => hfg a ha b (List.mem_cons_of_mem _ hb)
    have hζ := mk_comm_left P ζ f fun a ha => hfg a ha ζ List.mem_cons_self
    rw [map_sub, map_mul, map_mul] at ih
    rw [piW, map_add, map_mul, map_mul, ← ih, ← hζ, ofW_cons]
    simp only [map_sub, map_mul, mul_sub, sub_mul, mul_assoc]
    abel

end

end Leitner2005.Thesis.DistCommutator
