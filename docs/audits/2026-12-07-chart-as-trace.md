# Mass tower: the centre chart against a trace chart (gaps B1, B5), 2026-12-07

Inventory rows B1 and B5 of `2026-12-07-mass-binding-conditionals-inventory.md`: the production
chart `R̂ᶜ_k = [k+1]ⁿ J_k(E_Z(W)†E_Z(W)) / J_k(W)²` uses the centre average `E_Z`, which is not a
trace of the word, so the cut laws `chart_chain` / `chart_chain_normalised`
(`ChainChartFactorisation.lean`) do not apply, and `E_Z` is not invariant under Markov
stabilisation. The discharge route named there: show `E_Z` agrees with a trace on the words used,
or move the chart to a trace. This audit settles the first branch (it does not hold) and states
the price of the second. No measured value enters any statement or the comparison. No content
block and no production code is changed.

## Literature first

- **Conditional expectations and Pythagoras.** Tomiyama (1957, *Proc. Japan Acad.* 33) and
  Umegaki (1954, *Tôhoku Math. J.* 6): a trace-preserving conditional expectation `E_B : A → B` is
  a `B`-bimodule map. In `L²(A, tr)` it is the orthogonal projection `e_B` onto `L²(B)`
  (Jones, *Index for subfactors*, Invent. Math. 72 (1983) §3, the basic construction), so
  `‖x‖² = ‖E_B x‖² + ‖x − E_B x‖²`. Our `pythagoras` is this identity, proved in the algebraic
  form the production uses (any ring, no positivity).
- **The centre.** In a finite-dimensional semisimple algebra the trace-preserving conditional
  expectation onto the centre is the block average `⊕_J (tr_J x_J / d_J) 1_J`, independent of the
  trace weights; the corpus proves it is forced (`CentreAveragingRing.tracial_state_eq`).
- **Markov (Ocneanu) trace.** Freyd–Yetter–Hoste–Lickorish–Millett–Ocneanu, Bull. AMS 12 (1985);
  Jones, *Hecke algebra representations of braid groups and link polynomials*, Ann. Math. 126
  (1987), Thm 5.1: for each `z` there is a unique trace on `H_∞(q)` with `tr(x g_n) = z tr(x)`.
  Its weights on the blocks are the (q-)dimensions; positivity at real `q` and the Jones–Wenzl
  quotients: Wenzl, *On sequences of projections*, C. R. Math. Rep. Acad. Sci. Canada 9 (1987),
  and *Hecke algebras of type Aₙ and subfactors*, Invent. Math. 92 (1988).
- **Why `E_Z` is not Markov.** The centres are not nested (`Z(H_n) ⊄ Z(H_{n+1})`), so the square
  `Z(H_n) ⊂ H_n ⊂ H_{n+1}` is not a commuting square in the sense of Popa (1983) /
  Goodman–de la Harpe–Jones, *Coxeter graphs and towers of algebras* (1989, §4.2): the centre
  expectation does not intertwine with the inclusion. This is the literature form of B5.
- **Corpus.** `CentreChartVsTrace.lean` already has `tr = tr ∘ E_Z` (the linear trace agrees),
  the chart deficit from `1` as a Plancherel variance (`chart_gap_lagrange`) and the mixed-shape
  failure of the scalar cut. Not in the corpus before this audit (grep for `pythag`, `off-centre`,
  `rchain` with a dagger): the quadratic comparison of the two charts and the cut law for the
  dagger chart.

## What is proved

`folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/CentreTraceChart.lean`, verified
with lean-direct (Lean 4.24.0, restored cache), no `sorry`, standard axioms only.

| Theorem | Statement | Axioms |
|---|---|---|
| `pythagoras` | trace-preserving bimodule `E` commuting with the dagger `s`: `tr(s a·a) = tr(s(Ea)·Ea) + tr(s(a−Ea)·(a−Ea))` | propext |
| `chart_gap` | `(rʰ − rᶜ) tr(a)² = tr(s(a−Ea)(a−Ea))`: the charts differ by exactly the off-centre energy | propext, Quot.sound |
| `chart_eq_iff_central` | faithful paired form, `tr a ≠ 0`: `rʰ = rᶜ ⟺ E a = a` | propext, Quot.sound |
| `centre_chart_le` | positive paired form (ordered ring): `rᶜ ≤ rʰ` | propext, Classical.choice, Quot.sound |
| `blockAvg_tr`, `blockAvg_left`, `blockAvg_right`, `blockAvg_T` | the production `E_Z` on `Π_J Mat_{d_J}` (block average, weights `w_J`, transpose) meets every hypothesis | standard |
| `block_pythagoras` | Pythagoras for the production centre chart verbatim | propext, Classical.choice, Quot.sound |
| `rchain_dagger` | anti-multiplicative dagger: `rchain (s∘a) n = s (chain a n)` | propext |
| `traceChart_chain` | on a braided Markov tower, the trace chart `tr(s x·x)/tr(x)²` of a chain is the product of the piece trace charts (`chart_chain` with `a′ = s∘a`) | propext, Classical.choice, Quot.sound |
| `traceChart_idle` | Markov law `tr(ιx) = c·tr x`, `ι` multiplicative and dagger-compatible: the normalised trace chart is unchanged by an idle strand | propext, Quot.sound |

**Answer to "on which words does `E_Z` agree with a trace".** Exactly the central words (`E a = a`),
and the difference functional `a ↦ J_k(W†W) − J_k(E_Z W† E_Z W)` is the off-centre energy
`Σ_J [J+1] ‖M_J − (tr M_J/d_J) 1‖²_F`, nonnegative, with kernel the centre. It detects every
non-scalar channel matrix. The linear trace never sees the difference (`tr = tr ∘ E_Z`); only the
quadratic chart does. Also: the centre chart of `W` is the trace chart of the element `E_Z(W)`
(trivially, `E_Z` is idempotent and commutes with `†`), but `E_Z` is not multiplicative on chains,
so this does not give the cut law.

## Numeric comparison (preregistered)

`computations/probes/mtower/chart_as_trace/` — `PREREGISTRATION.md` (committed first),
`chart_as_trace_probe.py`, `chart_as_trace_probe.out.txt`. Same words, `q₀`, fusion engine and slot
function as `computations/mtower_colour_fidelity.py`; arb 360 bits; K = 6.

1. **Pythagoras holds on every production piece and colour** within the arb balls (max
   `|residual| − radius = 0`), with `J_k(W†W)` computed independently on the doubled word. So the
   production dagger is the transpose in the path basis, as predicted.
2. **`Rʰ_k > Rᶜ_k` strictly for every piece and k** (predictions 2 and 3 hold: no production piece
   is central). The gap is not small: `Rʰ/Rᶜ − 1` is 0.59 (p, k=1), 0.97 (n, k=1),
   0.0031 (G, k=1), 0.081 (G, k=2), and grows with k to 10–10⁴ (e.g. bond.n, k=6: 1.18·10⁴).
3. **Bindings (dimensionless, K = 6 partial sums, common strand space):**

   | | centre (production chart) | trace chart | trace/centre |
   |---|---|---|---|
   | B(²H), cell P | 0.4465 | −0.00303 | −0.0068 |
   | B(⁴He), cell P | 1.1710 | 0.01071 | 0.0091 |
   | B(²H), cell G | 0.2399 | 0.1609 | 0.671 |
   | B(⁴He), cell G | 0.7197 | 0.4827 | 0.671 |

   In cell P the trace chart nearly cancels the binding (and flips the ²H and ³H signs); in cell G
   it keeps the shape (every nucleus is a multiple of one bond) and scales it by 0.67.
4. **Idle strands:** the trace chart of `spect.Y` equals that of `Y` to 10⁻⁸⁹ (the Markov law,
   `traceChart_idle`); the centre chart does not (B5).
5. **Not preregistered, added after the run (context):** conjugating a nucleon word by `σ₀`
   leaves the centre chart unchanged exactly and moves the trace chart by 58–84 % (k ≤ 3).

## What remains open

- **The trade-off is structural, not numerical.** The centre chart is a class function (why it
  was chosen, ruling 2026-12-04, N23 retired) but has neither the cut law nor stabilisation
  invariance; the trace chart (`QOU_MTOWER_CHART=herm`) has both (`traceChart_chain`,
  `traceChart_idle`) but is not a braid-class invariant. Moving production to the trace chart would
  reopen N23 and change every binding (table above). That is an owner decision
  (`ask-owner-before-changing`); nothing here changes production.
- `traceChart_chain` needs a braided Markov tower: proved for colour 1 (Hecke colimit trace);
  colour `k ≥ 2` still needs the `k`-cabled trace to be one (B2).
- The memberships `s(a k) ∈ T.H(c(k+1))`, `s(a k) ∈ shifted T (c k)` are hypotheses; for the
  reversed-word dagger they hold letter by letter, but no corpus lemma states it for `HeckeAlgebra`.
- Not searched here: a chart that is both a class function and has the cut law. A constraint: by
  `chart_eq_iff_central` any chart of the form `tr(s(Pa)Pa)/tr(a)²` with `P` a conjugation-invariant
  trace-preserving bimodule projection agrees with the trace chart only on `P`-fixed words.

## Verdict

B1's first discharge route is closed negatively and exactly: `E_Z` agrees with a trace chart only on
central words, the production pieces are not central, and the discrepancy is the off-centre energy,
O(1) at k = 1 and growing with k. The second route is now proved on the Lean side (the trace chart
has the cut law and idle-strand invariance, for colour 1 unconditionally), at the cost of
braid-class invariance and of substantially different bindings. B1/B5 are narrowed to one owner
choice plus B2; they are not discharged.
