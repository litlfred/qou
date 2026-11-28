# Fusion as a collision between confined states: what can be derived

- **Date:** 2026-11-28. Thread "Derive light-nucleus fusion resonances". Owner: *"Can we set up
  theoretical calculations for this? Try to derive what we can? Build on quantum tunnelling / ILP
  type work maybe"*. Discussion-driven research, **not for paper**.
- **Branch:** `claude/fusion-resonance-2026-11-28`, stacked on `claude/collision-barrier-2026-11-28`
  (thread "Formalize collisions on the exceptional divisor").
- **Lean:** `folio/quantum-observable-universe/lean/ToricConicOpt/FusionResonance.lean`, namespace
  `QOU.Optimization.FusionResonance`. Sorry-free; `#print axioms` gives at most
  `propext, Classical.choice, Quot.sound` (the Q table needs only `propext`; the mass-5 gap needs none).
  Imports `QOU.Optimization.CollisionBarrier`.
- **Probe:** `computations/probes/fusion_resonance/fusion_bond_landscape_probe.py` and its witness.
  Exact integers / `Fraction` for the graph layer, mpmath at 60 dps for the Coulomb layer, no float.
  Wall time 30 s.
- **Rules applied:** no fitting; measured values (AME2020 mass excesses, CODATA α) appear only in
  columns marked COMPARISON and in no proof; the reaction list was fixed in the script before any
  number was computed.

## 1. The model, and where each piece comes from

| piece | choice | source in the corpus |
|---|---|---|
| nucleus | simple bond graph on `A` labelled nucleons | `QOU.MassTheory.NucleusBondValence` (bonds as an index type with two ends) |
| binding | `b · (number of bonds)`, one attractive bond value `b` | same file, `binding_le_of_card_le` |
| confined | the bond graph is properly 3-edge-colourable (the ruled T3 colour cap) | `card_le_of_proper_colouring`, `tait_lt_valence_at_five`; owner-rulings row 22 |
| collision | states are bond graphs; a move adds or removes one bond; the interior may be unconfined | `QOU.Optimization.CollisionBarrier` (`Reach`, `Allowed`, `gap`) |
| unconfined cost | `h = −(bonds) + μ` off the confined set, `μ ≥ 0` formal, `μ = ∞` impassable | collision-barrier report, `h_μ = crossings + μ·viol` |
| isospin | none: p and n are the same vertex | confinement (reading 3) is p/n symmetric, thread "Tie confinement to γγ production", PR #10153 |
| Coulomb | only in the Gamow layer (§4) | derived Form-B α (`nucleon_split_two_scale_probe` cubic) |
| elastic channel | always open, never crosses a gap (`allowed_self`) | χ_λ is a class function (trace cyclicity, Mathlib `Matrix.trace_mul_comm`, per Wedderburn block); crystal case `QOU.Observations.CrystalPhotonCollision.hidden_collision_invariant`, PR #10144 |

The height here is the **bond count**, not the crossing count of the collision-barrier probe.
That is deliberate: a crossing count rises when a bond is added (each bond is a word of four
crossings), so it is not a binding energy and its gaps are not Q-values. Using crossings for fusion
would measure the wrong functional.

## 2. Q-values in bond units (scale-free)

Three bond counts: the production chain `A − 1`; the valence cap `min(C(A,2), ⌊3A/2⌋)`; the ruled
T3 cap `min(C(A,2), 3⌊A/2⌋)`. A Q-value in bond units is (product bonds) − (reactant bonds).

| reaction | chain | valence | T3 | COMPARISON: Q (AME2020, keV) | Q_AME / T3 bonds (MeV per bond) |
|---|---:|---:|---:|---:|---:|
| d+t → ⁴He+n | 0 | 2 | 2 | 17 589.30 | 8.79 |
| d+d → t+p | 0 | 1 | 1 | 4 032.66 | 4.03 |
| d+d → ³He+n | 0 | 1 | 1 | 3 268.91 | 3.27 |
| d+³He → ⁴He+p | 0 | 2 | 2 | 18 353.05 | 9.18 |
| t+t → ⁴He+2n | −1 | 0 | 0 | 11 332.07 | — |
| ³He+³He → ⁴He+2p | −1 | 0 | 0 | 12 859.58 | — |
| p+⁶Li → ³He+⁴He | 0 | 0 | 0 | 4 019.72 | — |
| d+⁶Li → 2 ⁴He | 0 | 2 | 2 | 22 372.77 | 11.19 |
| p+⁷Li → 2 ⁴He | 0 | 2 | 3 | 17 346.24 | 5.78 |
| p+¹¹B → 3 ⁴He | −1 | 2 | 3 | 8 681.93 | 2.89 |
| p+d → ³He (+γ) | 1 | 2 | 2 | 5 493.48 | 2.75 |
| d+d → ⁴He (+γ) | 1 | 4 | 4 | 23 846.53 | 5.96 |

Spearman rank correlation with the AME Q-values: chain **0.17**, valence **0.64**, T3 **0.55**.
Correct sign (zero counted wrong): chain **2/12**, valence **9/12**, T3 **9/12**.

**Theorem (Lean `chainQ_eq`, `chainQ_two_two`).** With the chain count, Q equals (number of reactant
fragments) − (number of product fragments) whenever mass number is conserved. So **every two-body to
two-body fusion reaction has chain Q = 0**. The production chain word, which carries `A − 1` bonds,
cannot release any fusion energy: all of the 17.6 MeV of d+t is non-chain binding. This is the
fusion analogue of the β-decay audit #10120 (additive energies cannot split n from p): an additive
per-nucleon energy cannot produce a fusion Q-value.

**Theorems (Lean `tait_five_gap`, `tait_eight_gap`, `tait_twelve`, `tait_six`).** Under the T3 cap,
five nucleons hold exactly as many bonds as ⁴He + N, eight exactly as many as 2 ⁴He, and twelve
exactly as many as 3 ⁴He, while ⁶Li holds two more than ⁴He + d. So the T3 cap gives **no bound
A = 5 and no bound A = 8** (both are degenerate with their alpha thresholds), which is the mass-5
and mass-8 gap that stalls Big-Bang nucleosynthesis and makes d+t go through a resonance. The
valence cap does *not* give this: it allows 7 bonds at A = 5, one more than ⁴He + N.

**What fails.** The T3 count gives Q = 0 for t+t, ³He+³He and p+⁶Li, which release 4–13 MeV, and it
binds ¹²C no more than three alphas, whereas ¹²C lies 7.27 MeV below the 3α threshold. Ratios also
fail: Q(d+d→⁴He)/Q(d+t) = 2 against 1.36 measured, Q(d+d→t+p)/Q(d+t) = 0.5 against 0.23. The last
column shows why: the measured energy per counted bond runs from 2.75 to 11.2 MeV. One bond value
`b` is not enough; the binding per bond grows with saturation (about 2.2 MeV in d, 2.8 in t, 4.7 in
⁴He). The bond count is a coarse ordering of the big releases, not a Q-value predictor.

## 3. The collision landscape: resonances, barriers, branching (A = 4, 5, 6)

All labelled simple graphs on `A` vertices; moves toggle one bond; confined = T3 (Tait). Tested at
`μ ∈ {0, 1/2, 1, 2, 3, ∞}`. Gaps are in bond units.

| A | graphs / confined | entrance | metastable exit classes (labelled count) | gap from entrance |
|---|---|---|---|---|
| 4 | 64 / 64 | d+d (h = −2) | ⁴He = K₄ (1) only | 0 at every μ |
| 5 | 1024 / 738 | d+t (h = −4) | ⁴He+n (5); connected 6-bond graphs (130) | 0 to both, every μ |
| 6, μ ≤ 1 | 32 768 / 11 708 | t+t, d+⁴He, d+d+d | cubic 9-bond graphs, ⁶Li (70) only | 0 |
| 6, μ ≥ 2 | same | d+⁴He (h = −7) is **metastable** | ⁴He+d (15); connected 8-bond (180); ⁶Li (70) | **1** to every lower class |

Readings, each scale-free in bond units:

1. **d+t fusion has no nuclear barrier.** At every μ the entrance d+t descends inside the confined
   set to the bottom. In this model the barrier of d+t fusion is entirely Coulomb (§4), which is
   the textbook picture.
2. **The A = 5 compound sits exactly at the ⁴He+n threshold.** The 130 connected 6-bond graphs are
   degenerate with ⁴He+n. That matches an unbound ⁵He whose levels lie near the α+n threshold (the
   ⁵He ground resonance is 0.8 MeV above it). **Honest negative:** the 3/2⁺ level that makes d+t
   resonant lies at the *d+t* threshold, 2 bonds higher in this model, and no metastable state
   exists there. The minima-only landscape cannot hold an excited level that is not a local
   minimum, so **the 64 keV d+t resonance is not produced**.
3. **Capture on ⁴He has a barrier of one bond.** For μ ≥ 2 (the transition lies between 1 and 2),
   d+⁴He is a confined local minimum: adding any bond to a saturated alpha vertex breaks the T3
   colouring, so forming ⁶Li needs either an unconfined step or breaking a bond. The gap is exactly
   one bond, and a metastable excited A = 6 class (180 connected 8-bond graphs) sits one bond below
   d+⁴He and one above ⁶Li. Comparison: ⁶Li's first excited level (3⁺, 2.186 MeV) is *above* the
   α+d threshold (1.474 MeV), not halfway below it. So the model has an excited level but in the
   wrong place.
4. **Branching is not resolved, and p/n branches are forced equal.** At A = 4 the 3+1 products
   (t+p, ³He+n) are not local minima: a free nucleon can always bond to a triangle, so everything
   descends to ⁴He. Physically d+d → ⁴He+γ is suppressed by about 10⁻⁷ because the energy must leave
   as a photon; the landscape has no term for carrying energy away, so it cannot say which
   fragmentation the system lands in. Separately, the Lean theorems `branch_symm` and
   `gap_branch_symm` show that any map of the landscape that fixes the compound and swaps two exits
   gives them equal gaps. With p/n-symmetric confinement the mirror channels ³He+n and t+p are
   swapped, so the model predicts **exactly equal** d+d branches. The measured near-equality is
   consistent with that; any asymmetry must come from Coulomb, which is outside this layer.

**Theorem (Lean `gap_formation_eq`).** For a compound `c` at or above the entrance `a`, the energy
needed to form it equals its level above the entrance plus the gap it must cross to decay back:
`gap a c = (h c − h a) + gap c a`. In resonance language: a compound's formation threshold minus its
level is its barrier against re-emission. In a rate model that barrier would control the width; this
file has no rates, so widths are **not** derived.

## 4. Coulomb tunnelling (scale-free in m_e; needs no open energy map)

The Coulomb part of a fusion rate is the Gamow factor `P(E) = exp(−√(E_G/E))` with Gamow energy
`E_G = 2 μ_red (π α Z₁ Z₂)²`. It depends on the energy only through `E/E_G`, and `E_G/m_e` depends
only on α and on mass ratios. Both are available without the open energy map: α from the Form-B
cubic at the proton pin (`α⁻¹ = 137.035999126950912…`, derived), and the nucleon mass from the
CAL-2 proton pin `m_p/m_e`. The reduced mass uses `A·m_p` (binding and the n−p split omitted; this
is the whole of the residual below).

| channel | E_G / m_e (model) | E_G (keV, via CAL-1 m_e) | COMPARISON: CODATA α, AME masses (keV) | relative difference |
|---|---:|---:|---:|---:|
| d+t | 2.316063 | 1183.51 | 1182.16 | +1.1e−3 |
| d+d | 1.930053 | 986.25 | 985.77 | +5.0e−4 |
| d+³He | 9.264253 | 4734.02 | 4728.29 | +1.2e−3 |
| p+d | 1.286702 | 657.50 | 657.39 | +1.7e−4 |
| t+t | 2.895079 | 1479.38 | 1476.28 | +2.1e−3 |
| p+⁶Li | 14.88898 | 7608.25 | 7602.80 | +7.2e−4 |
| p+⁷Li | 15.19917 | 7766.76 | 7761.70 | +6.5e−4 |
| p+¹¹B | 44.23038 | 22601.68 | 22589.11 | +5.6e−4 |
| ⁴He+⁴He | 61.76169 | 31560.16 | 31343.97 | +6.9e−3 |

The derived α agrees with CODATA to about 10⁻⁹ relative, so every residual is the `A·m_p` mass
shortcut (largest for ⁴He+⁴He, whose binding is 0.75 % of its mass). With model nuclear masses from
the mass pipeline in place of `A·m_p` the residual would follow that pipeline's accuracy.

So the **sub-barrier tunnelling factor of every light-nucleus fusion channel is determined by the
derived α and the calibrations alone**. That is standard quantum mechanics with QOU's α; it is not a
new mechanism, and it does not replace the S-factor, which carries the nuclear physics. The
collision-barrier layer itself is threshold-only (a transition is allowed or not), so it does **not**
give a penetrability; a sub-barrier amplitude would need a weight on the excess height, which nothing
in the corpus derives.

## 5. What is scale-free, and what needs the open energy map

| output | status | needs |
|---|---|---|
| signs and ordering of fusion Q-values (bond units) | derived (§2) | nothing beyond the T3 ruling |
| mass-5 and mass-8 gaps, ⁸Be and ⁵He at threshold | derived, Lean (§2) | nothing |
| equal d+d mirror branches | derived, Lean (§3) | p/n-symmetric confinement |
| no nuclear barrier for d+t; one-bond barrier for d+⁴He capture | derived in bond units (§3) | μ ≥ 2 for the second |
| Gamow energies, penetrability `exp(−√(E_G/E))` | derived (§4) | CAL-1/2 and the derived α only |
| Q-values in MeV, resonance positions in keV | **not derived** | the bond value `b` in MeV: the open energy map, bean `qou-91w7`; and one `b` is shown insufficient (§2) |
| the 64 keV d+t resonance, the ³He+d and p+¹¹B resonances | **not produced** | excited levels that are not local minima; the landscape has none |
| resonance widths, S-factors | **not derived** | a rate (dynamics) on the landscape |
| d+d → n vs p branch asymmetry | **not derived** | Coulomb in the landscape |
| muon-catalysed fusion | **not attempted** | the μ/e mass ratio is the CAL-2 muon pin (on hold), not derived |
| Hoyle state | T3 puts ¹²C *at* the 3α threshold, the Hoyle state's neighbourhood, but the ¹²C ground state should be 7.27 MeV lower | a saturation term beyond pair counting |

## 6. Where this leaves the owner's idea, and the next steps worth taking

The owner's picture (confined states as local minima, collisions crossing gaps, unconfined interiors
as tunnelling) does organise fusion: it gives the mass gaps, the absence of a nuclear barrier for
d+t, a capture barrier on ⁴He and the mirror symmetry of d+d, all without a unit. It does not yet
give any resonance position, for two separate reasons, both visible above:

1. **The functional.** Pair counting with one bond value cannot reproduce the measured Q-values
   (energy per bond varies by a factor 4). The saturation that makes ⁴He special has to enter the
   height itself. The corpus candidates are the α-cluster / SU(4) closure of
   `docs/audits/2026-11-28-alpha-cluster-fcc-saturation-audit.md` and the Δ_λ / trace binding; each
   would replace `h = −bonds` in the probe with no other change.
2. **Excited levels.** Resonances are excited states, and a landscape of minima has only the minima.
   The 3/2⁺ ⁵He level at the d+t threshold would need either a second confined sector (a state
   confined by a different block) or the spectrum of a transfer operator on the landscape.

Possible follow-ups, none started: (a) rerun §3 with the trace binding of the mass pipeline as the
height, for A ≤ 6; (b) add Coulomb as `+ Z₁Z₂ × (unit)` on separated fragments, which needs the
energy map; (c) a Kramers-type rate on the landscape for widths, which would need a temperature-like
weight that nothing derives yet.

## 7. Follow-up: the trace bond values as the height (owner chose this run, PR #10162)

Probe `computations/probes/fusion_resonance/fusion_trace_bond_landscape_probe.py` (wall 18 s). Same
graph model, but each bond carries the canonical trace bond energy of its type, the same values whose
linear chain is the dashboard's `B_sym`: `b_XY = E₀·L_XY`, `L_XY = −ln(z + d_XY) − (δe_XY/2) ln(1−h)`,
convention D, tower-summed `E₀ = 4.22748 MeV` (taken from `mass_binding_dashboard._constants` and
`_bond_type_L`, not re-derived here). **MeV figures are conditional on the open energy map
(`qou-91w7`); ratios are not.**

    b_pp = 2.56678 MeV,   b_pn = 2.86091 MeV,   b_nn = 3.33969 MeV

Ground states (maximum over all T3-confined graphs, exact enumeration, A ≤ 6):

| nucleus | B model (MeV) | bonds | COMPARISON B (AME2020) |
|---|---:|---:|---:|
| d | 2.861 | 1 | 2.225 |
| t | 9.062 | 3 | 8.482 |
| ³He | 8.289 | 3 | 7.718 |
| ⁴He | 17.350 | 6 | 28.296 |
| ⁵He (2p3n) | 18.602 | 6 | 27.561 |
| ⁵Li (3p2n) | 17.350 | 6 | 26.331 |
| ⁶He | 27.369 | 9 | 29.271 |
| ⁶Li | 26.302 | 9 | 31.994 |

Q-values (MeV under the conditional E₀) for the ten reactions whose nuclei have A ≤ 6. ⁷Li and ¹¹B are
beyond brute-force enumeration and are not reported.

| reaction | Q model | COMPARISON Q (AME) | model / AME |
|---|---:|---:|---:|
| d+t → ⁴He+n | 5.428 | 17.589 | 0.31 |
| d+d → t+p | 3.340 | 4.033 | 0.83 |
| d+d → ³He+n | 2.567 | 3.269 | 0.79 |
| d+³He → ⁴He+p | 6.201 | 18.353 | 0.34 |
| t+t → ⁴He+2n | −0.773 | 11.332 | −0.07 |
| ³He+³He → ⁴He+2p | 0.773 | 12.860 | 0.06 |
| p+⁶Li → ³He+⁴He | −0.663 | 4.020 | −0.17 |
| d+⁶Li → 2 ⁴He | 5.537 | 22.373 | 0.25 |
| p+d → ³He | 5.428 | 5.493 | 0.99 |
| d+d → ⁴He | 11.628 | 23.847 | 0.49 |

Spearman **0.72** (bond count gave 0.55 on the full twelve), signs **8/10**.

What changed against the bond count:

1. **The d+d mirror branches now split, with the right sign.**
   `Q(d+d→t+p) − Q(d+d→³He+n) = b_nn − b_pp = 0.773 MeV`; AME gives 0.764 MeV. This is the mirror
   difference `B(t) − B(³He)` that `B_sym` already carries, now read as a branch asymmetry. It lives
   in `L_pp ≠ L_nn`. It is **not** derived Coulomb, so it does not answer whether the measured
   asymmetry is electromagnetic.
2. **The few-body reactions improve and the alpha reactions do not.** The model gets 79–99 % of the
   Q for p+d and the two d+d branches, but only 25–49 % wherever ⁴He is a product, because the model
   ⁴He has 17.35 MeV against 28.30 measured. The missing ~11 MeV is the same alpha saturation that
   §2 found. Per-type bond values do not supply it.
3. **New negative: the model prefers neutron-rich clusters.** Because `b_nn > b_pn > b_pp`, a
   four-neutron K₄ (6 nn bonds, 20.04 MeV) binds more than ⁴He (17.35 MeV). The model's A = 5
   (2p3n) ground state is "1p3n K₄ + free p" (18.60 MeV), not ⁴He + n. That is ⁴H + p, which binds
   ⁵He by 1.25 MeV against ⁴He+n, so the mass-5 gap of §2 is lost. At A = 6 (2p4n) a 4n cluster plus
   a bonded pp pair appears as a metastable exit. The tetraneutron and ⁴H are unbound in nature, so
   the per-type trace values, used on graphs instead of the chain, get the isospin ordering of the
   bond strengths backwards. In the chain this was hidden, because a chain holds at most `N − 1` nn
   bonds.
4. **Barriers.** As before, d+d, d+t, d+³He and t+t have no nuclear barrier at any μ. Capture of d
   on ⁴He is metastable from μ between 2 and 4 MeV. Its gap is 0.660 MeV at μ = 4 and saturates at
   `b_pp = 2.567 MeV` for μ ≥ 8: the cheapest route breaks the alpha's pp bond. In MeV this is
   conditional on E₀.

Reading. The trace bond values do better than one uniform bond on the few-body Q-values and give
the branch asymmetry its sign. But they make two things worse, both in a way that is visible: the
⁴He saturation deficit, and nn bonds that are too strong once the graph is not a chain. A height
that fixes both would need the many-body (≥ 3-row, α-cluster) trace terms that the dashboard lists
as diagnostic (`B_ext^GPMT`), not a better pair value. The resonance positions are unchanged by this
run: excited levels are still absent.
