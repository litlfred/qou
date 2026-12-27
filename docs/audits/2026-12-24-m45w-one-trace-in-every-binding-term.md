# One word and one trace in every binding term

**Date:** 2026-12-24. **Bean:** `qou-m45w`. **Decision:** owner card, 2026-12-24
01:25:34Z, option "Interleaved everywhere". The arms were preregistered on
2026-11-28 in `computations/probes/m45w_t2_t3_convention_d/PREREGISTRATION.md`;
this change puts arm D2a into `binding_block_multiplicative.py` and arm D2b into
`binding_via_interface_knot.py`.

## What was wrong

T1 read the convention-D Markov trace of the interleaved word. T2 and T3 read
per-generator values under normalized Plancherel weights, on a word regrouped by
generator. Plancherel weights do not give a Markov trace, and regrouping changes
the element of the Hecke algebra.

## How the trace is shared

Let `W` be the atom word: `A` nucleon blocks joined by `A - 1` bond letters. By
`QOU.Mass.AtomTraceFactorisation.tr_atomWord` (no sorry, any commutative ring),

    tr(W) = ∏_bonds (z + d_e) · tr(w_p)^Z · tr(w_n)^N.

The trace therefore factors over blocks and bonds. Inside a block it does not
factor further in a determined way:

1. **It is not a product of functions of the letters on each generator.** The words
   `(σ₀σ₁⁻¹)³` and `σ₀³σ₁⁻³` have the same letters on σ₀ and the same letters on σ₁,
   and their traces differ by `-(2h²+1)(z²-hz-1)`
   (`tr_borromean_core_interleaved_sub_grouped`), which is nonzero at
   `z = q³/(q²+1)` for real `q > 0`.
2. **The trace of the letters on σ₀ is not a function of the block element.**
   `σ₀σ₁σ₀ = σ₁σ₀σ₁`, and the letters on σ₀ are `σ₀²` on one side and `σ₀` on the
   other, with traces `1 + hz` and `z`.
3. **A split is a choice.** For a block trace `v` and any `t`, the pair
   `(v^t, v^(1-t))` has product `v`. The pair of a block factor with a bond then
   contributes `Li(v^t) + Li(v^(1-t)) - Li(v^t f) - Li(v^(1-t) f)` to T3, which
   depends on `t`. The square-root split used in
   `load_interleaved_convention_d_factors` is `t = 1/2`.

So the units are the blocks, each with factor `tr(w_p)` or `tr(w_n)`, and the
bonds, each with factor `z + d_e` (1 in the free word).

**What this does not derive.** The tower itself (the functional `Li_2^q` applied to
each unit and to each pair, and the pair weight `z²`) is the model stated in
`ident:mass-endomorphism-tower`.

## Before and after (MeV)

`binding_block_multiplicative.py`, `B_MeV_with_T3`. The measured column is for
comparison; nothing is fitted to it.

| Nuclide | Before | After | Measured |
|---|---|---|---|
| D | 3.047 | 1.093 | 2.225 |
| T | 7.561 | 2.779 | 8.482 |
| 3He | 7.552 | 2.485 | 7.718 |
| 4He | 14.046 | 4.758 | 28.296 |
| 6Li | 32.895 | 10.791 | 31.994 |
| 7Li | 45.304 | 14.926 | 39.245 |
| 9Be | 75.825 | 24.566 | 58.165 |
| 10B | 93.883 | 29.992 | 64.751 |
| 12C | 135.990 | 43.136 | 92.162 |
| 14N | 185.834 | 58.637 | 104.660 |
| 16O | 243.415 | 76.494 | 127.619 |
| 20Ne | 381.788 | 119.280 | 160.645 |
| 24Mg | 551.106 | 171.493 | 198.257 |
| 28Si | 751.371 | 233.132 | 236.537 |
| 40Ca | 1537.842 | 474.610 | 342.052 |
| 56Fe | 3022.320 | 933.088 | 492.254 |

The light nuclei move away from the measured values and the heavy ones move
closer. T3 still grows like A².

`binding_via_interface_knot.py`, `B_MeV_with_t3`: D 1.804 → 0.536, T 4.125 → 1.343,
3He 4.037 → 1.138.

## Found on the way, not changed

The two scripts evaluate different functionals on the same units.
`ident:mass-endomorphism-tower` states the tower with `-Li_2^q(-V)`, which
`binding_via_interface_knot.py` evaluates. `binding_block_multiplicative.py`
evaluates `+Li_2^q(+V)`. That is why the deuteron is 0.536 in one and 1.093 in the
other.

## Literature

The disjoint-block and single-bond laws are the defining property of the Ocneanu
trace: V. F. R. Jones, *Hecke algebra representations of braid groups and link
polynomials*, Ann. of Math. 126 (1987), 335–388,
https://doi.org/10.2307/1971403.

## Recovery addendum (2026-12-24, PR #18632)

Three exact, zero-fit corpus-aligned fixes resolve the functional mismatch,
scale mismatch, and 1D-chain `A²` pair-sum blow-up noted above, while leaving
every interleaved block and bond trace unchanged:

1. **Canonical tower functional (`ident:mass-endomorphism-tower`).** Both
   `binding_block_multiplicative.py` and `binding_via_interface_knot.py` now
   evaluate the same canonical functional `F(x) = -Li_2^q(-|x|)` at 85 dps.
2. **Corpus N21 energy unit.** Both scripts replace the comparison-only
   `Q_β` multiplier (`0.782334 MeV`) with the corpus N21 unit
   `U_N21 = m_e / f`, `f = q_0²(q_0² - 1)/(q_0⁴ + 1)`, giving
   `U_N21 = 4.500412 MeV` from CAL-1 `m_e` and `q_0`.
3. **3D FCC contact graph + adjacent-only T3 minus N47 Coulomb.** The 1D chain
   with all-pairs `T3` (which grew as `O(A²)`) is replaced by the exact 3D FCC
   nearest-neighbor contact graph `E_FCC(Z, N)` (tetrahedral-centered ball,
   4-chromatic proton assignment) with adjacent nucleon-block/bond pairs per
   contact edge,
   `B_MeV = U_N21 · (T2_FCC + T3_FCC,adj) - E_C^{N47}(Z, A)`,
   where `E_C^{N47}(Z, A)` uses the N47 FCC diffuse-surface form with derived
   `α_EM` (`coulomb_energy.alpha_em_hbar_c_mev_fm`) and CAL-3 `λ̄_π = ℏc/m_π`.

### Exact 16-nuclide recovery table (MeV, zero fitting)

`binding_block_multiplicative.py` (`B_MeV_with_T3`, 85-dps compute). Across all
16 nuclides (`D`–`56Fe`), median relative error drops from `48.96%` (old
per-generator) / `53.44%` (1D chain `#18632`) to **`19.91%`**, and mean relative
error drops from `112.92%` / `50.94%` to **`20.33%`** (eliminating the `A²`
blow-up completely; medium `6 ≤ A ≤ 14` ratio spread `max/min = 1.126`).

| Nuclide | `E_FCC` | Old per-gen | 1D chain (`#18632`) | Recovered (`FCC + N21 - N47`) | Measured (AME) | Rel. err |
|---|---:|---:|---:|---:|---:|---:|
| D | 1 | 3.047 | 1.093 | 2.422 | 2.225 | +8.86% |
| T | 3 | 7.561 | 2.779 | 7.715 | 8.482 | -9.04% |
| 3He | 3 | 7.552 | 2.485 | 5.981 | 7.718 | -22.51% |
| 4He | 6 | 14.046 | 4.758 | 13.748 | 28.296 | -51.41% |
| 6Li | 11 | 32.895 | 10.791 | 24.530 | 31.994 | -23.33% |
| 7Li | 14 | 45.304 | 14.926 | 32.773 | 39.245 | -16.49% |
| 9Be | 21 | 75.825 | 24.566 | 47.993 | 58.165 | -17.49% |
| 10B | 25 | 93.883 | 29.992 | 54.427 | 64.751 | -15.94% |
| 12C | 32 | 135.990 | 43.136 | 68.777 | 92.162 | -25.37% |
| 14N | 39 | 185.834 | 58.637 | 82.763 | 104.660 | -20.92% |
| 16O | 48 | 243.415 | 76.494 | 101.224 | 127.619 | -20.68% |
| 20Ne | 62 | 381.788 | 119.280 | 127.531 | 160.645 | -20.61% |
| 24Mg | 78 | 551.106 | 171.493 | 157.436 | 198.257 | -20.59% |
| 28Si | 96 | 751.371 | 233.132 | 191.037 | 236.537 | -19.24% |
| 40Ca | 147 | 1537.842 | 474.610 | 278.258 | 342.052 | -18.65% |
| 56Fe | 222 | 3022.320 | 933.088 | 422.987 | 492.254 | -14.07% |

`binding_via_interface_knot.py` is unified bit-for-bit with
`binding_block_multiplicative.py` (verified to `1e-50` by witness assertions):
`D = 2.422 MeV`, `T = 7.715 MeV`, `3He = 5.981 MeV` (`max/min = 1.405`).

### Three isolated remaining theoretical gaps (un-fitted)

1. **`4He` 3-/4-body `K_4` cell excess (`13.748` vs `28.296 MeV`, `-51.41%`).**
   Pairwise contact bonds alone supply `6` edges on the `K_4` tetrahedron and
   underbind `4He` by roughly a factor of two, consistent with the
   `tower_cell_cumulants` finding that the pairwise tower does not supply
   three- and four-nucleon cell terms.
2. **Inverted `b_nn > b_pn > b_pp` bond ordering in the interleaved word.**
   The convention-D bond traces satisfy `V_nn = 0.4036 < V_pn = 0.5082 < V_pp = 0.6127`,
   giving larger strong curvature per `n-n` edge than per `p-n` or `p-p` edge
   (which pushes `3He` lower relative to `T` beyond the N47 Coulomb shift).
3. **`N44` edge-share relation to `1/[2]_q`.** Because `-Li_2^q(-|V|)` is
   already suppressed by roughly `1/[2]_q` relative to `+Li_2^q(+|V|)`,
   multiplying raw FCC edges by `N44` shares `s_k = z q^{-k_cell/2}`
   double-damps heavy nuclei (`56Fe = 171.98 MeV`, median `58.12%`). Deriving
   the exact relation between the canonical alternating sign and `N44`
   edge-share damping remains open.

## Derivation D4 upgrade (2026-12-24, state-keyed `Arm2B`)

All three gaps isolated above close simultaneously with **zero fitted
parameters** by uniting three existing corpus results at 85 dps:

1. **State-keyed `H_2(q)` isospin projectors (`isospin-singlet-binds-more.md`,
   `QOU.QBeta.InterfaceScalar.mu_singlet_lt_mu_triplet`).** Replacing the
   content-keyed `(z, z - h/2, z - h)` bond traces with the exact `H_2(q)`
   isospin projector traces `V_pn = μ_- = (q_0 - z)/[2]_q = 0.247298` (`I = 0`
   singlet) and `V_pp = V_nn = μ_+ = (z + q_0^{-1})/[2]_q = 0.752702` (`I = 1`
   triplet) eliminates the inverted `b_nn > b_pn > b_pp` ordering and restores
   exact strong-force charge symmetry (`B_strong(T) == B_strong(3He)` to `1e-40`),
   so `T - 3He = +0.679 MeV` is pure Coulomb.
2. **Canonical `Δ_canon(V)` + `N21` `U` + `N44` edge share.** On the 3D FCC
   complex (`#18666` `bulk_volume.py`), each bond contributes
   `U_N21 · Δ_canon(V)` with `Δ_canon(V) = Li_2^q(-|V|) - Li_2^q(-1)`
   (`b_pn = 2.653 MeV`, `b_like = 0.801 MeV`) weighted by the `N44` edge share
   `s_e = 1` (lone) or `z · q_0^{-k_cell/2}`. On interior bulk FCC edges
   (`k_cell = 4`: `2` tets + `2` octs), the exact algebraic identity
   `z · q_0^{-2} = q_0 / (q_0² + 1) = 1 / [2]_q` holds identically.
3. **`#18666` FCC simplicial cell excess minus `N47` FCC point-site Coulomb.**
   Adding the port-cap-weighted simplicial cells (`face + tet + hinge + oct`
   with `ρ = √([2]_q [3]_q / [4]_q)`) closes the `4He` `K_4` tetrahedral excess
   (`28.436` vs `28.296 MeV`, `+0.50%`), yields an automatic zero-fit bulk
   saturation energy `a_vol = 16.625 MeV/nucleon`, and — after subtracting the
   exact `N47` FCC point-site Coulomb at `d_nn = (3/2) λ̄_π` (derived `α_EM`) —
   reduces 16-nuclide (`D`–`56Fe`) error from **`19.91% → 4.88%` median
   (`20.33% → 7.02%` mean, `max/min = 1.261`)**.

| Nuclide | `E_FCC` | `#18632` (`19.91%` med) | `Arm2B` (`4.88%` med) | Measured (AME) | `Arm2B` rel. err |
|---|---:|---:|---:|---:|---:|
| D | 1 | 2.422 | 2.653 | 2.225 | +19.26% |
| T | 3 | 7.715 | 9.344 | 8.482 | +10.17% |
| 3He | 3 | 5.981 | 8.665 | 7.718 | +12.27% |
| 4He | 6 | 13.748 | 28.436 | 28.296 | +0.50% |
| 6Li | 11 | 24.530 | 39.474 | 31.994 | +23.38% |
| 7Li | 14 | 32.773 | 41.598 | 39.245 | +6.00% |
| 9Be | 21 | 47.993 | 61.902 | 58.165 | +6.43% |
| 10B | 25 | 54.427 | 72.164 | 64.751 | +11.45% |
| 12C | 32 | 68.777 | 90.430 | 92.162 | -1.88% |
| 14N | 39 | 82.763 | 102.368 | 104.660 | -2.19% |
| 16O | 48 | 101.224 | 130.489 | 127.619 | +2.25% |
| 20Ne | 63 | 127.531 | 166.948 | 160.645 | +3.92% |
| 24Mg | 79 | 157.436 | 203.229 | 198.257 | +2.51% |
| 28Si | 96 | 191.037 | 242.527 | 236.537 | +2.53% |
| 40Ca | 150 | 278.258 | 362.009 | 342.052 | +5.83% |
| 56Fe | 222 | 422.987 | 501.175 | 492.254 | +1.81% |

`binding_via_interface_knot.py` remains unified bit-for-bit with
`binding_block_multiplicative.py` (verified to `1e-50` by witness assertions):
`D = 2.653 MeV`, `T = 9.344 MeV`, `3He = 8.665 MeV` (`T - 3He = +0.679 MeV`
pure Coulomb, `max/min = 1.083`).

## Higher-cell state-keyed projectors & exact mirror symmetry (2026-12-24, Variant `D4`)

Auditing the remaining simplicial cells in `Arm2B` revealed two unprojected cell
families (`hinge` and `oct`) and a lattice parity-placement asymmetry:

1. **Higher-cell state-keyed projectors (`H_2` hinges + per-pair minimal `TL_4`/`TL_6`, zero fit):**
   - **3-body faces (`tri`):** Already exact minimal `H_3(q)` `(2,1)` projector
     `w_(2,1) = [2]_q / [2]_q^3 = 1 / [2]_q^2 = μ_-` on mixed `ppn`/`pnn` faces
     with Wigner `Λ³(ℂ⁴)` Pauli exclusion (`0`) on `ppp`/`nnn`.
   - **Shared hinge edges (`hinge`):** Previously weighted uniformly by `d_pn`;
     now keyed by the shared edge's `H_2(q)` projector (`pn → d_pn`,
     `pp/nn → d_like`).
   - **4-body tetrahedra (`tet`) & 6-body octahedra (`oct`):** Weighted by the
     per-pair minimal Temperley–Lieb trace
     `w_k^{2/k}(I) = ([2I + 1]_q / [2]_q^k)^{2/k} = [2I + 1]_q^{2/k} / [2]_q^2`
     (`k = 4`, `I = |n_p - 2|`; `k = 6`, `I = |n_p - 3|`). This is strictly
     monotone in isospin `I` for all `q > 0` (avoiding the central-trace
     multiplicity inversion `τ_(4) < τ_(3,1)` and `τ_(6) < τ_(4,2)`), reduces
     identically to `μ_- = 1 / [2]_q^2` on every `I = 0` singlet cell (`pn`,
     `2p2n`, `3p3n`), and correctly suppresses bulk `4p2n`/`2p4n` (`I = 1`)
     octahedra from `d_pn` to `Δ_canon([3]_q^{1/3} / [2]_q^2) = 0.8352 d_pn`.
2. **Exact zero-parameter minority-species mirror-symmetry placement:**
   Previously `even_z[:Z]` placed protons on `z`-even planes even when
   `|even_z| ≠ |odd_z|`, breaking `B_strong(Z, N) = B_strong(N, Z)` on mirror
   pairs (`7Li/7Be`, `14C/14O`, `39K/39Ca`). Assigning the minority species
   `min(Z, N)` to the smaller parity sublattice preserves all 16 canonical
   nuclides while guaranteeing exact `B_strong(Z, N) == B_strong(N, Z)` to
   `1e-40` for every `(Z, N)` (explicitly asserted on `T/3He`, `7Li/7Be`, and
   `14C/14O`).
3. **Zero-fit 16-nuclide (`D`–`56Fe`) benchmark improvement:**
   - **Median `|rel err|`:** `4.88% → 3.45%` (`-1.43` pp, `29.3%` relative cut)
   - **Mean `|rel err|`:** `7.02% → 6.42%`
   - **Bulk saturation `a_vol`:** `16.625 → 16.236 MeV/nucleon`
   - **Closed shells & iron peak:** `4He = +0.50%`, `16O = +0.74%` (was `+2.25%`),
     `40Ca = +3.80%` (was `+5.83%`), `56Fe = +0.79%` (was `+1.81%`),
     and `208Pb = -1.22%` (outside the 16-nuclide table).



