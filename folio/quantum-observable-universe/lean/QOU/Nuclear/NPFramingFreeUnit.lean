import QOU.Nuclear.NPSplitR2Structure

/-!
# A framing-free mass unit: the consistency test (2026-12-07)

Owner card 19:31:45Z, *"Test framing-free [4] for consistency"*. Audit
`docs/audits/2026-12-07-np-framing-free-unit.md`; probe `computations/probes/np_framing_free_unit/`
(preregistered, commit `2d05c897f`).

The electron's class mass is `[4]/q³` on every Hopf-link representative (`σ₁² ∈ B₂`, `σ₁σ₂σ₁ ∈ B₃`,
both stabilisations in `B₄`; probe F1, and `E0BraidClassUnit.hopf_class_mass_indep`). So its `q⁻³` is
not framing: it is the chiral part of the positive Hopf link, whose mirror has `q³[4]`
(`AntiparticleCPImageMass.electron_cp_ratio`). "Framing-free" here means **achiral**: a readout that
gives a mass and its bar image the same value.

## What is proved

1. `achiral_readout_kills_split`: any readout `R` with `R ∘ bar = R` gives the neutron and proton
   sectors the same value, because the neutron sector is the bar image of the proton sector
   (`FlavourWeightSplit.epsP_bar_eq_epsN`). So an achiral reading of **every** mass removes the n–p
   splitting identically. `arith_sector_split_zero` is the arithmetic case on the R2 sector masses.
2. `achiral_parts_differ`: the two achiral parts of the electron, `2·[4]` (twice the geometric one)
   and `[4]/q³ + q³[4]` (twice the arithmetic one), differ by `[4]·(q − 1)²(1 + q + q²)²·q⁻³`: a
   second-order but nonzero gap. So "the achiral part" is not one object.

No measured value enters. Over any commutative ring with `q·qi = 1`, except item 1, which is
about functions on any type.
-/

namespace QOU.Nuclear.NPFramingFreeUnit

/-- An achiral readout (one with `R ∘ bar = R`) cannot tell a sector from its bar image. -/
theorem achiral_readout_kills_split {α β : Type*} (bar : α → α) (R : α → β)
    (hR : ∀ m, R (bar m) = R m) {mp mn : α} (h : mn = bar mp) : R mn = R mp := by
  rw [h, hR]

variable {R : Type*} [CommRing R]

/-- The arithmetic achiral part `m + m̄` of the two R2 sector masses `q·s` and `qi·s`
(`s = t/3` bar-invariant) is the same. -/
theorem arith_sector_split_zero (q qi s : R) :
    (qi * s + q * s) - (q * s + qi * s) = 0 := by ring

/-- `[4]/q³ + q³[4] − 2[4] = [4]·(q − 1)²(1 + q + q²)²·qi³`, with `F` standing for `[4]`. -/
theorem achiral_parts_differ {q qi : R} (h : q * qi = 1) (F : R) :
    F * qi ^ 3 + F * q ^ 3 - 2 * F = F * ((q - 1) ^ 2 * (1 + q + q ^ 2) ^ 2 * qi ^ 3) := by
  have := QOU.Nuclear.NPSplitR2Structure.sym_second_order h 3
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, pow_zero, pow_one, zero_add] at this
  linear_combination F * this

end QOU.Nuclear.NPFramingFreeUnit
