# Result: q-Clebsch–Gordan proton state for g_A

Pre-registration: `PREREGISTRATION.md` (committed first, 25c7a8066). Producer: `ga_qcg_axial_probe.py`, exact in sympy.

## Exact result
G(q) = (3q^4 - q^2 + 3)/(q^4 + q^2 + 1) = 3 - 4/[3]_q, bar-invariant, G(1) = 5/3.

g_A(q) = G(q)(1 - [2]_q^{-2}) = (3[3]_q - 4)/[2]_q^2.

## Comparison (proton q0)
| | g_A | vs PDG 1.2754(13) |
|---|---|---|
| Classical 5/3 (main) | 1.254504 | -1.64 % (-16.1 sigma) |
| q-CG candidate | 1.268915 | -0.51 % (-5.0 sigma) |

Closes about 69 % of the gap. Not closed. tau_n^{f_C} would move 929.82 s -> 912.42 s (+3.87 %).

## Disclosure
The first run used K^{1/2} = diag(q^{1/4}, q^{-1/4}), i.e. deformation parameter sqrt(q), and gave
1.25814 (-1.35 %). That is a coding error against the corpus convention, which fixes the
quantum dimension of spin-1/2 to [2]_q = q + 1/q (so K = diag(q, 1/q)); the producer now asserts
this. The pre-registration did not state the K normalisation, so a reader should weigh that the
correction moved the result toward PDG.

## Status
Scope (a): this construction alone does not reproduce g_A. No Lean yet; the identity
G = 3 - 4/[3]_q is the next thing to formalise.

## Named conjecture (for the Conditional scorecard row)
**ProtonQCGSpinFlavourState.** The proton spin–flavour state is built with U_q(su(2)) x U_q(su(2))
Clebsch–Gordan coefficients (symmetric coproduct, K = diag(q, q^{-1}) so that [2]_q = q + q^{-1}),
with the classical MS/MA weights 1/sqrt(2), and the axial operator sum_i sigma_z^(i) tau_3^(i) is undeformed.
Under it, g_A = (3[3]_q - 4)/[2]_q^2. Lean carrier: `QOU/StandardModel/ProtonQCGSpinFlavourState.lean` (class, no instance; `gA_eq` derives the g_A form from it, lean-direct exit 0, axioms propext/choice/Quot.sound only).

## Correction 2026-12-03: the -0.51 % is the spin-up proton only
Found by the sibling probe in PR #10937 and re-checked here (lower the spin part with Delta(F)):
| proton member | g_A | vs PDG |
|---|---|---|
| spin up | 1.26891 | -0.51 % |
| spin down | 1.21858 | -4.46 % |
| doublet average | 1.24375 | -2.48 % (worse than classical -1.64 %) |

sum_i sigma_z^(i) tau_3^(i) is not a q-tensor operator, so its expectation depends on the member
of the spin doublet. The state half of the conjecture is derived in #10937; the operator half fails.
So `ProtonQCGSpinFlavourState` as stated is not expected to land, and the Conditional scorecard row
was withdrawn from PR #10904. The Lean class stays as the record of what was tested.
