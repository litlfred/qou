# Results: per-block depths that separate the two-row blocks (qou-9f4h)

Preregistration: [`2026-12-07-klambda-two-row-prereg.md`](2026-12-07-klambda-two-row-prereg.md),
pushed in `1cfec9f83` before any table was computed; its ⁴He addendum in `796e313fc` before any
⁴He number. Probes
[`klambda_two_row_probe.py`](../../computations/probes/klambda_two_row_probe.py) and
[`klambda_two_row_he4_probe.py`](../../computations/probes/klambda_two_row_he4_probe.py),
witnesses `klambda-two-row.witness.json` and `klambda-two-row-he4.witness.json` (ball arithmetic,
256 bits, no float64 in any certified step, no AME input). Lean:
[`MTower/TwoRowDepth.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/TwoRowDepth.lean)
(algebra, over an absolute value on a commutative ring) and its one T2 step
[`Transcendental/…/TwoRowDepth.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/MTower/TwoRowDepth.lean),
sorry-free, standard axioms only.

## Outcome in one line

The four preregistered separating rules fail, as predicted. **The preregistered no-go is
false**: depth functions that separate the two-row blocks and keep `|tower| ≤ 10` exist on every
atom. None of them is a preregistered rule, so none is a derivation; the bean stays open.

## 1. The four rules: all fail (prediction held)

| atom | R-λ₂ | R-λ₂⁺ | R-2j | R-dim | uniform k = 1 |
|---|---:|---:|---:|---:|---:|
| D | −190.37 | −190.77 | 28 045 | 118 333 | 0.4506 |
| T | 268.05 | 267.97 | 136 774 | 330 090 | 3.6886 |
| ³He | −262.77 | −262.81 | 34 855 | 114 323 | 1.5054 |

Each puts `k ≥ 2` on a heavy two-row block (D `(4,2)`, T and ³He `(7,2)`, `(6,3)`), where
`c_λ(2)` is already 24–191 in size. Scope (a): these four rules.

## 2. Test E: the no-go prediction is falsified

Over every function `k : blocks → ℕ` (depths `0…300` exactly, every `k ≥ 300` by the tail bound
of §4), the admissible functions, all decided in balls (no undecided case):

| atom | W = 2 | W = 10 | W = 100 | separating, W = 10 |
|---|---:|---:|---:|---:|
| D | 73 | 260 | 3 930 | 252 |
| T | 610 | 1 200 | 9 421 | 1 192 |
| ³He | 295 | 687 | 2 312 | 671 |

They are of two kinds.

- **Light-block moves.** Uniform `k = 1` with a deeper cut on a block whose terms stay small:
  D `(3,3)` at `k = 2…8`; T and ³He `(5,4)` or `(8,1)` at `k = 2`; and `k = 0` (no product)
  on any block, which drops it to `y_λ f^λ`.
- **Accidental cancellations** between large terms, e.g. D `(4,2)` at `k = 2` (`−191.58`)
  against `(3,3)` at `k ≈ 34–39`; T has five with one block (`(8,1)` or `(6,3)`) at `k ≥ 300` against
  `~10⁷`-sized terms elsewhere.

Neither kind is constant on the two-row blocks, so test E, as preregistered, does not close.

**What does hold** (read off after the run, so a description and not a preregistered claim): a
rule is a function of the shape, so T and ³He, which have the same blocks, must get the same
depths. Among functions with every `k ≥ 1`, the ones admissible on both T and ³He at `W = 10`
are 12, and every one has `k = 1` on the two heavy blocks `(7,2)` and `(6,3)`; at `W = 2` there
are none (uniform `k = 1` already gives T 3.69).

## 3. The pattern read off the run, tested out of sample on ⁴He

From the admissible sets one shape pattern fits all three atoms at `W = 10`:
**P: `k_λ = 2` if `λ₁ − λ₂ ≤ 1` (spin 0 or ½), else 1.** Being read off, it is a selection on
D, T, ³He. Preregistered test on ⁴He (`n = 12`): pass iff `|tower_P| ≤ 10`.

| ⁴He | k = 1 | k = 2 | P | R-λ₂ | R-λ₂⁺ | R-2j | R-dim |
|---|---:|---:|---:|---:|---:|---:|---:|
| tower | −0.5003 | −9.2975 | **−1.5511** | −2 005.6 | −2 005.6 | 186 563 | 499 852 |

**P passes, against the prediction — but the test has no power:** uniform `k = 2` also lands
inside the window on ⁴He. The window that separated depths at `n = 6, 9` does not separate them
at `n = 12`, so this pass is not evidence for P. The four preregistered rules fail on ⁴He too.

## 4. The q-generic step, in Lean

`TwoRowDepth.norm_prod_inv_sub_one_le` (the one archimedean step, T2): in any normed field, if
every `2‖x_j‖ ≤ 1` then `‖Π_{j∈s}(1 − x_j)⁻¹ − 1‖ ≤ exp(2 Σ_{j∈s}‖x_j‖) − 1`. It is the
exponential bound `Π(1 + a_j) ≤ exp(Σ a_j)` on top of Core algebra over an absolute value:
`abv_prod_one_add_sub_one_le`, `abv_inv_sub_one_le`, `abv_prod_inv_sub_one_le`
(`abv(Π w_j − 1) ≤ Π(1 + 2 abv x_j) − 1` for `w_j` inverse to `1 − x_j`), and
`geom_tail_mul_le` (`(Σ_{j<n} r^{K+1+j})(1 − r) ≤ r^{K+1}`, so the sum is at most
`q^{−K}/(q − 1)` at `r = q⁻¹`). Together they let the probe stand one option for all depths
`k ≥ K`, so test E covers infinitely many functions with finitely many values. No measured value
and no `q₀` enter the Lean; `q₀` enters only the certified numerics.

## What this leaves

- The open direction of `qou-9f4h` (a depth that separates two-row blocks) is **not** closed as
  a no-go: the O(1) window admits separating depths. It is not closed as a derivation either:
  the admissible ones are perturbations on light blocks or coincidences, and the one shape
  pattern among them (P) was selected, and its out-of-sample test lacked power.
- A sharper no-go would need a sharper criterion than an order-of-magnitude window. The only
  sharper criterion in the corpus is AME, and scoring against it is selection (`qou-f1wk`:
  the dimensionless → MeV map is still unspecified). This is Finding 1 of the bean again: the
  depth is fixed by the size of the output, not by the mathematics.

Bean `qou-9f4h` stays open (rule 13a).
