# The axial factor [3]/[2]² is free once a two-strand current is allowed (2027-01-02)

Follows `def:weak-axial-cabibbo-cayley` and its conflict paragraph (PR 22727). It also follows the
[24 December premises note](2026-12-24-weak-coupling-premises.md) and the [remaining gaps](2026-12-24-weak-coupling-remaining-gaps.md).
No page, label or number changes. No measured value is used, and nothing was chosen by closeness to a measurement.

Lean: [`AxialTwoStrandCurrent.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/AxialTwoStrandCurrent.lean).
It is stated over a commutative ring, with no `sorry`.
Exact check: [`two_strand_check.py`](../../computations/probes/nucleon_covariant_one_body/two_strand_check.py).
It works symbolically in q = p², and reuses the state and operators of `verify.py` in the same folder.

## Result

Take the mirror-invariant nucleon of the premises note, and a covariant two-strand axial current: spin Z on one strand, isospin Z on another.
Per unit of isospin charge, its element is exactly −1/[3]_q for every q.
The check runs all four braid transports that `verify.py` uses, and gives the same value for each.
At q = 1 it is −1/3.

Write κ for the strength of the two-strand current, and let T = [3]_q. Then T·g_A = T·g − κ, where g = (T² + 1)/(T(T − 1)) is the one-strand value.

- `factor_one_iff`: if T is not a zero divisor, then g_A = g exactly when κ = 0.
- `every_value`: every g_A occurs for some κ.
- `kappa_of_closure_factor`: suppose g_A = g·T/(T + 1), the closure-trace factor [3]/[2]² (using [2]² = [3] + 1).
  Then (T² − 1)κ = T² + 1. At q = 1 this is κ = 5/4.

## Reading

Among the premises of the one-strand derivation is "the binding of the quarks adds no current of its own".
Under it, the factor is 1. Without it, the factor is free, because nothing in S0 to S2 or in the action fixes the strength of a current produced by binding.
The N63 cut removes only a fundamental two-quark weak term.
A derivation of [3]/[2]² along this route would have to derive κ = ([3]² + 1)/([3]² − 1) from the binding. Nothing in the paper does this.
The other two premises (no orbital motion; spin braiding at the same q) are not treated here.

## The three gaps of choices 36 and 37 are one number each

On the nucleon, every (adjoint, adjoint) current is a multiple of one fixed operator (`prop:nucleon-q-tensor-element`).
So a current of this kind, whether it acts on one strand or on several, changes the element only through one number.
This holds for the isovector magnetic current as well as for the axial current.
Write T·G = T·g − κ, where κ is the total two-strand strength of the channel.

- **Shared element (choice 36).** Given magnetons in the ratio of the charges, the one-strand parts of the two channels agree.
  The two elements are then equal exactly when κ_M = κ_A (`shared_iff_equal_strength`).
  So the shared element is not "no two-strand electromagnetic current". It is "equal two-strand strengths".
  Nothing fixes κ_M. The paper's own moment-ratio row already uses a two-pion (Miyazawa) exchange current, which is two-strand and isovector (`mu_p_mu_n`, Cluster2BCQEDKashaevAndStructuralDischargeBridge).
  So the absence of a two-strand electromagnetic current is not derivable, and the paper does not assume it elsewhere.
- **The 5/3 away from q = 1 (choice 37).** Suppose the coupling per unit of charge is the constant 5/3.
  Then 3(T − 1)κ = −(2T + 1)(T − 3) (`kappa_of_constant_five_thirds`).
  That is zero at q² = 1 and nonzero for q² ≠ 1. So no one-strand reading gives 5/3 at q ≠ 1. The constant is a two-strand strength in disguise.
- **The depletion (choice 37).** The page's value (5/3)[3]/[2]² is also one value of κ: (T² − 1)κ = T² + 1 relative to g.
  Relative to the constant 5/3 it is the factor alone.

So each of the three asks reduces to the size of a binding current in its channel. Nothing in S0 to S2 or in the action fixes these sizes.
A derivation would need the current produced by the binding, computed from the model's own dynamics. The paper has no such computation.

## Literature

Two-body axial currents from meson exchange in nuclei are standard: Chemtob and Rho, Nucl. Phys. A 163 (1971) 1.
Their effective-theory form is in Park, Min and Rho, Phys. Rept. 233 (1993) 341.
The quenching of g_A in nuclei from two-body currents is in Gysbers et al., Nature Phys. 15 (2019) 428, arXiv:1903.00047.
The result here is the braid-covariant, q-deformed analogue on a single nucleon. It is not claimed as new physics.

Owner card tap 2027-01-02 09:06:26Z, option "Yes, Lean and audit only".
