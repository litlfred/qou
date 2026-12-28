# Is the ladder clean exactly when the kernel is bar-even? (qou-zm9b)

**Verdict: no.** The claim is false for both meanings of "bar-even" used in the corpus. It becomes
true when the ladder variable `u = b ħ_q²` is replaced by `q u = b (q + q⁻¹ − 2)`.
Lean: [`QOU/MassTheory/BarEvenLadderVariable.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/BarEvenLadderVariable.lean).

## 1. The claim, stated precisely

Expand at `q = 1 + t`, in `R⟦t⟧`, with `R` a commutative ring.

- **Clean** means that the coefficients `c_k` of `∏ (1 + c_k u^k)` are elements of `R`: they do not
  depend on `q`. If they may depend on `q`, every kernel `1 + u G` is a one-factor ladder, and the
  claim says nothing (`exists_ladder_of_q_dependent`).
- **Bar-even** means fixed by `q ↦ q⁻¹`, or even in `t = q − 1`. These are different conditions.

## 2. What is proved

`R` has no additive torsion, `b² [2]² = [3]`, and for the "exactly when" statements `b(1)` is a unit.
Both involutions and a coupling `b` are shown to exist, so nothing is vacuous.

| Statement | Lean |
|---|---|
| A kernel with a clean ladder in `u` that is bar-even, in either meaning, is constant | `const_of_bar_even_of_ladder_u`, `const_of_even_of_ladder_u` |
| No kernel `1 − u² + O(u³)` with a clean expansion in `u` is bar-even, in either meaning | `not_even_of_c2_shadow` |
| `[2](1 − h²α)` is bar-even and has no clean expansion in `u`, for every `α` | `kernelH_no_series_u` |
| A kernel with value 1 at `q = 1` is fixed by `q ↦ q⁻¹` exactly when it has a clean ladder in `q u` | `bar_even_iff_ladder_qu` |
| A kernel is fixed by `q ↦ q⁻¹` exactly when it is a power series in `q ħ_q² = q + q⁻¹ − 2` | `bar_even_iff_series_x` |

The reason is one line: the involution sends `u` to `q² u`, so `u` is not bar-even, and `q u` is.

## 3. The places that cite the claim

The first four rows below have since left main: on 2026-12-27 the pages built on the fitted `c_3` were
moved to the bin. The verdicts record what their statements used, and are no reason to restore them.

| Place | Uses bar-evenness as a hypothesis? | Verdict |
|---|---|---|
| `conj:q-beta-radius-of-convergence-gate` | no | Stands as stated: a conjecture about the pole of `Σ c_k u^k`. |
| `prop:q-beta-q-eq-one-shadow-gate` | no | Holds: it follows from its hypotheses (H2) and (H3). |
| `rem:q-beta-direction-sanity-gate` | no | Stands: a magnitude screen, not a theorem. |
| `def:q-beta-bar-even-kernel-typeclass` | no | Stands: the class has no bar-even field. Its Lean comments said the invariant is automatic. That is false, and is corrected. |
| `def:mass-side-kernel-formalize-first-gates` | no | Same as above. Its comments said the invariant holds for any kernel. |
| `prop:q-beta-bar-even-kernel-invariant` | proves items 1 to 3 | The three items hold. The closing sentence, on integer powers of `u`, gives the wrong variable. |
| `qbeta-formalize-first-gates-intro`, item 2 | states the claim | Wrong: it says bar-evenness makes the expansion proceed in integer powers of `u`. |
| `kernel-constraints-registry.json`, KC7 and KC10 | imposes both | Incompatible if the coefficients in `u` are independent of `q`. Compatible in `q u`, that is, with `c_k(q) = c_k q^k`. Noted there. |

So every gate keeps its content. What falls is the fourth test, "the kernel must be bar-even", when it
is imposed together with `c_2 = −1` on a ladder in `u` with coefficients independent of `q`.

## 4. Prior work

- In the corpus, `qbeta_b3u_uside_transfer_probe.py` already uses `u ↦ q² u`. The three items of
  `prop:q-beta-bar-even-kernel-invariant` give the failure for the factor `1 − u²`.
- That the invariants of an involution of `R⟦t⟧` form a power series ring in one variable is a
  classical type of result. A web search on 2026-12-27 found papers on invariant rings of formal
  power series, but none was read closely enough to cite. The Lean proof is self-contained.
