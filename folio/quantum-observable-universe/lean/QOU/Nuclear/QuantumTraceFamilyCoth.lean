/-
# The `Q_β` functional from the categorical quantum trace: one closed form for every rank

Bean `qou-99qc`. Owner request 2026-11-20: walk the chain from the Frobenius pairing,
the categorical Lagrangian and the non-abelian holonomy, and see where `Q_β` lands.

The mass identity (`def:mass-identity`) reads a braid with the Frobenius form `∫_A`,
which `prop:feynman-categorical-trace` identifies, for `C = Rep(SU_q(N))` acting on
`V^{⊗n}`, with the quantum trace normalised by `dim_q(V^{⊗n})`. Its block weights are
`y_λ = dim_q(V_λ)/[N]^n`. Writing `a = q^N`, a quantum integer shifted by `N` is
`[N + k] = (a q^k - (a q^k)⁻¹)/(q - q⁻¹)`.

`QBetaChiralityReduction.lean` shows that on the typed-crossing difference `Δ_S` the
two-row block `(2,1)` is invisible, so the functional is
`(h[2]/2)·(y_(3) - y_(1³))`, `h = q - q⁻¹`, `[2] = q + q⁻¹`.

## What is proved (generic commutative ring, no `ℝ`, no `sorry`)

* `qtrace_family_closed_form`: `(h[2]/2)(y_(3) - y_(1³)) = (h²/2)·(a² + 1)/(a² - 1)`.
  With `q = e^λ`, `a = e^{Nλ}` this is `(h²/2)·coth(Nλ)`: one function of the rank.
* `qtrace_family_rank_one`: at `a = q` (rank 1) the value is `h[2]/2`, the augmentation.
* `qtrace_family_rank_two`: at `a = q²` (rank 2) the value is
  `(h[2]/2)·(q⁴+1)/(q²+1)²`, i.e. the convention-D trace `z_D = q³/(q²+1)` already ruled.
* `framed_sigma_eq_framed_sigmaInv`: the framing-corrected trace of `def:mass-identity`
  gives `σ` and `σ⁻¹` the same value `q/(q²+1)` at `z_D`.

## Base ring

Every statement is over a commutative ring `R` (AGENTS.md §7c): `x⁻¹` is read as
`Ring.inverse x` and each `x ≠ 0` as `IsUnit x`. Over a field these are the same
statements.

## What is NOT proved

Which rank the decay channel uses. `C = Rep(SU_q(2))` is the corpus's `C`, which gives
`z_D`. The energy scale `E₀` is not touched here. Nothing here selects a rank by its
residual against CODATA (AGENTS.md §NO FITTING).

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-- Ref: [reshetikhin-turaev1990] (quantum trace of Rep(U_q g))
-/
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

namespace QOU.QBeta.QuantumTraceFamilyCoth

variable {R : Type*} [CommRing R]

local notation "ri" => Ring.inverse

/-- The quantum number `(x - x⁻¹)/(q - q⁻¹)`; with `x = q^k` it is `[k]_q`. -/
noncomputable def qnum (q x : R) : R := (x - ri x) * ri (q - ri q)

/-- Weight of the symmetric block `(3)` in `V^{⊗3}`, `V` the rank-`N` fundamental, `a = q^N`. -/
noncomputable def ySym (q a : R) : R :=
  qnum q (a * q) * qnum q (a * q ^ 2) * ri (qnum q (q ^ 2) * qnum q (q ^ 3) * qnum q a ^ 2)

/-- Weight of the sign block `(1³)`. -/
noncomputable def yAlt (q a : R) : R :=
  qnum q (a * ri q) * qnum q (a * ri q ^ 2) *
    ri (qnum q (q ^ 2) * qnum q (q ^ 3) * qnum q a ^ 2)

private theorem inverse_eq_of_mul_eq_one' {x y : R} (h : x * y = 1) : ri x = y := by
  have hx : IsUnit x := IsUnit.of_mul_eq_one (a := x) y h
  calc ri x = ri x * (x * y) := by rw [h, mul_one]
    _ = y := by rw [← mul_assoc, Ring.inverse_mul_cancel x hx, one_mul]

private theorem inverse_inverse' {x : R} (hx : IsUnit x) : ri (ri x) = x :=
  inverse_eq_of_mul_eq_one' (Ring.inverse_mul_cancel x hx)

private theorem inverse_h {q : R} (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 - 1)) :
    ri (q - ri q) = q * ri (q ^ 2 - 1) := by
  apply inverse_eq_of_mul_eq_one'
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  linear_combination (norm := ring1) e2 - ri (q ^ 2 - 1) * e

theorem qnum_eq {q x : R} (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 - 1)) (hx : IsUnit x) :
    qnum q x = (x ^ 2 - 1) * ri x * q * ri (q ^ 2 - 1) := by
  have ex := Ring.mul_inverse_cancel x hx
  unfold qnum
  rw [inverse_h hq hq2]
  linear_combination (norm := ring1) (-(q * ri (q ^ 2 - 1)) * x) * ex

private theorem qnum_sq {q : R} (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 - 1)) :
    qnum q (q ^ 2) = (q ^ 2 + 1) * ri q := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  rw [qnum_eq hq hq2 (hq.pow 2), ← Ring.inverse_pow]
  · linear_combination (-Ring.inverse q*(q^2
      + 1)*(q^3*Ring.inverse q*Ring.inverse (q ^ 2 - 1) - q*Ring.inverse q*Ring.inverse (q ^ 2
      - 1) - q*Ring.inverse q - 1)) * e + (q^2*Ring.inverse q^3*(q^2 + 1)) * e2

private theorem qnum_cube {q : R} (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 - 1)) :
    qnum q (q ^ 3) = (q ^ 4 + q ^ 2 + 1) * ri q ^ 2 := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  rw [qnum_eq hq hq2 (hq.pow 3), ← Ring.inverse_pow]
  · linear_combination (-Ring.inverse q^2*(q^2 - q + 1)*(q^2 + q
      + 1)*(q^4*Ring.inverse q^2*Ring.inverse (q ^ 2 - 1)
      + q^3*Ring.inverse q*Ring.inverse (q ^ 2 - 1) - q^2*Ring.inverse q^2*Ring.inverse (q ^ 2
      - 1) - q^2*Ring.inverse q^2 - q*Ring.inverse q*Ring.inverse (q ^ 2 - 1) - q*Ring.inverse q
      - 1)) * e + (q^3*Ring.inverse q^5*(q^2 - q + 1)*(q^2 + q + 1)) * e2

section Family

variable {q a : R} (hq : IsUnit q) (ha : IsUnit a) (hq2 : IsUnit (q ^ 2 - 1))
  (ha2 : IsUnit (a ^ 2 - 1)) (hn : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (q ^ 4 + q ^ 2 + 1))
include hq ha hq2 ha2 hn h3

private theorem inverse_den :
    ri (qnum q (q ^ 2) * qnum q (q ^ 3) * qnum q a ^ 2) =
      q * ri (q ^ 2 + 1) * (q ^ 2 * ri (q ^ 4 + q ^ 2 + 1)) *
        (a * ri (a ^ 2 - 1) * ri q * (q ^ 2 - 1)) ^ 2 := by
  have e := Ring.mul_inverse_cancel q hq
  have ea := Ring.mul_inverse_cancel a ha
  have e2 := Ring.mul_inverse_cancel _ hq2
  have ea2 := Ring.mul_inverse_cancel _ ha2
  have en := Ring.mul_inverse_cancel _ hn
  have e3 := Ring.mul_inverse_cancel _ h3
  apply inverse_eq_of_mul_eq_one'
  rw [qnum_sq hq hq2, qnum_cube hq hq2, qnum_eq hq hq2 ha]
  · linear_combination (q^4*Ring.inverse q^4 + q^3*Ring.inverse q^3 + q^2*Ring.inverse q^2
      + q*Ring.inverse q + 1) * e + (q^5*Ring.inverse q^5*(a*Ring.inverse a + 1)) * ea
      + (q^5*a^2*Ring.inverse q^5*Ring.inverse a^2*(q^2*Ring.inverse (q ^ 2 - 1)
      - Ring.inverse (q ^ 2 - 1) + 1)) * e2
      + (q^5*a^2*Ring.inverse q^5*Ring.inverse a^2*Ring.inverse (q ^ 2 - 1)^2*(q - 1)^2*(q
      + 1)^2*(a^2*Ring.inverse (a ^ 2 - 1) - Ring.inverse (a ^ 2 - 1) + 1)) * ea2
      + (q^5*a^2*Ring.inverse q^5*Ring.inverse a^2*Ring.inverse (q ^ 2 - 1)^2*Ring.inverse (a ^ 2
      - 1)^2*(q - 1)^2*(q + 1)^2*(a - 1)^2*(a + 1)^2) * en
      + (q^5*a^2*Ring.inverse q^5*Ring.inverse a^2*Ring.inverse (q ^ 2 - 1)^2*Ring.inverse (a ^ 2
      - 1)^2*Ring.inverse (q ^ 2 + 1)*(q - 1)^2*(q + 1)^2*(q^2 + 1)*(a - 1)^2*(a + 1)^2) * e3

theorem qtrace_family_closed_form :
    (q - ri q) * (q + ri q) * ri 2 * (ySym q a - yAlt q a) =
      (q - ri q) ^ 2 * ri 2 * ((a ^ 2 + 1) * ri (a ^ 2 - 1)) := by
  have e := Ring.mul_inverse_cancel q hq
  have ea := Ring.mul_inverse_cancel a ha
  have e2 := Ring.mul_inverse_cancel _ hq2
  have ea2 := Ring.mul_inverse_cancel _ ha2
  have en := Ring.mul_inverse_cancel _ hn
  have e3 := Ring.mul_inverse_cancel _ h3
  have hiq := hq.ringInverse
  unfold ySym yAlt
  rw [inverse_den hq ha hq2 ha2 hn h3, qnum_eq hq hq2 (ha.mul hq), qnum_eq hq hq2 (ha.mul (hq.pow 2)),
    qnum_eq hq hq2 (ha.mul hiq), qnum_eq hq hq2 (ha.mul (hiq.pow 2))]
  simp only [Ring.mul_inverse_rev, ← Ring.inverse_pow, inverse_inverse' hq]
  · linear_combination (-Ring.inverse (a ^ 2 - 1)*Ring.inverse 2*(q
      - Ring.inverse q)^2*(q^19*a^6*Ring.inverse q^9*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - q^19*a^2*Ring.inverse q^9*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)
      + q^18*a^6*Ring.inverse q^8*Ring.inverse a^2*Ring.inverse (q ^ 2 - 1)^2*Ring.inverse (a ^ 2
      - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - q^18*a^2*Ring.inverse q^8*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)
      + q^17*a^6*Ring.inverse q^7*Ring.inverse a^2*Ring.inverse (q ^ 2 - 1)^2*Ring.inverse (a ^ 2
      - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - q^17*a^2*Ring.inverse q^7*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)
      + q^16*a^6*Ring.inverse q^6*Ring.inverse a^2*Ring.inverse (q ^ 2 - 1)^2*Ring.inverse (a ^ 2
      - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - q^16*a^2*Ring.inverse q^6*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - q^15*a^6*Ring.inverse q^9*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)
      + q^15*a^6*Ring.inverse q^5*Ring.inverse a^2*Ring.inverse (q ^ 2 - 1)^2*Ring.inverse (a ^ 2
      - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)
      + q^15*a^2*Ring.inverse q^9*Ring.inverse a^2*Ring.inverse (q ^ 2 - 1)^2*Ring.inverse (a ^ 2
      - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - q^15*a^2*Ring.inverse q^5*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - q^14*a^6*Ring.inverse q^8*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)
      + q^14*a^2*Ring.inverse q^8*Ring.inverse a^2*Ring.inverse (q ^ 2 - 1)^2*Ring.inverse (a ^ 2
      - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - q^14*a^2*Ring.inverse q^4*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - q^13*a^6*Ring.inverse q^9*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - q^13*a^6*Ring.inverse q^7*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - 2*q^13*a^6*Ring.inverse q^5*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)
      + q^13*a^2*Ring.inverse q^9*Ring.inverse a^2*Ring.inverse (q ^ 2 - 1)^2*Ring.inverse (a ^ 2
      - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)
      + q^13*a^2*Ring.inverse q^7*Ring.inverse a^2*Ring.inverse (q ^ 2 - 1)^2*Ring.inverse (a ^ 2
      - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - q^13*a^2*Ring.inverse q^3*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - q^12*a^6*Ring.inverse q^8*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - 3*q^12*a^6*Ring.inverse q^6*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)
      + q^12*a^4*Ring.inverse q^4*Ring.inverse a^2*Ring.inverse (q ^ 2 - 1)^2*Ring.inverse (a ^ 2
      - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)
      + q^12*a^2*Ring.inverse q^8*Ring.inverse a^2*Ring.inverse (q ^ 2 - 1)^2*Ring.inverse (a ^ 2
      - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)
      + q^12*a^2*Ring.inverse q^6*Ring.inverse a^2*Ring.inverse (q ^ 2 - 1)^2*Ring.inverse (a ^ 2
      - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - q^12*a^2*Ring.inverse q^2*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - 2*q^11*a^6*Ring.inverse q^7*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)
      + q^11*a^6*Ring.inverse q^5*Ring.inverse a^2*Ring.inverse (q ^ 2 - 1)^2*Ring.inverse (a ^ 2
      - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)
      + q^11*a^4*Ring.inverse q^5*Ring.inverse a^2*Ring.inverse (q ^ 2 - 1)^2*Ring.inverse (a ^ 2
      - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)
      + q^11*a^2*Ring.inverse q^7*Ring.inverse a^2*Ring.inverse (q ^ 2 - 1)^2*Ring.inverse (a ^ 2
      - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)
      + q^11*a^2*Ring.inverse q^5*Ring.inverse a^2*Ring.inverse (q ^ 2 - 1)^2*Ring.inverse (a ^ 2
      - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)
      + 2*q^10*a^6*Ring.inverse q^6*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - 2*q^10*a^4*Ring.inverse q^4*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)
      + q^10*a^2*Ring.inverse q^6*Ring.inverse a^2*Ring.inverse (q ^ 2 - 1)^2*Ring.inverse (a ^ 2
      - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)
      + q^10*a^2*Ring.inverse q^4*Ring.inverse a^2*Ring.inverse (q ^ 2 - 1)^2*Ring.inverse (a ^ 2
      - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)
      + 2*q^10*a^2*Ring.inverse q^2*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)
      + q^9*a^6*Ring.inverse q^9*Ring.inverse a^2*Ring.inverse (q ^ 2 - 1)^2*Ring.inverse (a ^ 2
      - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)
      + 2*q^9*a^6*Ring.inverse q^7*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - 2*q^9*a^4*Ring.inverse q^5*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - q^9*a^2*Ring.inverse q^9*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - q^9*a^2*Ring.inverse q^9
      + q^9*a^2*Ring.inverse q^5*Ring.inverse a^2*Ring.inverse (q ^ 2 - 1)^2*Ring.inverse (a ^ 2
      - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)
      + 3*q^9*a^2*Ring.inverse q^3*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - q^9*Ring.inverse q^9
      + q^8*a^6*Ring.inverse q^8*Ring.inverse a^2*Ring.inverse (q ^ 2 - 1)^2*Ring.inverse (a ^ 2
      - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1)
      + q^8*a^4*Ring.inverse q^4*Ring.inverse a^2*Ring.inverse (q ^ 2 - 1)^2*Ring.inverse (a ^ 2
      - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - q^8*a^2*Ring.inverse q^8*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - q^8*a^2*Ring.inverse q^8
      + 2*q^8*a^2*Ring.inverse q^4*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - q^8*a^2*Ring.inverse q^2*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - q^8*Ring.inverse q^8
      + q^7*a^4*Ring.inverse q^5*Ring.inverse a^2*Ring.inverse (q ^ 2 - 1)^2*Ring.inverse (a ^ 2
      - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - q^7*a^2*Ring.inverse q^7*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - q^7*a^2*Ring.inverse q^7
      - 2*q^7*a^2*Ring.inverse q^3*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - q^7*Ring.inverse q^7 - q^6*a^2*Ring.inverse q^6*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - q^6*a^2*Ring.inverse q^6
      - 2*q^6*a^2*Ring.inverse q^4*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - q^6*Ring.inverse q^6 - q^5*a^2*Ring.inverse q^5*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - q^5*a^2*Ring.inverse q^5 - q^5*Ring.inverse q^5 - q^4*a^2*Ring.inverse q^4
      - q^4*Ring.inverse q^4 - q^3*a^2*Ring.inverse q^3 - q^3*Ring.inverse q^3
      - q^2*a^2*Ring.inverse q^2 - q^2*Ring.inverse q^2 - q*a^2*Ring.inverse q - q*Ring.inverse q
      - a^2 - 1)) * e
      + (q^10*Ring.inverse q^10*Ring.inverse (a ^ 2 - 1)*Ring.inverse 2*(q
      - Ring.inverse q)^2*(a^2 + 1)*(a*Ring.inverse a + 1)) * ea
      + (q^10*a^2*Ring.inverse q^10*Ring.inverse a^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse 2*(q
      - Ring.inverse q)^2*(a^2 + 1)*(q^2*Ring.inverse (q ^ 2 - 1) - Ring.inverse (q ^ 2 - 1)
      + 1)) * e2 + (-q^10*a^2*Ring.inverse q^10*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse 2*(q - 1)^2*(q
      + 1)^2*(q - Ring.inverse q)^2*(a^2
      + 1)*(q^6*a^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - q^6*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) + 2*q^4*a^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4
      + q ^ 2 + 1) - 2*q^4*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)*Ring.inverse (q ^ 4
      + q ^ 2 + 1) + 2*q^2*a^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2
      + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1) - 2*q^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2
      + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1) + a^2*Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2
      + 1)*Ring.inverse (q ^ 4 + q ^ 2
      + 1) - a^2*Ring.inverse (a ^ 2 - 1) - Ring.inverse (a ^ 2 - 1)*Ring.inverse (q ^ 2
      + 1)*Ring.inverse (q ^ 4 + q ^ 2 + 1) + Ring.inverse (a ^ 2 - 1) - 1)) * ea2
      + (q^10*a^2*Ring.inverse q^10*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)^3*Ring.inverse 2*(q - 1)^2*(q
      + 1)^2*(q - Ring.inverse q)^2*(a - 1)^2*(a + 1)^2*(a^2 + 1)) * en
      + (q^10*a^2*Ring.inverse q^10*Ring.inverse a^2*Ring.inverse (q ^ 2
      - 1)^2*Ring.inverse (a ^ 2 - 1)^3*Ring.inverse (q ^ 2 + 1)*Ring.inverse 2*(q - 1)^2*(q
      + 1)^2*(q - Ring.inverse q)^2*(q^2 + 1)*(a - 1)^2*(a + 1)^2*(a^2 + 1)) * e3

end Family

theorem qtrace_family_rank_one {q : R} (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 - 1)) :
    (q - ri q) ^ 2 * ri 2 * ((q ^ 2 + 1) * ri (q ^ 2 - 1)) =
      (q - ri q) * (q + ri q) * ri 2 := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  · linear_combination (-Ring.inverse 2*(q
      - Ring.inverse q)*(q^4*Ring.inverse q*Ring.inverse (q ^ 2 - 1)
      + q^3*Ring.inverse q^2*Ring.inverse (q ^ 2 - 1)
      + q^3*Ring.inverse (q ^ 2 - 1) - q^2*Ring.inverse q
      - q*Ring.inverse q^2*Ring.inverse (q ^ 2 - 1) - q*Ring.inverse q^2
      + q*Ring.inverse (q ^ 2 - 1) - q - Ring.inverse q*Ring.inverse (q ^ 2 - 1)
      - Ring.inverse q)) * e + (q^2*Ring.inverse q^2*Ring.inverse 2*(q - Ring.inverse q)*(q
      + Ring.inverse q)) * e2

theorem qtrace_family_rank_two {q : R} (hq : IsUnit q)
    (hq4 : IsUnit ((q ^ 2) ^ 2 - 1)) (hn : IsUnit (q ^ 2 + 1)) :
    (q - ri q) ^ 2 * ri 2 * (((q ^ 2) ^ 2 + 1) * ri ((q ^ 2) ^ 2 - 1)) =
      (q - ri q) * (q + ri q) * ri 2 * ((q ^ 4 + 1) * ri ((q ^ 2 + 1) ^ 2)) := by
  have e := Ring.mul_inverse_cancel q hq
  have e4 := Ring.mul_inverse_cancel _ hq4
  have en := Ring.mul_inverse_cancel _ hn
  simp only [← Ring.inverse_pow]
  · linear_combination (-Ring.inverse 2*(q - Ring.inverse q)*(q^4
      + 1)*(2*q^5*Ring.inverse q^2*Ring.inverse ((q ^ 2) ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)^2
      + 2*q^3*Ring.inverse q^2*Ring.inverse ((q ^ 2) ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)^2
      + q^2*Ring.inverse q*Ring.inverse ((q ^ 2) ^ 2 - 1)
      - q^2*Ring.inverse q*Ring.inverse (q ^ 2
      + 1)^2 - q*Ring.inverse q^2*Ring.inverse ((q ^ 2) ^ 2 - 1)
      - q*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)^2
      + q*Ring.inverse ((q ^ 2) ^ 2 - 1) - q*Ring.inverse (q ^ 2
      + 1)^2 - Ring.inverse q*Ring.inverse ((q ^ 2) ^ 2 - 1) - Ring.inverse q*Ring.inverse (q ^ 2
      + 1)^2)) * e + (q^2*Ring.inverse q^2*Ring.inverse 2*(q - Ring.inverse q)*(q^4
      + 1)*(q^5*Ring.inverse ((q ^ 2) ^ 2 - 1)*Ring.inverse (q ^ 2
      + 1)^2 - q^4*Ring.inverse q*Ring.inverse ((q ^ 2) ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)^2
      + 2*q^3*Ring.inverse ((q ^ 2) ^ 2 - 1)*Ring.inverse (q ^ 2
      + 1)^2 - 2*q^2*Ring.inverse q*Ring.inverse ((q ^ 2) ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)^2
      + q*Ring.inverse ((q ^ 2) ^ 2 - 1)*Ring.inverse (q ^ 2
      + 1)^2 - q*Ring.inverse ((q ^ 2) ^ 2 - 1) + q*Ring.inverse (q ^ 2
      + 1)^2 - Ring.inverse q*Ring.inverse ((q ^ 2) ^ 2 - 1)*Ring.inverse (q ^ 2 + 1)^2
      + Ring.inverse q*Ring.inverse ((q ^ 2) ^ 2 - 1) + Ring.inverse q*Ring.inverse (q ^ 2
      + 1)^2)) * e4
      + (-q^2*Ring.inverse q^2*Ring.inverse ((q ^ 2) ^ 2 - 1)^2*Ring.inverse 2*(q - 1)*(q
      + 1)*(q - Ring.inverse q)^2*(q^2 + 1)*(q^4 + 1)*(q^2*Ring.inverse (q ^ 2 + 1)
      + Ring.inverse (q ^ 2 + 1) + 1)) * en

private theorem framed_sigma {q : R} (hq : IsUnit q) (hn : IsUnit (q ^ 2 + 1)) :
    ri (q ^ 2) * (q ^ 3 * ri (q ^ 2 + 1)) = q * ri (q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel q hq
  have en := Ring.mul_inverse_cancel _ hn
  simp only [← Ring.inverse_pow]
  · linear_combination (q*Ring.inverse (q ^ 2 + 1)*(q*Ring.inverse q + 1)) * e

private theorem framed_sigmaInv {q : R} (hq : IsUnit q) (hn : IsUnit (q ^ 2 + 1)) :
    q ^ 2 * (q ^ 3 * ri (q ^ 2 + 1) - (q - ri q)) = q * ri (q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel q hq
  have en := Ring.mul_inverse_cancel _ hn
  · linear_combination (-q*(q^4*Ring.inverse (q ^ 2 + 1) - q^3*Ring.inverse q*Ring.inverse (q ^ 2
      + 1) - q^2 - q*Ring.inverse q*Ring.inverse (q ^ 2 + 1)
      + q*Ring.inverse q - Ring.inverse (q ^ 2 + 1))) * e
      + (q^3*Ring.inverse q*(q - Ring.inverse q)) * en

/-- Framing correction `q^{-2w}` at `z_D`: `σ` (writhe 1, trace `z_D`) and `σ⁻¹`
(writhe −1, trace `z_D - h`) get the same framed value `q/(q²+1)`. -/
theorem framed_sigma_eq_framed_sigmaInv {q : R} (hq : IsUnit q) (hn : IsUnit (q ^ 2 + 1)) :
    ri (q ^ 2) * (q ^ 3 * ri (q ^ 2 + 1)) = q * ri (q ^ 2 + 1) ∧
      q ^ 2 * (q ^ 3 * ri (q ^ 2 + 1) - (q - ri q)) = q * ri (q ^ 2 + 1) :=
  ⟨framed_sigma hq hn, framed_sigmaInv hq hn⟩

end QOU.QBeta.QuantumTraceFamilyCoth
