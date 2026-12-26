# Can a non-perturbative figure-eight readout close the 211 ppb muon gap? No (2026-12-26)

Thread "Explain the muon–proton 211 ppb gap" (owner, 2026-12-26). Follows
[`2026-12-23-muon-series-collapse.md`](2026-12-23-muon-series-collapse.md) and
[`2026-12-26-muon-figure-eight-ye-closure-audit.md`](2026-12-26-muon-figure-eight-ye-closure-audit.md), which left
"a non-perturbative or flavour-non-universal figure-eight readout" open.
Preregistration (committed first), probe and output:
[`computations/probes/muon_nonperturbative_sectors/`](../../computations/probes/muon_nonperturbative_sectors/).
Lean: [`QOU/MassTheory/MuonTransseriesNoRescue.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MuonTransseriesNoRescue.lean).
Nothing is fitted or wired, q₀ is not re-pinned, and no measured value enters a proof.

## Result

The relation m_μ/m_e = V/ħ_q², V = Vol(4₁), is high by 2.112·10⁻⁷ at the proton value of q₀, so a correction must have relative
size D = −2.112·10⁻⁷ ± 0.22·10⁻⁷.

1. **No set of exponential terms makes the law exact as a series (proved).** Exponential sectors never feed back into the power-series
   part, and that part is already off, by about 4·10⁻⁴ at q₀ (computed).
2. **The figure-eight knot's exponential terms are tiny.** At ħ = ħ_q the largest found shifts the ratio by 3.5·10⁻¹², which is
   60,000 times too small.
3. **All five preregistered mechanisms fail.** None comes within a factor 1900.

So the "non-perturbative" half of the open premise is closed for the known invariants of 4₁. What stays open is why V/ħ_q² should hold at all.

## The exponential sectors

The knot 4₁ has three flat connections: geometric (action V), trivial (0) and conjugate (−V). Garoufalidis, Gu, Mariño and
Wheeler give all Stokes constants (conjecturally, with strong numerical support): small integers times powers of
q̃ = e^{−2πi/τ}. So the list of candidate terms is complete, and none has a free coefficient.

| Mechanism | D at q₀ | D / needed |
|---|---|---|
| NP1 Andersen–Kashaev state integral, ħ = ħ_q | −4.1023·10⁻⁴ | 1942 |
| NP1 geometric sector alone (added after the first run) | −4.4605·10⁻⁴ | 2112 |
| NP2 Kashaev-type readout with the trivial sector | +7.2771·10⁻² | −3.4·10⁵ |
| NP2 shift from the trivial sector alone | −3.549·10⁻¹² | 1.7·10⁻⁵ |
| NP3 geometric sector at real q = q₀, against V/(log q)² | +4.7123·10⁻⁴ | −2231 |
| NP3 same, derivative in ħ_q against V/ħ_q² | +1.3792·10⁻³ | −6530 |
| NP4 the q-series G⁽⁰⁾ at q₀, no sector isolated | −0.83 | 3.9·10⁶ |
| NP5 the muon word's own closure T(2,4) (Hopf factor is 1) | +2.680·10⁻² | −1.27·10⁵ |

- **NP1.** The full state integral and the Borel sum of its power series agree to 10⁻²⁷, the numerical noise. It has no exponential
  correction at all at this precision.
- **NP2.** The trivial sector enters Kashaev's invariant with coefficient exactly 1. Check: at N = 63, where 2π/N is close to ħ_q, the invariant minus the
  geometric sum is 1.010375, against 1 + ħ² + (47/12)ħ⁴ = 1.010334. Reaching the gap would need a coefficient near 59,500.
- **NP3.** At real q the sectors are phases of comparable size, and e^{−V/ħ} is not a small quantity. Only
  q̃ = e^{−4π²/log q₀} ≈ 5·10⁻¹⁶⁵ is.
- **NP5** is the flavour-dependent case. The invariant is a partial theta series with an O(ħ) correction, and its exponential term
  is e^{−π²/(2 log q₀)} ≈ 3·10⁻²¹. Multiplying the mass ratio by it was never derived, and it fails anyway.

**Predictions.** P2 to P6 held. P1 failed: it expected an exponential part between 10⁻¹⁹ and 10⁻¹⁶, and there is none.

**Corrections made after the first run**, none of which involves a choice made by size:
- The state integral carries the conjugate sector e^{−V/ħ}φ(−ħ), not the geometric one as the preregistration assumed
  (the 2026-12-23 output already said so).
- The formula for W in NP3 was misread from the paper. The matrix J₋₁(0) is not the identity, and the right combination is
  ½τ^{−1/2}G⁽⁰⁾ + τ^{1/2}G⁽¹⁾. The preregistered check caught this: it failed at order 1, and now agrees to 5·10⁻³⁵.
- Two precision bugs were fixed in reading the coefficients. The first run's output is kept in `probe.first-run.out.txt`.

## What is proved

A transseries is a power series in symbols E_i over R⟦t⟧, for any commutative ring R, any index set, any actions and any coefficients.
θ = t²·d/dt acts with θE_i = A_i·E_i. Setting every E_i to 0 commutes with θ. Hence:

| Statement | Lean |
|---|---|
| θ is a derivation, and E_i behaves as an exponential | `theta_mul`, `theta_symbol` |
| An exact law for the transseries is an exact law for its power-series part | `collapses_of_transCollapses` |
| With the two-loop value ±1/54 of 4₁, no transseries makes the law exact in ħ_q | `not_transCollapses_hbar_chart` |
| A logarithmic term cannot be removed either | `logCoeff_eq_zero_of_transCollapses` |
| The notion is not empty | `transCollapses_of_collapses` |

No sorry; axioms propext, Classical.choice, Quot.sound. The value 1/54 is a hypothesis from the literature. The Lean theorem is about
identities of series. That nothing cancels at the single value q₀ is the numerical part above.

## Which experiment the 9.5σ rests on (comparison only)

| Source of m_μ/m_e | Value | Model value 206.7683264 is off by |
|---|---|---|
| CODATA 2022 | 206.7682827(46) | +211 ppb, 9.5σ |
| Muonium hyperfine splitting | 206.768281(4) | +219 ppb, 11σ |
| Muon and proton magnetic moments | 206.768277(24) | +239 ppb, 2.1σ |
| Muonium 1S–2S | 206.76838(17) | −259 ppb, 0.3σ |

The large significance comes only from the hyperfine route, which uses bound-state QED theory. The routes that do not use the
hyperfine theory allow the model value at 2.1σ and 0.3σ. This does not remove the gap: moving the hyperfine value would need a
shift of about 930 Hz, while the uncalculated terms are estimated at 70 to 85 Hz. A better direct moment ratio (MuSEUM) or
1S–2S frequency (Mu-MASS) would test the relation without that theory.

The Borel sums in the probe were first computed by quadrature. They are now a closed form in the poles of the Padé approximant and
the exponential integral, in ball arithmetic; every printed digit agrees with the first calculation.

## Two remarks on the modules merged earlier

- Four modules had bounds on the measured gap (211 and 212 in units of 10⁻⁹) as theorem hypotheses:
  `MuonFigureEightAndYeClosureBridge`, `MuonGapBorelPadeAndHVPSchemeBridge`, `MuonProtonGapTriangulationAndRadiativeBridge` and
  `BorromeanNormaliserAndMuonSeriesBridge`. Measured values stay out of formal proofs, so this change removes them (owner, by decision
  card, 2026-12-26). What a theorem proved about the terms themselves is kept, now as a bound on the term:
  - `d_s2 > 386/10⁶`, `V_{4_1}(q) − 1 > 3/110`, `68·δ₆ < δ₄ < δ₂`, and the brackets on δ₁, δ₂, δ₃.
  - Removed: `zero_fit_muon_gap_mechanism_classification_bounds`, the radiative and hadronic budget comparisons, the resummed-tail and
    scale-split comparisons, and the comparison of the pins q_α and q_μ. Each took both the gap and the size of the mechanism as
    hypotheses, so it compared given numbers. The numerical comparisons stay in the four probes in `computations/standard_model/`.
  - Renamed, because the name stated a dropped claim: `figure_eight_series_term_cascade`, `muon_proton_triangulation_master_certificate`,
    `qed_twoloop_bekavac_special_values_and_signs`, `dglz_s8_s12_borel_pade_pole_location`; the hadronic theorem is split into
    `decoupled_kernel_leading_neg` and `hvp_hadronic_model_hierarchy`.
- That the gap "cannot come from the proton side" is conditional. It rests on the constant 12, which is not derived, and on Form C for α.

## What stays open

1. Why the ratio should be V/ħ_q², a leading term with no surviving correction.
2. A flavour-dependent mechanism that is not an invariant of 4₁ or of the two words' closures. None is known in the corpus.
3. The constant 12, which belongs to the thread "Find a new proton mass-ratio formula".

## Literature

- S. Garoufalidis, J. Gu, M. Mariño, C. Wheeler, *Resurgence of Chern–Simons theory at the trivial flat connection*,
  [arXiv:2111.04763](https://arxiv.org/abs/2111.04763): eqs. (29), (39), (41a), (54), (59).
- S. Garoufalidis, R. Kashaev, *From state integrals to q-series*, [arXiv:1304.2705](https://arxiv.org/abs/1304.2705).
- K. Hikami, *Quantum invariant for torus link and modular forms*, [arXiv:math-ph/0305039](https://arxiv.org/abs/math-ph/0305039): Theorem 3, eqs. (6.2), (6.6), (6.7).
- T. Gorringe, *Precision Muon Physics*, [arXiv:2611.23043](https://arxiv.org/abs/2611.23043), Table 8.
- M. Eides, *Muonium hyperfine splitting uncertainty revisited*, [arXiv:2510.07281](https://arxiv.org/abs/2510.07281).
- CODATA 2022, [arXiv:2409.03787](https://arxiv.org/abs/2409.03787), eq. (187).
