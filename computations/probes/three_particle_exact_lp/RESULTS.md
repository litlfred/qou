# Results: exact rational reading-3 LP for the three-particle chain (bean qou-ygwv)

**Run:** 2026-12-15, `python3 exact_lp.py` from this folder (python-flint 0.9.0), 188 s on one core.
Full output: [`run.out.txt`](run.out.txt). Preregistration: [`PREREGISTRATION.md`](PREREGISTRATION.md).

## Verdict: PASS on all three preregistered rules

| Rule | Result |
|---|---|
| 1. Dual feasible on all 1944 states, primal − dual = 0 exactly | **True**, 6 simplex iterations (Bland) |
| 2. g* identical to the 2026-11-29 rational | **True**; μ* and the optimal basis are identical too, and `lp_exact.json` is byte-identical to [`reference_lp_exact_2026-11-29.json`](reference_lp_exact_2026-11-29.json) |
| 3. ILP value 30 at (3,3,3;1,2) and (3,3,3;2,1) | **True** |

* g* = 18.52463809544066611919… (truncated; the exact value is a rational with a 1150-digit numerator and a
  1149-digit denominator, stored in `lp_exact.json`).
* Nonzero duals: μ*(group (8,1)) = 1.0873572908…, μ*(alone₀ (2,1)) = μ*(alone₂ (2,1)) = 0.9587709795…,
  μ*(alone₁ (2,1)) = 1.3302652422….
* The LP gap to the ILP is 30 − g* = 11.475…, as in the 2026-11-29 report.

## What changed from the scratch script, and why it does not change the method

1. **Paths** are relative to the repository, and the outputs are written beside the script.
2. **Block selection** no longer uses `y_lambda_su_n` at 60 mpmath digits with a 10⁻⁴⁰ threshold. It uses the
   exact hook-content value s_λ(1, q) at N = 2 over ℚ, which is zero exactly for shapes with more than two
   rows and positive otherwise. It selects the same five blocks (9), (8,1), (7,2), (6,3), (5,4).
3. **Printing** truncates the exact rationals with integer arithmetic instead of mpmath. The script now holds
   no floating-point step at all.
4. The 37 MB character pickle is still written for reuse but is git-ignored.

## What this does not claim

The physical reading of the LP (confinement heights), the 1.874093 threshold of the 2026-11-29 report §4 and
the four-particle case stay open. No measured value enters; no content block or Lean file changes.
