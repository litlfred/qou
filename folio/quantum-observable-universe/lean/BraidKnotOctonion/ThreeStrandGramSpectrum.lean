import BraidKnotOctonion.ThreeStrandStarForm
import MathlibExt.DetFin
import Mathlib.Tactic.LinearCombination

/-!
# The characteristic polynomials of the two three-strand pairings

The Gram table of the Markov trace on the six normal-form elements of `H₃` is unchanged when `σ_0, σ_1` are interchanged and when
`L_+, L_-` are interchanged. So its characteristic polynomial is a product of two linear factors, one for `σ_0 - σ_1` and one for
`L_+ - L_-`, and a quartic (`det_pattern`). At the Markov parameter `(q² + 1) z = q³` all four factors are explicit.

`gram_spectrum_every_item` collects, over a commutative ring:

* the characteristic polynomials `X (X - a)³ (X + a) (X - b)` of the bilinear pairing and `X (X - a)⁴ (X - b)` of the star pairing;
* the radical of the bilinear pairing: the line of the antisymmetriser, as soon as `(q⁴ + 1)(q² - q + 1)(q² + q + 1)` is not a zero
  divisor;
* over an ordered ring: `a, b > 0`, and the bilinear pairing takes a positive and a negative value on squares.
-/

set_option autoImplicit false

universe u

namespace QOU.BraidKnot.ThreeStrandGram

open Polynomial QOU.BraidKnot.HeckeFunctional QOU.MathlibExt.HeckeTowerWitness
open QOU.MassTheory.Backing.FrobeniusGramMatrix

section Pattern

variable {S : Type u} [CommRing S]

/-- The quartic factor. -/
def quartic (x0 z y e p f t k m : S) : S :=
      4*e^4 - 8*e^2*f*y - 8*e^2*k*z - 4*e^2*m*x0 - e^2*p*t - e^2*t*y + 8*e*f*k*x0 + 4*e*f*t*z + 4*e*k*p*y + 4*e*k*y^2 + 8*e*m*y*z -
      2*f^2*t*x0 + 4*f^2*y^2 - 8*f*k*y*z - 2*k^2*p*x0 - 2*k^2*x0*y + 4*k^2*z^2 + m*p*t*x0 - 2*m*p*y^2 + m*t*x0*y - 2*m*t*z^2 -
      2*m*y^3

variable (z h : S)

/-- `tr(σ_0 e⁻)`. -/
def G15 : S := h * (h * z ^ 2 + z) + z ^ 2
/-- `tr(L_+ L_-)`. -/
def G34 : S := h * (h * z ^ 2 + z) + h * z + 1
/-- `tr(L_+ e⁻)`. -/
def G35 : S := h ^ 2 * (h * z ^ 2 + z) + 2 * h * z ^ 2 + z
/-- `tr(e⁻ e⁻)`. -/
def G55 : S := (h ^ 3 + h) * (h * z ^ 2 + z) + 2 * h ^ 2 * z ^ 2 + 2 * h * z + 1

/-- The quartic factor of both characteristic polynomials. -/
noncomputable def Q4 : S[X] :=
  quartic (X - C 1) (-C z) (-C (z ^ 2)) (-C (h * z ^ 2 + z)) (X - C (h * z + 1)) (-C (G15 z h)) (X - C (G15 z h) - C (G34 z h))
    (-C (G35 z h)) (X - C (G55 z h))

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 16000 in
/-- The characteristic polynomial of the Gram table, for every parameter. -/
theorem charpoly_gram : (stated z h).charpoly = (X - C (h * z + 1) + C (z ^ 2)) *
    (X - C (G15 z h) + C (G34 z h)) * Q4 z h := by
  have h0 : (stated z h).charpoly =
      (stated z h).charmatrix.det := rfl
  obtain ⟨x0', hx0⟩ : ∃ t : S[X], t = X - C 1 := ⟨_, rfl⟩
  obtain ⟨z', hz⟩ : ∃ t : S[X], t = -C z := ⟨_, rfl⟩
  obtain ⟨y', hy⟩ : ∃ t : S[X], t = -C (z ^ 2) := ⟨_, rfl⟩
  obtain ⟨e', he⟩ : ∃ t : S[X], t = -C (h * z ^ 2 + z) := ⟨_, rfl⟩
  obtain ⟨p', hp⟩ : ∃ t : S[X], t = X - C (h * z + 1) := ⟨_, rfl⟩
  obtain ⟨f', hf⟩ : ∃ t : S[X], t = -C (G15 z h) := ⟨_, rfl⟩
  obtain ⟨r', hr⟩ : ∃ t : S[X], t = X - C (G15 z h) := ⟨_, rfl⟩
  obtain ⟨s', hs⟩ : ∃ t : S[X], t = -C (G34 z h) := ⟨_, rfl⟩
  obtain ⟨k', hk⟩ : ∃ t : S[X], t = -C (G35 z h) := ⟨_, rfl⟩
  obtain ⟨m', hm⟩ : ∃ t : S[X], t = X - C (G55 z h) := ⟨_, rfl⟩
  have e00 : (stated z h).charmatrix 0 0 = x0' := by
    rw [hx0]; exact (stated z h).charmatrix_apply_eq 0
  have e01 : (stated z h).charmatrix 0 1 = z' := by
    rw [hz]; exact (stated z h).charmatrix_apply_ne 0 1 (by decide)
  have e02 : (stated z h).charmatrix 0 2 = z' := by
    rw [hz]; exact (stated z h).charmatrix_apply_ne 0 2 (by decide)
  have e03 : (stated z h).charmatrix 0 3 = y' := by
    rw [hy]; exact (stated z h).charmatrix_apply_ne 0 3 (by decide)
  have e04 : (stated z h).charmatrix 0 4 = y' := by
    rw [hy]; exact (stated z h).charmatrix_apply_ne 0 4 (by decide)
  have e05 : (stated z h).charmatrix 0 5 = e' := by
    rw [he]; exact (stated z h).charmatrix_apply_ne 0 5 (by decide)
  have e10 : (stated z h).charmatrix 1 0 = z' := by
    rw [hz]; exact (stated z h).charmatrix_apply_ne 1 0 (by decide)
  have e11 : (stated z h).charmatrix 1 1 = p' := by
    rw [hp]; exact (stated z h).charmatrix_apply_eq 1
  have e12 : (stated z h).charmatrix 1 2 = y' := by
    rw [hy]; exact (stated z h).charmatrix_apply_ne 1 2 (by decide)
  have e13 : (stated z h).charmatrix 1 3 = e' := by
    rw [he]; exact (stated z h).charmatrix_apply_ne 1 3 (by decide)
  have e14 : (stated z h).charmatrix 1 4 = e' := by
    rw [he]; exact (stated z h).charmatrix_apply_ne 1 4 (by decide)
  have e15 : (stated z h).charmatrix 1 5 = f' := by
    rw [hf]; exact (stated z h).charmatrix_apply_ne 1 5 (by decide)
  have e20 : (stated z h).charmatrix 2 0 = z' := by
    rw [hz]; exact (stated z h).charmatrix_apply_ne 2 0 (by decide)
  have e21 : (stated z h).charmatrix 2 1 = y' := by
    rw [hy]; exact (stated z h).charmatrix_apply_ne 2 1 (by decide)
  have e22 : (stated z h).charmatrix 2 2 = p' := by
    rw [hp]; exact (stated z h).charmatrix_apply_eq 2
  have e23 : (stated z h).charmatrix 2 3 = e' := by
    rw [he]; exact (stated z h).charmatrix_apply_ne 2 3 (by decide)
  have e24 : (stated z h).charmatrix 2 4 = e' := by
    rw [he]; exact (stated z h).charmatrix_apply_ne 2 4 (by decide)
  have e25 : (stated z h).charmatrix 2 5 = f' := by
    rw [hf]; exact (stated z h).charmatrix_apply_ne 2 5 (by decide)
  have e30 : (stated z h).charmatrix 3 0 = y' := by
    rw [hy]; exact (stated z h).charmatrix_apply_ne 3 0 (by decide)
  have e31 : (stated z h).charmatrix 3 1 = e' := by
    rw [he]; exact (stated z h).charmatrix_apply_ne 3 1 (by decide)
  have e32 : (stated z h).charmatrix 3 2 = e' := by
    rw [he]; exact (stated z h).charmatrix_apply_ne 3 2 (by decide)
  have e33 : (stated z h).charmatrix 3 3 = r' := by
    rw [hr]; exact (stated z h).charmatrix_apply_eq 3
  have e34 : (stated z h).charmatrix 3 4 = s' := by
    rw [hs]; exact (stated z h).charmatrix_apply_ne 3 4 (by decide)
  have e35 : (stated z h).charmatrix 3 5 = k' := by
    rw [hk]; exact (stated z h).charmatrix_apply_ne 3 5 (by decide)
  have e40 : (stated z h).charmatrix 4 0 = y' := by
    rw [hy]; exact (stated z h).charmatrix_apply_ne 4 0 (by decide)
  have e41 : (stated z h).charmatrix 4 1 = e' := by
    rw [he]; exact (stated z h).charmatrix_apply_ne 4 1 (by decide)
  have e42 : (stated z h).charmatrix 4 2 = e' := by
    rw [he]; exact (stated z h).charmatrix_apply_ne 4 2 (by decide)
  have e43 : (stated z h).charmatrix 4 3 = s' := by
    rw [hs]; exact (stated z h).charmatrix_apply_ne 4 3 (by decide)
  have e44 : (stated z h).charmatrix 4 4 = r' := by
    rw [hr]; exact (stated z h).charmatrix_apply_eq 4
  have e45 : (stated z h).charmatrix 4 5 = k' := by
    rw [hk]; exact (stated z h).charmatrix_apply_ne 4 5 (by decide)
  have e50 : (stated z h).charmatrix 5 0 = e' := by
    rw [he]; exact (stated z h).charmatrix_apply_ne 5 0 (by decide)
  have e51 : (stated z h).charmatrix 5 1 = f' := by
    rw [hf]; exact (stated z h).charmatrix_apply_ne 5 1 (by decide)
  have e52 : (stated z h).charmatrix 5 2 = f' := by
    rw [hf]; exact (stated z h).charmatrix_apply_ne 5 2 (by decide)
  have e53 : (stated z h).charmatrix 5 3 = k' := by
    rw [hk]; exact (stated z h).charmatrix_apply_ne 5 3 (by decide)
  have e54 : (stated z h).charmatrix 5 4 = k' := by
    rw [hk]; exact (stated z h).charmatrix_apply_ne 5 4 (by decide)
  have e55 : (stated z h).charmatrix 5 5 = m' := by
    rw [hm]; exact (stated z h).charmatrix_apply_eq 5
  rw [h0, (stated z h).charmatrix.det_fin_six]
  simp only [e00, e01, e02, e03, e04, e05, e10, e11, e12, e13, e14, e15, e20, e21, e22, e23, e24, e25,
    e30, e31, e32, e33, e34, e35, e40, e41, e42, e43, e44, e45, e50, e51, e52, e53, e54, e55]
  have t : (X - C (h * z + 1) + C (z ^ 2)) *
    (X - C (G15 z h) + C (G34 z h)) * Q4 z h =
      (p' - y') * (r' - s') * quartic x0' z' y' e' p' f' (r' + s') k' m' := by
    rw [Q4, hx0, hz, hy, he, hp, hf, hk, hm, hr, hs]; congr 2 <;> ring
  rw [t]; clear * -; simp only [quartic]; ring

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 16000 in
/-- The characteristic polynomial of the star table: the columns of `L_+` and `L_-` are interchanged. -/
theorem charpoly_star : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charpoly = (X - C (h * z + 1) + C (z ^ 2)) *
    (X - C (G34 z h) + C (G15 z h)) * Q4 z h := by
  have h0 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charpoly =
      ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix.det := rfl
  obtain ⟨x0', hx0⟩ : ∃ t : S[X], t = X - C 1 := ⟨_, rfl⟩
  obtain ⟨z', hz⟩ : ∃ t : S[X], t = -C z := ⟨_, rfl⟩
  obtain ⟨y', hy⟩ : ∃ t : S[X], t = -C (z ^ 2) := ⟨_, rfl⟩
  obtain ⟨e', he⟩ : ∃ t : S[X], t = -C (h * z ^ 2 + z) := ⟨_, rfl⟩
  obtain ⟨p', hp⟩ : ∃ t : S[X], t = X - C (h * z + 1) := ⟨_, rfl⟩
  obtain ⟨f', hf⟩ : ∃ t : S[X], t = -C (G15 z h) := ⟨_, rfl⟩
  obtain ⟨r', hr⟩ : ∃ t : S[X], t = X - C (G34 z h) := ⟨_, rfl⟩
  obtain ⟨s', hs⟩ : ∃ t : S[X], t = -C (G15 z h) := ⟨_, rfl⟩
  obtain ⟨k', hk⟩ : ∃ t : S[X], t = -C (G35 z h) := ⟨_, rfl⟩
  obtain ⟨m', hm⟩ : ∃ t : S[X], t = X - C (G55 z h) := ⟨_, rfl⟩
  have e00 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 0 0 = x0' := by
    rw [hx0]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_eq 0
  have e01 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 0 1 = z' := by
    rw [hz]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 0 1 (by decide)
  have e02 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 0 2 = z' := by
    rw [hz]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 0 2 (by decide)
  have e03 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 0 3 = y' := by
    rw [hy]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 0 3 (by decide)
  have e04 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 0 4 = y' := by
    rw [hy]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 0 4 (by decide)
  have e05 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 0 5 = e' := by
    rw [he]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 0 5 (by decide)
  have e10 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 1 0 = z' := by
    rw [hz]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 1 0 (by decide)
  have e11 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 1 1 = p' := by
    rw [hp]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_eq 1
  have e12 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 1 2 = y' := by
    rw [hy]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 1 2 (by decide)
  have e13 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 1 3 = e' := by
    rw [he]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 1 3 (by decide)
  have e14 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 1 4 = e' := by
    rw [he]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 1 4 (by decide)
  have e15 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 1 5 = f' := by
    rw [hf]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 1 5 (by decide)
  have e20 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 2 0 = z' := by
    rw [hz]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 2 0 (by decide)
  have e21 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 2 1 = y' := by
    rw [hy]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 2 1 (by decide)
  have e22 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 2 2 = p' := by
    rw [hp]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_eq 2
  have e23 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 2 3 = e' := by
    rw [he]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 2 3 (by decide)
  have e24 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 2 4 = e' := by
    rw [he]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 2 4 (by decide)
  have e25 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 2 5 = f' := by
    rw [hf]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 2 5 (by decide)
  have e30 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 3 0 = y' := by
    rw [hy]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 3 0 (by decide)
  have e31 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 3 1 = e' := by
    rw [he]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 3 1 (by decide)
  have e32 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 3 2 = e' := by
    rw [he]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 3 2 (by decide)
  have e33 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 3 3 = r' := by
    rw [hr]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_eq 3
  have e34 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 3 4 = s' := by
    rw [hs]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 3 4 (by decide)
  have e35 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 3 5 = k' := by
    rw [hk]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 3 5 (by decide)
  have e40 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 4 0 = y' := by
    rw [hy]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 4 0 (by decide)
  have e41 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 4 1 = e' := by
    rw [he]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 4 1 (by decide)
  have e42 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 4 2 = e' := by
    rw [he]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 4 2 (by decide)
  have e43 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 4 3 = s' := by
    rw [hs]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 4 3 (by decide)
  have e44 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 4 4 = r' := by
    rw [hr]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_eq 4
  have e45 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 4 5 = k' := by
    rw [hk]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 4 5 (by decide)
  have e50 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 5 0 = e' := by
    rw [he]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 5 0 (by decide)
  have e51 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 5 1 = f' := by
    rw [hf]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 5 1 (by decide)
  have e52 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 5 2 = f' := by
    rw [hf]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 5 2 (by decide)
  have e53 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 5 3 = k' := by
    rw [hk]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 5 3 (by decide)
  have e54 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 5 4 = k' := by
    rw [hk]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_ne 5 4 (by decide)
  have e55 : ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix 5 5 = m' := by
    rw [hm]; exact ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix_apply_eq 5
  rw [h0, ((stated z h).submatrix id (Equiv.swap (3 : Fin 6) 4)).charmatrix.det_fin_six]
  simp only [e00, e01, e02, e03, e04, e05, e10, e11, e12, e13, e14, e15, e20, e21, e22, e23, e24, e25,
    e30, e31, e32, e33, e34, e35, e40, e41, e42, e43, e44, e45, e50, e51, e52, e53, e54, e55]
  have t : (X - C (h * z + 1) + C (z ^ 2)) *
    (X - C (G34 z h) + C (G15 z h)) * Q4 z h =
      (p' - y') * (r' - s') * quartic x0' z' y' e' p' f' (r' + s') k' m' := by
    rw [Q4, hx0, hz, hy, he, hp, hf, hk, hm, hr, hs]; congr 2 <;> ring
  rw [t]; clear * -; simp only [quartic]; ring

end Pattern

section Markov

variable {S : Type u} [CommRing S] {q qi u z : S}

/-- The triple eigenvalue. -/
def eigA (q u : S) : S := (q ^ 4 + q ^ 2 + 1) * u ^ 2
/-- The simple positive eigenvalue. -/
def eigB (q u : S) : S := (q ^ 8 + q ^ 6 + 2 * q ^ 4 + q ^ 2 + 1) * u

/-- The entries of the table at the Markov parameter, as polynomials in `q` and `u = (q² + 1)⁻¹`. -/
theorem entries (hq : q * qi = 1) :
    (q - qi) * (q ^ 3 * u) = q ^ 2 * (q ^ 2 - 1) * u ∧
    (q - qi) * (q ^ 3 * u) ^ 2 + q ^ 3 * u = q ^ 5 * (q ^ 2 - 1) * u ^ 2 + q ^ 3 * u ∧
    G15 (q ^ 3 * u) (q - qi) = q ^ 4 * (q ^ 2 - 1) ^ 2 * u ^ 2 + q ^ 2 * (q ^ 2 - 1) * u + q ^ 6 * u ^ 2 ∧
    G34 (q ^ 3 * u) (q - qi) = q ^ 4 * (q ^ 2 - 1) ^ 2 * u ^ 2 + 2 * (q ^ 2 * (q ^ 2 - 1) * u) + 1 ∧
    G35 (q ^ 3 * u) (q - qi) = q^9*u^2 - q^7*u^2 + q^5*u^2 + q^5*u - q^3*u^2 - q^3*u + q*u ∧
    G55 (q ^ 3 * u) (q - qi) = q^10*u^2 - q^8*u^2 + q^6*u - q^4*u^2 + q^2*u^2 - u + 1 := by
  have hz : (q - qi) * (q ^ 3 * u) = q ^ 2 * (q ^ 2 - 1) * u := by linear_combination -q ^ 2 * u * hq
  have h2 : (q - qi) ^ 2 * (q ^ 3 * u) = q * (q ^ 2 - 1) ^ 2 * u := by
    linear_combination (-2 * q ^ 3 * u + q * u + q ^ 2 * qi * u) * hq
  have h3 : (q - qi) ^ 3 * (q ^ 3 * u) = (q ^ 2 - 1) ^ 3 * u := by
    linear_combination (q - qi) * h2 - (q ^ 2 - 1) ^ 2 * u * hq
  refine ⟨hz, ?_, ?_, ?_, ?_, ?_⟩
  · linear_combination q ^ 3 * u * hz
  · rw [G15]; linear_combination ((q - qi) * (q ^ 3 * u) + q ^ 2 * (q ^ 2 - 1) * u + 1) * hz
  · rw [G34]; linear_combination ((q - qi) * (q ^ 3 * u) + q ^ 2 * (q ^ 2 - 1) * u + 2) * hz
  · rw [G35]; linear_combination (q - qi) ^ 2 * (q ^ 3 * u) * hz + (1 + q ^ 2 * (q ^ 2 - 1) * u) * h2 + 2 * q ^ 3 * u * hz
  · rw [G55]; linear_combination ((q - qi) ^ 3 * (q ^ 3 * u) + 3 * ((q - qi) * (q ^ 3 * u)) + 3) * hz +
      (q ^ 2 * (q ^ 2 - 1) * u + 1) * h3 + 3 * (q ^ 2 * (q ^ 2 - 1) * u) * hz

set_option maxHeartbeats 4000000 in
/-- The quartic at the Markov parameter. -/
theorem quartic_markov (hq : q * qi = 1) (hu : (q ^ 2 + 1) * u = 1) :
    Q4 (q ^ 3 * u) (q - qi) = X * (X - C (eigA q u)) ^ 2 * (X - C (eigB q u)) := by
  obtain ⟨e1, e2, e3, e4, e5, e6⟩ := entries (u := u) hq
  have hu' : (C q ^ 2 + 1) * C u = 1 := by rw [← C_1, ← C_pow, ← C_add, ← C_mul, hu]
  rw [Q4, e1, e2, e3, e4, e5, e6]
  simp only [eigA, eigB, quartic, map_mul, map_add, map_sub, map_pow, map_one, map_ofNat]
  generalize C q = q at *
  generalize C u = u at *
  generalize (X : S[X]) = X at *
  linear_combination (
        -X^3*q^8*u + 2*X^3*q^4*u - X^3*q^2*u + 2*X^3*u + 4*X^3 - 2*X^2*q^14*u^3 + X^2*q^12*u^3 + 2*X^2*q^10*u^3 - 5*X^2*q^10*u^2 -
        3*X^2*q^8*u^3 - 7*X^2*q^8*u^2 + 6*X^2*q^6*u^2 - 3*X^2*q^6*u - 2*X^2*q^4*u^3 - 10*X^2*q^4*u^2 - 12*X^2*q^4*u - X^2*q^2*u^3 -
        2*X^2*q^2*u^2 + 6*X^2*q^2*u - X^2*u^3 - 3*X^2*u^2 - 3*X^2*u - 6*X^2 - X*q^20*u^5 + 2*X*q^18*u^5 + X*q^18*u^4 + 2*X*q^16*u^5 -
        6*X*q^16*u^4 - X*q^14*u^5 - X*q^14*u^4 + 5*X*q^14*u^3 + 13*X*q^12*u^4 - 5*X*q^12*u^3 + X*q^10*u^4 - 16*X*q^10*u^3 +
        7*X*q^10*u^2 + 7*X*q^8*u^4 + 18*X*q^8*u^3 + 8*X*q^8*u^2 + 5*X*q^6*u^4 - 21*X*q^6*u^2 + 3*X*q^6*u + 5*X*q^4*u^4 +
        4*X*q^4*u^3 + 9*X*q^4*u^2 + 12*X*q^4*u + 2*X*q^2*u^4 + X*q^2*u^3 - 8*X*q^2*u + X*u^4 + X*u^3 + X*u^2 + X*u + 4*X + q^24*u^7 +
        q^22*u^7 - 3*q^22*u^6 + 3*q^20*u^5 + 4*q^18*u^6 - 6*q^18*u^5 - q^18*u^4 - 9*q^16*u^5 + 8*q^16*u^4 + 6*q^14*u^5 + 3*q^14*u^4 -
        3*q^14*u^3 - 17*q^12*u^4 + 5*q^12*u^3 + 4*q^10*u^4 + 15*q^10*u^3 - 3*q^10*u^2 - 12*q^8*u^3 - 3*q^8*u^2 + q^6*u^3 +
        12*q^6*u^2 - q^6*u - 3*q^4*u^2 - 4*q^4*u + 3*q^2*u - 1) * hu'

/-- The bilinear pairing at the Markov parameter. -/
theorem charpoly_gram_markov (hq : q * qi = 1) (hu : (q ^ 2 + 1) * u = 1) :
    (stated (q ^ 3 * u) (q - qi)).charpoly = X * (X - C (eigA q u)) ^ 3 * (X + C (eigA q u)) * (X - C (eigB q u)) := by
  obtain ⟨e1, e2, e3, e4, e5, e6⟩ := entries (u := u) hq
  rw [charpoly_gram, quartic_markov hq hu]
  have a1 : (q - qi) * (q ^ 3 * u) + 1 - (q ^ 3 * u) ^ 2 = eigA q u := by
    rw [e1, eigA]; linear_combination (-q ^ 4 * u - u - 1) * hu
  have a2 : G15 (q ^ 3 * u) (q - qi) - G34 (q ^ 3 * u) (q - qi) = -eigA q u := by
    rw [e3, e4, eigA]; linear_combination (q ^ 4 * u + u + 1) * hu
  have b1 : X - C ((q - qi) * (q ^ 3 * u) + 1) + C ((q ^ 3 * u) ^ 2) = X - C (eigA q u) := by rw [← a1, C_sub]; ring
  have b2 : X - C (G15 (q ^ 3 * u) (q - qi)) + C (G34 (q ^ 3 * u) (q - qi)) = X + C (eigA q u) := by
    have := congrArg C a2; rw [C_sub, C_neg] at this; linear_combination -this
  rw [b1, b2]; ring

/-- The star pairing at the Markov parameter. -/
theorem charpoly_star_markov (hq : q * qi = 1) (hu : (q ^ 2 + 1) * u = 1) :
    ((stated (q ^ 3 * u) (q - qi)).submatrix id (Equiv.swap (3 : Fin 6) 4)).charpoly =
      X * (X - C (eigA q u)) ^ 4 * (X - C (eigB q u)) := by
  obtain ⟨e1, e2, e3, e4, e5, e6⟩ := entries (u := u) hq
  rw [charpoly_star, quartic_markov hq hu]
  have a1 : (q - qi) * (q ^ 3 * u) + 1 - (q ^ 3 * u) ^ 2 = eigA q u := by
    rw [e1, eigA]; linear_combination (-q ^ 4 * u - u - 1) * hu
  have a2 : G15 (q ^ 3 * u) (q - qi) - G34 (q ^ 3 * u) (q - qi) = -eigA q u := by
    rw [e3, e4, eigA]; linear_combination (q ^ 4 * u + u + 1) * hu
  have b1 : X - C ((q - qi) * (q ^ 3 * u) + 1) + C ((q ^ 3 * u) ^ 2) = X - C (eigA q u) := by rw [← a1, C_sub]; ring
  have b2 : X - C (G34 (q ^ 3 * u) (q - qi)) + C (G15 (q ^ 3 * u) (q - qi)) = X - C (eigA q u) := by
    have := congrArg C a2; rw [C_sub, C_neg] at this; linear_combination this
  rw [b1, b2]; ring

/-- **The radical of the bilinear pairing** is the line of the antisymmetriser when `(q⁴ + 1)(q⁴ + q² + 1)` is not a zero divisor. -/
theorem radical (hq : q * qi = 1) (hz : (q ^ 2 + 1) * z = q ^ 3)
    (hr : ∀ r : S, (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1) * r = 0 → r = 0) {a : HeckeTower S (q - qi)} (ha : a ∈ twH (q - qi) 2) :
    (∀ b ∈ twH (q - qi) 2, towerTr z (q - qi) (b * a) = 0) ↔ ∃ c : S, a = c • anti (q - qi) q := by
  obtain ⟨hbasis, -, htab, -, hM⟩ := gram_every_item (q - qi)
  obtain ⟨hker, -, hmin, hdet, -⟩ := (hM q qi hq rfl).2 z hz
  have mem : ∀ i, pB (q - qi) i ∈ twH (q - qi) 2 := fun i => (hbasis.2 _).2 ⟨Pi.single i 1, by
    simp [Pi.single_apply]⟩
  constructor
  · intro H
    obtain ⟨x, rfl⟩ := (hbasis.2 a).1 ha
    have hv : anti (q - qi) q = ∑ i, (![-q ^ 3, q ^ 2, q ^ 2, -q, -q, 1] : Fin 6 → S) i • pB (q - qi) i := by
      rw [anti_eq]; simp [Fin.sum_univ_six]
    set v : Fin 6 → S := ![-q ^ 3, q ^ 2, q ^ 2, -q, -q, 1] with hvdef
    refine ⟨x 5, ?_⟩
    have hy : ∀ j, ∑ i, stated z (q - qi) j i * (x i - x 5 * v i) = 0 := fun j => by
      have e1 := H _ (mem j)
      have e2 := hker j
      rw [Finset.mul_sum, map_sum] at e1
      rw [hv, Finset.mul_sum, map_sum] at e2
      simp only [mul_smul_comm, map_smul, (htab z _ _).1, smul_eq_mul] at e1 e2
      calc _ = (∑ i, x i * stated z (q - qi) j i) - x 5 * ∑ i, v i * stated z (q - qi) j i := by
            rw [Finset.mul_sum, ← Finset.sum_sub_distrib]; exact Finset.sum_congr rfl fun i _ => by ring
        _ = 0 := by rw [e1, e2]; ring
    have h5 : x 5 - x 5 * v 5 = 0 := by simp [hvdef]
    have hy' : ∀ j : Fin 5, ∑ i : Fin 5, leadingMinor z (q - qi) j i * (x i.castSucc - x 5 * v i.castSucc) = 0 := fun j => by
      have := hy j.castSucc
      rw [Fin.sum_univ_castSucc, show Fin.last 5 = (5 : Fin 6) from rfl, h5, mul_zero, add_zero] at this
      rw [← this]
      exact Finset.sum_congr rfl fun i _ => by rw [hmin]
    have hd : ∀ k : Fin 5, (leadingMinor z (q - qi)).det * (x k.castSucc - x 5 * v k.castSucc) = 0 := fun k => by
      have e : ∀ i, ∑ j, (leadingMinor z (q - qi)).adjugate k j * leadingMinor z (q - qi) j i =
          (leadingMinor z (q - qi)).det * (if k = i then 1 else 0) := fun i =>
        congrFun (congrFun (leadingMinor z (q - qi)).adjugate_mul k) i
      calc _ = ∑ i, (leadingMinor z (q - qi)).det * (if k = i then 1 else 0) * (x i.castSucc - x 5 * v i.castSucc) := by simp
        _ = ∑ j, (leadingMinor z (q - qi)).adjugate k j *
              ∑ i, leadingMinor z (q - qi) j i * (x i.castSucc - x 5 * v i.castSucc) := by
            simp only [← e, Finset.sum_mul, Finset.mul_sum]
            rw [Finset.sum_comm]
            exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => by ring
        _ = 0 := by simp [hy']
    have hx : ∀ i, x i = x 5 * v i := fun i => by
      refine Fin.lastCases ?_ (fun k => ?_) i
      · exact sub_eq_zero.1 h5
      · refine sub_eq_zero.1 (hr _ (hr _ (hr _ (hr _ ?_))))
        linear_combination (q ^ 4 + 1) ^ 3 * (x k.castSucc - x 5 * v k.castSucc) * hdet -
          (q ^ 4 + 1) ^ 3 * (q ^ 2 + 1) ^ 10 * hd k
    rw [hv, Finset.smul_sum]
    exact Finset.sum_congr rfl fun i _ => by rw [smul_smul, ← hx]
  · rintro ⟨c, rfl⟩ b hb
    obtain ⟨y, rfl⟩ := (hbasis.2 b).1 hb
    rw [Finset.sum_mul, map_sum]
    exact Finset.sum_eq_zero fun i _ => by rw [smul_mul_smul_comm, map_smul, hker, smul_zero]

/-- **The spectra of the two pairings.** -/
theorem gram_spectrum_every_item :
    (∀ q qi u : S, q * qi = 1 → (q ^ 2 + 1) * u = 1 →
      -- the two tables of traces
      (∀ i j, towerTr (q ^ 3 * u) (q - qi) (pB (q - qi) i * pB (q - qi) j) = stated (q ^ 3 * u) (q - qi) i j ∧
        towerTr (q ^ 3 * u) (q - qi) (pB (q - qi) i * st (q - qi) (pB (q - qi) j)) =
          (stated (q ^ 3 * u) (q - qi)).submatrix id (Equiv.swap (3 : Fin 6) 4) i j) ∧
      -- their characteristic polynomials
      (stated (q ^ 3 * u) (q - qi)).charpoly = X * (X - C (eigA q u)) ^ 3 * (X + C (eigA q u)) * (X - C (eigB q u)) ∧
      ((stated (q ^ 3 * u) (q - qi)).submatrix id (Equiv.swap (3 : Fin 6) 4)).charpoly =
        X * (X - C (eigA q u)) ^ 4 * (X - C (eigB q u)) ∧
      eigA q u = (q ^ 4 + q ^ 2 + 1) * u ^ 2 ∧ eigB q u = (q ^ 8 + q ^ 6 + 2 * q ^ 4 + q ^ 2 + 1) * u ∧
      -- the radical of the bilinear pairing
      ((∀ r : S, (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1) * r = 0 → r = 0) → ∀ a ∈ twH (q - qi) 2,
        ((∀ b ∈ twH (q - qi) 2, towerTr (q ^ 3 * u) (q - qi) (b * a) = 0) ↔ ∃ c : S, a = c • anti (q - qi) q)) ∧
      -- the bilinear pairing takes the values `1` and `-2a` on two squares
      (towerTr (q ^ 3 * u) (q - qi) (1 * 1) = 1 ∧
        towerTr (q ^ 3 * u) (q - qi) ((pB (q - qi) 3 - pB (q - qi) 4) * (pB (q - qi) 3 - pB (q - qi) 4)) = -(2 * eigA q u)) ∧
      -- signs over an ordered ring
      ∀ [LinearOrder S] [IsStrictOrderedRing S], 0 < eigA q u ∧ 0 < eigB q u) := by
  intro q qi u hq hu
  have hz : (q ^ 2 + 1) * (q ^ 3 * u) = q ^ 3 := by linear_combination q ^ 3 * hu
  refine ⟨fun i j => ⟨gram_page _ _ i j, star_page _ _ i j⟩, charpoly_gram_markov hq hu, charpoly_star_markov hq hu, rfl, rfl,
    fun hr a ha => radical hq hz hr ha, ⟨?_, ?_⟩, ?_⟩
  · exact gram_page (q - qi) (q ^ 3 * u) 0 0
  · obtain ⟨-, -, e3, e4, -, -⟩ := entries (u := u) hq
    rw [sub_mul, mul_sub, mul_sub, map_sub, map_sub, map_sub, gram_page, gram_page, gram_page, gram_page]
    change G15 _ _ - G34 _ _ - (G34 _ _ - G15 _ _) = _
    rw [e3, e4, eigA]; linear_combination 2 * (q ^ 4 * u + u + 1) * hu
  · intro _ _
    have hu0 : u ≠ 0 := fun e => by rw [e, mul_zero] at hu; exact zero_ne_one hu
    have hp : 0 < u := by
      by_contra hn
      have : (q ^ 2 + 1) * u ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by positivity) (not_lt.1 hn)
      rw [hu] at this; exact absurd this (not_le.2 one_pos)
    exact ⟨by rw [eigA]; positivity, by rw [eigB]; positivity⟩

end Markov

end QOU.BraidKnot.ThreeStrandGram
