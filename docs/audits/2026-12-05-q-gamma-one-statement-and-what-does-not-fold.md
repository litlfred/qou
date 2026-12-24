# q-Gamma: the one real-place statement, and what does not fold into it

Issue #11976, PR #11992. Builds on `QOU/Core/QGammaTower.lean` and the four q-Gamma notes of
2026-12-05 (continuation ideal, classical translation, braids and relations, regions).

## 1. Literature (checked 2026-12-05)

| Source | Status |
|---|---|
| Askey, *The q-gamma and q-beta functions*, Applicable Analysis 8(2), 125–141, 1978, DOI 10.1080/00036817808839221 | verified (Wikipedia q-gamma page); q-analogue of Bohr–Mollerup |
| Moak, *The q-analogue of Stirling's formula*, Rocky Mountain J. Math. 14(2), 403–414, 1984, DOI 10.1216/RMJ-1984-14-2-403 | verified in one source; the other q-Gamma thread wrote 403–413, so the end page is unresolved |
| Moak, *The q-gamma function for q>1*, Aequationes Math., 1980 | **not verified**; do not cite until checked |
| Gasper–Rahman, *Basic Hypergeometric Series*, 2nd ed., CUP 2004; Jackson 1905 Proc. R. Soc. A 76(508), 127–144 | verified |
| `folio/references/moak1981.json` | is Moak's **q-Laguerre** paper (J. Math. Anal. Appl. 81), not a gamma source |

## 2. What is proved (Lean, `lean`-direct exit 0, axioms propext, Classical.choice, Quot.sound, no sorry)

* `Core/QGammaEulerTower.lean`: over any commutative ring the stages `c_n(a) = ∏_{i<n}(1 − a q^i)`
  are an `AdicCut` for the ideals `(q^n)`. Finite places are free.
* `Core/QGammaEulerBound.lean`, over any ordered commutative ring, division-free:
  `|c_{n+k}(a) − c_n(a)| ≤ E_a² · |a| q^n w`, with `w(1−q) = 1`, `E_a = E(|a| w)`, for `0<q<1`.
  The archimedean facts used are packaged as `ExpLike` (`E(x+y)=E x·E y`, `1+x ≤ E x`, and
  `B qⁿ → 0`).
* `Transcendental/Core/QGammaEulerProductRate.lean`: `ℝ` carries an `ExpLike` (`Real.exp`), so
  `eulerStep_located`: the realised Euler-product stages are a located cut. This is the module's
  one `Archimedean step: T2`.

## 3. Which of the four places fold into that one statement

| # | Place | Folds? | Why |
|---|---|---|---|
| 1 | Euler product convergence | **done** | the statement above |
| 3 | Jackson integral, half-plane | **expected to fold, not yet proved** | `Γ_q(x)` as a Jackson sum is a series in `z = q^x`, a q-binomial tower in `z`. Its rate is the same geometric rate, with `|z| < 1`, which is exactly `x > 0`. So the half-plane is the region where the tower's tail is geometric, not a new input. `q^x = E(x·log q)` is the same `ExpLike`. |
| 4a | `q > 1` | folds | inversion `qInt_inv` (already in Core), no analytic argument |
| 4b | `|q| = 1` | does not fold, and is negative | the rate has `1/(1−q)`; the Euler product has the unit circle as natural boundary. Recorded as a no-go, not an input. |
| 4c | `q → 1⁻` (Moak 1984) | **does not fold** | the rate is not uniform in `q` (it blows up like `1/(1−q)`); recovering classical Γ needs Stirling-type control of a limit in `q`. |
| 2 | q-Wielandt uniqueness | **does not fold** | the tower only fixes values on the q-spiral `{a q^k}`. Uniqueness off it uses holomorphy in `a` (a Laurent expansion of a bounded q-periodic function on `ℂ*` has only the constant term; Liouville). That is the T1 primitive of §7e, "continuing a divided-power index from ℕ to ℂ". |

## 4. Conclusion

Two named analytic statements remain, not one and not four:

* **T2 (done, extends to place 3):** the real place carries an `ExpLike`.
* **T1 (open):** holomorphy in the complex index, from which q-Wielandt uniqueness (place 2) and the
  `q → 1⁻` limit (place 4c) both follow.

Everything else is Core algebra over a commutative ring.

## 5. Next

1. Prove the q-binomial tower in `z` and the Jackson sum equals the product for `|z|<1` (place 3).
2. State the T1 hypothesis with content (not an empty class), then prove q-Wielandt from it.
3. Resolve the Moak end page and the `q>1` reference before any citation reaches a content block.
