# Where the production binding error comes from (2026-12-04)

Diagnostic only. Nothing here is wired, fitted into production, or used in a
proof. Probe: `computations/probes/binding_error_anatomy/binding_error_anatomy_probe.py`,
witness `binding-error-anatomy.witness.json` (2542 AME2020 nuclides, A ≥ 2,
measured binding; proton q₀ pin).

## Literature

Bethe–Weizsäcker semi-empirical mass formula (Weizsäcker 1935; Bethe–Bacher
1936): volume a_V ≈ 15.8, surface a_S ≈ 18.3, Coulomb a_C ≈ 0.71,
asymmetry a_A ≈ 23.2, pairing a_P ≈ 11–12 MeV, plus shell corrections near
magic numbers (Mayer, Jensen 1949). Nuclear saturation density
ρ₀ ≈ 0.16 fm⁻³, FCC nearest-neighbour spacing ≈ 2.07 fm. These are
**comparison only**: they import other people's fits and must not enter
production (`calibration-and-fitting`).

## Production formula (mass_table_comprehensive → TetrahedralSimplicialEvaluator)

B = E + F + T + H − C, with E edges, F mixed faces, T 2p2n tetrahedra,
H hinges, C Coulomb. Check D1: the probe reproduces the witness B_pred to
5.0e-7 MeV on every nuclide.

## Term status

| piece | status |
|---|---|
| b_pair = m_e·(1+q₀)/ħ³·b1_K2 | Conditional (linear spectral measure) |
| port cap min(1, 3/deg) | Conditional |
| ρ = √([2][3]/[4]), η_TV = [2]²/([3]²[4]) | derived q-integers |
| face / tet / hinge selection rules, geometric-mean caps | choice, not flagged |
| FCC shell order, proton sublattice by parity class | choice, not flagged |
| Coulomb radius `cas` vs `beta` | selection between two routes |
| α in Coulomb | from Form B (Conditional) |
| pairing term | **missing** |
| shell term | **missing** |
| about half the asymmetry | **missing** |

## Findings

1. **Overall strong scale is right.** Best single rescale s = 0.998;
   error 5.510 % → 5.509 % (D4).
2. **The Coulomb is about 10× too weak.** The production Coulomb unit implies a
   nucleon spacing of 21.5 fm (`cas`) or 9.3 fm (`beta`), against 2.07 fm at
   saturation density (D5). ²⁰⁸Pb: C = 83 MeV vs 868 MeV at saturation
   spacing (textbook ≈ 800).
3. **The 5.5 % is a cancellation.** The strong part is also short of a
   textbook strong part (²⁰⁸Pb: strong 1769 MeV, but B_AME 1636 + Coulomb at saturation spacing 868 needs ≈ 2504).
   Rescaling only the Coulomb raises the mean error to 37 %.
4. **Residual shapes (D3).** Residual RMS 71.8 MeV; volume, surface, asymmetry,
   Coulomb, pairing and shell shapes together absorb 98.3 % (RMS 9.3 MeV).
   Diagnostic coefficients: asymmetry −10.2 (≈ half of a_A), Coulomb −0.62
   (≈ the full a_C), pairing +10.2/√A, shell −0.58 per unit distance.
5. **By A band (D2).** Light (A ≤ 16) overbound +11.5 %, mid (17–150)
   underbound −7 % to −3 %, heavy (A > 150) overbound +5.2 %. Heavy overbinding
   matches the weak Coulomb.

No audit in `docs/audits/` documented the Coulomb scale before this one
(corpus grep 2026-12-04).

## What this does not show

The shapes in D3 are textbook fits; their coefficients say what is missing,
not how to derive it. Making production Coulomb correct without also fixing the
strong deficit makes the scorecard worse, which is the honest outcome under the
no-fitting rule. Changing production is an owner decision.

## Applied (owner card 2026-12-04, "B C")

D6 replaces the lattice Coulomb with the corpus Coulomb `coulomb_energy.coulomb_energy_mev(Z, A)`
(CAL-3 length λ̄_π·A^{1/3}, α derived from q₀, derived shapes for A ≤ 16, uniform ball above; no
measured value). Mean binding error 29.73 %, median 31.25 % (2542 nuclides); ²⁰⁸Pb Coulomb 685 MeV.
By band the mean signed error is +1.0 % (A ≤ 16), −21 %, −29 %, −34 % (A > 150): the strong part
is short and the shortfall grows with A.

Option C: production `mass_table_comprehensive.B_pred_MeV` now uses this Coulomb; the lattice value
stays as `B_3d_cas_MeV`. Option B: derivation beans `qou-h1e0` (strong deficit), `qou-o16c`
(asymmetry), `qou-r6r0` (pairing; see `qou-nvoq`), `qou-jn4w` (shell).
