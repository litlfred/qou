<!-- claude-projects-attribution: {"github_login":"litlfred/qou"} -->
# Hydrogen oscillator strengths from the exact dipole table: preregistration (bean qou-zf1b)

Scope (a). Predictions are in `computations/probes/hydrogen_oscillator_strengths_predictions.json`, produced by `hydrogen_oscillator_strengths_predict.py` from the Gamma-moment dipole table of PR 15815, before any NIST value is fetched. Nothing wired.

## Formula (dimensionless, no measured input)
f(nl -> n'l') = (2/3) dE (max(l,l')/(2l+1)) R^2, dE = (1/n^2 - 1/n'^2)/2 Hartree, R the radial element in a0. Shell value f(n -> n') = sum over l, l' = l +- 1 of ((2l+1)/n^2) f(nl -> n'l'). Fine structure and the Lamb shift are not in this test (they move line positions and split components, not the shell f to 0.1 percent order is NOT claimed: see failure rule).

## Predictions (fixed)
Lyman 1->2..8: 0.41620, 0.079102, 0.028991, 0.013938, 0.0077995, 0.0048140, 0.0031834. Balmer 2->3..8: 0.64075, 0.11932, 0.044670, 0.022093, 0.012705, 0.0080356. Paschen 3->4..8: 0.84210, 0.15058, 0.055840, 0.027685, 0.016036. Individual lines in the json (1s-np, 2s-np, 2p-ns, 2p-nd).

## Test and criteria
Compare with NIST ASD hydrogen f-values (the comparison boundary, where the physical claim lives). Where NIST lists fine-structure components, sum them with their statistical weights to the shell value. P1: every shell value with NIST accuracy grade AA or better (at most 1 percent) agrees within 1 percent. P2: all remaining listed values agree within their stated grade. P3: the fine-structure splitting alone moves the shell f by under 0.01 percent for Lyman-alpha (the nonrelativistic table is expected to hold there to the grade of the data, not beyond).
Failure is a scope-(a) negative and is reported with the numbers. An unreachable NIST page is reported as untested, not as a pass.
