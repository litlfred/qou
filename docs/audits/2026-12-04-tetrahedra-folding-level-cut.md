# Tetrahedra folding: convergence and per-level error cut for Vol(4₁)

Date: 2026-12-04. Owner question (Carl): *"can we see convergence by working on
tetrahedra folding? use Navier–Stokes to bound errors better?"*

## Literature first

- Kashaev (1997): the 4₁ invariant is `⟨4₁⟩_N = Σ_{k<N} ∏_{j≤k} |1 − ζ_N^j|²`.
- Andersen–Hansen (2006), doi:10.1142/S0218216506004555: volume conjecture for 4₁,
  with `⟨4₁⟩_N ~ 3^{−1/4} N^{3/2} e^{N·Vol(4₁)/2π}`.
- Garoufalidis–Zagier (Res. Math. Sci. 10, 2023): the full asymptotic series; its
  first correction is `11π/(36√3)/N` (in qou: `QOU/Observations/FigureEightKashaevOscillation.lean`).
- Detcherry–Kalfagianni–Yang (Quantum Topol. 9, 2018, arXiv:1701.07818): Turaev–Viro
  (6j state sum) of the 4₁ complement grows at the same rate. This is the literal
  "tetrahedra" (6j-symbol) form of the same limit.

## What was already in qou

The 4₁ volume conjecture is proved sorry-free in Lean:
`QOU/Transcendental/BraidKnotOctonion/FigureEightVolumeSqueeze.lean`
(`tendsto_log_kashaev_vol`), together with the exact argmax `⌊5N/6⌋`
(`KashaevArgmax`), Gaussian tails (`KashaevTailBound`), the peak value to `O(1/N)`
(`KashaevLogAsymptotic`) and the constant `3^{−1/4}` (`KashaevCSigma`).

Tetrahedra reading: 4₁ is two regular ideal tetrahedra. The Kashaev term is a square,
`g_k = (∏_{j≤k} 2 sin(jπ/N))²`, one factor per tetrahedron (`log_kashaevProd`). The
ratio `g_{k+1}/g_k = (2 sin θ)²` crosses 1 exactly at `θ = π/6, 5π/6`, the angles
set by the regular tetrahedron's dihedral angle `π/3`, and the peak carries
`Vol(4₁) = 2·3Λ(π/3)`, one `3Λ(π/3)` per tetrahedron.

## New in this PR

`QOU/Transcendental/BraidKnotOctonion/KashaevLevelCut.lean` (sorry-free) turns the
limit into an explicit statement at each level `N ≥ 6`:

    L_N ≤ Vol(4₁) ≤ R_N,
    L_N = (2π/N) log⟨4₁⟩_N − (2π/N) log N − 4E(N),
    R_N = (2π/N) log⟨4₁⟩_N + 4E(N) + (10π/3N) log 2,

with `E(N) = masterErr N` (explicit, `O(log N / N)`). The new step is the right
side: the squeeze's lower envelope is `−2·Cl₂(x_N)` at the moving grid point; the
mean value theorem with `Cl₂′ = −log(2 sin(t/2)) ≥ −log 2` pays for the offset
`5π/3 − x_N ≤ 5π/3N`. This is the per-level cut `{L_N | R_N}` in the
surreal/quantale error bookkeeping. Theorems: `vol41_mem_level_cut`,
`abs_two_pi_log_kashaev_sub_vol_le`.

## Probe (numerical, not a proof)

`computations/probes/kashaev_level_cut/level_cut_table.py` (mpmath, 60 digits):

| N | (2π/N)log⟨4₁⟩_N − Vol | band below | band above | ⟨4₁⟩_N / AH model − 1 |
|---|---|---|---|---|
| 96 | 0.431 | 4.47 | 3.85 | 5.9e-3 |
| 768 | 0.0793 | 0.890 | 0.779 | 7.2e-4 |
| 3072 | 0.0241 | 0.278 | 0.244 | 1.8e-4 |

The band is about ten times the true gap. That is expected: the true gap is
dominated by `(3π/N) log N` from the `N^{3/2}` prefactor. After dividing by the
Andersen–Hansen model, the relative error is `0.5545/N` at `N = 3072`, matching
the Garoufalidis–Zagier coefficient `11π/(36√3) = 0.5542`.

## Navier–Stokes: verdict

No gain for 4₁. The q-NS tools (#11364 triad signs, #11367 eigenvalue cut,
#11378 triple-product positivity) control energy transfer among triads
`(k, m, n)` with `|m − n| ≤ k ≤ m + n`. The Kashaev sum is a single chain,
`g_{k+1} = (2 sin θ_{k+1})² g_k`, with no triads, and its tails are already
Gaussian (`e^{−c d²/N}`, `KashaevTailBound`), stronger than any spectral cut.
The error beyond the band is the asymptotic series itself, whose coefficients
qou already has exactly; that, not NS, is the tool for sharper bounds.

Where NS could connect (research lead, not done): the Turaev–Viro form sums 6j
symbols over admissible colour triads, the same triangle condition as the q-NS
triads, and the q-NS triple products `h(P_k P_m P_n)` are q-3j squares. Positivity
of the 6j sum at real `q` (Bonzom–Dupuis–Girelli–Livine, arXiv:1402.2323) is the
natural place for the q-NS positivity route to bite.

## Sharp-order band (follow-up, same PR)

`QOU/Transcendental/BraidKnotOctonion/KashaevSharpBand.lean` (sorry-free) uses the
peak and its Gaussian tails instead of `N · max`. For every `N ≥ 36`:

    c_N − e_N + log m_N − 1 ≤ log⟨4₁⟩_N − N·Vol(4₁)/2π ≤ c_N + e_N + log C_N,

with `c_N = log(2N sin θ*) + (π/6N) cot θ*`, `e_N = O(1/N)` explicit,
`m_N = ⌊√⌊N/6⌋⌋`, `C_N = kashaevUpperConst N ⌊(2N+5)/3⌋`. Width `O(1)` in log, so
`O(1/N)` on the volume scale (`vol41_mem_sharp_level_cut`). Also
`vol41_eq_two_regular_tetrahedra` (`Vol = 2·3Λ(π/3)`) and `peak_main_eq_vol`.

Probe `sharp_band_table.py`: scaled width 0.0046 at `N = 3072`, against 0.52 for
the level cut (about 115× tighter); the band holds at every probed `N`.

## Transcendence (owner question, 17:44Z)

The cuts give nothing toward irrationality or transcendence of Vol(4₁). An
Apéry-type argument needs integer linear forms `q_N·Vol − p_N` with error decaying
exponentially faster than `q_N` grows; these cuts are in `(2π/N) log J_N` with
`1/N` error. Status stays as in the vol41 thread: open; √3·Vol irrational by
Calegari–Dimitrov–Tang (arXiv:2408.15403).

## Turaev–Viro 6j form and q-NS triads (probe)

`computations/probes/turaev_viro_41/tv41.py`: the 4₁ complement as two tetrahedra,
both coloured `{a a b; a b b}` (the folded pair), at `q = e^{2πi/r}`,
`TV_r = Σ_{a,b} |e_a||e_b|·{a a b; a b b}²`.

| r | (2π/r) log TV_r | (2π/r) log max term |
|---|---|---|
| 41 | 2.0897 | 5.845 |
| 81 | 2.0845 | 6.462 |
| 121 | 2.0671 | 6.710 |

`TV_r` heads to Vol(4₁) = 2.0299 (with a log r/r term), as Detcherry–Kalfagianni–Yang
prove. But single terms grow far faster, towards about `2·v₈ = 7.33` (Costantino's
6j growth). So the 6j sum reaches Vol only through cancellation of
`e^{r(7.3 − 2.0)/2π}`; the Kashaev form of the same invariant is a sum of positive
squares with no cancellation. Every face triad is `(a, a, b)`, the same triangle
condition as the q-NS triads `(k, m, n) = (b, a, a)`, and the q-NS triple-product
positivity is a positivity of q-3j squares. That positivity does not survive at
roots of unity, where `[n]` changes sign and the 6j sum is signed. **Verdict:** for
error bounds use the folded (Kashaev) form; q-NS positivity has no grip on the
signed 6j sum at roots of unity. At real q the sum is positive but its growth is
not Vol(4₁) (Bonzom et al.).

## 5₂ (probe)

`computations/probes/kashaev_52/cancellation.py`: `⟨5₂⟩_N` is a sum of complex terms.

| N | (2π/N) log abs ⟨5₂⟩_N | (2π/N) log max term |
|---|---|---|
| 100 | 3.236 | 3.190 |
| 400 | 2.963 | 3.092 |

Vol(5₂) = 2.8281. The largest term grows faster than the sum, so `N² · max`
does not give an upper envelope converging to Vol(5₂), and the positivity method
behind both 4₁ cuts does not transfer. qou keeps Ohtsuki's asymptotic (A) as the
one cited axiom (`FiveTwoOhtsukiBridge.lean`); a 5₂ level cut needs a Lean
steepest-descent argument, which is a separate project.

## Not done

- The exact constant `3^{−1/4}` inside the band needs
  `KashaevFullSum.abs_kashaev_sub_model_le` instantiated at a concrete window.
- No change to q₀ or any pin; no Kashaev→q₀ swap.

## Braid relations and folding: closed-form error coefficients (Carl, 18:18Z)

Literature: the Faddeev quantum dilogarithm, one per tetrahedron, satisfies the quantum
pentagon (2–3 Pachner / braid relation) and the inversion relation
`Φ(z)Φ(−z) = const·e^{πiz²}`. Its expansion in `ħ` is
`Σ_n ħ^{2n−1} B_{2n}(1/2)/(2n)! · Li_{2−2n}(x)` (Andersen–Kashaev arXiv:1109.6295,
Garoufalidis–Kashaev arXiv:2008.12465), so only **odd** powers of `ħ` occur. The inversion
(folding) kills every even order, quadratic included.

`QOU/Core/FourOneShapeDilogJet.lean` (sorry-free, no ℝ) proves the algebra at the 4₁ shape `ζ₆`:
`1 − ζ₆` is a unit, so `Li_{−m}(ζ₆)` has no denominator (`negPolylogAt_spec`). The values are
`Li₀ = ζ₃`, `Li_{−1} = −1`, `Li_{−2} = −i√3`, `Li_{−3} = 5`, `Li_{−4} = 11i√3`, `Li_{−5} = −91`,
`Li_{−6} = −301i√3`, `Li_{−7} = 3485`, `Li_{−8} = 15371i√3`. The abstract mechanism is
`inversion_parity`: if `σ` anticommutes with `θ = z d/dz` and `σf₀ = −1 − f₀`, then
`σ(θᵐf₀) = (−1)^{m+1}θᵐf₀`. So every per-tetrahedron correction of order `ħ^{2n−1}`, `n ≥ 2`, is
`B_{2n}(1/2)/(2n)!·c_n·i√3` with `c_n ∈ ℤ`: an exact element of `ℚ·i√3`.

The full sum still has even orders (`ω₂ = 2π²/27` in `AllOrdersSaddleAndGenericKnotCuts`).
These come from the Gaussian (Wick) sum over `k`, not from the tetrahedra. The ħ-series
diverges (Gevrey-1), so a numerical cut still needs optimal truncation with an explicit
remainder; that is the next step.

## The shadow (Carl: "we would see a shadow in the physics")

`QOU/Transcendental/MassTheory/Fig8Shadow.lean` (sorry-free). `isAlgebraic_q0_over_of_isAlgebraic_vol_over`:
over any intermediate field `ℚ ⊆ F ⊆ K`, along the rational proton-pin lock, `V` algebraic
over `F` forces `q₀` algebraic over `F`. `q0_algebraic_over_pi_of_not_fig8PeriodConjecture`:
if `π, Vol(4₁)` are not algebraically independent (and `π` is transcendental, cited
Lindemann), every `q₀` locked to `Vol(4₁)` by a non-degenerate rational pin is algebraic
over `ℚ(π)`. A statement about numbers; no measured value enters.

## Gabriel's horn split (Carl, 19:16Z)

`KashaevHornSplit.lean` (sorry-free): `log ∏_{j≤k}(2 sin(jπ/N))² = 2(log k! + k log(2π/N)) +
2Σ log sinc(jπ/N)`. Area (cusp, weight one, log-divergent) is carried exactly by the divided
powers `k!`; the bulk (volume, summable) is nonpositive and classically a series of even zeta
values. Closed-form bound: every tower term ≤ its area part. Literature identity
`Cl₂(θ) = θ − θ log|θ| + Σ ζ(2n)θ^{2n+1}/(n(2n+1)(2π)^{2n})`, checked to 30 digits at π/3 and 5π/6.

## Horn split reuse, q-binomial area, complex-volume sectors (Carl, 19:23Z)

- `KashaevHornSplit.lean` now reuses main's `KashaevEndpointSplit.sum_log_two_sin_split` and
  `LogSincNearZero.logSinc_nonpos` (coordinator: the split was already on main). New content
  kept: the squared-term form and the closed-form area bound `log_kashaevProd_le_area`.
- `QBinomialHornSplit.lean` (new, sorry-free): `log |[n,k]|_{ζ_N} = log C(n,k) + bulk difference`
  (`log_qBinomSin_horn`). The horn area of a q-binomial is an integer; cusp growth enters only
  through explicit `(q;q)_k`. This is the "horn algebra" answer: the area-free part is the
  q-binomial / Habiro side, where Masbaum's division-free sums live.
- `Fig8MotivicPeriodMap.lean`: `li2Zeta6Re = (1/36)L²` (period π²/36, `D₂ = 0`),
  `li2Zeta6Im = (1/2)f₂` (period Vol/2, `D₂ = 1/2`), `D₂_li2m_eq_zero_iff`,
  `D₂_eq_zero_of_per_eq_rat_pi_sq` (under the conjecture). The identity
  `Li₂(ζ₆) = π²/36 + i·Vol/2` is now proved as a series (`Li2ZetaSixSeries.hasSum_li2_zeta6`, from Mathlib's Bernoulli Fourier series, B₂(1/6) = 1/36).
- Speculative block `rem:vol41-horn-and-complex-volume`.
- Assessment: exposition gains are clear (one ladder: area = weight 1 closed form, CS = π²,
  volume = f₂). The attack is narrowed to the f₂ / bulk-limit sector, not closed.

## The 4₁ constant 3^(−1/4), closed (coordinator relay from the horn survey, 20:01Z)

- `KashaevConstant.lean` (sorry-free, axioms propext/choice/Quot.sound only):
  `tendsto_kashaev_constant`: `⟨4₁⟩_N / (N·√N·e^{N·Vol/2π}) → 3^{−1/4}`;
  `tendsto_log_kashaev_constant`: `log⟨4₁⟩_N − N·Vol/2π − (3/2)log N → −¼ log 3`.
- Method: `abs_kashaev_sub_model_le` at `W = ⌊N^{5/8}⌋`, `w = ⌊(2N+2)/3⌋`, `M = 16`, `K = 4`;
  window on `[3π/4, 11π/12]` where `sin ≥ 1/4`; all relative errors bounded by
  `U_N → 0` (`N·e^{−N^{1/4}/2}` for the tails and Gaussian cutoff, `N^{−1/8}` for the cubic term).
  Constant from `N·a → π√3`, `L = O(1/N)`, peak ratio → 1.
- Fix: `KashaevWindowAssembly` called `abs_sum_Icc_tilted_sub_le` under `open MathlibExt`, which
  resolved to `QOU.MathlibExt` inside the `QOU.Knot…` namespace; now `_root_.MathlibExt.…`.
- `KashaevSharpBand` header updated (no longer "open").

## Explicit constant cut (Carl "next", 20:20Z; card option 1)

- `KashaevConstantCut.lean` (sorry-free): for every `N ≥ 100`, window `12(W+1) ≤ N`:
  `g·G·(1−U) ≤ ⟨4₁⟩_N ≤ g·G·(1+U)` with `U = cutU N W` closed form (`kashaev_mem_model_cut`);
  log and volume cuts with centre `ζ_N → −¼ log 3` (`log_kashaev_constant_cut`,
  `vol41_mem_constant_cut`, `tendsto_cutCentre`), valid when `U < 1`.
- Numerics (probes `constant_cut_table.py`, `constant_cut_uscan.py`): best `U` is 11 at `N=10⁵`,
  2.2 at `10⁶`, 0.70 at `10⁷`, 0.08 at `10⁹`. So the lower half is useful only from `N ≈ 10⁷`.
  Bottleneck: cubic Taylor term `W³/N²` vs tails needing `W² ≳ N log N`. Fix = put the cubic term
  in the model (the `1/N` correction), not constant tuning.
