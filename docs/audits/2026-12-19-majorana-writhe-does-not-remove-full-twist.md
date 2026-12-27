# Does the writhe normalisation remove the full twist? (bean qou-mrsc step (iii), 2026-12-19)

Scope: the reading "q^(-2w) is exactly the removal of the full twist" is excluded (scope (b)), by a proved invariant: the full twist has two distinct eigenvalues, and one scalar cannot fix both. Nothing is wired; no measured value enters. This does not derive the Majorana scale, which stays the premise `MajoranaCondensateScalePremise` (no instance).

## Answer first

1. **No.** In the two-strand Hecke algebra the full twist `Δ² = σ₁²` acts on the two eigenlines of `σ₁` by `q²` and `q⁻²`. The mass identity's framing correction multiplies by one scalar, `q^(-2w)` (`w = 2` for `Δ²`, so `q⁻⁴`). A scalar `c` with `c q² = 1` and `c q⁻² = 1` forces `q⁴ = 1`. So the correction cannot remove the twist; scaled by `q⁻⁴` the eigenvalues become `q⁻²` and `q⁻⁶`, neither equal to 1.
2. **The Hopf closure of `Δ²` has mass `(q⁴+1)/(q⁴(q²+1))`**, not 1 and not `1/[2]`. It equals 1 at `q = 1` only. So `ν` and `ν̄` do not get the equal mass `1/[2]` from this normalisation, and the "consistent with Majorana" conclusion in the ranking row does not follow from it.
3. **What survives.** The calibration holds: `m(σ₁ closure) = 1` and the formula in `mass-identity.md` for the Hopf mass is confirmed. `seesaw_scale_exponent_free` and `twist_eigen_majorana_no_hierarchy` are untouched: the exponent `k` is still an input.

## Literature first

Corpus: `mass-identity.md` (braid-class framing correction), `MajoranaCondensateScale.lean` (twist eigenvalues), `2026-12-18-sm-conditional-pmns.md` §7-9. External: Elias and Hogancamp, arXiv 1801.00191 (full-twist eigenvalues on Specht modules, `q^{2·content}`), cited in the Lean file; not re-fetched.

## Test

Preregistered in the header of [`majorana_writhe_full_twist_probe.py`](../../computations/eightfold/majorana_writhe_full_twist_probe.py), exact sympy, five claims, no free parameter: Q1 calibration `m(σ) = 1`, Q2 Hopf mass as stated, Q3 `m(Δ²) ≠ 1` but equal at `q = 1`, Q4 scaled eigenvalues `q⁻², q⁻⁶`, Q5 `m(Δ²) ≠ 1/[2]`. All true.

Lean, sorry-free, generic over a commutative ring, lean-direct exit 0: [`MajoranaWritheDoesNotRemoveFullTwist.lean`](../../folio/quantum-observable-universe/lean/QOU/EightfoldWay/MajoranaWritheDoesNotRemoveFullTwist.lean): `no_scalar_removes_full_twist` (`q⁴ = 1` from the two eigenvalue conditions) and `writhe_two_scaled_eigenvalues`.

## What this does not show

The ranking row spoke of "the writhe normalisation in `def:mass-identity`". I read it as the braid-class factor `q^(-n-2w)` of the Braid classes paragraph; there is no other writhe factor in that block. A different normalisation that is not a single scalar per class is not excluded. The mass of the twist as an operator, rather than of its closure, is not computed here.
