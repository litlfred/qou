# Alpha-decay Q drivers under the SU(4) Casimir replacement (preregistered 2026-12-12, before any run)

Question (coordinator, with the Casimir thread): PR 13722 reports the alpha-Q median error rising 102.0 % to 125.2 % under rule R3 (isospin cusp replaced by the per-chain Casimir shape), 1477 AME transitions with A >= 20 and Q_alpha(AME) > 1 MeV, while binding and beta improve. Which nuclides drive the rise, and does any corpus object explain its sign? Diagnostic only: the committed model, witnesses and the Casimir thread's probe are untouched; nothing is wired; zero fit.

Literature first: Q_alpha = B(A-4, Z-2) + B(4He) - B(A, Z); the 4He term is the AME value on both sides, so the model error is d(daughter) - d(parent) with d = B_model - B_AME. For an alpha transition Tz = (A-2Z)/2 is the SAME for parent and daughter, so any correction that depends on Tz alone cancels in Q_alpha; only the A-dependence of the per-chain coefficients survives (this is an identity, not a result). Bethe-Weizsaecker symmetry-term structure; SU(4) supermultiplet content as in the Casimir thread's audit.

Definitions (fixed now). R3 correction per nuclide: dR3(A,Z) = -(m1_A |Tz| + m2_A Tz^2) + k_A (Tz^2 + |Tz|), with (m1_A, m2_A) the exact least-squares isospin part of the chain {B_pred + E_C_corpus - B_shell} at fixed A (chains of at least 4 members) and k_A their projection onto Tz^2 + |Tz|, exactly as in PR 13722 (functions copied verbatim with attribution; the shared inputs are mass-table-comprehensive.witness.json and ame2020.json). Per transition: s0 = Q_model - Q_AME (baseline signed error), d = dR3(A-4,Z-2) - dR3(A,Z) (the R3 shift of Q), e0 = |s0|/Q_AME, e3 = |s0 + d|/Q_AME, worsening w = e3 - e0. Bands: A 20-149 and 150-399. Magic numbers {28, 50, 82, 126}; "near magic" = parent or daughter has N or Z within 2 of one.
Reproduction check (must hold or the run is void): baseline median 1.020 and R3 median 1.252 on the same 1477 transitions.

Predictions (exact thresholds, fixed before the run):
- A1 Concentration: the 25 % of transitions with the largest w carry more than 60 % of the total positive worsening.
- A2 Growth: median |d| in A 150-399 exceeds median |d| in A 20-149.
- A3 Trend: |Spearman(d, A)| > 0.3 over all transitions.
- A4 Sign: among worsened transitions, the share with sign(d) = sign(s0) is 100 % by construction, so the informative quantity is reported instead: the share of ALL transitions with sign(s0) > 0 (model Q above AME) and the share with d > 0; if both exceed 60 % the rise is a systematic same-sign overshoot, otherwise it is scatter.
- A5 Shell: the worsened set is enriched near magic by a factor above 1.3 against the base rate of near-magic transitions in all 1477.
- A6 Chain fit: the share of the worsening carried by transitions whose parent or daughter chain has fewer than 6 members exceeds that group's share of transitions by a factor above 1.5 (unstable per-chain fits, not physics).
Falsified: "a corpus object explains the sign" is falsified if A3, A4 and A5 all fail (no trend with A, no systematic sign, no shell enrichment); then the rise is scatter from per-chain coefficient noise and the Casimir replacement is simply not an alpha-Q quantity. A level constant is not applied anywhere. Part A5 and A6 report counts so a reader can recompute the factors.

## Result (run 2026-12-12 after the preregistration commit 74fac23; witness alpha-q-casimir-drivers.witness.json, exact rationals)
Reproduction: baseline median 1.02035 and R3 median 1.25150 on the same 1477 transitions, which agree with the Casimir thread's 102.04 % and 125.15 %. My preregistered check string "1.252" was a rounding slip (1.2515 rounds to 1.252 or 1.251 at three digits depending on the next digit), so the programmatic check reports False; the agreement with the thread's own 4-digit figures holds, and I treat the run as valid and say so here rather than rewrite the preregistration.
| Prediction | Measured | Verdict |
|---|---|---|
| A1 top 25 % of transitions carry more than 60 % of the worsening | 74.5 % | confirmed |
| A2 median abs d larger at A 150-399 than at 20-149 | 2.89 vs 1.04 MeV | confirmed |
| A3 abs Spearman(d, A) above 0.3 | -0.193 | falsified |
| A4 same-sign systematic overshoot (both shares above 60 %) | s0 > 0 in 43.6 %; d > 0 in 29.9 % (so d < 0 in 70.1 %) | falsified as stated (s0 is mixed-sign) |
| A5 worsened set enriched near magic by a factor above 1.3 | 25.3 % vs base 30.7 %, factor 0.82 | falsified (slightly depleted) |
| A6 small-chain enrichment | no chain with fewer than 6 members exists at A >= 16 | not testable |
Falsification rule: A3, A4 and A5 all fail, so "a corpus object explains the sign" is falsified for the objects tested (A trend, systematic overshoot, shell proximity).
Structure of the rise (scope a, what is measured, not an explanation): R3 shifts alpha Q downward in 70 % of transitions (median d negative in every band: -0.82, -0.47, -2.30, -3.21 MeV for A 100-149, 150-199, 200-249, 250-399). It worsens where the baseline Q is already too low (A 150-199 median s0 -2.62 MeV, 75 % of transitions worsened, summed worsening +359; A 250-399 median s0 -1.33, 88 % worsened, +118) and improves or is neutral where the baseline is near zero or too high (A 100-149 summed -29, A 200-249 summed -19, median s0 +0.14). The d is the A-slope of the per-chain Casimir correction at fixed Tz (Tz cancels between parent and daughter), so the sign of the rise is set by whether the per-chain coefficients grow with A, not by any shell or isospin object tested here. The 15 largest individual worsenings are all at A 157-198 (Z 66-80, N 91-118), i.e. the deformed rare-earth to Pt-Hg region, where the baseline error is already 3-9 MeV.
Open (not tested, no corpus object proposed): whether the per-chain k_A trend with A has a closed form; the deformed region would then need its own term. Nothing wired.

## Amendment 1 (2026-12-12, after the first run, before any further analysis)
The reproduction check preregistered as "R3 median 1.252" was a rounding slip: the value is 1.2515 (125.15 %, the Casimir thread's own figure). The probe's check now compares at four digits (1.2515) and passes; no other number changed (witness otherwise byte-identical apart from the check flag). The original text above is left as written.

## Amendment 2 (2026-12-12, preregistered BEFORE reading any DeltaN=2 per-nuclide data): overlap with the DeltaN=2 shell-mixing / deformation region
Question (coordinator): does the A 157-198 (Z 66-80) worsening region coincide with the region handled by the DeltaN=2 thread (PRs 13716, 13734)? Zero fit, nothing wired. The overlap test is fixed here, before the data are seen: let X be that thread's per-nuclide shell-mixing or deformation magnitude (whichever single per-nuclide quantity their witness carries; if several, the one they name as the mixing amplitude, chosen by name not by outcome). Flag a nuclide "mixed" if its X is in the top quartile of X among nuclides with A >= 150. A transition is "mixed" if the parent or the daughter is mixed.
O1: the share of the total alpha-Q worsening carried by mixed transitions exceeds their share of the 1477 transitions by a factor above 1.5.
O2: among the 15 largest individual worsenings, at least 10 are mixed.
O3: |Spearman(X_parent, w)| above 0.3 over the transitions with X available.
Verdict rule: overlap confirmed if O1 and O2 hold; no overlap if O1 and O3 both fail. If no per-nuclide X exists in their witness the test is not run and that is reported. If there is no overlap, the next-largest beta-table driver is picked by the same top-quartile-concentration method on the beta transitions (separate preregistration).

### Amendment 2 result (2026-12-12): test NOT RUN
The DeltaN=2 thread (session reply, PR 13734) has no per-nuclide mixing or deformation amplitude: stage 1 was run for a few reference cases and its arms refuted; stages 6'-6''''' give a phase-shift l^2 strength D_F for four nuclides only (120Sn, 170Yb, 208Pb, 238U), a spherical-well quantity, in computations/nuclear/dn2m-stage6fourth-proton-l2-decomposition.result.json. Four points cannot support O1-O3, so per the verdict rule the overlap question is OPEN, not answered: there is no existing witness to test the A 157-198 region against, and a mixing amplitude would be a new computation. Per the verdict rule the next-largest beta-table driver is picked (own preregistration, PREREGISTRATION in computations/probes/beta_error_drivers/).
