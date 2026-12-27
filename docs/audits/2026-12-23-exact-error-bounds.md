# Error bounds and estimates, made exact where possible (2026-12-23)

Request (litlfred, 2026-12-23): *"Go through and review all results in which there are error bounds and
estimates. Make these as exact as possible in symbolic form .."*

Scope: mathematical bounds in the paper's blocks (`O(·)`, truncations, remainders, unnamed constants).
Comparisons with measured values are out of scope. A text search over the formal blocks matched 304; most are
structure sheaves, equivalence signs, numerical values or operation counts. About 45 carry a real estimate.

## Literature

The tools are classical: the Chebyshev recursion of the balanced `q`-integers, the Mittag-Leffler series of the
cotangent with `ζ(2)` and `ζ(4)`, the logarithm series, the mean-value inequality, and Abel's five-term relation
(Lewin 1981, already cited by the pentagon block). No external literature search was run for sharper forms of
the bounds below, and no novelty is claimed.

## A. Exact now: the remainder is written out

`h = q - q⁻¹`, `[n]` balanced. Lean names without a path are in `QOU/Core/ExactJetRemainders.lean`.

| Block | Before | Now | Lean |
|---|---|---|---|
| `rem:surreal-blowup-examples` | `z = 1/2 + ε + O(ε²)` | `+ ε²/(2(q²+1))` | `markovParameter_jet` |
| `prop:q-beta-bar-even-kernel-invariant` | `ħ⁴ = t⁴ - 4t⁵ + O(t⁶)` | `+ t⁶(10+20t+15t²+4t³)/(1+t)⁴` | `hbar_pow_four_jet` |
| `prf:physical-units-gap-linear` | `Δ = h³ + O(h⁴)`, `h = q - 1` | `Δ = h³ - h⁴/(2(1+h))` | `crossingGap_jet` |
| `prop:calibration-lengths` | `4/5 - (66/25)t + O(t²)` | `+ 2t²N(t)/(25(q+1)S₁₆(q))`, `N` with positive coefficients | `widthLength_jet` |
| `prop:photon-vertex-sl2` | `tr V = -1 - 4ħ² + O(ħ⁴)` | `-1 - 4 sinh²ħ` | `vertexTrace_exact` |
| `conj:gibbs-vertex-state` | `1 + t²/3 + O(t⁴)` | `1 + tanh²(ln q)/3` | `singletCorrection_exact` |
| `rem:symmetric-point-resolution-loss` | `(5/18)ε² + O(ε³)` | `h²[5]/([2]²[3][6])` | `sixStrand_split` |
| `thm:categorical-polyjets-and-q-perturbations` | expansion to `ε²` | `λ_n = q[n][n+1]` | `jacobiEigenvalue_exact` |
| `prop:chirality-writhe-ribbon-derivation` | `1 + w⟨c⟩h + O(h²)` | `1 + h⟨q^{wκ}[wκ]⟩` | `RibbonTwistExact.framing_change_exact` |
| `rem:binding-period-involution-statistic-degree` | `(2√2/3)n^{3/2} + O(n)` | `(k+1)n - C(k+2,3)`; `(n/3)√(8n+1) ≤ H ≤ (n/3)√(8n+17/4)` | `HookMinimumExact` |
| `prop:wigner-coefficient-from-channel-split` | `N_even ≤ 3A²/16 + O(A)` | `16N_even = 3A(A+4) - D(λ)`, energy for every shape | `EvenPairCount` |
| `rem:flavor-split-aether-comparison` | `4(q-1)³ + O((q-1)⁴)` | `(q-1)³(q+1)²/q^{7/2}` | none (one line of algebra) |
| `conj:critical-exponent` | `ν = ε/2 + O(ε²)` | `ε/2 - ε²/(2(1+ε))` | none (one line of algebra) |

## B. Not a closed form: explicit two-sided bounds

| Block | Before | Now | Lean |
|---|---|---|---|
| `prop:q-rogers-pentagon-archimedean` | `C_K(q-1)²`, `K` compact, `q ≥ 1/2` | `x = (q-1)²/q` times a formula in `u, v`, on each side; all `q > 0`, all of `(0,1)²` | `QRogersPentagonExplicit` |
| `prop:beta-eq-ln-q-dictionary` | `1 + ħ/2 + O(ħ²)` | error between `ħ²/3` and `qħ²/3`, and the series | `LogHbarBounds` |
| `prop:observation-energy` | `O((δq)²)`, `L(δq)²` in the proof | `L(δq)²/2`, attained | `ObservationRemainderSharp` |
| `conj:casimir-epsilon-vacuum` (text not edited, see D) | `O(L⁻³)` | `π³/(5760L³)` to `π³/(5760L³)·16L²/(16L²-1)` | `CasimirGapBounds` |

## C. A finding in the Wigner block

The old text read the isospin part of the contact energy, `-κ_W T(T+1)/A`, "on the balanced shape" of four equal
rows. Four equal rows force `S = T = 0`, so there is no isospin part there. The text now uses the rows
`(m+T, m+T, m, m)`, which carry isospin `T` with `S = 0`:

    E = zAΣ/4 - 3Aκ_W T(T+1)/(3A(A+4) - 4T(T+4)).

The leading denominator is `A + 4`, not `A`. The supermultiplet Casimir `T(T+4)` does enter, through the pair count.
The four numbered items of the proposition are unchanged.

## D. Exact form available, block belongs to another open pull request

| Block | Form | Open pull request |
|---|---|---|
| `casimir-epsilon-vacuum` | the bound in B | #13530, #13512 |
| `notation-collisions` | same bound as `prop:beta-eq-ln-q-dictionary` | #16074 |

`casimir-first-q-correction` was already exact. `prop:flavor-dressed-mass-from-aether-split` has no remainder of
its own: its `O(·)` is the unproved gap in the identification it assumes.

## E. Second batch, same day

| Block | Before | Now | Lean |
|---|---|---|---|
| `prop:q-cell-fcc-deficit-closed-form` | `δ = h²/(2√2) + O(h⁴)` | `δ = 4 arcsin(h²/(2√D([3]_q)))` | `deficit_eq_four_arcsin` |
| `thm:strange-fusion-pair-selection-and-dashen-shift` | three `O(h⁴)` | square root and Padé in closed form; logarithm between `h⁴/(4(1+h))` and `h⁴/4` | `RadiativeRemainders`, `RadiativeLogRemainder` |
| `rem:virtual-subword-remark` | `-(3/4)log⁴t + O(log⁶t)`, "nonzero for every `t > 0`" | `log(1 - y)`, `y = u²(u+3)/(u+4)`, `(3/4)log⁴t ≤ y ≤ -φ ≤ y/(1-y)` for `u = t + 1/t - 2 ≤ 1` | `log_connected_bounds` |
| `thm:volume-conjecture-figure-eight-borromean` | `O(log N)` | `N·Vol/2π + (3/2)log N`, up to `[-3, 4]` (`4₁`, `N ≥ 36`) and `±5` (`B₃`, `N ≥ 400`) | `KashaevThreeHalvesBand`, `BorromeanThreeHalvesBand` |
| `prop:fcc-site-sum-ball-limit` | unnamed `K` | `K = 442·2²⁰ + 370π` (not sharp) | `fccBall_siteSum_bound` (already there) |
| `conj:kashaev-surreal` | order of `r_N` "not derived" | leading terms proved, `1/N` term with an explicit error | `tendsto_kashaev_constant`, `abs_kashaev_sub_oneOverN_cut` (already there) |

**Correction.** The remark on virtual subwords claimed the Borromean term `φ` is nonzero for every `t > 0`. The
Jones polynomial of the Borromean rings vanishes where `u³ + 3u² = u + 4` (`u ≈ 1.115`) and is negative beyond, so the
logarithm does not exist there. The text now states the range `u ≤ 1`.

`archimedean-remainder-exponential-decay` was listed here by mistake: the block already gives `C = ħ²/(1-ħ²)` and
`c = -2 ln ħ`.

## E2. Still estimates

| Block | What is there | What is missing |
|---|---|---|
| `kashaev-surreal` | explicit error for the `1/N` term | a proof that it is `o(1/N)` along a choice of cut points, which would give `r_N ~ 11√3π²/(54N²)` |
| `hoefsmit-scattering-pipeline` | `MAE(k) ≤ C₀[2]^{-2(k-3)}` | `C₀` is never fixed and the induction is a sketch; the bound itself needs a proof |
| `jet-convergence-classical-limit` | `O(1/√k)` | stronger than the best proved `q = 1` rate the block cites (`n^{-1/4}`) |
| `fcc-missing-bond-quadrupole-stiffness` | `O(R⁻²)` from a cited theorem | constants in the cited covariogram expansion |
| `diophantine-birthday` | `O(log n)` | constants depend on the number (Roth's theorem is ineffective) |

**Correction found (2026-12-26).** The Hoefsmit block wrote the Markov trace with the weights `dim_q(λ)²/[k]_q!`.
Their sum at `k = 2` is `2/[2]_q`, not `1`, so they are not the trace weights. The text now has `tr_M = Σ y_λ χ_λ`
with `y_λ = s_λ(q, q⁻¹)/[2]_q^k` (`prop:wedderburn-trace-identity`) and the Jones polynomial with its factor
`q^{-2e}[2]_q^{k-1}` (`thm:jones-markov-trace`). Checked by exact computation on three strands: `1` for the unknot
(two words) and the Jones polynomials of `4₁` and `3₁`. Other blocks that use `dim_q(λ)²/[k]_q!` name it as a separate
weight.

Left to their owners: the `N = 64` table, the `q`-beta gate and its ladder bound, and the fine-structure and
Lamb results of #18304.

## F. Filtration reading

Where a remainder is `tᵐ·c` with `c` explicit, evaluating at `t = ε` gives the exact order: the remainder is an
infinitesimal of order exactly `m` when `c` is non-zero at `t = 0`. That holds for the first four rows of A
(`c = 1/4`, `10`, `-1/2` and `509/125`) and needs no separate estimate.
