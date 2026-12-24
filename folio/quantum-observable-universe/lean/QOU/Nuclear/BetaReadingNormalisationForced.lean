import QOU.MassTheory.CentreAveragingRing

/-!
# Which normalisation the β reading uses

Human statement (audit `docs/audits/2026-12-05-np-splitting-sign-is-one-label-bit.md`,
section "Which normalisation the β reading must use"). Read the mass of the proton (or neutron)
as a *state* on its sector algebra `End(W)`, `dim W = 3`: a linear functional that is tracial
(conjugation invariant) and unital (`φ 1 = 1`). Then the normaliser is forced to be `dim W = 3`
(`sector_state_eq`, from `CentreAveragingRing.tracial_state_eq`). The Markov trace
`Tr(K^{⊗3} ·)/[2]³` restricted to the sector is tracial (`K^{⊗3}` is the scalar `q` there) but not
unital: its value on `1_W` is `3q/[2]³`, which is `3/8` at `q = 1`
(`markovRestriction_one_classical`). The Markov normalisation is forced only by stabilisation
(Markov moves across strand number). A difference of two nucleon masses at fixed `n = 3` uses no
stabilisation.

The premise "mass = state on the sector" is the owner's per-state ruling for
`def:sector-labelled-mass` (card 2026-12-05 01:43Z). This file does not prove the premise.
Comm ring only; no ℝ, no measured value.
-/

namespace QOU.Nuclear.BetaReadingNormalisation

open Matrix QOU.MassTheory.CentreAveragingRing

variable {R : Type*} [CommRing R]

/-- A unital tracial reading on the nucleon sector `End(W)`, `dim W = 3`, divides by 3. -/
theorem sector_state_eq (φ : Matrix (Fin 3) (Fin 3) R →ₗ[R] R)
    (hφ : ∀ A B : Matrix (Fin 3) (Fin 3) R, φ (A * B) = φ (B * A)) (h1 : φ 1 = 1)
    (third : R) (h3 : (3 : R) * third = 1) (A : Matrix (Fin 3) (Fin 3) R) :
    φ A = A.trace * third :=
  tracial_state_eq φ hφ h1 third (by simpa using h3) A

/-- The Markov trace restricted to the sector, `A ↦ q · tr A · m`, with `m` the inverse of
`[2]³ = (q² + 1)³ / q³` written cleared: `m · (q² + 1)³ = q³`. Its value on `1_W` is `3 q m`. -/
def markovRestriction (q m : R) (A : Matrix (Fin 3) (Fin 3) R) : R := q * A.trace * m

theorem markovRestriction_one (q m : R) : markovRestriction q m 1 = 3 * q * m := by
  simp [markovRestriction, trace_one]; ring

/-- At `q = 1` (`m · 8 = 1`), the Markov restriction gives `1_W` the value `3/8`, cleared:
`8 · ψ(1) = 3`. So it is not a state on the sector. -/
theorem markovRestriction_one_classical (m : R) (hm : m * 8 = 1) :
    8 * markovRestriction 1 m 1 = 3 := by
  rw [markovRestriction_one]; linear_combination 3 * hm

/-- If the Markov restriction were unital at `q = 1`, then `5 = 0` in `R`. -/
theorem markovRestriction_not_unital_classical (m : R) (hm : m * 8 = 1)
    (hu : markovRestriction 1 m 1 = 1) : (5 : R) = 0 := by
  have h := markovRestriction_one_classical m hm
  rw [hu] at h; linear_combination h

end QOU.Nuclear.BetaReadingNormalisation
