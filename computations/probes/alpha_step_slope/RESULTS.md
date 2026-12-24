# Results: the binding slope across the α step

Preregistration: `PREREGISTRATION.md` (pushed 25da3177c before any run; addendum 1 pushed 3c03f2b58
before its run). Producer: main `2da3d7240`, arm_4. Diagnostic only: nothing fitted, wired or
adopted; no measured value in any proof. Every number below is printed by a script in this folder
(`stage_d_t2.py` → `stage-d-t2.json`, `stage_t1.py` → `stage-t1.json`, `addendum1.py` → `addendum1.json`).

## 1. Short answer

1. **Across the closures the shell term carries the jump and overshoots it.** The model's Q_α jump
   is 3.11 MeV across N = 126 (AME 2.36) and 4.21 MeV across Z = 82 (AME 2.40). The shell term's
   own α step supplies 4.35 and 3.50 MeV of that (140 % and 83 % of the model jump); symmetry
   (−0.49) and deformation (−0.10, −0.35) pull it back.
2. **The largest error is not at the closures but in 150 ≤ A ≤ 209** (544 emitters, median
   24.2 %, residual −1.03 MeV on a median Q_α of 4.27 MeV). Two things sit there:
   - the shell step is too steep: residual and shell step correlate (Spearman 0.73), and the
     ℓ1-best single scale of the shell step is 0.38;
   - the deformation step compensates it (Spearman −0.68; its best scale runs to the grid edge,
     2.0). This is PR 14423's compensation, now located: the gain-sign deformation is offsetting
     the shell table's slope.
3. **A smooth slope error rides underneath.** Binding residuals δB = B_pred − B_AME grow along the
   α line: medians +5.6 MeV (A < 150), +17.8 MeV (150–209), +30.1 MeV (A ≥ 210). The parent is
   overbound relative to its daughter by 1.81 MeV per α step in 150–209, about 0.45 MeV per
   nucleon. A 4 % larger Coulomb step or a 13 % larger surface step would each halve the ℓ1
   residual there. This is the bulk/Coulomb gap of PR 14430, not a shell or pairing effect.
4. **⁴He is overbound by 0.81 MeV** (29.10 against 28.30), which raises every Q_α by 0.81 MeV
   and partly hides item 3.
5. **Pairing does not enter the α step** at the median (an α removes two pairs; the 1/√A drift is
   below 0.1 MeV), and the Pauli blocking step is under 0.03 MeV.

## 2. Difference before the trace

- **Statement (T0).** For a Markov trace with trace-preserving conditional expectation
  E: H_A → H_{A−4}, tr_A = tr_{A−4} ∘ E, so ΔB = tr_{A−4}(E(X_A) − X_{A−4}): the α step is one
  trace of one operator, the α-insertion operator.
- **The producer already does this for Q_β.** Its shared-core (Hellmann–Feynman, midpoint-shape)
  Q_β has median 9.67 % on 1,013 transitions; the two-mass subtraction of the same bindings has
  11.99 % (arm_4 witness).
- **T2: the same construction for Q_α** (shape terms by the midpoint identity, shell damping at
  the midpoint θ̄², no new constant): median **18.44 % → 17.39 %**; A ≥ 210 8.19 % → 10.23 %;
  150–209 24.17 % → 22.37 %. The residual jumps across the closures halve: N126 1.36 → 0.76 MeV,
  Z82 1.44 → 0.78 MeV. With the Bohr–Wheeler cost sign: 17.80 %.
- **T1: the structural trace's own step on the fixed filling order is not usable as it stands.**
  S_dir(A) = Y(A) − Y(A−4) swings by ±13 MeV (sd 12.9 MeV) around the regression step
  S_reg ≈ 51–52 MeV, with mean difference +0.12 MeV (+0.25 MeV in 150–209). So on average
  arm_4's smooth bulk step agrees with the structural trace; the jitter comes from adding four
  sites in one fixed FCC order. A fixed order is not a conditional expectation: E is an average over
  insertion positions. The structural version of the α step is the average over the placements of
  one K₄ tetrahedron (the α) glued onto the A − 4 surface.

## 3. Closure window (parents, MeV)

| | Q_AME | Q_pred | shell step | sym step |
|---|---|---|---|---|
| ²⁰⁸Pb | 0.52 | −0.16 | −2.69 | −3.42 |
| ²¹⁰Po | 5.41 | 5.32 | 1.69 | −3.06 |
| ²¹²Po | 8.95 | 9.09 | 5.89 | −3.29 |
| ²¹²Rn | 6.39 | 5.31 | 1.16 | −2.73 |

Near ²⁰⁸Pb itself the model is within about 0.3 MeV for Po; the percentage error is driven by the
rare-earth and sub-lead region, where Q_α is small.

## 4. Deviations from the preregistration

- T1 ran at the producer's 85 dps, not 30 dps.
- D1's identity was first evaluated in floats (3.7 × 10⁻¹³ MeV, rounding); in mpf it is
  1.3 × 10⁻⁹² MeV.

## 5. What this suggests (not run; each needs its own addendum and the owner's go)

- **Shell step by difference before the trace.** Write the shell part of ΔB as the trace over the
  four orbitals the α removes (two proton, two neutron top levels of the producer's Nilsson/LN
  spectrum) minus the Strutinsky-smooth part, instead of differencing the interpolated shell
  table. No new constant.
- **Bulk step as a K₄ insertion average.** Average the incident-simplex energy of one K₄ glued
  onto the A − 4 FCC surface over its admissible placements (the conditional expectation), and
  compare with S_reg.
- **Coulomb/surface step:** handed to the bulk-terms thread (PR 14430); not acted on here.

## 6. Stage S1: the shell step as one trace (addendum 2; `stage_s1.py` → `stage-s1.json`)

**Negative result.** On the producer's spherical Nilsson spectrum with the producer's own
Strutinsky smoothing (Gaussian, γ = ħω, order 0), the trace over the removed orbitals minus the
smooth part makes Q_α much worse:

| row | median | A < 150 | 150–209 | A ≥ 210 | N126 jump (AME 2.36) | Z82 jump (AME 2.40) |
|---|---|---|---|---|---|---|
| arm_4 | 18.44 % | 30.2 % | 24.2 % | 8.2 % | 3.11 | 4.21 |
| S1-o (ordinary trace) | 45.2 % | 169 % | 47.5 % | 21.1 % | 3.11 | 5.35 |
| S1-o, deformation step removed | 46.9 % | 186 % | 49.4 % | 22.5 % | 3.32 | 5.92 |
| S1-q (q-weighted) | 289 % | 240 % | 308 % | 257 % | 13.7 | −19.5 |
| S1-q, deformation step removed | 287 % | 225 % | 305 % | 258 % | 13.8 | −19.0 |

The identity Σ_removed e − ∫λ̃ = δE(M) − δE(M−2) holds to 6 × 10⁻²⁸ (units of ħω).

**Why.** The shell energies come out positive and growing at the closures: δE/ħω = 4.8, 6.6, 8.9, 11.9
at 28, 50, 82, 126. A shell correction should be a pure fluctuation that is negative at the magic
numbers. With order-0 Gaussian smoothing the smooth part does not reproduce the average energy, so a
smooth drift survives into δE and gives the α step a spurious +2.0 MeV (median, 150–209). Spearman
0.96 between the residual and the new step confirms that the step is mostly drift. The literature
already says this: the plateau needs a curvature correction of order 2p ≥ 2 and γ ≈ 1.0–1.2 ħω
(Brack et al. 1972). The order-0 smoothing is the producer's own choice, inherited here.
The q-weighted row fails worse: the weight [d]_q/d grows with the multiplet size d
(1.12 at d = 8, 1.39 at d = 14, 1.53 at d = 16), so it inflates exactly the high-j intruder levels near 82 and 126, and on top of the drift this breaks the balance between the occupied sum and the smooth part.

**Reading.** The construction (shell step = removed orbitals minus smooth chemical potential)
stands; the smoothing it inherited does not. Nothing is adopted.

## 7. Stage S2: plateau Strutinsky (addendum 3; `stage_s2.py` → `stage-s2.json`)

The plateau condition picks γ* = 1.0 ħω (order 6) and 0.9 ħω (order 4), both inside the grid. The
closed forms match quadrature exactly at the check level. Shell energies are now negative at the
magic numbers, as they should be: δE/ħω = −0.04, −0.53, −1.03, −1.31 at 28, 50, 82, 126 (order 6),
so about −17 MeV for ²⁰⁸Pb (both species).

| row | median | A < 150 | 150–209 | A ≥ 210 | Z, N ≤ 150 | N126 jump (AME 2.36) | Z82 jump (AME 2.40) |
|---|---|---|---|---|---|---|---|
| arm_4 | 18.44 % | 30.2 % | 24.2 % | 8.2 % | — | 3.11 | 4.21 |
| S2 order 6, ordinary | 35.2 % | 68.8 % | 37.0 % | 22.7 % | 38.0 % | 3.28 | 5.52 |
| S2 order 6, ordinary, no deformation step | 38.1 % | 77.8 % | 38.8 % | 23.3 % | 40.3 % | 3.52 | 5.97 |
| S2 order 4, ordinary | 34.7 % | 65.3 % | 37.2 % | 22.6 % | 37.6 % | 3.29 | 5.55 |
| S2 order 6, q-weighted | 298 % | 274 % | 320 % | 255 % | 307 % | 13.1 | −21.3 |

**Reading.**
- The plateau removes S1's drift (45 % → 35 %), and the result does not depend on the order (6
  against 4 agree to 0.5 %). It is still worse than arm_4.
- Every shell step tried, arm_4's table and both derived ones, overshoots the Z82 jump by about a
  factor two (5.3–5.5 against 2.4 MeV) and N126 by 1.4. A spherical single-particle spectrum with
  sharp occupations overstates the closure step. In the Strutinsky method that step is reduced by
  the pairing correction δP: pairing smears the occupations across the gap. Deformation away from
  the closures does the same.
- The q-weighted row fails at every order. Weighting the levels by [2j+1]_q/(2j+1) is not a
  workable reading of the shell trace.
- Nothing is adopted.

## 8. Stage K: the α step as an exact q-weighted K₄ insertion (addendum 5; `stage_k.py` → `stage-k.json`, `stage-k-exact.json`)

**The formula is exact.** For each parent A (164 values, 104 ≤ A ≤ 270), every K₄ placement glued
to the A − 4 core changes integer counts n_κ of simplex classes. The q-weighted step is
Σ_κ N_κ(A; q) u_κ / Z_A(q), with Z_A, N_κ ∈ ℤ[q] written exactly to `stage-k-exact.json` (362–602
placements per A). The class-count functional reproduces the producer's simplex sum at p = ½ to
10⁻⁹³ (A = 40, 68).

**Negative result.**

| row | median | A < 150 | 150–209 | A ≥ 210 | step − S_reg (mean ± sd, MeV) |
|---|---|---|---|---|---|
| arm_4 | 18.44 % | 30.2 % | 24.2 % | 8.2 % | 0 |
| K-gs (best placement) | 303 % | 752 % | 350 % | 195 % | −14.1 ± 2.6 |
| K-q (q₀-weighted) | 550 % | 1499 % | 597 % | 396 % | −26.5 ± 0.7 |
| K-1 (uniform) | 577 % | 1574 % | 621 % | 420 % | −27.9 ± 0.7 |
| K-fix (fixed order, p = ½) | 173 % | 399 % | 213 % | 119 % | −9.7 ± 5.6 |

**Why.**
- *p = ½ reading.* The control K-fix sits 9.7 MeV per step below S_reg. Spreading isospin evenly
  over every site loses the proton–neutron bond pattern that the producer's star polynomial builds
  at Z = A/2. That much is a cost of the reading, not of the insertion.
- *Rigid core.* Net of that, a single K₄ glued onto a frozen A − 4 core binds 4.4 MeV less than the
  fixed-order step at best (K-gs) and about 17 MeV less on average (K-q). The trace identity
  ΔB = tr(E(X_A) − X_{A−4}) is exact, but E(X_A) − X_{A−4} contains the rearrangement of the core, not
  only the added tetrahedron. A rigid-core insertion drops that term.
- *Weak weights.* q₀^k with q₀ = 1.11 hardly separates placements: k runs from about 1 to 12, so the
  weights span a factor of about 3. The average is dominated by barely-touching placements.
  K-q and K-1 differ by only 1.4 MeV.

The q-weighted average is smooth in A (sd 0.7 MeV), as expected, but its level is wrong.
Nothing is adopted.

## 9. Stage G: the core rearrangement as γγ vertex moves (addendum 6; `stage_g.py` → `stage-g.json`, `stage-g-exact.json`)

For every parent A (164 values) and every K₄ placement T, R(T) is the minimal summed hop count that
carries C_{A−4} ∪ T onto the producer's A-site cluster C_A (one hop = one γγ vertex V = σᵢσᵢ₊₁⁻¹,
holonomy q²). The generating polynomial P_A(q, t) = Σ_T q^{k(T)} t^{R(T)} ∈ ℤ[q, t] is written exactly
to `stage-g-exact.json`.

**The expectation failed.**
- R at the best placement is never 0. Its median is 16 vertices (range 5–31), and the q₀-weighted
  mean of R over placements is 22.7. The energy-best K₄ never sits where the radial filling order
  puts the next four sites, which in general do not form a K₄ at all.
- R does not track the stage-K deficit. Across A the Spearman correlation between R(T*) and
  K-fix − K-gs is −0.21. Across placements at A = 150, 180, 208, 240 it is 0.23, 0.62, 0.14, 0.14.
- The holonomy factor q₀^{2R} averages 228 over placements, so as a weight it would be dominated by
  the farthest placements.

**Reading.** The γγ count measures how far the producer's radial filling order is from
energy-optimal α insertion. It does not measure an energy the insertion misses. The A-site cluster
of the filling order is not the ground state of the simplex functional, so a rearrangement "to
C_A" is a rearrangement to the wrong target. A consistent α step needs ground-state clusters
of the same functional at both A and A − 4 (the ILP pick of the 2026-12-04 ruling), with the γγ
count taken between those two ground states. Nothing is adopted. No energy per vertex is assumed.

## 10. Stage L: relaxed clusters at A and A − 4 (addendum 7; `stage_l.py` → `stage-l.json`)

32 clusters (A = 144…268, step 4), each relaxed by single-site moves to a certified local optimum
(no single-site move raises Y; one full certification scan each).

- **Many radial clusters are already local optima.** A = 152–176 and 232–240 need no move. Where
  both C_A and C_{A−4} are local optima in the same basin, the α step is clean: R* = 0 γγ vertices, and
  the step is constant, 45.2–45.5 MeV (A = 156–176) and 46.4–46.8 MeV (A = 232–240).
- **Elsewhere relaxation gains 7–50 MeV per cluster** (above A ≈ 184), but the local optima at A and
  A − 4 lie in different basins: R* = 10–69 vertices, and the relaxed step jitters more than the fixed
  one (sd 8.6 against 5.6 MeV). Single-site relaxation does not give comparable states.
- **Scores are negative.** (a) relaxed step in place of S_reg: 141 % (carries the p = ½ offset,
  S* − S_reg = −9.0 MeV on average); (b) relaxation effect only, on top of production: 67.5 %
  (arm_4 16.4 % on the same 899 emitters).

**Reading.** The α step of the simplex functional is well defined where the clusters at A and
A − 4 share a basin, and there it is a constant: about 45.4 MeV below A ≈ 180 and 46.8 MeV near
A ≈ 236. That is a QOU-internal smooth step with zero rearrangement. Its level differs from S_reg
(51–52 MeV) by the p = ½ reading. Away from those windows, comparing the two needs a global ground
state, which single-site moves do not reach. Nothing is adopted.

## 11. Stage W: exact count in the constant windows, and the proton–neutron pattern (addendum 8; `stage_w.py` → `stage-w.json`)

**W1, exact formula for the constant step: fails as preregistered.** The integer class-count
difference n_κ(A) − n_κ(A − 4) is not the same vector across either window (A = 156–176 or
220–240). The near-constant step (45.2–45.5 MeV and 46.4–46.9 MeV at p = ½) is a numerical
near-constancy, not one integer vector. What is constant is coarser: the radial order adds four
sites from one radial shell per step (r²·4 = 67, 75, 83, 91, 99), and in the windows each added site
has 5 contacts. The four added sites are not a K₄. Where a new radial shell opens (A = 180, 268) the
added sites have 3 contacts and the step drops (21.4, 29.0 MeV).

**W2, fixed proton sublattice ((x,y,z) mod 2 ∈ {(0,0,0),(1,1,0)}).** In the windows the patterned
step is 58.2–59.1 MeV (A = 156–176) and 57.4–58.4 MeV (A = 220–240), against S_reg ≈ 51. Over all
A the mean S_pat − S_reg is −0.02 MeV, but the jitter is larger (sd 7.3 against 5.6 MeV for S_half).
The sublattice does not add exactly 2 protons and 2 neutrons per step: dZ ranges over 0–3.

**Scores on the 248 window emitters are negative:** arm_4 16.66 %, S_half 128.4 %, S_pat 180.1 %.

**Reading.** The window constancy comes from the shell-by-shell filling geometry (four 5-contact
sites per step), so an exact formula has to be per radial layer, with a separate opening term when
a new shell starts. A proton–neutron pattern that adds exactly 2p + 2n per α step is needed before
the pattern can be scored as an α step. Nothing is adopted.

## Exactness note (2026-12-15)

The numeric quadrature checks in stages S1 and S2 are replaced by exact symbolic proofs (sympy): S1 proves dẼ/dλ = λ·dÑ/dλ per level, which gives the identity δE(M) − δE(M−2) = (e_{M−1} + e_M) − ∫λ̃; S2 proves that the order-2p occupation and moment closed forms differentiate to the Hermite-corrected weight and vanish at −∞, for p = 0, 2, 3. Precision is set with the standard helper. Re-running both stages leaves every reported number unchanged.
