import Mathlib.Algebra.Group.Defs
import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Tactic.Abel

/-!
# Lemma 5.3 and Proposition 5.4 of [fothleitner2003]: `κ = Λ^ℓ − Λ^r` is multiplicative

The paper states Lemma 5.3 without proof (erratum E5.1 of this edition supplies one). The
argument uses only the formal properties of pushforward along left and right translation,
so it is stated here for an abstract model: a monoid `G`, an additive group `V` standing for
the multivector fields at all points, and two families of additive maps `L g`, `R g`
(pushforward along left and right translation by `g`) with

* `L (g * h) = L g ∘ L h`, `R (g * h) = R h ∘ R g`,
* `L g ∘ R h = R h ∘ L g` (left and right translations commute).

For a fixed `Λ : V` put `κ x = L x Λ − R x Λ`. Then `κ (g * h) = L g (κ h) + R h (κ g)`, the
multiplicativity identity of [fothleitner2003, Def. 5.2]. Nothing about `Λ` is used.

-- Ref: [fothleitner2003] P. Foth, F. C. Leitner, quaternionic flag manifolds, §5, Lemma 5.3.
-/

namespace FothLeitner2003

variable {G V : Type*} [Monoid G] [AddCommGroup V]

/-- The field `κ = Λ^ℓ − Λ^r` built from `Λ` and the two translation pushforwards. -/
def kappa (L R : G → V →+ V) (Λ : V) (x : G) : V := L x Λ - R x Λ

/-- **Lemma 5.3** [fothleitner2003]: `κ` is multiplicative,
`κ (g h) = L_g κ(h) + R_h κ(g)`. -/
theorem lemma_5_3 (L R : G → V →+ V)
    (hL : ∀ g h v, L (g * h) v = L g (L h v))
    (hR : ∀ g h v, R (g * h) v = R h (R g v))
    (hLR : ∀ g h v, L g (R h v) = R h (L g v))
    (Λ : V) (g h : G) :
    kappa L R Λ (g * h) = L g (kappa L R Λ h) + R h (kappa L R Λ g) := by
  simp only [kappa, map_sub, hL, hR, hLR]
  abel

/-- **Proposition 5.4** [fothleitner2003], in the same abstract model and for the right action
`Σh · g = Σhg` (erratum E5.1). `W` stands for the multivectors at all points of `Σ\Sp(n)`, `dp` for
pushforward along `p : h ↦ Σh`, `B g` for pushforward along `β_g : y ↦ y · g`, and
`O h` for pushforward along the orbit map `β_{p(h)} : g ↦ p(h) · g`. They satisfy
`β_g ∘ p = p ∘ R_g` and `β_{p(h)} = p ∘ L_h`. With `ℵ(p h) = dp κ(h)` the action is
multiplicative: `ℵ(p(h) · g) = β_g ℵ(p h) + β_{p(h)} κ(g)`. -/
theorem prop_5_4 {W X : Type*} [AddCommGroup W] (L R : G → V →+ V)
    (hL : ∀ g h v, L (g * h) v = L g (L h v))
    (hR : ∀ g h v, R (g * h) v = R h (R g v))
    (hLR : ∀ g h v, L g (R h v) = R h (L g v))
    (p : G → X) (dp : V →+ W) (B : G → W →+ W) (O : G → V →+ W)
    (hB : ∀ g v, B g (dp v) = dp (R g v)) (hO : ∀ h v, O h v = dp (L h v))
    (Λ : V) (aleph : X → W) (haleph : ∀ h, aleph (p h) = dp (kappa L R Λ h)) (h g : G) :
    aleph (p (h * g)) = B g (aleph (p h)) + O h (kappa L R Λ g) := by
  rw [haleph, haleph, lemma_5_3 L R hL hR hLR, map_add, hB, hO, add_comm]

end FothLeitner2003
