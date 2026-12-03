# The EM energy unit: the pion scale is not forced by the word

**Date:** 2026-12-03 · **Beans:** `qou-tcl1`, `qou-tcl3`, `qou-mbfv`
**Pre-registration:** [`PREREGISTRATION.md`](../../computations/probes/em_energy_unit_scale_class/PREREGISTRATION.md), commit `65dd33654`, before the probe.
**Probe:** [`em_energy_unit_scale_class_probe.py`](../../computations/probes/em_energy_unit_scale_class/em_energy_unit_scale_class_probe.py) → `.out.txt`, `.result.json` (sympy exact; mpmath 50 dps; 6/6 checks).
**Lean:** [`QOU/Nuclear/EMUnitScaleClass.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/EMUnitScaleClass.lean): `trace_aba_eq_aab` (any monoid), `aba_isConj_aab` (any group).

## 1. What the EM energy unit is made of

Every Coulomb term on main has the unit `E_u = α_EM · ħc / (c · λ̄)`, times a shape factor and
an A-law. Its pieces and their status:

| piece | value on main | status |
|---|---|---|
| α_EM | derived (CS tower, `_alpha_em_inv_derived`) | conditional on the α tower |
| length class λ̄ | ħc/m_π (CAL-3) | **this audit: not forced** |
| coefficient c | q₀² | Conditional (`CellFibreSteps`, owner ruling on the sign rule) |
| A-law | A^{1/3} | open (volume law; pressure-radius work in #10975, #11007) |

## 2. The argument on record, and why it no longer holds

The 2026-07-13 audit (GAP 1(a)) derived the length class this way: the inter-nucleon bond is the
Vol = 0 Hopf class, CAL-1 enters a link only through `m_e·Vol(K)`, which vanishes there, so "the
unique calibration class with nonzero support on the Vol = 0 bond channel is CAL-3". That audit used
the trefoil electron. Since the 2026-11-28 lepton ruling the electron word is Δ = σ₀σ₁σ₀, a Hopf
closure with Vol = 0, the same class as the pion.

The word-level fact (P1, P2, all as pre-registered):

- σ₀σ₁σ₀ and σ₀²σ₁ are one word up to cyclic rotation. In any group they are conjugate, and any
  trace-like function agrees on them (Lean, generic).
- σ₀²σ₁ is the positive Markov stabilisation of the π⁺ word σ₀² (writhe 2 + 1 = 3 = writhe of Δ).
- Convention-D Markov traces, exact:

  ```
  tr(Δ) = tr(σ₀²σ₁) = z·tr(σ₀²) = q³(q⁴+1)/(q²+1)²
  z·tr(σ₀⁻²)                    = q (q⁴+1)/(q²+1)²     (π⁻, the mirror, separated)
  ```

So under the stabilisation principle (ruling 2026-11-30), no Markov-invariant functional of the word
separates the electron from π⁺. Step (a3) of GAP 1(a) fails: CAL-1's own particle has support on the
Vol = 0 Hopf class. The length class goes from "forced" to a fork {λ̄_e, λ̄_π} at the word level.

This agrees with two corpus facts it builds on: `def:categorical-meson` ("whether the pair is a colour
singlet is a property of the module, not of the word") and the gluon-meson selection audit
(2026-12-01, (b)–(c)). The discriminator, if there is one, has to be module data: the Coulomb charges in
a nucleus act on colour-carrying quark strands, and the electron's do not. That is a reading, not yet a
derivation. It is recorded here as the surviving route and is not formalised as a class, because a
class saying "the unit is the Compton length of the lightest Hopf state in the charges' module" would,
as written, only restate the choice.

## 3. Comparison (data enter only here)

ΔE_C(³He − ³H) with the unit set by each mass, against AME 0.7638 MeV:

| unit | c = 1 | c = q₀² |
|---|---|---|
| m_e (CAL-1) | 0.00347 MeV (×0.0045) | 0.00282 MeV (×0.0037) |
| m_π (CAL-3) | 0.948 MeV (×1.241) | 0.770 MeV (×1.008) |
| m_N (model) | 6.37 MeV (×8.35) | 5.17 MeV (×6.77) |

The m_e arm is off by a factor of about 270, so data close the fork. That exclusion is by data, not by
derivation, and is stated that way. The m_N arm is #10923's α·m_N reading; it is off by ×7.

## 4. Scope

Scope (a) correction to the 2026-07-13 GAP 1(a) classification: its "0-bit class selection" is now a
1-bit fork that the word cannot close. No value changes, nothing is wired, no scorecard row moves. The
EM energy unit on main is α·m_π/c with three of its four pieces still selected or conditional
(table §1). Not a structural exclusion of m_π: the module route is open.

## 5. Verification

Probe 6/6 (sympy exact for P2; P4 uses the corpus `coulomb_energy.py` at 50 dps). Lean: see the PR body
for the lean-direct result and `#print axioms`.
