# Preregistration: channel-weighted port-cap occupancy (bean qou-6ldx)

Committed before the probe exists or runs. Date 2026-12-13. Owner ask (thread "Derive weak-mixing
running period"): *"explore: on the port cap, the equal-bond-energy premise is false … min(1, 3/d) is an
average, not a derived occupancy."* Scope (a). Nothing is wired; a Conditional row needs the owner.

## Literature

- Fractional b-matching: the LP `max Σ w_e x_e, Σ_{e∋v} x_e ≤ b_v, 0 ≤ x_e ≤ 1` has a half-integral
  optimal vertex (Schrijver 2003, *Combinatorial Optimization*, Thm 31.1 and ch. 30–31). The optimal
  VALUE is unique even when the optimal face is not.
- Prior corpus work: `docs/audits/2026-12-07-port-cap-spectral-measure.md` (P1, P2, P3; `min(1, 3/d)` is the
  occupancy only under P3, the geometric-mean edge rule is not a joint occupancy);
  `docs/audits/2026-12-13-charge-symmetry-bridge-and-port-cap-p3.md` (P3 fails when bond energies differ).

## Model (derived, P3 dropped)

Keep P1 (one strand pair per bond, three pairs per nucleon) and P2 (energy minimisation, owner ruling
2026-11-22). Drop P3. A placement is a set of bonds with at most 3 per nucleon. Its energy is
`−Σ_e w_e`. The ground-state energy is the max-weight b-matching value with `b_v = 3`.

Bond weights are production's own, so nothing new is chosen: on the production FCC cluster with the
mirror placement (`min(Z, N)` protons on the preferred sites), an unlike bond weighs `b_pair`, a like
bond `b_pair · w_like_ratio` (`TetrahedralSimplicialEvaluator`).

Arms (edge term only; face, tetrahedron and hinge cells keep production caps):

- **G** production: `Σ_e w_e √(c_u c_v)`, `c = min(1, 3/deg)`.
- **LP** fractional ground state: optimal value of the LP above.
- **ILP** integral ground state (an actual placement): the integer optimum. `ILP ≤ LP`.
- **M** min rule `Σ_e w_e min(c_u, c_v)` (largest uniform-occupancy edge rule; reference only).

Secondary arm **C** (a reading, labelled): Dec 3 isospin channel weights for the ruled letter V(2)³ with
like = `w₁`, unlike = `(w₀ + w₁)/2` (unpolarised T_z = 0 pair). Reported, never preferred.

## Nuclides (fixed now)

⁴He, ¹²C, ¹⁶O, ⁴⁰Ca, ⁵⁶Fe, ¹²⁰Sn, ²⁰⁸Pb, ²³⁸U, plus the mirror pair ¹³C / ¹³N (checks the arm is
charge symmetric).

## Expectations (stated before running)

- E1 ⁴He: LP = ILP = G = M (K₄, every cap 1).
- E2 LP ≥ ILP for every nuclide; equality expected for most (half-integral vertices can exceed).
- E3 Direction: `w_like_ratio < 1` would make LP prefer unlike bonds; LP vs G sign is not predicted.
- E4 Mirror pair: every arm gives the same edge term for ¹³C and ¹³N.

## Outputs and precision

Edge sums in MeV and the change in `b_pred_belt_occ_MeV` relative to production. AME2020 binding appears
only as a comparison column; no arm is selected by its error. The LP is solved in HiGHS (float) only to
find a candidate primal and dual; the reported values are certified exactly: the primal is rounded to
half-integers and checked feasible in exact arithmetic, the objective is evaluated in mpmath at 50 dps,
and the duality gap is checked with the duals recovered in exact form. If certification fails for a
nuclide, that row is reported as uncertified, not as a value. LP duals (vertex prices `y_v`, edge prices
`z_e`, active sets) are emitted in the witness.

---

## Addendum A (2026-12-13, before any code exists or runs): rework in the braided monoidal / vacuum-ring picture

Owner, same thread: *"rework from braided monoidal perspecive and vacuum ring"*. The LP model above is a
classical placement with a selection rule (P2). This addendum replaces it as the **primary** test and keeps
the LP arms only as a classical comparison.

Correction to arm C above: the ruled bond word is the Temperley–Lieb cup–cap `e = q − σ` (owner ruling
2026-12-07), not `V(2)³`. Its channel weights are `w₀ = 0.40383`, `w₁ = 0.81807`.

### Setting (corpus, no new choice)

- Vacuum ring `End(𝟏)`; universal Temperley–Lieb category with loop value `d` (`cor:vacuum-ring`,
  `universal-temperley-lieb-vacuum-ring`). In `H_n(q)` the bond word satisfies `e² = [2]_q e`, so `d = [2]_q`.
- Under convention D the Markov trace factors through TL and is `tr(D) = d^{loops(D̂) − n}` on a TL
  diagram `D` with closure `D̂` (checked: `tr(x e_n) = (q − z_D) tr(x) = tr(x)/[2]_q`). A single bond gives
  `L = ln [2]_q`, the corpus value (`BondWordOptions`).
- Braiding: `σ = q·1 − e`, `σ⁻¹ = q⁻¹·1 − e`. A bond between non-adjacent strands is the cup–cap conjugated
  by the braiding that carries one strand next to the other (the band construction of
  `all_pairs_bonds_and_saturation_probe.py`). Everything is a `ℤ[q, q⁻¹]`-combination of TL diagrams:
  exact arithmetic, no float.

### Question

A nucleon is three strands. Does the closed-diagram binding of one nucleon with `k` bonds saturate at
`k = 3` (the port cap) or fall off gradually? The TL relation `e_i e_{i±1} e_i = e_i` is the algebraic
reason a second cup–cap on an already-capped strand adds no loop.

### Probe

Star: a centre nucleon (3 strands) and `k = 1, …, 5` neighbour nucleons (3 strands each), `n = 3(k+1)`.
Bond `j` joins centre strand `j mod 3` to the first strand of neighbour `j`, carried by a band
conjugation. Nucleon internal words are the identity (pure vacuum-ring test; the free nucleon factor cancels
in `L`). `L(k) = −ln tr(bonds)`, marginal `ΔL(k) = L(k) − L(k−1)`.

Two arms, both reported, neither preferred: positive band (over-crossings) and negative band.
Fixed layout above; no other layout is tried before reporting.

### Expectations (stated now)

- A1 `L(1) = ln [2]_q` exactly.
- A2 For `k ≤ 3` (distinct centre strands) the bonds commute up to conjugation; port-cap prediction:
  `ΔL(k) ≈ ΔL(1)`. Not certain: bands overlap other strands.
- A3 Port cap predicts `ΔL(4)`, `ΔL(5)` near 0 (a reused centre strand). The prior all-pairs probe
  (single-crossing letters, superseded) saw a gradual suppression ≈ 0.65 instead. Either outcome is reported.
- A4 Everything exact in `ℤ[q, q⁻¹]` then `ℚ(q)`; numbers at the proton `q₀` in mpmath 50 dps for display.

Comparison with the classical arms (G, LP, ILP, M) is reported for the same star graphs. No AME number
enters this addendum's test.

---

## Addendum B (2026-12-13, after Addendum A's star result, before this test runs)

Star result (Addendum A): `L(k) = k·ln[2]_q` exactly for `k = 1, …, 4`, both band chiralities
(`k ≤ 3` by full expansion in `ℤ[q, q⁻¹]`, `k = 4` by standard modules mod two primes). No saturation at
`k = 4` although bond 4 reuses a centre strand. Reading offered: a bond that brings a fresh strand is a
Markov stabilisation (factor `1/d`), whatever else it crosses.

Test of that reading. Three nucleons (9 strands), three bonds, both chiralities:

- **T-tree** strand graph is a tree although the nucleon graph is a triangle: bonds 0–3, 4–6, 7–1.
  Prediction `L = 3 ln d`.
- **T-cycle** strand graph is a triangle: bonds 0–3, 3–6, 6–0 (band from the lower to the higher strand).
  Prediction: fewer than 3 independent bonds; the rank reading predicts `L = 2 ln d`, but a cycle bond
  need not be exactly neutral. Either outcome is reported.
- **T-repeat** the same bond twice (0–3, 0–3): `e² = d·e`, so `L = ln d − ln d + ln d`; exact prediction
  `tr(e e) = d·tr(e)`, i.e. `L = 0`.

---

## Results (2026-12-13; recorded after both addenda ran, nothing above edited)

All exact in `ℤ[q, q⁻¹]` (TL diagram algebra, `tl_star_saturation_probe.py`, `tl_strand_graph_test.py`),
except star `k = 4`, which is standard modules mod two primes with 12 random-point identity checks
(`tl_star_modular_check.py`). Witnesses: `tl-star-saturation.witness.json`, `tl-star-modular.witness.json`,
`tl-strand-graph.witness.json`. `d = [2]_q`, `tr = T / d^n` with `T` the closure loop polynomial.

**Addendum A (star).** `tr = d^{-k}`, so `L(k) = k ln[2]_q`, for `k = 1, 2, 3, 4`, both chiralities.
A1 and A2 hold; **A3 fails**: the fourth bond reuses a centre strand and is not suppressed at all.
The vacuum-ring trace does not reproduce a per-nucleon port cap of 3.

**Addendum B (strand graph), n = 9.**

| case | `T` | `tr` | `L` |
|---|---|---|---|
| T-tree (0–3, 4–6, 1–7) | `d^6` | `d^{-3}` | `3 ln d` exactly |
| T-repeat (0–3 twice) | `d^9` | `1` | `0` exactly |
| T-cycle, positive band | `−q^{-3} d^7` | `−q^{-3} d^{-2}` | `2 ln d + 3 ln q + iπ` |
| T-cycle, negative band | `−q^{3} d^7` | `−q^{3} d^{-2}` | `2 ln d − 3 ln q + iπ` |

(The cycle numerators are `−q^{∓3}` times the binomial row of `d^7`: coefficients 1, 7, 21, 35, 35, 21, 7, 1.)
At the proton `q₀` the real part of `L/ln d` is 2.4481 and 1.5519; they average exactly 2.

Reading (not proved): the trace counts bonds in a spanning forest of the **strand** graph, `|tr| = d^{-rank}`
up to a factor `q^{∓3}`; a bond that closes a strand cycle contributes no `1/d` and a sign-and-twist factor
`−q^{∓3}` instead (it looks like a framing curl). Saturation in this picture comes from strand cycles, not
from a cap of 3 per nucleon. The tree prediction and the repeat prediction hold exactly; the rank prediction
for the cycle holds for `|tr|` only after removing `q^{∓3}`, which was not predicted.

No AME number entered. Nothing is wired. The classical arms G/LP/ILP/M on the eight nuclides were **not run**.

---

## Addendum C (2026-12-13, before any AME comparison of the forest count)

**Correction to the reading above, made before this test.** "The trace counts a spanning forest of the strand
graph" is false as stated: T-repeat is a double edge whose spanning forest has one bond (predicting `ln d`),
and the measured value is `0`. The reading survives only for strand graphs **without repeated bonds**
(T-tree, T-cycle, the star). A repeated bond is not a second bond: `e² = d·e`.

**Forest-count binding model F.** With one bond per strand pair (P1) and bonds only between strands of
neighbouring nucleons, the most binding the vacuum-ring trace allows, read through the simple-graph rule, is
`L_max = r · ln d` with `r` the rank of the strand graph. For a nucleus whose nucleon graph is connected and
whose every nucleon has at least one neighbour, each neighbouring pair offers all 9 strand pairs, so the strand
graph is connected and `r = 3A − 1`. Model F: `B_F(A) = ε · (3A − 1)`, one scale `ε` (U-1; not fixed here).
Geometry does not enter beyond connectivity.

**Test (scale-free, so `ε` never meets data).** Ratios `B_F(A)/B_F(A')` against AME2020 ratios
(`computations/ame_2020_binding_energies.py`) for ²H, ⁴He, ¹²C, ¹⁶O, ⁴⁰Ca, ⁵⁶Fe, ²⁰⁸Pb, ²³⁸U, all against ⁵⁶Fe,
plus `B(⁴He)/B(²H)`.

Expectations stated now, from the formula alone: `B_F(⁴He)/B_F(²H) = 11/5 = 2.2` against AME ≈ 12.7, so the
light end fails badly. Heavy ratios are close to `A/A'`, so model F is a pure volume term with a `−1` surface
correction and should miss the surface energy (large errors at small A, small errors past A ≈ 40).

**Wiring rule fixed now.** A Conditional row (with a Lean class first) is proposed only if model F's
scale-free ratio errors beat the production binding's on the same set. If it does not, nothing is wired and
the result is recorded as a scope-(a) negative for model F alone; the cycle phases and the arrangement sum
that F ignores remain untested.

### Addendum C result (recorded after the run)

`forest_count_binding_test.py`, witness `forest-count-binding.witness.json`. Model ratio over AME ratio, minus 1,
all against ⁵⁶Fe: ²H **+5.63**, ⁴He +0.146, ¹²C +0.119, ¹⁶O +0.086, ⁴⁰Ca +0.025, ²⁰⁸Pb +0.122, ²³⁸U +0.167.
`B(⁴He)/B(²H)` = 11/5 = 2.2 against AME 12.72. As expected: model F is a volume term with almost no surface
term, so it fails at the light end (the deuteron by a factor 6.6), and it overshoots heavy nuclei by 12–17 %
because it has no Coulomb or asymmetry term. It does not beat the production binding, so by the rule fixed
above nothing is wired and no Lean class is added. Scope (a): model F alone. The cycle phases `−q^{∓3}` and
any sum over bond arrangements, which F drops, are untested.

---

## Addendum D (2026-12-13, before this test runs): cycle phases with every available bond

Model F dropped the cycle bonds. Test whether they only contribute phases. Every available bond (all strand
pairs between neighbouring nucleons, one bond each), in lexicographic order of (lower strand, higher strand),
band chirality ±, `L = −ln tr`.

- **D1 deuteron**: 6 strands, 9 bonds (K₃,₃), rank `r = 5`, cycle bonds `c = 4`. Exact in `ℤ[q, q⁻¹]`.
- **D2 ⁴He** (tetrahedron, 12 strands, 54 bonds, `r = 11`, `c = 43`), standard modules mod two primes, only
  if it runs within the time limit.

Prediction P (from the triangle only): `tr = (−1)^c · q^{∓3c} · d^{−r}`. If P holds, the chirality-averaged
real part of `L` is exactly `r ln d`, so the cycle phases cancel between the two chiralities and model F stands
as the chirality-symmetric answer (and keeps failing at the deuteron). If P fails, the actual trace is reported
and its `L/ln d` at `q₀` is compared with model F's `r`. No AME number enters beyond the Addendum C ratio test,
which is rerun on whatever `L` comes out, with the same no-wiring rule.

### Addendum D result (recorded after the run)

`all_bonds_test.py`, witness `all-bonds-deuteron.witness.json`. D1, exact:

- positive band: `T = q³ + q⁵ + q⁷ + q⁹ + 2q¹¹ + 2q¹³ = q³(q²+1)(2q⁸+q⁴+1)`, so `tr = d^{−5} · (2q¹² + q⁸ + q⁴)`;
- negative band: the mirror, `tr = d^{−5} · (2q^{−12} + q^{−8} + q^{−4})`.

**Prediction P fails.** The forest factor `d^{−r} = d^{−5}` survives exactly, but the four cycle bonds give a
positive Laurent polynomial in `q^{±4}`, not a monomial `±q^{∓12}`. Its two chiral values do not cancel:
`(2q¹²+q⁸+q⁴)(2q^{−12}+q^{−8}+q^{−4}) > 1`, so the cycles **reduce** the binding. At `q₀`, `L/ln d` = 1.5914
(positive) and 4.2706 (negative), mean 2.931, against model F's `r = 5`.

D2 (⁴He, 54 bonds) was not run: a real-valued evaluation at `q₀` with standard modules of dimension up to 297 and
~1000 generators is beyond this session's exact-arithmetic budget. The Addendum C ratio test therefore cannot be
rerun yet (it needs ⁴He and heavier nuclei); nothing is wired.

### Addendum D2 result (⁴He, recorded after the run)

`he4_all_bonds_modular.py` (exact residues mod two primes at 249 nodes, Newton interpolation of `q^K T`,
four random-residue checks per prime, CRT; the negative band checked to be the mirror `q → 1/q`), witness
`he4-all-bonds-T.witness.json`. Positive band:

`T = q⁶⁰ (q²+1)² (2q⁸+q⁴+1)²`, so `tr(⁴He) = q⁵⁴ · tr(²H)²` exactly, with `tr(²H) = d^{−5} q⁴(2q⁸+q⁴+1)`.

Only `d^{−10}` appears although the strand rank is 11, and a framing factor `q^{±54}` (one per bond) appears.
At `q₀`, `L/ln d` = −4.883 (positive band, i.e. unbound) and 16.607 (negative band). The chirality average
is 5.862 = exactly twice the deuteron's 2.931, because `±54 ln q` cancels.

Ratio test (Addendum C rule, chirality average): `B(⁴He)/B(²H) = 2.000` against AME 12.72, worse than model
F's 2.2. Heavier nuclei are out of reach of this route, so the full ratio table is not rerun. Scope (a): the
all-bond lexicographic word, alone, does not give the light-end binding. Nothing wired. Bond order was fixed
in advance as lexicographic; other orders are untested.

---

## Result of the classical arms (top section; recorded after the run)

`classical_arms_probe.py`, witness `classical-arms.witness.json`. Production weights: `b_pair` = 2.27828 MeV,
`w_like_ratio` = 0.78810. Mirror placement. Every LP value certified (half-integral primal feasible as
rationals; duals snapped to `(m a + n b)/2`, dual-feasible at 50 dps, zero gap). Error = B / AME − 1, with the
arm's edge term replacing production's (face, tetrahedron, hinge, Coulomb and belt terms unchanged).

| nuclide | prod | LP | ILP | M |
|---|---|---|---|---|
| ⁴He | −4.35 % | −4.35 % | −4.35 % | −4.35 % |
| ¹²C | −10.57 % | −7.98 % | −7.98 % | −16.24 % |
| ¹⁶O | −10.23 % | −6.43 % | −6.43 % | −14.76 % |
| ⁴⁰Ca | −9.27 % | −5.87 % | −5.87 % | −13.94 % |
| ⁵⁶Fe | −10.80 % | −7.86 % | −7.86 % | −15.58 % |
| ¹²⁰Sn | −7.78 % | −5.38 % | −5.38 % | −11.60 % |
| ²⁰⁸Pb | −2.58 % | −0.10 % | −0.10 % | −6.77 % |
| ²³⁸U | +0.01 % | +2.38 % | +2.38 % | −3.85 % |
| ¹³C | −7.96 % | −5.75 % | −6.18 % | −13.50 % |
| ¹³N | −5.70 % | −3.43 % | −3.87 % | −11.43 % |

E1 holds (⁴He: all arms equal). E2 holds (LP ≥ ILP; equal except at A = 13, a half-integral vertex).
E4 holds (¹³C and ¹³N get identical edge terms in every arm; the remaining difference is Coulomb and belt).
The derived occupancy (max-weight b-matching, P1 and P2 kept, P3 dropped) raises the edge term by 6–9 % and
moves 7 of the 8 main rows toward AME (²³⁸U moves away). Mean |error| over the 8 main rows: production 6.95 %,
LP 5.04 %. Reported, not selected; nothing wired. Wiring would be a Conditional row with a Lean class and the
owner's call, and would need the full mass table rerun first.

---

## Addendum E (2026-12-13): option 2, isospin weights in the vacuum ring — a bound before any model is built

Owner card "1 and 2". Before choosing an isospin model, a bound that any channel-weighted forest count must
obey. Give each bond a weight `w_T` (production: unlike `a`, like `a·0.788`). The best forest is then a
max-weight spanning forest of the strand graph. For ²H every bond is unlike: `B ∝ 5a`. For ⁴He (tetrahedron,
2p + 2n under the mirror placement) the four unlike nucleon edges form a 4-cycle that already connects all 12
strands, so the max-weight forest uses unlike bonds only: `B ∝ 11a`. The ratio stays `11/5 = 2.2` for **every**
choice with `w_unlike ≥ w_like`, against AME 12.72.

So isospin weighting cannot fix the light-end ratio inside the forest picture. Something has to change the
deuteron itself (fewer than 5 effective bonds, or a weaker pn bond in the two-body system). The exact all-bond
trace (Addendum D) already gives the deuteron 2.93 effective bonds on average and ⁴He exactly twice that, so it
does not help either. No new probe is run for option 2 until a model that changes the two-body count is named;
an isospin strand per nucleon (a second TL factor) is one candidate, and it is a modelling choice for the owner.

### Correction to the classical-arms result (2026-12-13, before any wiring)

The table above compares against `evaluate()["b_pred_belt_occ_MeV"]`, the **retired** port-capped rule. The live
production row (`mass_table_comprehensive.py`) uses the contact-dependent bond budget (`strong_contact_budget_mev`:
bonds keep share 1/2 at every contact, no port cap) with the corpus Coulomb and the shell term. Against that,
replacing the budget's edge term `½·Σ w_e` by the certified LP value (`live_production_comparison.py`), pre-shell:

| nuclide | live prod | LP | | nuclide | live prod | LP |
|---|---|---|---|---|---|---|
| ⁴He | −28.7 % | −6.3 % | | ¹²⁰Sn | −6.3 % | −22.2 % |
| ¹²C | −20.4 % | −13.9 % | | ²⁰⁸Pb | −3.6 % | −23.4 % |
| ¹⁶O | −16.5 % | −13.5 % | | ²³⁸U | +0.2 % | −21.9 % |
| ⁴⁰Ca | −10.8 % | −17.2 % | | ¹³C / ¹³N | −15.9 / −16.2 % | −11.1 / −11.2 % |
| ⁵⁶Fe | −11.1 % | −20.6 % | | | | |

So the LP occupancy (at most 3 bonds per nucleon) binds light nuclei better and heavy nuclei far worse: in the
bulk it allows 1.5 bonds per nucleon against the budget rule's 3 pair-weights. It is **not** wired. The earlier
"6.95 % → 5.04 %" is a comparison with a retired rule and must not be quoted as an improvement over production.

## Addendum F — hybrid "cap only where coordination is low" (preregistered 2026-12-13 ~23:05Z, before any run)

Owner card 2026-12-13 22:56Z: "Go: preregister, then build".

Baseline: live production `strong_contact_budget_mev`, whose pair term is `s * Σ_e w_e` with `s = 1/2`
(uncapped sum over every edge of the evaluator's complex). Cell terms, Coulomb and shell are unchanged in every arm.

Only the pair term is replaced by `Σ_e x_e w_e`. The crossover comes from the three-strand port count
(each nucleon has 3 strand ports), fixed here and not tuned:

- **F1 (primary).** `x_e = 1` if both endpoints of `e` have degree ≤ 3 in the complex (the 3-port cap can never
  bind at either end, so every bond is fully occupied); otherwise `x_e = 1/2` (production).
  The threshold 3 is the strand count; no other value is tried.
- **F2 (secondary, reported whatever it shows).** `x_e = max(1/2, x_e^LP)`, with `x^LP` the certified
  half-integral LP b-matching optimum (cap 3) already in `classical-arms.witness.json`.

Nuclide set: the ten rows of `classical-arms.witness.json` (He4, C12, O16, Ca40, Fe56, Sn120, Pb208, U238, C13, N13).
Frame: pre-shell and with production's shell term, both reported.

Success, stated in advance: an arm counts as an improvement only if its mean |error| beats production on BOTH
the light group (A ≤ 16) and the heavy group (A ≥ 40), with no nuclide worse than production by more than
2 percentage points. Anything else is a scope-(a) negative. Not wired in either case; a positive would need a
Lean class and an owner call before any Conditional row.

Expectation recorded before running (degree census only, no binding computed): in this complex only He4 (all
degree 3) and three isolated vertices (Fe56 ×2, Pb208 ×1) have degree ≤ 3, so F1 can move essentially only He4.

### Addendum F — result (run 2026-12-13, `hybrid_cap_probe.py`, witness `hybrid-cap.witness.json`)

Mean |error| %, with production's shell term (pre-shell in brackets):

| arm | light A ≤ 16 | heavy A ≥ 40 |
|---|---|---|
| production | 17.79 (19.54) | 5.76 (6.39) |
| F1 (primary) | 13.30 (15.05) | 5.76 (6.39) |
| F2 (secondary) | 6.50 (4.37) | 13.90 (13.25) |

- **F1** fully occupies bonds only in He4 (6 of 6 edges; no other nucleus has an edge with both ends of
  degree ≤ 3). He4 −28.7 % → −6.3 %; every other row is identical to production. Heavy group is tied, not
  better, so F1 **fails** the preregistered criterion. Scope (a): the derived threshold reaches only He4.
- **F2** fixes the light end (C12 −20.4 → +1.3 %, C13/N13 → +4.5/+4.9 %) but overbinds every A ≥ 16
  (O16 +15.6 %, Pb208 +17.6 %, U238 +20.6 %, with shell). **Fails.** Scope (a).
- Nothing wired. Shape of the miss: a rule whose occupancy depends on coordination alone either touches only
  He4 (F1) or raises every nucleus (F2); the needed change falls from ~+20 points at A = 12 to ~0 at A ≥ 40,
  which neither degree-local rule produces.
