# Do the higher terms of the muon series cancel? No (2026-12-23)

Thread "Explain the muon and proton q₀ gap". Follows
[`2026-12-23-mu-p-pin-premises.md`](2026-12-23-mu-p-pin-premises.md).
Preregistration: [`PREREGISTRATION.md`](../../computations/probes/muon_series_collapse/PREREGISTRATION.md),
committed before the probe first ran; script and output beside it.
Lean: [`QOU/MassTheory/MuonSeriesCollapse.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MuonSeriesCollapse.lean)
(no sorry; axioms propext, Classical.choice, Quot.sound; any commutative ring).
Nothing is fitted or wired, and no paper block changes. No measured value enters a proof.

## Question

The muon law is m_μ/m_e = V/ħ_q², with V = Vol(4₁) = 2 Cl₂(π/3) and ħ_q = 1 − q⁻¹. If the mass is
the derivative of a quantum invariant of 4₁, then V/ħ_q² is only the leading term. Do all the other
terms cancel, so that the law is exact?

## Literature and corpus

- D. Zagier, *Quantum modular forms*, 2010: the asymptotic series of Kashaev's invariant of 4₁,
  with first coefficients 11/(72√3), and the exponent 3/2 of its logarithmic term.
- S. Garoufalidis, R. Kashaev, *Evaluation of state integrals at rational points*,
  [arXiv:1411.6062](https://arxiv.org/abs/1411.6062): the state integral of 4₁, and its value
  (e^{V/2π} − e^{−V/2π})/√3 at b = 1, used here as the check of the numerics.
- J. E. Andersen, R. Kashaev, *A TQFT from quantum Teichmüller theory*,
  [arXiv:1109.6295](https://arxiv.org/abs/1109.6295): the state integral as an invariant.
- [`2026-12-14-muon-readout-chart-search.md`](2026-12-14-muon-readout-chart-search.md): the logarithmic
  term does not depend on the chart (stated there, not formalised) and the first correction depends
  on the chart through its Schwarzian. The Lean file here formalises the first point and treats all
  orders at once.
- [`2026-11-29-closing-the-muon-carrier-gap.md`](2026-11-29-closing-the-muon-carrier-gap.md), route 2:
  compares the one-loop and two-loop terms with V/12 and 0.

## Exact statement

Write −log Z = V/t + κ log t + c + S(t), S(t) = s₁t + s₂t² + …, and let u = t + O(t²) be a chart.
The readout −d(−log Z)/du equals V/u² to all orders if and only if, with u = t·w(t),

  (V − κt − t²S′)·w² = V·(w + t·w′).

This identity is the Lean definition `Collapses`. The passage from the readout to it is the chain
rule, and is not itself formalised. Results, over a commutative ring R:

| Statement | Lean | Extra hypotheses |
|---|---|---|
| Cancellation in any chart forces κ = 0 | `logCoeff_eq_zero_of_collapses` | none |
| If κ = 0, a chart with full cancellation exists: V/u = V/t + c + S(t) | `exists_collapses` | V a unit |
| Every such chart is this one, for some c | `exists_const_of_collapses` | R torsion-free |
| If that chart is ħ_q = 1 − e^{−t}, then 12 s₁ = V and 24 s₂ = 0 | `collapse_hbar_chart` | R torsion-free |
| With s₂ = ±1/54 there is no cancellation in ħ_q | `not_collapses_hbar_chart` | R torsion-free, 1 ≠ 0 |

Since 1/(1 − e^{−t}) = 1/t + 1/2 + Σ_{k≥1} B_{k+1} t^k/(k+1)!, full cancellation in ħ_q means
s_k = V·B_{k+1}/(k+1)! for every k ≥ 1. The defect is therefore the explicit series

  V/ħ_q − (V/t + V/2 + S(t)) = Σ_{k≥1} (V·B_{k+1}/(k+1)! − s_k) t^k.

This all-orders formula is derived by hand from the Bernoulli series; Lean covers k = 1, 2.
For 4₁, s₁ = 11/(72√3) ≈ 0.0882 up to sign, against V/12 ≈ 0.1691, and s₂ = ±1/54 against 0.
The second mismatch decides the question with integers alone: it needs nothing about V.

## Verdict

**The higher terms do not cancel in ħ_q.** For Kashaev's normalisation κ has size 3/2, so they do not
cancel in any chart. For the state integral κ = 0, so a cancelling chart exists, but it is built
from S itself: the statement "the law is exact in that chart" has no content beyond the choice of
chart, and the chart is not ħ_q, nor any Möbius function of q (these change only c).

## Could they cancel at the single value q₀?

An identity of series says nothing about one value, so the full function was evaluated, not its
series. Z(b) = ∫_{ℝ+i0} Φ_b(x)² e^{−πix²} dx, ħ = 2πb². The exact relative remainder is

  D(ħ) = (ħ²/V)·|d log|Z|/dħ| − 1.

The muon mass needs D = −2.112·10⁻⁷ at the proton value of q₀.

| Reading at the proton q₀ | D | D / needed |
|---|---|---|
| ħ = ħ_q | −4.1023·10⁻⁴ | 1942 |
| ħ = ħ_q, Kashaev normalisation | +7.277·10⁻² | −3.4·10⁵ |
| ħ = log q₀ | −4.5405·10⁻⁴ | 2150 |
| ħ = log q₀, derivative in ħ_q, against V/ħ_q² | +4.5312·10⁻⁴ | −2145 |

The value at b = 1 agrees with the published closed form to 25 digits, and two integration grids
agree to 18. The three known loop terms reproduce the first and third rows to 0.04 %, so nothing
large is hidden beyond the series. All three preregistered predictions held.

## What this rules out, and what it leaves

- Ruled out: the reading "m_μ/m_e is the ħ_q derivative of the 4₁ state integral or of Kashaev's
  invariant, and the rest cancels". The rest is about 2000 times the muon gap or more.
- So V/ħ_q² must be a premise about the leading term alone, or come from another object. The gap of
  211 ppb is not a term of this series: the first term is far too large and nothing cancels it.
- Not covered: other invariants of 4₁, and readouts that are not derivatives.

## The constant 12 of the proton law

The first audit found that the 12 is unlikely to be a coincidence within a family of 6318 laws. The
file `QOU/MassTheory/ProtonConstantNoGo.lean` (another branch, commit effdb4f9f4) proves that a mass rule
valid for every readout and zero at zero readout forces 12·m_e = 0, and that every constant is
consistent with the other premises. The two agree. The no-go says the 12 cannot be derived from
the volume; the scan says only that the number, given the measured masses, is probably not an
accident. The scan is evidence for a missing premise and is not a derivation of it.
