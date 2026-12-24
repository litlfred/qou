# Pairing scale from the strand network (bean `qou-r6r0`, issue #12121)

Probe `computations/probes/pairing_strand_scale/` (preregistration committed first, 5 trials, no others
scored); witness `pairing-scale.witness.json`. Diagnostic; nothing wired; no Lean class, so nothing here is
Conditional or Derived.

## Result
1. **Channel (exact, sympy).** At z_D = q³/(q²+1) the H₂ Markov weights are y₍₁,₁₎ = q²/(q²+1)² (0.2468 at q₀)
   and y₍₂₎ = 1 − y₍₁,₁₎, both positive. Like nucleons in one orbit are spatially symmetric, T=1 forces the spin
   singlet (shape (1,1)), which has nonzero weight, whereas the colour-singlet rectangle has weight 0 (PR 12113).
   So the pair channel exists in the algebra; the colour-singlet cannot be it. Reading, not a theorem.
2. **Scale trials (ratio to AME Δ₃ at odd centres, 2247 points; bands 17–56 / 57–150 / 151–400).**
   Target medians 1.051 / 0.943 / 0.721 MeV, slope −0.232.

| trial | formula | ratio, 3 bands | slope | pass |
|---|---|---|---|---|
| T1 | ε Ω_F/(2A) | 0.034 / 0.033 / 0.034 | −0.227 | no |
| T2 | y₍₁,₁₎ ε Ω_F/(2A) | 0.0083 / 0.0082 / 0.0084 | −0.227 | no |
| T3 | tanh(2 ln q) ε Ω_F/(2A) | 0.0069 / 0.0068 / 0.0070 | −0.227 | no |
| T4 | ε | 0.43 / 0.48 / 0.62 | 0 | no |
| T5 | y₍₁,₁₎ ε | 0.11 / 0.12 / 0.15 | 0 | no |

ε = ¼ · (b_pair·w_like) = 0.449 MeV (PR 12115 reading R-a). Prediction P1 held on shape (slope) and fell short
on size; P2 held (slopes 0, T4 closest at A > 150); P3 held (none passes). Scope-(a) negative for these five.
3. **What survives.** The seniority-with-contact-dilution shape Ω_F/A matches the data slope (−0.227 vs −0.232)
   and the needed strength is flat across bands: G_needed ≈ 29.7 · ε/A (29.66 / 30.25 / 29.38). The size is a
   missing factor ≈ 30 (≈ 7.4 in units of the full like edge ε_L). It is **not derived**; I did not search for a
   corpus constant equal to 30 (that would be selection against the target). Multipliers reported, not trials:
   W6 share ½ gives ×2, the qou-h1e0 deficit ×1.29; neither reaches 30. The weight/twist factors y₍₁,₁₎, tanh(2 ln q)
   make it worse (×0.25, ×0.21), so the singlet projection is not the source of the missing size.

## Caveats
Δ₃ at odd centres also carries level-spacing content (PR 11846); the light-band (A<17) was not scored. The
textbook Δ ≈ 12/√A and G ≈ 20–30/A were not verified from text. Ω_F uses the corpus oscillator shells; the 1/V
overlap for G is an assumption (hard contact), which is where a factor of order 10 could plausibly hide, but that
is a hypothesis for the next probe (oscillator-orbit overlap ∫|ψ|⁴), not a result.

## Next (not done)
Compute the δ-contact pair matrix element in the corpus oscillator orbit exactly (replaces the 1/V assumption);
if it supplies a factor near 30 without choice it is a candidate Reading with a Lean class, otherwise record
scope-(a) closed.

## Addendum: exact contact pair element in the oscillator orbit (preregistration 2, 4 trials)
Probe `orbit_probe.py`, witness `orbit-pair.witness.json`; preregistration `PREREGISTRATION_ORBIT.md` committed first.
Exact J(m,n) over Cartesian oscillator states of the Fermi shell, b from the radius-law ħω, v0 = ε·V_c.
Band-median A = 38 / 107 / 191. Ratio to the AME Δ₃ target:

| trial | ε = 0.449 MeV | ε_L = 1.7955 MeV (unbudgeted) | slope |
|---|---|---|---|
| D1 all pairs | 0.024 / 0.020 / 0.021 | 0.096 / 0.079 / 0.083 | −0.327 |
| D2 × y₍₁,₁₎ | 0.006 / 0.005 / 0.005 | 0.024 / 0.020 / 0.021 | −0.327 |
| D3 × tanh(2 ln q) | 0.005 / 0.004 / 0.004 | 0.020 / 0.016 / 0.017 | −0.327 |
| D4 diagonal only | 0.060 / 0.071 / 0.084 | 0.238 / 0.283 / 0.335 | −0.022 |

Verdicts: **P1 false** (D1/T1 ≈ 0.7, not 2–8: the exact overlap in the Fermi shell is not larger than the uniform
1/V; shells with k ≥ 3 spread the density). P2 held (every trial short by more than 3×). P3 held (D4 > D1).
No trial passes; scope-(a) negative. The slope is worse than the uniform-overlap version (−0.327 against data −0.232).
So the missing factor is not an overlap artefact: against the budgeted ε the needed strength is about ×40–50; against
the unbudgeted ε_L about ×10–12 (D1), and ×3–4 for diagonal-only D4 at ε_L. The ε budget is under question (PR 12122),
so the budget-independent statement is the ε_L column. Not claimed: that ~3–4 (D4, ε_L) is meaningful; D4 has the
wrong slope (−0.02) and the diagonal-only choice is not motivated beyond being the largest overlap.

## Addendum 2: what structure could hold the factor (preregistrations 3 and 4)
**Not a hunt for 30.** `PREREGISTRATION_STRUCTURE.md` fixed constraints and an integer list by rule first.
* **S1, data constraints (`structure.witness.json`).** c(A) = Δ₃/[εΩ_F/(2A)] is flat only in the three wide bands. In six finer bins
  it runs 18.4 / 23.1 / 28.2 / 34.4 / 31.8 / 22.4 (odd N; odd Z similar, N/Z within 0.6–17 %): it rises to a peak at A ≈ 100–150
  and falls again. Prediction (a) (flat within 8 %) **false** (spread 61 %); (b) N≈Z held (4–12 % from A=31); (c) light band departs
  (23.7/26.2 at A 6–16, ambiguous). So no single constant is the whole structure; c(A) has a shell-shaped modulation that stays unexplained.
* **S2, integer matching (control).** 405 listed products, 115 distinct values, 8 land in [28.5, 31], against ≈10 expected by chance. Integer
  matching (including the icosahedral 30) cannot discriminate and is not claimed.
* **Representation candidate (`PREREGISTRATION_REP.md`, `rep.witness.json`).** Disclosure: the hand estimate came from the owner's hint before the
  preregistration. In flavour SU(3) the NN ¹S₀ channel is the 27 of 8⊗8 (deuteron: 10̄). Weyl q-dimension with [n] = (qⁿ−q⁻ⁿ)/(q−q⁻¹) at q₀:
  dim_q(27) = [3]²[6]/[2] = **29.430** (classical 27). 8⊗8 check: dim_q(8)² = 68.296 = Σ of the q-dimensions (exact).
  K1 29.43 in window (needed 29.66 / 30.25 / 29.38: −0.8 %, −2.7 %, +0.2 %); K2 ([n] at q², 37.72) and K3 (1+8+27, 38.69) not.
  **Reading, not Derived.** The role (pair closure summed over the states of the 27 channel) is a hypothesis; the match is to wide-band
  medians while c(A) varies 18–34, so it explains the level, not the shape. Dependence on the q-number convention is real (K2 misses).
  Nothing wired; wiring needs a Lean class carrying the 27-channel closure hypothesis and an owner call.
* **Leads from the owner's hints, not scored:** the FCC site cluster contains 8 tetrahedra and 32 triangles (counted); averaging pair weight over
  possible output braidings could supply the A-shape. Neither is tested here.

## Addendum 3: the A-shape (preregistration 5, 2 trials) and the asymmetry overlap
`shape_probe.py`, `shape.witness.json`. Bulk value dim_q(27) = 29.43 times the placed-network fraction (production radial placement),
against measured c (odd N): 18.4 / 23.1 / 28.2 / 34.4 / 31.8 / 22.4 at band-median A = 24 / 44 / 81 / 127 / 182 / 234.
* F1 tetrahedra/(2A): 0.35 → 0.63, model 10.4 … 18.6; RMS relative deviation **0.437**. F2 edges/(6A): 0.55 → 0.78, model 16.2 … 23.1; RMS **0.244**.
  Constant 29.43 baseline: **0.305**. F2 improves the baseline by 20.0 %, exactly at the preregistered threshold, so not counted as a gain
  (RMS 24 % remains). P1 held (both fractions rise monotonically with A: no fall); P2 held at the threshold.
* The rise from A≈24 to ≈127 is in the sign of the surface deficit but the model is too small and too weak a rise; the fall for A > 150 is
  not produced by any surface fraction. **The A-shape is not explained**; tetrahedron fractions of the placement stay below 0.65, which also
  means the bulk 29.43 is never reached by the model with that factor. Averaging over the 8⊗8 output braidings and shell-closure modulation are not tested.
* **Asymmetry overlap (PR 12127 reports −26.6 all-A, −31.4 at A ≥ 91, in units of b_pair = 2.278 MeV).** This audit's 29.7 is in units of
  ε = b_pair·w_like/4 = 0.449 MeV. In b_pair units the pairing need is G·A = 29.7ε = 5.85 b_pair (13.3 MeV), so the two numbers differ by
  4/w_like = 5.08: **the near-coincidence of "about 30" is a unit coincidence, not a shared scale.** dim_q(27) = 29.43 sits within 10 % of the
  asymmetry thread's 26.6–31.4 in raw number, which is not evidence: their window is wide and their quantity is a different object (isobar curvature c₂·A).
  No shared structure is claimed. A scoring would need their preregistered window and a stated reason the same representation enters both.
* **Lean class for the 27-channel closure:** written afterwards, see Addendum 4.

## Addendum 4: Lean class and output-braiding averages (preregistration 6, 3 trials)
* **Lean.** `QOU/Nuclear/PairClosure27.lean` (generic commutative ring with `q : Rˣ`, no empirical input; restated off `[Field R]` on 2026-12-07 for the
  base-ring ratchet): `qInt_mul_sub` (`[n](q − q⁻¹) = qⁿ − q⁻ⁿ`), `dimq27_eq` (`[2]·dim_q(27) = [3]²[6]`, the Weyl form with the division cleared),
  `dimq27_one` (classical limit 27), `class PairClosure27 (q ε G A) : Prop` carrying only the hypothesis `G·A = dim_q(27)·ε` (no instance), and
  `pair_gap_of_closure` (odd-even gap with denominators cleared, `A·(GΩ) = dim_q(27) ε Ω`, i.e. `GΩ/2 = dim_q(27) ε Ω/(2A)` where `2A` is invertible).
  lean-direct exit 0, sorry-free. This is a hypothesis class only: it does not establish the closure, and no Conditional row is wired (needs an owner call).
* **Averages (`avg_probe.py`, `avg.witness.json`, window [28.5, 31.0]).** A1 sym outputs {1,8,27} dimension-weighted 24.17; A2 all outputs of 8⊗8 18.03;
  A3 classically weighted 23.94. None lands in the window, as preregistered. So the level 29.4 rests on selecting the 27 channel, not on averaging over outputs.
* **Filling.** Racah seniority gives the odd-even difference GΩ/2 independent of filling n (exact, sympy), so partial filling cannot supply the A-shape.
* **Still open:** the A-shape (needs an A-dependent weighting the corpus has not defined), why the 27 channel is selected, convention dependence of dim_q. Scope (a).

## Addendum 5: is the A-shape the shell-capacity step? (preregistration 5 bis, `PREREGISTRATION_SHELLSMOOTH.md`, 3 trials)
`PREREGISTRATION_SHELLSMOOTH.md` committed first; probe `shellsmooth_probe.py`, witness `shellsmooth.witness.json`. Literature as in the
2026-12-04 ladder audit (Racah seniority: gap GΩ/2 with Ω the valence-shell pair capacity; Bohr–Mottelson–Pines). Hypothesis: the pair
closure mixes the shells around the Fermi level, so the capacity entering the gap is a smooth interpolant of the corpus shell capacities
(C(k) = (k+1)(k+2)(k+3)/3 per species), not the step Ω_F. No new constant.

| trial | capacity | spread of 12 bin medians | mean level c | slope of ln c vs ln A |
|---|---|---|---|---|
| V0 | step Ω_F (baseline, reproduces 61 %) | 61.3 % | 26.1 | +0.138 |
| V1 | real k solving C(k) = A/2 | **35.4 %** | 33.1 | +0.053 |
| V2 | piecewise-linear between shell midpoints | 38.5 % | 27.5 | +0.109 |

V1 bin medians (N / Z): 29.6/37.5, 29.6/31.5, 34.2/34.9, 39.0/36.0, 36.9/32.9, 27.3/27.6 for A = 17–30 … 221–400.
Predictions: P1 (spread < 40 %) held for V1 and V2; P2 (spread stays above 15 %) held; P3 (level within 15 % of 29.7) held (+11 %, −7 %).
Reading: about half of the shell-shaped modulation is the step in Ω_F, not pairing physics; a residual rise to A ≈ 100–150 (+25 %) and drop
beyond 220 remain unexplained (deformation or the A^{−1/3} radius law are untested candidates).
**Consequence for the scale.** The level is not independent of the shape model: the "factor ≈ 30" is 26–33 depending on how Ω is smoothed
(±12 %), so the dim_q(27) = 29.43 match (Addendum 2) is within that convention spread and cannot discriminate. The structure that fixes the size is
therefore still open; what this adds is that any candidate must reproduce level and shape together, and the step in Ω_F is not it.
Scope (a): V1 vs V2 chosen after seeing both (both reported); nothing wired; no Lean class.

## Addendum 6: is the remaining A-shape the isospin dependence of the gap? (preregistration 7, 3 trials) — negative
`PREREGISTRATION_ISOSPIN.md` committed and pushed first (021e2d975); probe `isospin_probe.py`, witness `isospin.witness.json`. Exact
arithmetic (Fractions; the V1 capacity in Cardano closed form, evaluated at the end).

**Literature.** Hove, Jensen and Riisager 2014 (arXiv 1408.6166): A^{1/3}Δ = a·((N−Z)/A)² + b, a ≈ −43 MeV, b ≈ 6.9 MeV for even-even
A > 50, slope small or zero for Z < 50; a linear |N−Z|/A form fits about as well. Bertsch, Bertulani, Nazarewicz, Schunck and Stoitsov 2009
(arXiv 0812.0747): Δ̃ = c/A^{0.31}; the gap follows the single-particle level density at the Fermi surface, is quenched at N = 15, 29, 51,
83, 125 and lowered by deformation. The literature coefficients were used as a comparison factor only, not fitted, not proposed for wiring.

| trial | factor dividing c_i | spread of 12 bin medians | mean c | fall 101–150 → 221–400 | rise 17–30 → 101–150 |
|---|---|---|---|---|---|
| I0 | none (reproduces V1) | 35.4 % | 33.1 | −26.8 % | +13.8 % |
| I1 | 1 − (43/6.9)x², x = (N−Z)/A | 33.0 % | 40.5 | −16.3 % | +4.8 % |
| I2 | 1 − (12/7.5)\|x\| | 35.3 % | 44.2 | −18.4 % | +8.8 % |

P1 (I1 spread < 25 %) failed, P2 (I1 heavy fall within 10 %) failed, P3 (rise stays > 15 %) failed, P4 (I2 gives the same verdict) held.
**Verdict: the isospin factor, applied to every nucleus as preregistered, is not the remaining half of the A-shape.** It removes about 40 %
of the heavy fall, but it also lifts the light bins (light AME nuclei with odd N or Z reach x ≈ 0.3), so the spread barely moves.

**Post hoc, not preregistered (`isospin_posthoc_z50_probe.py`, `isospin-posthoc-z50.witness.json`).** Applying the factor only for Z > 50,
where the literature reports a nonzero slope: the heavy fall becomes −9.9 % (I1) and −8.9 % (I2), but the spread grows to 39 % and 51 %
because the peak at A ≈ 101–150 is then +28.5 % and +37.7 % above the light bin. This look was chosen after seeing the result and is not
evidence. What it suggests, for a future preregistration: the shape that remains is a *peak* at A ≈ 100–150, which is where high-j
intruder orbits (g9/2, h11/2) put a large level degeneracy at the Fermi surface; the literature attributes the gap to that level density
(Bertsch et al. 2009). The oscillator-shell capacity Ω_V1 has no j-resolution, so a j-resolved capacity at the Fermi level (with the
spin-orbit class of qou-jn4w) is the next candidate; it ties the pairing shape to the shell term.

Scope (a). Nothing wired, no Lean class, no measured value in any proof. Bean qou-r6r0 stays open.

## Addendum 7: a j-resolved pair capacity at the Fermi level (preregistration 8, 3 trials) — negative
`PREREGISTRATION_JSHELL.md` committed and pushed first (b73c5d072); probe `jshell_probe.py`, witness `jshell.witness.json`. Conditional on
`RadialSpinOrbitReductionHypothesis` (C = −(q−1), D = −(q−1)/4, no instance) for the level order of the corpus Nilsson centroid
`nilssonCentroidLevel`; Fermi orbit = the orbit holding the odd nucleon of its own species. Literature: Racah/Talmi single-j seniority
(gap GΩ_j/2, Ω_j = (2j+1)/2); Bertsch et al. 2009 (gap follows the 2j+1 degeneracy at the Fermi surface).

| trial | capacity Ω | spread | mean c | fall 101–150 → 221–400 | rise 17–30 → 101–150 |
|---|---|---|---|---|---|
| J0 | whole oscillator shell of the species' own Fermi shell (step) | 54.7 % | 26.5 | −18.4 % | +44.1 % |
| J1 | (2j+1)/2 of the Fermi orbit, class (C, D) | 83.7 % | 98.9 | −10.2 % | +118.7 % |
| J2 | (2j+1)/2 of the Fermi orbit, C only | 133.2 % | 115.3 | +52.6 % | +132.7 % |

P1 (J1 spread < 25 %) failed, P2 (J1 better than J0) failed, P3 (J1 heavy fall within 15 %) held. **Verdict: a single-j capacity makes the
shape much worse** (c then rises roughly like A^{1/3}, because Ω_j grows more slowly than the shell). With Addendum 5 this brackets the
capacity question: the pair closure sees a smoothly mixed shell (V1, 35 %), not the step shell (61 % at A/2, 55 % per species) and not the
Fermi j-orbit (84 %). Counting the species' own Fermi shell instead of A/2 is also worse (J0 55 % against the A/2 step's 61 % and V1's 35 %).

**Where the pairing A-shape stands after Addenda 3–7.** Ruled out as the remaining shape, each preregistered: surface fractions of the
placed network (Addendum 3), output-braiding averages (4), the isospin factor applied to all nuclei (6), j-resolved capacity (7). About
half the original modulation is the shell-capacity step (5). What remains is a peak of c near A ≈ 101–150 (+14 % over the light bin, up to
+28 % once the heavy fall is read as isospin, post hoc) and a heavy fall of −27 %. No corpus object tested so far carries either; the bean
stays open. The one structural lead left from the literature is the level density at the Fermi surface *of a mixed shell* (BCS rather than
seniority), which needs a corpus pairing interaction G that the corpus does not define (scope-(a) negative of 2026-12-04 stands).

Scope (a). Nothing wired, no Lean class, no measured value in any proof.

## Addendum 8: corpus BCS on the Nilsson levels with G from PairClosure27 (preregistration 9) — level right, shape not
`PREREGISTRATION_BCS.md` committed and pushed first (50f436cfb); probe `bcs_probe.py`, witness `bcs.witness.json`. Owner card
2026-12-07 01:22Z ("Do all of these"). Conditional on `PairClosure27` (G = dim_q(27)·ε/A = 13.2/A MeV) and
`RadialSpinOrbitReductionHypothesis` (level order), both without instances. Literature: Bohr–Mottelson–Pines 1958, Belyaev 1959,
Nilsson–Prior 1961 (G ≈ 17/A to 23/A MeV with a one-shell window), Ring–Schuck ch. 6, Bertsch et al. 2009 (Δ3 at odd N ≈ BCS gap
of the even neighbours). r = Δ3(AME) / Δ_BCS, Δ_BCS the mean gap of the two even neighbours at the same A.

| window | spread of 12 bin medians of r | median r | collapse | N rows, A = 17–30 … 221–400 | Z rows |
|---|---|---|---|---|---|
| T1 (shells N_F − 1 … N_F + 1) | 98.7 % | **1.24** | **0 %** | 0.58, 0.77, 1.12, 1.15, 1.06, 0.65 | 0.99, 1.14, 1.49, 1.68, 1.62, 1.18 |
| T2 (Fermi shell only) | 115 % | 2.67 | 31 % | 1.21 … 2.97 … 2.16 | 1.74 … 4.02 … 2.62 |

P46 (T1 spread < 25 %) failed; P47 (median r in [0.67, 1.5]) held; P48 (collapse < 20 %) held; P49 (T2 worse than T1) held.

- **The level comes out right with nothing fitted.** BCS over the corpus Nilsson levels with the 27-channel strength G = dim_q(27)·ε/A
  gives gaps within 24 % of the measured odd-even differences in the median and never collapses in the three-shell window, although
  G is below the literature range. This is a second, independent support for the *level* of the PairClosure27 reading (the first was the
  seniority match 29.4 against 26–33). It is not a derivation: both classes stay without instances.
- **The shape is not explained.** The N rows keep the same peak at A ≈ 57–220 and fall at both ends (0.58 → 1.15 → 0.65); the Z rows
  sit about 1.4 times above the N rows in every bin (the corpus spectrum is the same for both species; the proton-neutron difference is
  not in the model), which drives the 99 % spread. The one-shell window is worse, as expected.
- Root find: the two BCS equations have no closed form and are solved with `mp.findroot` at the central precision. This crosses the
  nonexact-compute ratchet and needs an owner decision (card in the thread).
Scope (a). Nothing wired, no measured value in any proof.

## Addendum 9: exact pairing on the orbit tower (preregistration 10) — exact, but the shape is still not explained
`PREREGISTRATION_TOWER.md` committed and pushed first (08420b350); probe `tower_probe.py`, witness `tower.witness.json` (stride 1,
2193 points). Owner card 2026-12-07 01:30Z ("No, find an exact route first") and owner text 01:30:57Z ("Write it on the
tower/filtration to keep it solvable"). Same Hamiltonian and the same classes as Addendum 8 (`PairClosure27`, G = dim_q(27)·ε/A;
`RadialSpinOrbitReductionHypothesis` for the level order), both without instances. Literature: Richardson 1963 and Dukelsky–Pittel–Sierra,
RMP 76 (2004) 643 (the pairing Hamiltonian is exactly solvable; seniority-zero diagonalisation is the finite form used here); Talmi
(single-j seniority, the t = 0 closed form); Bertsch et al. 2009 (Δ3 at odd n). Every number is an Arb ball at 240 bits; the lowest
eigenvalue is a certified enclosure (`acb_mat.eig`). No root finder, fit or float. `bcs_probe.py` is retired to fsh-guts
(`retired-probes/pairing_strand_scale/`), and its witness `bcs.witness.json` beside it (issue #12961); Addendum 8 is the record.

| level t (orbits in window) | points | spread of 12 bin medians of r | median r |
|---|---|---|---|
| 0 (1) | 2193 | 83.7 % | 3.80 |
| 1 (3) | 2193 | 76.9 % | 2.24 |
| 2 (5) | 1245 (dimension ≤ 120) | 134.5 % | 1.84 |

Bin medians at t = 1, N rows A = 17–30 … 221–400: 1.11, 1.41, 1.99, 2.43, 2.43, 1.36; Z rows: 1.48, 1.68, 2.35, 2.54, 2.60, 1.94.
P54 (t = 1 spread < 25 %) failed; P55 (t = 1 median r in [0.67, 1.5]) failed; P56 (filtration settles, median |Δ3(2) − Δ3(1)|/Δ3(2)
< 20 %) held at 16.8 % over 1245 points; P57 (t = 1 spread below V1's 35.4 %) failed.

- **The exact route exists and runs.** The tower turns the pairing problem into finite certified eigenvalue problems, one per level,
  with no solver; this is the exact replacement the owner asked for and it passes the nonexact-compute ratchet.
- **The level falls toward the BCS value as the window grows** (3.80 → 2.24 → 1.84 against BCS 1.24 over three shells). Each step
  changes Δ3 by about 17 % in the median, so the tower settles slowly and t = 2 is not yet the full-space answer; the BCS level of
  Addendum 8 is consistent with the limit, not confirmed by it.
- **The shape is not explained at any level.** The mid-A peak and the Z-above-N offset of Addendum 8 persist (t = 1: peak 2.4–2.6 at
  A = 101–220, ends 1.1–1.5). The heaviest bins drop out at t = 2 (dimension cap), which inflates its spread. So the exact
  Hamiltonian with a constant G·A does not carry the A-shape; the open half of qou-r6r0 stays open.
- Next on this route, if wanted: t = 3 and more through the Richardson–Gaudin equations, which are algebraic, so a certified polynomial root isolation would replace the dimension cap without a numeric solver.

Scope (a). Nothing wired, no Lean class, no measured value in any proof.

## Addendum 10: combined test, corpus pair bonus P plus the Omega/A gap (preregistration 11, 3 trials)
`PREREGISTRATION_COMBINED.md`, `combined_probe.py`, `combined.witness.json`. The two routes stay separate records: (i) the corpus T=1 interface bonus
P = −U1 ln μ₊ = 1.2785 MeV per completed like pair (`pauli_ladder_conditional.py`, Reading on `conj:t1-interface-pairing`, A-independent); (ii) this audit's
seniority gap with G·A = dim_q(27)·ε (Reading, Lean hypothesis class `PairClosure27`, falls as Ω/A). No common scale: P/ε = 2.85, P/b_pair = 0.561.
Against the Delta3 band medians 1.0511 / 0.94303 / 0.72129 MeV (slope −0.233):
| trial | ratio model/target (A 17–56 / 57–150 / 151–400) | slope | pass |
|---|---|---|---|
| C1 P/2 + dim_q(27)·T1 | 1.60 / 1.65 / 1.89 | −0.131 | no |
| C2 P + dim_q(27)·T1 | 2.21 / 2.33 / 2.77 | −0.092 | no |
| C3 P/2 alone | 0.61 / 0.68 / 0.89 | 0.000 | no |
As preregistered, the sum overshoots because both terms are the closure of one like pair (double counting); P/2 alone is within 40 % to 11 % but flat, so it
misses the fall with A. Disclosure: the normalisation of P against the Delta3 filter (P/2 vs P) is not verified, so both are scored; the other thread's quoted
AME values (1.51/1.15/0.85) are on its own filter and are not used here. Scope (a) negatives for these constructions; no Conditional row is justified
(would need Lean classes for both terms and an owner call). The A-shape remains unexplained.

## Addendum 11: the 27 channel is selected by the like pair's quantum numbers (exact group theory; Reading)
`like_pair_channel_check.py`, `like_pair_channel.witness.json`. Literature (comparison only, not verified from text here): de Swart 1963 for 8⊗8 = 1+8s+27+8a+10+10̄;
Oka–Yazaki / Stoks–Rijken for the NN ¹S₀ channel in the 27 and the deuteron in the 10̄.
* With nucleon hypercharge Y = 1, the like pairs nn and pp have Y = 2, I = 1. Only the 27 (highest weight Y=2, I=1) and the 10̄ (Y=2, I=0) reach Y = 2 in 8⊗8; the 1, 8s, 8a, 10 do not.
  The four Y=2 states split 3 (I=1) + 1 (I=0), so the three I=1 states lie wholly in the 27 and the I=0 state (deuteron) in the 10̄. So the like-pair channel is **forced to be the 27**
  with no channel averaging; this is why the output-braiding averages (Addendum 4) miss: the channel is fixed by Y and I, not averaged. Dimension check 1+8+8+10+10̄+27 = 64 passes.
* **Not derived:** (i) that the pair closure counts the channel's states by the quantum trace of the identity, giving dim_q(27) = 29.43 (a hypothesis; the Lean class `PairClosure27` carries it as `G·A = dim_q(27)·ε`);
  (ii) the unit ε as energy per state; (iii) the q-number convention (q² version misses); (iv) the A-shape. Reading, scope (a), nothing wired; Conditional only behind the Lean class and an owner call.

## Addendum 16 — which doublet does the H2 pair closure act on? (prereg 16, scope (a))

Literature/corpus: Jimbo q-Schur-Weyl; Wigner SU(4); corpus edge-isospin-channels (strands are the isospin doublet, charge symmetry a theorem). Zero fit, exact, 3 trials ([PREREGISTRATION_DOUBLET.md](../../computations/probes/pairing_strand_scale/PREREGISTRATION_DOUBLET.md), [doublet_probe.py](../../computations/probes/pairing_strand_scale/doublet_probe.py)).

| trial | result |
|---|---|
| T1 isospin: deuteron (I=0) -> y_(1,1), cell 2.953*y_(1,1) | 67.2 % off AME 2.2246 |
| T2 spin: deuteron (S=1) -> y_(2), cell 2.953*y_(2) | 0.084 % |
| T3 one doublet fits deuteron AND the like-pair count (27 share 0.7606 vs y_(2), 1.05 %) | fails: the count needs like pair -> y_(2) (isospin), the deuteron needs spin; spin would send the like pair to y_(1,1) (208 % off) |

Result (scope (a)): no single doublet reproduces both. The corpus Hecke strand is the isospin doublet (derived there), so the deuteron cell holding at 0.084 % is not explained by it; the y_(2)=[3]/[2]^2 identity holds for either doublet and so cannot decide. A decision needs the SU(4) spin-isospin object (class `UqSU4CasimirOfYoungShape`, not written). No Lean class added (nothing derived); nothing wired. Disclosure: the first probe run (wrong e) preceded the prereg commit; the prediction (T3 fails) was written before the corrected run.

## Addendum 17 — SU(4) spin-isospin (Wigner) reframing (prereg 17, scope (a))

Prereg [PREREGISTRATION_SU4.md](../../computations/probes/pairing_strand_scale/PREREGISTRATION_SU4.md) committed before [su4_probe.py](../../computations/probes/pairing_strand_scale/su4_probe.py). Structural point: in s-wave both the deuteron (S=1,T=0) and the like pair (S=0,T=1) lie in the SAME SU(4) irrep, the 6 (Young [1,1]); the 10 holds (1,1)+(0,0). So one irrep weight cannot give them different weights; they differ only in the sl2 x sl2 branching.

| trial | result |
|---|---|
| U1 sl4 shares sym [5]/([2][4]) = 0.6317, anti [3]/([2][4]) = 0.3683 vs y_(2), y_(1,1) | 16.1 %, 48.9 % off: fail |
| U2 dim_q^{sl4}(6) = 6.2204 vs 2[3] = 6.0874 (sl2 x sl2 branching at one q) | 2.19 % off: fail |
| U3 | fails structurally (U1 fails) |

Result: the prediction held. The y_(2)=[3]/[2]^2 identity is sl2-specific and does not lift to sl4; a single-q U_q(sl4) trace does not branch to U_q(sl2) x U_q(sl2) q-dimensions. Target for `UqSU4CasimirOfYoungShape`: the class must carry a branching rule 6 -> (1,0)+(0,0..) with weights assigning the deuteron y_(2)-type and like pair y_(1,1)-type weights, or state that they come from the sl2 factors separately. Nothing wired.

## Addendum 20 — A-shape across the three bands (prereg 20, scope (a))

Prereg [PREREGISTRATION_ASHAPE.md](../../computations/probes/pairing_strand_scale/PREREGISTRATION_ASHAPE.md) before [ashape_probe.py](../../computations/probes/pairing_strand_scale/ashape_probe.py). Literature (comparison only): Bohr-Mottelson 12/sqrt(A); Madland-Nix; Jensen et al.; Dobaczewski et al. A^(-1/3). Observed AME Delta3 band medians at A = 38, 108, 192: ratios to band 1 = 0.89716, 0.6862.

| trial | predicted ratios (band2, band3) | max rel dev | pass (10 %) |
|---|---|---|---|
| S1 A^(-1/2) | 0.593, 0.445 | 35 % | no |
| S2 A^(-1/3) | 0.706, 0.583 | 21 % | no |
| S3 flat (Omega ~ A) | 1, 1 | 46 % | no |
| S4 seniority gap, Delta ~ omega(A)/A (HO shell capacity, G*A const) | 0.880, 0.693 | 1.95 % | yes |
| S5 g-thread numbers, Delta ~ g(A) | 0.701, 0.396 | 42 % | no |

Result (scope (a), tentative): the structure-derived candidate S4 reproduces both band-to-band ratios to 2 %, while the literature power laws and the g-numbers miss by 21-46 %. Caveats, stated plainly: (1) two observed numbers against five trials, so the pass is weak evidence; (2) omega(A) is a step function and the pass is fragile: a post-hoc shift of all three band-median A by +10 % or more fails (0.53, 0.42; 41 % off), while -20 % to 0 % passes ([ashape_robust_posthoc.py](../../computations/probes/pairing_strand_scale/ashape_robust_posthoc.py), not preregistered); (3) the earlier finer-bin tests (Addendum 5) still show a +25 % bump at A 100-150 and a drop above 220 that S4 does not explain; (4) this fixes the shape only, the level still rests on dim_q(27) and eps (Addendum 19). Nothing wired; no Lean class.

## Addendum 18 — (S,T) branching split, and the full negative table for the pair weight (prereg 18, scope (a))

Prereg [PREREGISTRATION_STBRANCH.md](../../computations/probes/pairing_strand_scale/PREREGISTRATION_STBRANCH.md) before [stbranch_probe.py](../../computations/probes/pairing_strand_scale/stbranch_probe.py). Corpus verified on main: `NucleonSU4Characters.lean` (SU(4) to SU(2)_S x SU(2)_T branching), `UqSU4CasimirFromFullTwist.lean`.

The two-nucleon s-wave state is the column [1^2], the 6, branching to (S,T) = (1,0) + (0,1). Deuteron = (1,0), like pair = (0,1).

| trial | deuteron weight | like-pair weight | cell 2.953*w vs 2.2246 |
|---|---|---|---|
| B1 classical branching dims 3,3 | 1/2 | 1/2 | 33.6 % off |
| B2 q-branching [3][1] vs [1][3] | 0.5 | 0.5 | 33.6 % off |
| B3 product of per-doublet Hecke shares | 0.18614 | 0.18614 | 75.3 % off; like pair 75.3 % from y_(2) |

All three are exactly symmetric under S<->T (prediction held): any S<->T-symmetric construction gives the deuteron and the like pair equal weight, so it cannot reproduce the deuteron cell (needs y_(2)-type weight) and the like-pair count (needs y_(2)) differently from the isospin-only or spin-only readings, and cannot separate the two states. Separation needs something that breaks S<->T (the Hecke strand being one doublet only, Coulomb, or a non-symmetric pair-exchange term; cf. `pairClass_even_in_t` and the linear t term needing a pair-exchange operator).

Full negative table for the pair weight (prereg 13, 16, 17, 18): isospin-only deuteron 67 % (fail); spin-only like pair 208 % (fail); sl4 shares 16 %/49 % (fail); sl4 q-branching 2.2 % (fail); classical (S,T) branching 33.6 % (fail); q-branching 33.6 % (fail); product shares 75 % (fail). Only the sl2 identity y_(2) = [3]/[2]^2 (exact, either doublet) and the spin-reading deuteron cell (0.084 %) are positive, and they are not jointly consistent. No Lean class; nothing wired.

## Addendum 19 — the unit eps (prereg 19, scope (a))

Prereg [PREREGISTRATION_EPS.md](../../computations/probes/pairing_strand_scale/PREREGISTRATION_EPS.md) before [eps_probe.py](../../computations/probes/pairing_strand_scale/eps_probe.py). eps = b_pair*w_like/4 with b_pair = 2.27828 MeV, w_like = 0.78810 (evaluator values). Window for dim_q(27)*eps = 29.4297*eps: [12.80, 13.92] MeV (AME-band need, comparison only).

| trial | eps (MeV) | dim_q(27)*eps | in window |
|---|---|---|---|
| E1 b_pair w_like/4 (as used) | 0.44888 | 13.210 | yes |
| E2 b_pair w_like y_(1,1) (quantum 1/[2]^2) | 0.44403 | 13.068 | yes |
| E3 b_pair y_(1,1) (no like weight) | 0.56341 | 16.581 | no |

Result: the prediction held. The 1/4 versus quantum 1/[2]^2 choice is a 1.1 % difference that the window cannot decide (both inside; the window is 8 % wide), so the closeness of either is not evidence; the quantum form is preferred only on the consistency argument stated before the run (the level already uses dim_q). The like-pair weight w_like is needed (E3 fails by 19 %). What stays underived: why the unit is the edge energy times w_like divided by a doublet-pair count at all (b_pair and w_like are evaluator quantities owned by the binding threads), and whether the count is 4, [2]^2, or another. Nothing wired; no Lean class (PairClosure27 already takes eps as an input).

## Addendum 21 — held-out stress test of the omega(A)/A shape (prereg 21, scope (a))

Prereg [PREREGISTRATION_ASHAPE_HELDOUT.md](../../computations/probes/pairing_strand_scale/PREREGISTRATION_ASHAPE_HELDOUT.md) before [ashape_heldout_probe.py](../../computations/probes/pairing_strand_scale/ashape_heldout_probe.py). 8 equal-log bins over A 17-400; the last (A > 270) has no AME points, so 7 are scored (bin median A = 21, 32, 47, 70, 103, 152, 210; observed Delta3 1.414, 1.068, 1.006, 0.994, 0.974, 0.855, 0.689 MeV). One scale per candidate (median of obs/f).

| trial | result | pass |
|---|---|---|
| H1 absolute level 13.21*omega/(2A) vs observed | pred/obs 1.33, 1.16, 1.40, 0.95, 0.99, 1.07, 0.96 | no (bins 1-3 off by 16-40 %) |
| H2 step omega: CV of obs/f | 14.1 % (A^(-1/2) 20.7 %, flat 20.5 %, **A^(-1/3) 10.1 %**) | no: does not beat the A^(-1/3) control |
| H3 smooth omega_s: CV | 14.8 % | no |
| H5 slope inside HO shell intervals (positive Delta3 only; deviation from prereg, negatives cannot be logged) | 16-40: -0.34, 40-80: +0.26, 80-140: 0.00, 140-224: -0.47, 224-336: -2.5 (noise-dominated), predicted -1 | no |
| H6 bump at A 100-150 (bin A=103) | normalised obs/pred 1.08 step, 1.15 smooth | step within 15 %; no drop visible in the A 181-270 bin (1.11); nothing above 270 in the data |

Result (prediction held in direction): the three-band match of Addendum 20 does not survive the held-out bins. omega(A)/A (CV 14 %) is no better than the plain A^(-1/3) law (CV 10 %), the smooth variant does not help, and the absolute level misses the lightest bins by 16-40 %. The shell-interval slopes do not follow -1, mostly because within one shell the Delta3 values are dominated by noise and by the step in omega between closed shells. So the shape is not established; Addendum 20 should be read as a coincidence of two ratios, not as a derivation. The +25 % bump at 100-150 appears here only as 1.08-1.15, depending on the omega form, and the drop above 220 cannot be tested (no points above 270 pass the 15-point rule). The ΔN = 2 shell thread and PR 13743 were not available as machine-readable inputs for this probe; the cross-check with them is left open. Nothing wired; no Lean class.
