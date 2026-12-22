# Path-ordered product and the quantum dilogarithm: what closes (2026-12-13, scope (a))

Owner named two links: path-ordered exponential and dilogarithm.

**Literature first.** Zagier, *The dilogarithm function* (library `zagier-the-dilogarithm-function`); Faddeev–Kashaev quantum dilogarithm; corpus block `quantum-dilogarithm-disambiguation` (records that `Φ_q = ∫ ln_q(1+t)/t dt` is false and that the mass formulae use the bounded `Li₂^q`); `yekutieli-quantum-li.md` (path-ordered product along the Reeb flow). Nothing here re-derives these.

## Proved (Lean, sorry-free, lean-direct exit 0)
`QOU/Core/QPochhammerQDifference.lean` (ring) and `QOU/Transcendental/Core/QPochhammerQDifferenceReal.lean` (the ℝ limit, behind the transcendental boundary):
- `qPoch_qdifference` (any commutative ring): `P_n(qx)(1−x) = (1−qⁿx) P_n(x)` for the finite product `P_n(x) = ∏_{k<n}(1−q^k x)`, the ordered product of step factors along an n-step path.
- `qdifference_limit` (ℝ, 0<q<1): if the partial products converge to `Φ(x)` and `Φ(qx)` then `Φ(qx)(1−x) = Φ(x)`. Convergence is a hypothesis.

## Named gaps (nothing asserted as a class)
1. Convergence of `P_n(x)` (analytic).
2. Relation of `Φ` to the bounded `Li₂^q` of the mass formulae; the naive identification is false per the corpus block.
3. Reduction of the nonabelian path-ordered exponential to this commuting product (needs the noncommutative q-binomial theorem for `y x = q x y`).

No compute row is touched; nothing wired as Derived.
