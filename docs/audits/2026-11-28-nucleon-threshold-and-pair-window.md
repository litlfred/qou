# Nucleon threshold and the two-nucleon window in q

- **Date:** 2026-11-28
- **Thread:** "Model JWST little red dots as aeon relics". Owner chose "Exclusion then helium ratio" on 2026-11-28 and added: *"be honest on what works and what doesn't.... don't force an issue, but explore improved models. at bang with lots of photonic information intensity, q will be super extreme and take a while to relax so rate of change is low"*.
- **Lean:** [`QOU/MassTheory/GammaGammaNucleonThreshold.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/GammaGammaNucleonThreshold.lean) and [`QOU/MassTheory/GammaGammaStageLadder.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/GammaGammaStageLadder.lean), both sorry-free; `#print axioms` gives only `propext`, `Classical.choice`, `Quot.sound`.
- **Probe:** [`computations/probes/nucleon_pair_window_q_scan_probe.py`](../../computations/probes/nucleon_pair_window_q_scan_probe.py). mpmath at 50 digits; no witness file. The run log (1 min 24 s) is in the project files at `lrd-aeon-2026-11-28/window.log`.
- **Builds on:** reading 3 (`FrobeniusFeasible`, PR #10153's endpoint rule) and the collision landscape of `ToricConicOpt/CollisionBarrier.lean` (branch `claude/collision-barrier-2026-11-28`).

Mathematics only. No measured value enters any statement below. Observations are named only in §5, for comparison.

## 1. Question

The proved H₃ selection results (`frobeniusSelected_borromean`, `…_ten`, `…_all`) carry `1 < q ≤ 23/20`. On that interval the sign tables are uniform in q, so confinement alone gives no q-band. The owner's route asks whether a band exists in which γγ production confines single nucleons but not anything heavier. This note leaves the interval and scans all `q > 1`.

Notation: `V = σ₀σ₁⁻¹`, `h = q − q⁻¹`, `x = h²`, `χ_k = χ_(2,1)(V^k) = tr V^k` on the Hoefsmit (2,1) block.

## 2. Proved (Lean, sorry-free)

1. **Trace recurrence.** For any 2×2 matrix with `M² = t·M − 1`: `tr M^(k+2) = t·tr M^(k+1) − tr M^k` (`trace_pow_add_two`). With `t = −1 − x` this gives `χ_k = 2 T_k(−(1+x)/2)`, a Chebyshev polynomial. The probe checks this closed form against the Hoefsmit blocks at every scanned q (`chebyshev_closed_form_matches: true`, 21 of 21).
2. **Nucleon threshold** (`borromean_feasible_iff`). For every `q > 1` and every weight with `y_(2,1) > 0`, `β_Bor = V³` is feasible if and only if `x² + 2x ≤ 2`, that is `h² ≤ √3 − 1`. This gives `q_N = 1.51546371216421353…`. Above `q_N` the three-strand nucleon is not a confined endpoint. The proof factors `χ₃ = (1 + x)(2 − 2x − x²)`.
3. **Large-q regime** (`vertexPow_feasible_iff_even`, `borromean_not_feasible_of_big`). If `h² ≥ 1`, that is `q ≥ φ = 1.6180339887…`, then `V^k` is feasible if and only if `k` is even. No odd power is confined there, so the nucleon is not. The proof shows that `(−1)^k χ_k ≥ 2` for all `k` once `t ≤ −2`.

4. **Stage ladder** (`GammaGammaStageLadder.lean`, owner: *"try lean prove all assertions"*).
   - `h_eq_zero_iff`, `hoefsmitVtx_cube_ne_one`: `h = 0 ⇔ q = 1`, and on the Hoefsmit block `V³ ≠ 1`.
   - `vtxPerm_pow_eq_one_iff`, `vtxPerm_pow_cycleType`: the permutation of `V` to the `k` is the identity iff `3 ∣ k`, and a single 3-cycle otherwise. So `Th(3,k)` has 3 components or 1.
   - `trace_pow_eq_two_cos`, `vertexPow_feasible_iff_cos`: if `2cos θ = −1 − h²` then `χ_k = 2cos kθ`, and reading 3 for `V^k` is `cos kθ ≥ 0`.
   - `knot_unconfined_before_onset`, `knot_boundary_at_onset`, `knot_confined_of_mem`: with `θ = 2π/3 + δ` and `k ≡ 2 (mod 3)`, `V^k` is unconfined for `0 ≤ kδ < π/6`, on the boundary at `kδ = π/6`, and confined on `[π/6, 7π/6]`.
   - `exists_confined_knot`: for every `δ ∈ (0, π/3]` some `k ≡ 2 (mod 3)` is confined. With item 3 (even powers at `q ≥ φ`), no `q > 1` confines only nucleon powers.
   - `exists_singular_photon_iff`, `disc_ge_four_iff`: `ℝ[V]` has a singular real photon `1 + φV` iff `t² ≥ 4`, that is `h² ≥ 1`.
   - `geometric_ne_rydberg`: no ladder `r^(n−1)` equals `1/n²` for all `n ≥ 1` (route R1 of the hydrogen survey).

   - `onset_closed_form`, `onset_two_eq`, `fourOne_feasible_iff`: the onset of `V^k`, `k = 3m+2`, is exactly `h² = −1 − 2cos(2π/3 + π/(6k))`. For `4₁` (`k = 2`) this is `h² = √2 − 1`, and `V²` is confined iff `h² ≥ √2 − 1`.
   - `pair_two_edge`, `pair_one_edge`, `edges_ordered`: the polynomial edges of §4c, and the order `√5 − 2 < √2 − 1 < (√19 − 3)/2 < √3 − 1 < 1`.

   Not in Lean: the `H₆` characters of §4c themselves. They are derived by exact computation (probe below), not formalised.

This corrects one statement relayed into this thread earlier today: "no q-dependent confinement threshold on the canonical form". That was true on `(1, 23/20]`, the only interval checked. On `q > 1` there is an exact threshold at `h² = √3 − 1`.

## 3. Measured (probe, not proved)

| q | h² | confined `V^k`, k ≤ 12 | bonded pair `(3,3,m)` confined, m ≤ 40 |
|---|---|---|---|
| 1.0001 – 1.15 | ≤ 0.0786 | 0, 3, 6, 9, 12 | yes |
| 1.16 – 1.18 | | 0, 3, 6, 9, 11, 12 | yes (m ≤ 2 at 1.15–1.2) |
| 1.3 | 0.400 | 0, 3, 5, 6, 8, 9, 11 | m even |
| 1.47 | | | m even |
| 1.48 – 1.49 | | | m = 2 only |
| **1.50 – 1.515** | 0.69 – 0.73 | 0, 2, 3, 5, 7, 10, 12 | **none** |
| 1.516 – 1.6 | | 0, 2, 5, 7, 9, 10, 12 / 0, 2, 4, 6, 9, 11 | none |
| ≥ φ | ≥ 1 | even k only (proved) | none |

Bisected edges: `q_N ∈ [1.5154637121640917, 1.5154637121642736]`, which contains the exact value. The pair edge is `q_D ∈ [1.4937453857085074, 1.4937453857085529]` for m ≤ 40. The closed form `h² = (√19 − 3)/2` is derived in §4c.

- **Clean period-3 band.** The confined set is exactly `{0, 3, 6, 9, 12}` up to `k = 12` for `1 < q ≤ 1.15`. It breaks between 1.15 and 1.16, where `k = 11` becomes confined. The edge depends on the word length: `χ_k = 2cos kθ` with `θ = 2π/3 + δ(q)` and `δ > 0` for every `q > 1`, so some `k ≢ 0 (mod 3)` is confined for every `q > 1`. The corpus already records the first break at `k = 23` at the proton pin (`GammaGammaSelectionAllK` docstring). The clean band therefore shrinks to `q → 1⁺` as the word length grows. "No q > 1 excludes every non-nucleon power" is now proved (`exists_confined_knot` with `vertexPow_feasible_iff_even`).
- **Two-nucleon window.** On `q_D < q ≤ q_N` (about 1.4937 to 1.5155), single nucleons `V³` are confined and no bonded nucleon pair `(3,3,m)`, m ≤ 40, is. This is the only q-band found where a single nucleon passes and a nucleon pair fails.

## 4. What works and what does not

**Works:**

- There is an exact, derived nucleon threshold on the canonical form, and an exact large-q regime with no nucleons. Both are theorems.
- Read along a q that decreases slowly from very large values (the owner's picture of the bang), the order is forced:
  1. `q ≥ φ`: no odd powers, so no nucleons.
  2. `φ > q > q_N`: still no nucleon.
  3. `q_N > q > q_D`: nucleons confined, nucleon pairs not.
  4. `q < q_D`: pairs confined.

  Single nucleons are admitted before any bonded pair. A slowly relaxing q spends longer in step 3. The ordering is mathematics. The dwell time is not (see below).

**Does not work, or not yet:**

1. **The window is not "hydrogen only".** At `q ≈ 1.5`, the confined single-particle words include `V², V⁵, V⁷, V¹⁰` as well as `V³`, and pairs built on them (for example `(2,3,2)`, `(3,5,2)`, `(5,5,2)`) are confined.

   **What these words are.** The closure of `V^k = (σ₀σ₁⁻¹)^k` is the Turk's-head link `Th(3,k)`. The permutation of `V` is a 3-cycle, so the closure has 3 components when `3 ∣ k` and 1 component otherwise:
   - `k = 3` is the Borromean rings, the nucleon.
   - `k = 2` is the figure-eight knot `4₁`.
   - `k = 4` is `8₁₈`.
   - `k = 5` is `10₁₂₃`.
   - `k = 7` and `k = 10` are 14- and 20-crossing knots.

   So every extra confined word in the window is a **one-component knot**, not a multi-nucleon assembly. The corpus ties `4₁` to the muon only through the CAL-2 calibration (`figure-eight-muon-anchor-reading`) and to the pion rotation (`pion-half-figure-eight`), not through a derivation. `10₁₂₃` and the longer Turk's-head knots have no identification. The window therefore admits nucleons plus some single-component knotted species, and no bonded nucleons. Whether those knots count as matter in the "hydrogen only" sense is open.
2. **Confined is not formed.** The collision height counts crossings, and every bond adds `4m` whatever q is. No height in the corpus gives a bonded pair a binding advantage over two free nucleons. The height cannot say whether fusion happens, so it cannot give a helium-to-hydrogen ratio. Option B (the derived helium fraction) needs an energy functional with binding. The fusion-resonances thread confirms this (report `/mnt/project-files/fusion-resonance-2026-11-28/report.md` §5). Every rate needs the open energy map (bean `qou-91w7`), and S-factors and reaction rates are not derived, so a derived primordial helium fraction is not reachable yet. That thread does find that nothing in the model bans ⁴He: it is the bottom of every A = 4 landscape, and the chain does not stall at A = 5 or 8 for structural reasons.
3. **No time.** No `q(t)` is derived. "Slow relaxation" lengthens step 3 only qualitatively, and the window is narrow in q (width about 0.022).
4. **Direction of q: settled by owner ruling, 2026-11-28.** The bang is `q → ∞` and heat death is `q → 1⁺`, aligned to conformal cyclic cosmology (row in `docs/coordination/owner-rulings.md`). Under it the window is crossed early and in the order listed under *Works*. The superseded reading (bang at `q → 1⁺`) is kept in §4a for the record.
5. **Many-body.** The A = 3 relaxation is degenerate (collisions thread: 27 unconfined local minima of the Lagrangian height). The A = 4 (alpha) level was not computed across q. The H₁₂ character caches exist only at the proton pin.
6. **Not distinctive.** "Free nucleons before bound pairs" is qualitatively the deuterium bottleneck of standard Big Bang nucleosynthesis. Hydrogen dominance by itself does not separate this model from the standard one.

## 4a. Does a pure-photon start fix q? (owner, 2026-11-28)

Owner: *"starting from pure photon, no γγ production yet maybe... should determine q"*.

**One reading settles it, using a theorem already in the corpus.** `vtx_three_sub_one` (`GammaGammaVertexOrder.lean`, sorry-free) gives

    V³ − 1 = h² · ((2 + h²)·V + 1),     h = q − q⁻¹.

The γγ product `V³ = γ₊γ₋` (the Borromean nucleon) differs from the vacuum by exactly `h²` times an invertible-generic matrix. So **"the γγ product is still the vacuum" holds if and only if `h = 0`, that is `q = 1`.** A pure-photon state with no γγ production is the point `q = 1`. Away from it, every γγ product is non-trivial. This is the corpus reading `Big Bang: q → 1⁺` (`appendix-surreals/bigbang-heatdeath`), now derived from the photon, not asserted.

**A second photon-only threshold, the golden ratio.** On the (2,1) block, `ℝ[V] = span{1, V}` (where the photons `γ(0,0,φ) = 1 + φV` live) has `V² = tV − 1` with `t = −1 − h²`.
- For `h² < 1` (`1 < q < φ`), `t² < 4`, so `ℝ[V] ≅ ℂ` is a field. Every non-zero photon in it is invertible, and `V` is a rotation by `θ`.
- For `h² ≥ 1` (`q ≥ φ`), `ℝ[V] ≅ ℝ × ℝ` has zero divisors. Some real photon `1 + φV` is singular, namely `φ + 1/φ = 1 + h²`, and `V` is a boost.

This edge is the same `q = φ` as `vertexPow_feasible_iff_even`. The field property is elementary (the discriminant of `x² − tx + 1`) and is not separately formalised here.

**Consequence for the two readings in §4 item 4:**

- **If the bang is the pure-photon point `q = 1`**, then q rises toward `q₀ ≈ 1.10998` and, toward heat death, `q → ∞`. Near the bang the confined set is the clean period-3 one, and bonded pairs are confined, so there is **no hydrogen-only window near the bang**. The window `(q_D, q_N]` is crossed in the **future**, in the order *bonded pairs unconfined (q > q_D), then nucleons unconfined (q > q_N), then even powers only (q ≥ φ)*. That is a late "melt", not a primordial hydrogen epoch. Under this reading the route does not explain hydrogen-dominated LRD gas, except through a local excursion of `q_local` upward to about 1.5, and no mechanism for that is derived.
- **If the bang is extreme q relaxing down** (the owner's first picture), the start is in the boost regime `q ≥ φ`, where photons have zero divisors and the γγ product is far from the vacuum. That conflicts with "pure photon, no γγ production yet" on the reading above.

An earlier version of this section concluded that the pure-photon criterion favours a bang at `q → 1⁺`. That leaned on `conj:bigbang-heatdeath`, the one block in the corpus with that direction; three others (`models-of-qous/cosmological-limits`, `observations/cosmological-chirality-flip`, `observations/electron-immortality`) put the bang at `q → ∞`.

**Revised under the 2026-11-28 ruling (bang `q → ∞`, heat death `q → 1⁺`).** The pure-photon point `q = 1` is the **end** of an aeon, not its start. There `V³` is the vacuum, braids reduce to permutations and the state is massless, which is what CCC needs at the end of an aeon. The bang is the boost regime `q ≥ φ`, which is not a pure-photon state, so the owner's *"starting from pure photon"* holds only if one aeon's `q = 1` end is identified with the next aeon's `q = ∞` start. The involution `q ↦ q/(q−1)` would do that. It is speculative, and nothing derives it. Read this way, q falls from `∞`, crosses `φ` (nucleons become possible), then `q_N`, then `q_D` (pairs), then `q₀`, and reaches the massless `q = 1` at heat death. The window `(q_D, q_N]` is a primordial nucleon-only epoch. It still admits the knotted species of §4 item 1, and its dwell time is not derived.

## 4b. The stage ladder in q from the pure-photon point (owner: "goes in stages.. quark gluon condensate, etc")

Write `θ(q) = arccos(−(1+h²)/2) = 2π/3 + δ(q)`, with `δ` increasing from `0` at `q = 1`. Since `χ_k = 2cos kθ`, the first time a power `k ≡ 2 (mod 3)` becomes confined is exactly `k·δ(q) = π/6`. Nucleons `V³` leave at `3δ = π/2`, which is the proved `q_N`. Each onset below solves `δ(q) = π/(6k)` in mpmath. The onset at `kδ = π/6` is proved (`knot_boundary_at_onset`, `knot_unconfined_before_onset`); the numerical q values are mpmath solutions of `δ(q) = π/(6k)`. The rows marked "measured" come from the probe.

| q | stage | status |
|---|---|---|
| 1 | heat death (owner ruling 2026-11-28): `V³ = 1`, the γγ product is the vacuum, massless | proved (`vtx_three_sub_one`, `h_eq_zero_iff`) |
| 1⁺ | nucleon defect `h²` switches on; every confined power of length `k` below `π/(6δ)` is a nucleon multiple | from the cosine form |
| 1.0487 / 1.0695 / 1.0921 | one-component knots of length 100 / 50 / 29 first confined | onset formula |
| 1.1038 | length 23 first confined | onset formula; matches the corpus's `k = 23` break at the pin |
| **1.10998** | corpus pin `q₀` (CAL), between the length-23 and length-20 onsets | calibration, not derived |
| 1.1117 / 1.1527 / 1.2312 / 1.3723 | lengths 20 / 11 / 5 / 2 (`4₁`) first confined | onset formula; 11 and 2 match the probe |
| 1.4937 | bonded nucleon pairs `(3,3,m ≤ 40)` stop being confined | measured |
| 1.51546 | nucleons `V³` stop being confined | proved |
| 1.61803 (φ) | photon algebra gains zero divisors; only even powers confined | proved |
| ∞ | Big Bang (owner ruling 2026-11-28) | ruling |

Read in the ruled time direction (q falling from `∞` toward `1`), the table runs bottom to top. Only even powers are confined above `φ`. Nucleons appear at `q_N` and bonded pairs at `q_D`. Below that, the single-component knots leave **from the shortest to the longest**: `4₁` at 1.3723, length 5 at 1.2312, and so on. As `q → 1⁺`, only nucleon multiples remain confined up to any fixed length, and at `q = 1` everything is the massless vacuum.

**What is not derived.** No stage in this ladder is identified with a quark–gluon condensate. The confinement test acts on finished words, and quarks (unknot strands) carry no q-dependent criterion of their own here. Under convention D, `y_(1³) = 0` identically, so no third Wedderburn channel switches on. One could read the near-`q = 1` regime, where arbitrarily long knotted words are confined and the nucleon defect `h²` is small, as a candidate "condensate" stage. That is an interpretation, not a result, and nothing here tests it.

## 4c. The pair edge in closed form (owner: *"keep working. derive"*)

[`computations/probes/nucleon_pair_edge_exact_probe.py`](../../computations/probes/nucleon_pair_edge_exact_probe.py) recovers each `H₆` block character of the bonded pair `(3,3,m)`, `m ≤ 8`, exactly. Each one is a Laurent polynomial in `q` with integer coefficients. It is evaluated at 89 exact decimal points at 500 digits, solved for its coefficients in degrees `[−44, 44]`, and rounded to integers (largest deviation `8e-398`). It is then checked at 7 points not used in the solve (largest residual `2e-470`) and rewritten in `x = h²`. The run takes 1 min 28 s; the log is in the project files at `lrd-aeon-2026-11-28/pair-edge-exact.log`.

| pair | deciding block | character | confined for | edge |
|---|---|---|---|---|
| `(3,3,1)` | `(4,2)` | `−(1+x)²(x² + 4x − 1)` | `x ≤ √5 − 2` | `q = √φ = 1.27202` |
| `(3,3,2)` | `(5,1)` | `−(1+x)²(2x² + 6x − 5)` | `x ≤ (√19 − 3)/2` | `q_D = 1.4937453857085` |
| `(3,3,4)` | `(5,1)` | degree 6 | `x ≤ 0.640667` | |
| `(3,3,6)` | `(5,1)` | degree 8 | `x ≤ 0.630263` | |
| `(3,3,8)` | `(5,1)` | degree 9 | `x ≤ 0.627856` | |
| `(3,3,3/5/7)` | `(4,2)` | degree 8–10 | `x ≤ 0.052 / 0.019 / 0.0098` | |

For each `m ≤ 8` the confined set is an interval `[0, x_m]`, computed exactly with sympy. The largest is `m = 2`, so **`q_D` is the root of `2x² + 6x − 5`, that is `h² = (√19 − 3)/2`**. The bisected value of §3 lies inside it. The nucleon edge has the same shape: `χ₃ = (1+x)(2 − 2x − x²)` gives `h² = √3 − 1`.

Two further findings:

- **Odd and even bonds behave differently.** Odd bond counts lose confinement early and their edges fall toward `0` as `m` grows. Even counts keep it until about `x = 0.63`, and their edges decrease toward a limit near `0.6278`.
- **The single-bond pair breaks at `q = √φ`.** There `q² = φ` and `x = √5 − 2 = φ⁻³`.

**All m: the bond recurrence.** Every block character of `(3,3,m)` satisfies

    χ_{m+3} = −(1+x)·χ_{m+2} + (1+x)·χ_{m+1} + χ_m.

This holds as an exact polynomial identity at `m = 1..5` on `(5,1)`, `(4,2)` and `(3,3)`. It says that the bond word has eigenvalues `1` and `μ, ν`, the roots of `μ² + (2+x)μ + 1`. The pair `(μ, ν)` has the same shape as the vertex's, with trace `−2 − x` in place of `−1 − x`. So `χ_m = α + βμ^m + γν^m`, with `μ < −1 < ν < 0`. Two consequences:

- **Odd m** pick up the sign of `μ^m < 0`. On `(4,2)` the coefficient `β` is positive, so every odd pair is eventually unconfined at every `x > 0`. This is why the odd edges fall to 0. This is proved in Lean ([`QOU/MassTheory/PairOddFails.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/PairOddFails.lean), sorry-free, axioms `propext`, `Classical.choice`, `Quot.sound`). For any real sequence with the bond recurrence, it proves the closed form `t_k = a + bμᵏ + cνᵏ` (`closed_form`) and that `b < 0` forces `t_k < 0` at every large even `k` (`eventually_neg_even`). With the `(4,2)` initial values `χ₁, χ₂, χ₃`, it shows the `μ`-mode `χ₃ − (1+ν)χ₂ + νχ₁` is negative at every `x > 0` (`pair42_muMode_neg`). That gives `odd_pairs_fail`: `χ_m^{(4,2)} < 0` for every large odd `m`. `bondRec_of_cubic` turns `BondCubic` (proved on `(4,2)` by `bondCubic_S6D2`) into the recurrence for any trace of `P·B^{m}`. The three initial polynomials are no longer an outside input. [`QOU/MassTheory/PairCharsTL6.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/PairCharsTL6.lean) (sorry-free, same three axioms) writes the pair word `P·Bᵐ`, with `P = (σ₁σ₂⁻¹)³(σ₄σ₅⁻¹)³`, on the `(4,2)` module. It computes `tr(P·Bᵐ)` for `m = 1, 2, 3` and proves that these equal `χ₁, χ₂, χ₃` (`pair42_trace_one/two/three`). So `pair42_odd_fail` holds with no hypothesis: for every real `q > 1`, the `(4,2)` character of `(3,3,m)` is negative for every large odd `m`. These Lean traces agree with the probe's interpolated polynomials, an independent check on the interpolation. The identification of the `TL₆` module with the Hecke block `(4,2)` is now in Lean too (see the end of this item). The bound on how large `m` must be is now explicit. [`QOU/MassTheory/PairOddBound.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/PairOddBound.lean) (sorry-free, same three axioms) defines `pairThreshold x = log_{|μ|}((|a| + |c| + 1)/(−b))`, a closed-form function of `x` through `χ₁, χ₂, χ₃` and the bond roots. It proves `pair42_odd_fail_explicit`: for real `q > 1`, every even `k > pairThreshold x` gives `tr(P·B^{k+1}) < 0`. Evaluated by [`pair_odd_threshold_probe.py`](../../computations/probes/pair_odd_threshold_probe.py), for orientation only:

| x | threshold | odd pairs proved to fail |
|---|---|---|
| 0.001 | 42.59 | m ≥ 45 |
| 0.01 | 12.62 | m ≥ 15 |
| 0.1 | 3.09 | m ≥ 5 |
| (√19 − 3)/2, pair edge | −1.57 | every odd m |
| √3 − 1, nucleons | −1.24 | every odd m |

The threshold is negative at both window edges and at all 401 grid points between them, and it crosses 0 near `x ≈ 0.4394`. Where it is negative, the theorem says every odd pair fails. That no odd pair is confined anywhere on the window is now a theorem, proved without the threshold. [`QOU/MassTheory/PairOddWindow.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/PairOddWindow.lean) (sorry-free, same three axioms) proves `pair42_all_odd_fail_window`: for real `q > 1` with `(√19 − 3)/2 ≤ x ≤ √3 − 1`, `tr(P·Bᵐ) < 0` on `(4,2)` for every odd `m`. The argument works on `2/3 ≤ x ≤ 3/4`. For even `k`, `μᵏ ≥ 1` and `0 ≤ νᵏ ≤ 1`. On that interval `b < 0` and `c > 0`, so `χ_{k+1} ≤ a + b + c = χ₁ < 0`. `c > 0` reduces to the ν-mode `A + B√(x(x+4)) < 0` with `A < 0 < B`. That in turn reduces to `p(x) < 0` for one degree-11 polynomial, which holds on `(0.6038, 3.389)`. It is proved on the interval by expanding in `s = 12x − 8 ∈ [0, 1]` (`pNu_neg`). The threshold grows roughly like `1/√x` as `x → 0` (since `log|μ| ≈ √x`), and it is not sharp: the exact `m = 3` edge is `x ≈ 0.052`. **The `TL₆` module is the Hecke block `(4,2)`, in Lean.** Everything above is proved for traces on the 2-defect `TL₆` module. Three files (sorry-free, same three axioms) carry it to the corpus's own model. [`QOU/MassTheory/YoungTL6.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/YoungTL6.lean) writes Hoefsmit's seminormal `(4,2)` in Young's rational normalisation (`young42`, on the nine standard tableaux in the corpus's order) and an explicit polynomial intertwiner `tl42Iso` with `tl42Iso·(q − E_k) = young42_k·tl42Iso` for `k = 1, …, 5` (`intertwine_1` … `intertwine_5`). It is invertible: `tl42Iso·tl42IsoAdj = tl42IsoAdj·tl42Iso = dT·1` with `dT = −(q²+1)⁴(q⁴+1)²(q²−q+1)⁴(q²+q+1)⁴ ≠ 0` for `q > 1`. The intertwiner is unique up to a scalar; sympy solves for it and Lean checks every entry. [`QOU/MassTheory/HoefsmitOrth42.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/HoefsmitOrth42.lean) defines `a = h/(1 − q^{−2ρ})`, `a′ = h/(1 − q^{2ρ})` and `b = √|aa′ + 1|` literally as [`hoefsmit_mpmath.py`](../../computations/hoefsmit_mpmath.py) does, builds the orthogonal matrices `orth42`, and proves `D·young42_k = orth42_k·D` for an invertible diagonal `D` whose entries are monomials in the three `b`'s that occur (`ρ = −2, −3, −4`). [`QOU/MassTheory/HeckePairTraces.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/HeckePairTraces.lean) proves that an intertwiner with a two-sided inverse up to a nonzero scalar preserves traces (`trace_eq_of_intertwine`). It takes `σ_k⁻¹ = σ_k − (q − q⁻¹)` and checks this is the inverse (`young42_quadratic`). It then proves `orth_pair_trace_eq_tl`: for real `q > 1` and every `m`, `tr(P·Bᵐ)` in Hoefsmit's orthogonal `(4,2)` equals the `TL₆` trace. So `orth_pair_trace_one/two/three`, `orth_pair_odd_fail`, `orth_pair_odd_fail_explicit` and `orth_pair_all_odd_fail_window` are statements about `χ_{(4,2)}` as the corpus computes it, with no identification left outside Lean for this block. The generators are [`young_tl6_lean_gen.py`](../../computations/probes/young_tl6_lean_gen.py) and [`hoefsmit_orth42_lean_gen.py`](../../computations/probes/hoefsmit_orth42_lean_gen.py); both have a `--check` mode, and neither reads a number.
- **Even m** are decided on `(5,1)`, where `β = (1 − x²) − x^{3/2}(x+2)/√(x+4)`. It vanishes where `(1−x²)²(x+4) = x³(x+2)²`, which reduces to the cubic **`6x³ + 8x² − x − 4 = 0`**. So the even edges decrease to `x∞ = 0.6271872340…`, that is `q = 1.4715206567`, which lies below `x_D`.

The probe also generates `χ_m` from the recurrence on a 200-point grid of `(x_D, √3 − 1]` for every `m ≤ 400`. No pair is confined there on both `(5,1)` and `(4,2)`.

Scope:
- `m ≤ 8` is exact.
- The recurrence is an exact identity at five steps per block. The matrix identity behind it, `(B − 1)(B² + (2+x)B + 1) = 0`, holds on every irreducible representation of `H₅` to 300 digits at `q = 1.25, 1.5, 2, 3.75`. It is also proved symbolically on the modules the pair characters use. Lean ([`QOU/MassTheory/BondCubicTL.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/BondCubicTL.lean), sorry-free, axioms `propext`, `Classical.choice`, `Quot.sound`) writes `B` on the Temperley–Lieb standard modules of `TL₅` with 1 and 3 defects, which are the two-row irreducibles `(3,2)` and `(4,1)`, in the link-pattern basis with `σᵢ = q − Eᵢ`. It proves the cubic there over any commutative ring with `q·qi = 1` (`bondD1_cubic`, `bondD3_cubic`), and on the trivial module `B = 1`. The bridges `bondCubic_D1` and `bondCubic_D3` hand `BondCubic` to the recurrence below. The matrices come from [`bond_cubic_tl_lean_gen.py`](../../computations/probes/bond_cubic_tl_lean_gen.py) and every product is checked by `ring`, so nothing numerical enters. The restriction step from `H₆` to `H₅` is not needed. [`QOU/MassTheory/BondCubicTL6.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/BondCubicTL6.lean), also sorry-free with the same three axioms, proves the cubic directly on the `TL₆` standard modules with 4, 2 and 0 defects. These are the `H₆` blocks `(5,1)`, `(4,2)` and `(3,3)`, of dimensions 5, 9 and 5 (`bondS6D4_cubic`, `bondS6D2_cubic`, `bondS6D0_cubic`). On the trivial block `(6)`, `B = 1`. So every block that carries a pair character satisfies `BondCubic` in Lean (`bondCubic_S6D*`). The identification with the Hecke blocks is now proved in Lean for every block used here. For `(4,2)` see §4c, odd m. For `(5,1)`, `(3,3)`, `(3,2)` and `(4,1)`, [`TLHecke51.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/TLHecke51.lean), [`TLHecke33.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/TLHecke33.lean), [`TLHecke32.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/TLHecke32.lean) and [`TLHecke41.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/TLHecke41.lean) do the same: an explicit polynomial intertwiner to Young's seminormal form, a diagonal rescaling to Hoefsmit's orthogonal form (`hA`, `hA'`, `hB` as in `hoefsmit_mpmath.py`), and an inverse up to a scalar that is nonzero for `q > 1`. Each file is sorry-free with the same three axioms. Each proves `orth_word_trace` (every braid word has the same trace on the TL module and in the corpus's orthogonal block) and `orth_bondCubic` (the bond cubic holds in the corpus's block). The generic steps are in [`HeckeTransport.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/HeckeTransport.lean), and the generator is [`tl_hecke_block_lean_gen.py`](../../computations/probes/tl_hecke_block_lean_gen.py) (with `--check`; it reads no number). That sympy finds a nonzero intertwiner for each pairing also checks which TL module is which block. **The cubic on the other `H₅` irreducibles is now proved symbolically in Lean**, so no block relies on the 300-digit check any more. For `(2,2,1)`, `(2,1,1,1)` and `(3,1,1)`, the files `BondCubicY221`, `BondCubicY2111` and `BondCubicY311` (each split into a commutative-ring `…Poly` half and a real half) do the following. They write `B` in Young's seminormal form as `dB⁻¹·bondP` with `bondP` a polynomial matrix. They check the cubic as the polynomial identity `q²P³ + (q² + (q²−1)²)·dB·P² − (q² + (q²−1)²)·dB²·P − q²dB³ = 0` over any commutative ring. They then carry it to Hoefsmit's orthogonal form, the corpus's matrices (`orth_bondCubic`). Every file is sorry-free with the same three axioms. On `(3,1,1)` the direct product needs more than 13 GB, so the bond is first conjugated by `c = σ₁σ₂σ₃σ₄` to the shifted word `σ₂σ₃⁻¹σ₁σ₂⁻¹`. The relation `c σᵢ c⁻¹ = σᵢ₊₁` uses only the braid and far-commutation relations, which are checked on the matrices (`shift_one`, `shift_two`, `shift_three` in [`HeckeTransport.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/HeckeTransport.lean)). The shifted word is sparse and of half the degree. On `(5)` and `(1⁵)`, `B = q·q⁻¹·q·q⁻¹ = 1` and `B = (−q⁻¹)(−q)(−q⁻¹)(−q) = 1`, and the cubic holds trivially. The generator is [`bond_cubic_h5_lean_gen.py`](../../computations/probes/bond_cubic_h5_lean_gen.py) (with `--check`; it reads no number). The `…Poly` files peak at about 9 to 12 GB of memory when compiled alone. Lean ([`QOU/MassTheory/BondRecurrence.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/BondRecurrence.lean), sorry-free) takes the cubic as the named hypothesis `BondCubic`. From it, it proves the recurrence for any linear functional (`bond_trace_recurrence`) and the root facts `μν = 1`, `μ < −1 < ν < 0` for `x > 0` (`bond_roots`). It also proves that the root of the even-limit cubic lies in `(0.627, 0.628)`, below `(√19 − 3)/2` (`even_limit_root`, `even_limit_below_pair_edge`).
- "`q_D` is the edge for all `m`" holds on the grid for `m ≤ 400`, with the large-`m` sign derived. A proof for every `m` would bound the `α + γν^m` terms. That is not done.

**The closed-form ladder.** In the ruled direction, q falls, and the edges in `x = h²` are reached in this order: `1` (`φ`, odd powers become possible), `√3 − 1` (nucleons), `(√19 − 3)/2` (bonded pairs, `m = 2`), `√2 − 1` (`4₁` leaves), `√5 − 2` (single-bond pairs, `q = √φ`). The order is proved in `edges_ordered`.

## 5. Comparison boundary (not used above)

Little red dots appear at `z ≈ 4–9` (about 0.5–1.5 Gyr after the bang), with local analogues at `z ≈ 0.1`. Some show He I 10830 absorption, so their gas is not hydrogen-only. Any primordial window at the bang is long over by then. Linking the window to LRDs would need a local `q_local` excursion toward `q_N` late in cosmic time, and no mechanism for one is derived. Sources: Inayoshi & Ho, arXiv:2512.03130; arXiv:2507.10659.

## 6. Next steps that would change the verdict

- Identify or exclude the non-nucleon confined words `V², V⁵, V⁷, V¹⁰` in the window. This is cheap, and it is the first thing that decides whether the window means "hydrogen only".
- An energy functional with binding for bonded states. Without it, B (helium ratio) cannot start.
- The A = 4 confinement scan across q, which needs H₁₂ characters off the pin. This is long compute.
