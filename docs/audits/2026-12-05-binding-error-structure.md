# Where the production binding error comes from, structurally (2026-12-05)

Diagnostic only; no production number changes. Probe:
`computations/probes/binding_error_structure/binding_error_structure_probe.py`,
witness `binding-error-structure.witness.json`.

## Literature frame
The liquid-drop (Weizsäcker 1935; Bethe–Bacher 1936) basis: volume A, surface A^(2/3),
Coulomb Z(Z−1)/A^(1/3), asymmetry (N−Z)²/A, pairing δ/√A. Projecting AME onto it recovers
the textbook coefficients, which checks the method.

## Method
2484 measured AME2020 nuclides with A ≥ 16. AME binding, production B_pred (with the mirror
rule of PR #11776) and each production piece (edge, face, tetra, hinge, Coulomb) are each
least-squares projected on the five shapes. The piece sum reproduces B_pred to 5e-7 MeV.
The projection is a measurement, not a fit used anywhere.

## Result (MeV)

| term | AME | production | ratio | carried mostly by |
|---|---|---|---|---|
| volume a_v | 15.41 | 9.68 | 0.63 | face 5.15, edge 3.15, tetra 1.10 |
| surface a_s | 16.86 | 5.71 | 0.34 | face 4.14 |
| Coulomb a_c | 0.695 | 0.570 | 0.82 | Coulomb piece 0.611 |
| asymmetry a_a | 22.50 | 9.83 | 0.44 | face 6.37, tetra 2.15 |
| pairing a_p | 12.03 | −0.43 | ≈0 | none |
| rms about own fit | 3.31 | 12.45 | | |

Error budget, % of B_AME (positive = model under-binds):

| nucleus | volume | surface | Coulomb | asymmetry | pairing |
|---|---|---|---|---|---|
| ¹⁶O | +71.9 | −55.5 | −2.2 | 0 | +2.4 |
| ⁴⁰Ca | +67.0 | −38.1 | −4.1 | 0 | +0.6 |
| ⁵⁶Fe | +65.2 | −33.2 | −4.3 | −0.7 | +0.3 |
| ¹²⁰Sn | +67.4 | −26.6 | −6.1 | −4.1 | +0.1 |
| ²⁰⁸Pb | +72.9 | −23.9 | −8.6 | −7.2 | +0.1 |

## Reading
1. The ~31 % error is one structural fact: the bulk bond energy per nucleon is 0.63 of AME.
   Everything else is smaller and of the opposite sign.
2. The surface penalty is a third of AME's (a_s/a_v = 0.59 against 1.09), so lost volume
   binding is partly given back at the surface. That cancellation is why light nuclei look
   better than the volume gap alone implies. The contact-dependent budget (PR #11792,
   Conditional row `binding_contact_budget`) targets exactly this ratio (its a_s/a_v
   1.16–1.19).
3. The corpus Coulomb is 82 % of the liquid-drop value. It is no longer the ×10 gap recorded
   for `B_3d_beta` in the 2026-12-04 anatomy audit.
4. Asymmetry is 44 % of AME's, carried mostly by the face mixed-triangle rule. Pairing is
   absent.
5. Production's non-liquid-drop wiggle is 12.4 MeV rms, against AME's shell structure at
   3.3 MeV. The two correlate only at 0.33, so most of the model's wiggle is lattice-fill
   artefact rather than shells.

Scope (a): a measurement of where the miss sits. Nothing here selects a fix.
