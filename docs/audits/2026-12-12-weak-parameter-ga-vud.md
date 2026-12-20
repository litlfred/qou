# Which weak braid parameter do g_A^(0) and |V_ud| already use? (N30 open item, 2026-12-12)

Scope (a), nothing wired, no Lean class. Prereg [PREREGISTRATION.md](../../computations/probes/weak_parameter_gav/PREREGISTRATION.md) committed before [weak_parameter_probe.py](../../computations/probes/weak_parameter_gav/weak_parameter_probe.py); witness `weak_parameter.witness.json`. Follows [colour and flavour as spectral labels](2026-12-05-colour-flavour-spectral-labels.md) (the N30 weak parameter is unstated; if the weak parameter is also t^3 the two mixed channels coincide) and the uploads-review T4 (mixed channels equal iff a^2 = b^2).

## Literature (comparison only)
Lusztig 2003, Hecke algebras with unequal parameters (two-parameter weights; corpus T4: equal at 1:1, separated by x^8 at 1:3). Corpus weak rows: g_A^(0) = (5/3)[3]/[2]^2, |V_ud|^2 = [2]^2/([2]^2 + 4h^2), h = q - q^-1, both at q0 = t^3 ([weak-axial-cabibbo-cayley](../../folio/quantum-observable-universe/observations/weak-axial-cabibbo-cayley.md)).

## Trials (3 candidate weak parameters; q0 = 1.1099785827513808, t = q0^(1/3))
| weak parameter b | g_A^(0) | vs lattice 1.2630 | V_ud | vs PDG 0.97373 | pass (2 %, 1 %) |
|---|---|---|---|---|---|
| W1 q0 = t^3 (as in the corpus) | 1.25450 | -0.67 % | 0.97906 | +0.55 % | yes |
| W2 t | 1.25050 | -0.99 % | 0.99759 | +2.45 % | no (V_ud) |
| W3 t^2 | 1.25201 | -0.87 % | 0.99049 | +1.72 % | no (V_ud) |

## Result
Only |V_ud| discriminates, and it prefers b = q0 = t^3, the colour parameter. g_A does not discriminate at all: all three candidates land within 1 % of the lattice value (the prediction in the preregistration that W2 and W3 fail both observables was wrong for g_A; the form (5/3)[3]/[2]^2 is nearly flat in b near 1).

Reading, with its limits: the corpus weak rows already evaluate the weak sector at the colour parameter, and the one observable that can tell the candidates apart (V_ud) prefers that choice. By T4, a = b = t^3 makes the two mixed pair channels coincide, so the labelled mass cannot yet distinguish colour-symmetric / weak-antisymmetric from the reverse. This is a consistency fact about the corpus rows, not a derivation of the weak parameter: the V_ud form was itself written at q0, and one observable with a 1 % window is weak evidence against the alternatives. The owner's choice on N30 is not made by this. What would decide it independently: a weak-sector prediction that depends on the mixed-channel split and can be compared (e.g. a parity-violation observable), none of which is defined in the corpus yet. Nothing wired.
