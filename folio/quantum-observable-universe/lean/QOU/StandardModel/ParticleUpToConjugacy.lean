/-
  Particles up to conjugacy: what is invariant and what needs a common frame.

  Proposal under audit (owner, 2026-12-13): define the photon, and perhaps every particle, as a
  braid up to conjugacy rather than as a fixed word. This file proves the general facts the
  audit rests on, in any ring `A` (for `H₃(R, q)`, `B₃` acts through its units):

  * `trace_conj`: every trace-like function (`τ(xy) = τ(yx)`) is constant on conjugacy classes,
    so masses read through the Markov trace and link invariants do not see the representative.
  * `conj_mul_conj`, `conj_relation`: conjugating ALL factors by the same unit preserves every
    product identity (conjugation is an algebra automorphism).
  * The regular-representation facts in `QOU.HeckeH3Model`:
    `conj_vertex_not_mem_F1` (the photon support `F₁` is not conjugation-stable, so the support
    belongs to a representative, not to the class) and `independent_conjugation_breaks_cube`
    (conjugating one of three vertex factors alone changes `V³`, so the Borromean factorisation
    `V³ = γ₊γ₋` holds only for factors in one frame).

  Consequence: "particle = conjugacy class" is consistent for single-particle invariants, and a
  composite (a product of particle words) is defined up to SIMULTANEOUS conjugation of its
  factors, not up to conjugation of each factor separately.

  -- Ref: [kassel2008] https://doi.org/10.1007/978-0-387-68548-9 §1.3, §3.4.
  -- Ref: [leitner2026] `def:photon`, `def:antiparticle`.
-/
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Ring.Defs

namespace QOU.StandardModel.ParticleUpToConjugacy

variable {A : Type*} [Ring A]

/-- Conjugation by a unit. -/
def conj (u : Aˣ) (x : A) : A := (u : A) * x * ((u⁻¹ : Aˣ) : A)

/-- Conjugation by one unit is multiplicative. -/
theorem conj_mul_conj (u : Aˣ) (x y : A) : conj u x * conj u y = conj u (x * y) := by
  unfold conj
  calc (u : A) * x * ((u⁻¹ : Aˣ) : A) * ((u : A) * y * ((u⁻¹ : Aˣ) : A))
      = (u : A) * x * (((u⁻¹ : Aˣ) : A) * (u : A)) * y * ((u⁻¹ : Aˣ) : A) := by
        simp only [mul_assoc]
    _ = (u : A) * (x * y) * ((u⁻¹ : Aˣ) : A) := by
        rw [Units.inv_mul, mul_one]; simp only [mul_assoc]

/-- **Simultaneous conjugation preserves every product identity.** -/
theorem conj_relation (u : Aˣ) {x y z : A} (h : x * y = z) :
    conj u x * conj u y = conj u z := by
  rw [conj_mul_conj, h]

/-- **Trace-like functions are class functions.** -/
theorem trace_conj {B : Type*} (τ : A → B) (hτ : ∀ x y, τ (x * y) = τ (y * x))
    (u : Aˣ) (x : A) : τ (conj u x) = τ x := by
  unfold conj
  rw [hτ, ← mul_assoc, Units.inv_mul, one_mul]

end QOU.StandardModel.ParticleUpToConjugacy
