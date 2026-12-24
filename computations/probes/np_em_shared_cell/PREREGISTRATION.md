# Pre-registration: the n−p EM term on the nucleus's own cell length

**Date:** 2026-12-03 · **Beans:** `qou-tcl1`, `qou-tcl3` (also `qou-mbfv`) · **Issue:** #10960
**Written before any probe in this directory was run.**

**Disclosure.** While designing the test I did the arithmetic of P2 by hand, using the arm values
of `2026-11-28-coulomb-cell-radius.md` §3. No other number below has been computed. Nothing is
tuned: the test has no free parameter apart from the cell radius `c`, which the owner left open
with two labelled arms (c = 1, c³ = 3/2). Both arms are reported and neither is adopted.

## What is open (from PR #10923 §7, not repeated here)

With the unit `U_C = α·m_N`, the n−p EM term still needs (i) a readout normalisation and (ii) a
form factor `⟨λ̄_N/r⟩`, a length. On the nucleus side the Coulomb length is `c·λ̄_π·A^{1/3}`, with
`c` open (#9866, owner ruling 2026-11-28).

## Criterion N (normalisation), stated before use

The EM energy of a state is an expectation value: `tr(P O)/tr(P)`, with `P` the projector onto
that state. Dividing the full V³ trace by `[2]_q³` is the expectation in the maximally mixed state
of V³, which is not the nucleon. **Correspondence check:** at q = 1 the result must equal the
classical charge-pair sum Σ_{a<b} Q_aQ_b of the nucleon (0 for p, −1/3 for n). The sector
normalisation meets it (→ −1/3). The `[2]_q³` normalisation does not (→ −1/8, per #10923). So the
`[2]_q³` row, Δt_raw = −0.757 MeV (E07), is excluded by this criterion. That holds even though it is
the row closest to the Cottingham estimate. The q-dependence of the factor (kernel shape, 4 of 6
shapes survive) stays open; this test uses the classical factor on both sides, so that both sides
are at the same order.

## Identification H-cell (the one modelling step; it will be a Lean conjecture class)

The nucleon is the A = 1 cell of the nucleus size law. Its internal charge density is the l = 0
(0s) density of three charged strands, with equivalent-sphere radius `R_N = c·λ̄_π`. The nucleus of
mass number A has `R_A = c·λ̄_π·A^{1/3}`, with the same `c`. Both use the same Coulomb formula as
`computations/coulomb_energy.py`: `E = f·Σ_{a≠b} Q_aQ_b·αħc/r_rms`, with self-terms excluded and
`f` the derived 0s q-Hankel shape factor (its hypothesis, l = 0 occupation, holds for three strands
in 0s as it does for A ≤ 4 nucleons).

## Predictions

- **P1 (algebra, exact).** EM(n−p) / ΔE_C(³He−³H) = [(−2/3)/2]·3^{1/3} = −3^{1/3}/3 = −0.480750…
  It is independent of c, f, α_EM and λ̄_π. This is the main output: it turns tcl1's missing length
  into tcl3's open number c, and gives one c-free test.
- **P2 (absolute).** EM(n−p) = −(2/3)·f·α·m_π/(√(3/5)·c). By hand: arm A (c = 1) ≈ −0.456 MeV,
  arm B (c³ = 3/2) ≈ −0.398 MeV. Sign: neutron lighter from EM (the correct sign).
- **P3 (comparison boundary only).** The literature QED part of m_n − m_p on record is −0.58,
  −1.00 and −1.30 MeV (GLR, BMW 2015, WCM; held in `library/`, quoted from
  `2026-11-27-nucleon-split-two-scale-em.md` §3). Prediction: both arms fall short of the whole
  band (|model| < 0.58 MeV), by a factor of about 1.3–3.3. A shortfall would be a scope (a)
  negative for H-cell alone, not an exclusion.
- **P4 (comparison only).** Applying P1 to the measured ³H/³He binding split (0.7638 MeV, AME2020)
  gives about −0.37 MeV. This uses no model length at all, and also falls short of the band.
- **P5.** The quark self-energy term (Σ Q_a² is 1 for p and 2/3 for n) is excluded by the same
  convention as Z(Z−1). It has the same sign as the pair term. This is reported as open, not
  estimated.
- **P6.** No arm is selected, nothing is wired, no Conditional row is added.

## Kill conditions

If P1 fails as algebra (for example, if `coulomb_energy.py` uses a convention other than
Σ_{a≠b}), the test is restated and the failure is reported. If an arm lands inside the band, that
is reported as is, and it is still not adopted (selection against the target).
