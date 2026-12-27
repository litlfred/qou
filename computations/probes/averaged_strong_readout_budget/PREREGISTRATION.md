# Preregistration: averaged strong readout (trace over all proton arrangements)

Written 2026-12-14 before any number below was computed. Thread "Derive weak-mixing
running period (Opus)". Owner, 10:16Z: "Do compute here. Prepare to wire up."

## What production does now

`computations/mass_table_comprehensive.py` scores

    B_pred(Z, N) = S(Z, N) - E_C(Z, A) + shell(Z, N, S - E_C)

where `S = TetrahedralSimplicialEvaluator.strong_contact_budget_mev(Z, N)`. `E_C` is the corpus
Coulomb `coulomb_energy_mev(Z, A)`, which does not depend on where the protons sit. So the
strong part `S` is the only placement-dependent term.

`S` puts `min(Z, N)` protons on one fixed list of sites, `p_pref` (FCC sites with parity
(0,0,0) or (1,1,0)), and then counts:

- bonds: every edge, weight `b_pair` if unlike and `b_like` if like, times the bulk share 1/2;
- faces with 1 or 2 protons, weighted by `w_face` and the face cap;
- tetrahedra with exactly 2 protons, weighted by `w_tet` and the cap;
- hinges (two tetrahedra on one edge) where both tetrahedra have exactly 2 protons.

That is one diagonal matrix element (one arrangement), not a trace.

## The averaged readout (the object tested)

    S_avg(Z, N) = (1 / C(A, Z)) * sum over all Z-subsets P of the A sites of S_P

where `S_P` is the same count with protons exactly on `P`. Sites, weights and caps are those of
production; only the proton labels are averaged. This is the full trace over the charge-Z
weight space of `V^{⊗A}` (basis = arrangements), divided by its dimension, which is the
normalised form of `towerReadout` in `QOU/Nuclear/LoweringBijectiveEveryN.lean`.

It is computed exactly by linearity: each cell term depends only on the protons in that cell,
so its average is a hypergeometric probability (a rational number) times the cell weight. Cells
are grouped by vertex count and overlap, and the probabilities are enumerated over the
assignments of the cell's own vertices. mpmath only, at `set_compute_dps`.

No `min(Z, N)` mirror rule is applied to `S_avg`.

## What is fixed in advance

1. **Structural check (H0).** `S_avg(Z, N) = S_avg(N, Z)` for every nuclide in the table, to
   working precision. Reason: each cell predicate (unlike bond, 1 or 2 of 3, exactly 2 of 4,
   both exactly 2) is invariant under swapping protons and neutrons, and complementation is a
   bijection between Z-subsets and N-subsets. A failure here is a bug in the probe.
2. **Test set.** Every nuclide of `ISOTOPES` with `A >= 2` and an AME binding in
   `AME_BINDING` (the set production scores).
3. **Reported, all of them, whichever way they move:**
   - per nuclide: `S`, `S_avg`, `Delta = S_avg - S`;
   - mean signed and mean absolute binding error (percent of B_AME) for production and for the
     averaged readout, before the shell term (`S - E_C`) and after it (shell term recomputed on
     the averaged pre-shell binding with the production `ShellTerm`);
   - the same split into bands A 2-16, 17-56, 57-150, 151-300, 301+.
4. **Qualitative expectation, stated now.** `p_pref` is a sublattice pattern that alternates
   protons and neutrons, so it should carry more unlike bonds and more mixed cells than a random
   arrangement. If `b_pair > b_like`, I expect `S_avg < S` for most nuclides (less binding).
   This is a guess, written down so it can be wrong.
5. **Decision rule, fixed now.** The recommendation to make the averaged readout the production
   one rests on derivation (it is the trace the charge-symmetry theorem is about, and it removes
   the hand-placed `p_pref` list and the separate mirror rule). It is made **whichever way the
   accuracy moves**. A large accuracy change is reported as a finding about the fixed placement,
   not as a reason for or against the switch.

## Known scope limits, stated now

- The cell counting functions are diagonal operators in the arrangement basis. They are not Hecke
  words, so `strongChargeSymmetric_tower` (which needs operators commuting with E, F, K) does not
  cover them directly. The mirror symmetry of `S_avg` follows instead from the complementation
  bijection in H0, which is elementary and is what a Lean statement for wiring would prove.
- Site positions and the radial ordering of the first A FCC sites are unchanged; only labels move.
- The shell term keeps its current float-intentional levels; its input changes, its code does not.

## Addendum (2026-12-14 10:20Z, after the text above was committed in 6d041c54a and before this probe's full run)

A sibling thread ("Find SM Conditional rows now tractable") had already preregistered and run an
averaged readout on branch claude/project-thread-klezt3 (`computations/probes/averaged_strong_readout/`,
prereg af904133e). Its uniform arm uses the cells of `evaluate()` (port-capped bonds) and reported a
median strong-part drop of 19.9 % and median |B - AME|/AME 4.40 % -> 26.48 %. This directory was renamed
from `averaged_strong_readout` to `averaged_strong_readout_budget` to avoid a path clash. This probe
differs in scoring the column production actually uses (`strong_contact_budget_mev`, bond share 1/2 at
every contact) and in recomputing the shell term. Nothing in the preregistered items 1-5 was changed.
The self-test (exact average equals brute-force enumeration, A <= 11) passed at 3.6e-94 MeV.

## Addendum 2 (2026-12-14, written before the check below ran): is production's placement the ground state?

Post hoc relative to items 1-5, prompted by the averaged result. A binding energy is a ground-state
energy, so the derivationally natural charge-symmetric readout may be the MAXIMUM of `S_P` over
charge-Z arrangements, not their average. Both are mirror symmetric by the same complementation
bijection (Lean: `QOU.Nuclear.ArrangementComplement.sum_powersetCard_compl_symm` and
`sup'_powersetCard_compl_symm`).

Checks, fixed now:
- G1: for every scored nuclide with A <= 16, brute-force max of `S_P` over all C(A, Z) arrangements,
  compared with production `S` (which places min(Z, N) protons on `p_pref`).
- G2: for every scored nuclide, whether any single proton-neutron swap from production's placement
  raises `S_P` (production is then not even a local maximum). Report the count and the largest gain.
- No accuracy figure decides anything here; the question is only whether production equals, or is
  below, the ground-state readout.

## Addendum 3 (2026-12-14 10:45Z, owner chose "Compute ground-state readout first"; written before any of it ran)

Readout: `S_gs(Z, N) = max over charge-Z arrangements P of S_P` (same sites, weights, caps as
production). Mirror symmetric by `QOU.Nuclear.ArrangementComplement.sup'_powersetCard_compl_symm`.

Sample, fixed now and chosen without looking at binding errors:
- every scored nuclide with A <= 16: exact maximum by enumeration;
- for every A > 16 divisible by 10: the scored nuclide(s) whose Z is the median Z of the scored
  nuclides at that A (lower median when there are two).

Method above A = 16: best-improvement single proton-neutron swaps starting from production's placement,
until no swap improves (a local maximum), capped at 2000 swaps. This is a LOWER BOUND on `S_gs`, and is
reported as such, with the number of swaps taken and whether the cap was hit.

Reported, whichever way they move: per nuclide `S`, `S_gs` (or its bound), gain; mean signed and mean
absolute binding error (AME 2020) with the production shell term recomputed, production versus
ground-state, on the same sample, overall and by band. No accuracy figure decides wiring; the owner
decides after seeing them.

## Addendum 4 (2026-12-14 11:02Z, owner chose "Confirm exact maximum first"; written before running)

Question: for the 28 sampled nuclides with A > 16 in `ground-state-readout.witness.json`, does the swap
search already reach the maximum of `S_P` over charge-min(Z, N) arrangements?

Method: a 0-1 integer program with the same cells. Proton indicators x_i with sum = min(Z, N); for each
edge an unlike indicator (<= x_i + x_j, <= 2 - x_i - x_j); for each face a mixed indicator (<= s, <= 3 - s);
for each tetrahedron an exactly-two indicator (2y <= s <= 4 - 2y); for each hinge an indicator <= both of
its tetrahedra's indicators. Valid because every weight is positive and the objective is maximised.
Solved with HiGHS (highspy), time limit 300 s per nuclide.

Precision, stated now: HiGHS works in floating point. Its arrangement is re-scored exactly in mpmath. The
optimality certificate (HiGHS's dual bound) is a floating-point bound with HiGHS's default tolerances, so a
"swap search is optimal" verdict is certified only up to those tolerances, and is reported that way.

Reported for each nuclide: the swap-search value, the integer-program arrangement re-scored exactly,
HiGHS's dual bound and status, and whether the swap search was optimal (exact value of the IP arrangement
not above the swap value + 1e-9 MeV, and dual bound not above it + 1e-6 MeV). If the IP finds a better
arrangement, the binding-error table of Addendum 3 is recomputed with the better values.

## Addendum 5 (2026-12-19, before the rerun): checkpointed rerun of Addendum 4

The Addendum-4 run stopped after 17 of 28 nuclides (session idle, 2026-12-14). Owner card 2026-12-19
03:20Z ("A=6 and weak-mixing") asked for it to be finished. The method is unchanged (same model, same
300 s HiGHS limit, same exact re-scoring). The only change: each nuclide's row is appended to a
checkpoint file as it finishes and is reused on restart, so the run can be resumed. All 28 rows are
recomputed from scratch in this rerun (the partial log is not reused).

## Addendum 6 (2026-12-19, before running): does the boundary share track the shortfall above A = 16?

Question (owner 2026-12-19 "Where source of error?"; coordinator relay asked for this probe): above A = 16
the ground-state readout sits below AME by 7.1 %, 5.7 % and 0.3 % (signed) in the three bands. One
reading is that cells touching the surface are under-weighted. This tests that reading; it fits nothing.

Definitions, fixed now:
- A site is a surface site if its edge-degree in the occupied FCC complex (`complex_for_a(A)` edge_caps) is
  below 12, the bulk FCC coordination.
- A cell (edge, face, tetrahedron, hinge) is a surface cell if any of its sites is a surface site.
- S_surf = sum of cell values over surface cells; S_bulk = S - S_surf. sigma = S_surf / S.
- Missing energy dB = B_AME - B (B as in Addendum 3: S - E_C + shell).

Arrangements: (P) production's placement with B_prod; (G) the Addendum-3 swap-ascent ground state with
B_gs. The integer-program arrangements were not stored, so they are not used. Sample: the same 28 A > 16
nuclides. The 67 light nuclides (A <= 16) are reported in arm P only, descriptively, with no hypothesis
(that band is over-bound, so the reading does not apply to it).

Test, per arm. k_X = dB / S_X for X in {surf, bulk, total}. The reading is SUPPORTED iff, over the 28,
(i) every dB > 0, (ii) the coefficient of variation CV(k_surf) < 0.25, and (iii) CV(k_surf) is below both
CV(k_bulk) and CV(k_total). Otherwise it is NOT SUPPORTED, and the failing conditions are reported.
Reported alongside, not part of the verdict: CV(dB / A^(2/3)) as the classical surface-shape reference,
and the Pearson correlation of sigma with the signed relative error. Scope: a scope-(a) test of this one
surface definition; a fail does not exclude boundary effects under another definition.

## Addendum 7 (2026-12-19, before running): does the heavy-side overshoot follow the Coulomb shape?

Question: after Addendum 6, the missing energy dB = B_AME - B is roughly flat for A = 40 to 200 and then
turns negative (over-binding), reaching -62 MeV at A = 290. One reading: the model's Coulomb term
E_C = coulomb_energy_mev(Z, A), which has the Z^2/A^(1/3) shape, is too weak at large Z. This tests that
reading; nothing is wired, and any slope printed is a diagnostic only.

Sample: the 14 nuclides with A 151 to 300 from Addendum 3. Two arms: G (swap ground state, B_gs from
ground-state-readout.witness.json) and IP (best known, B_best from
ground-state-exact-maximum-rescore.witness.json).

Test, per arm, with Pearson correlations over the 14:
- r_C = r(dB, E_C); controls r_A = r(dB, A), r_S = r(dB, A^(2/3)), r_sh = r(dB, shell), where
  shell = B - (S - E_C) is the model's own shell contribution.
- SUPPORTED iff r_C <= -0.9 AND |r_C| exceeds each of |r_A|, |r_S| and |r_sh| by at least 0.02.
  Otherwise NOT SUPPORTED, with the failing parts named.
Reported alongside: the least-squares slope of dB on E_C, read as the fractional Coulomb change that
would absorb the trend (diagnostic only; not a fit to wire). Scope (a): a fail rejects this one shape,
not a Coulomb contribution in general; a pass is a correlation, not a derivation.

## Addendum 8 (2026-12-19, before running): isobar test, Coulomb shape vs a volume-like trend

Addendum 7 could not separate a Coulomb shape from a plain rise with A, because along its sample E_C, A
and A^(2/3) all rise together. At fixed A they come apart: E_C changes with Z, while A and A^(2/3) do not.
Asymmetry (N - Z)^2/A also changes with Z, so it is carried as a second regressor.

Sample: every scored nuclide (the Addendum-3 set: mtc.ISOTOPES with AME2020 binding > 0) whose A is one of
160, 180, 200, 220, 240, 260, 280. Isobars with fewer than 5 members are dropped. Two arms: P (production
placement, B_prod) and G (swap ascent from production, B_gs), with B as in Addendum 3 (S - E_C + shell).

Per isobar and arm, ordinary least squares of dB = B_AME - B on [1, E_C, (N - Z)^2/A]; kappa_A is the
E_C coefficient. A Coulomb deficit predicts kappa_A < 0 (more missing energy, more negative dB, as E_C
grows); a trend that depends on A only predicts kappa_A ~ 0.
- COULOMB SUPPORTED iff kappa_A < 0 in every isobar used, |mean kappa| >= 0.08 (half the Addendum-7
  diagnostic of about 0.17), and CV(kappa) < 0.5.
- VOLUME-LIKE (not Coulomb) iff |mean kappa| < 0.05.
- Otherwise UNDECIDED.
Diagnostics only; nothing is wired. Scope (a): a correlation test of one shape, not a derivation.

## Addendum 9 (2026-12-19, before running): does the corpus kinetic Pauli term supply the missing asymmetry?

Addendum 8 found, inside isobars, a missing energy of about -16 to -23 MeV x (N - Z)^2/A (G arm). The
readout B = S - E_C + shell has no Pauli kinetic term. The corpus already has one, derived and wired as a
Conditional row: computations/pauli_ladder_conditional.py, `ladder_shift`, B_cond = B - [E(N) + E(Z) -
2 E_even(A/4)] with d = 8 eps_F/(3A) and the SU(4) odd-odd N = Z label (Lean PauliLadderSymmetry.lean,
PauliKineticSymmetryShape.lean; the radius law is a Reading). eps_F is the corpus value at the FCC
density, eps_F = (9 pi/8)^(2/3) (hbar c)^2 / (2 m_N r0_FCC^2), m_N the model nucleon mean; computed
before running as 35.0231 MeV, so a_kin = eps_F/3 = 11.6744 MeV. Nothing new is chosen or fitted: the
term, its constant and its sign are copied from the corpus.

Run: B9 = B - ladder_shift(N, Z), applied after the shell term as the corpus applies it.
1. Isobar regression of Addendum 8 repeated on B9 (both arms). For large A the ladder is
   a_kin (N - Z)^2/A plus odd-even pieces, so the asymmetry coefficient must move up by about a_kin.
   P1 (arithmetic check): G-arm mean asymmetry coefficient moves by +11.7 +/- 2 MeV. A miss means the
   term does not enter as the corpus states, and the rest is not read.
2. The real question, residual G-arm mean asymmetry coefficient c9:
   - CLOSES if |c9| <= 5 MeV;
   - PARTLY CLOSES if 5 < |c9| <= 15 MeV (the corpus's other half, labelled Reading (virial), would be
     the named candidate for the rest; it is not added here);
   - DOES NOT CLOSE otherwise.
   The E_C coefficient kappa is reported again (diagnostic).
3. Band errors on the 28 Addendum-3/IP-best nuclides (B_best from
   ground-state-exact-maximum-rescore.witness.json): mean |B9 - AME|/AME and signed mean per band,
   before and after. Reported, not scored; the term lowers every B, so the heavy band (a shortfall of
   size about -0.3 % signed) is expected to get worse in level even if its shape improves.
Scope (a): this tests one corpus term added to one readout. A fail does not exclude a kinetic term.

## Addendum 10 (2026-12-19, before running): is the missing potential half the corpus Wigner-exchange Lane term?

After Addendum 9 the readout still lacks about -8.1 MeV x (N-Z)^2/A (G arm). The corpus has a derivation of
the virial half's bulk coefficient: bulk_terms_site_geometry RESULTS.md section 18, arm L1. It is the
Hartree-Fock exchange of a pure-Wigner contact force, c_pot = (a_vol + (9/5) a_kin)/3, where a_vol is the
model's own volume binding per nucleon (x0 = 0, owner ruling 2026-12-14 records it as derived to 1 % there).
In this readout the cells already carry isospin dependence (pn and like bonds weighted differently,
tetrahedra with exactly two protons), so part of the potential half is already present, and adding c_pot
on top would double count. The zero-fit question is therefore:

   needed potential stiffness  c_need = c_cells + 8.14   vs   the corpus derivation c_pot,

where c_cells is the cells' own isovector stiffness.

Definitions, fixed now:
- Sample: the 79 Addendum-8 nuclides (isobars A = 160 to 280), G arm (swap ascent from production).
  S_G is recomputed with the same code (Cells, ascend); B_G must reproduce the Addendum-8 witness
  to 1e-6 MeV, otherwise stop.
- Global OLS of S_G on [A, A^(2/3), (N-Z)^2/A] over the 79: a_vol (coefficient of A), and -c_cells
  (coefficient of (N-Z)^2/A, sign so c_cells > 0 means the cells penalise asymmetry). Per-isobar
  c_cells is also reported (OLS of S_G on [1, (N-Z)^2/A] within each isobar).
- c_pot = (a_vol + (9/5) a_kin)/3 with a_kin = 11.6744 MeV (Addendum 9).
- c_need = c_cells(global) + 8.143 (the Addendum-9 G residual, sign as there).
Verdict:
- DERIVED-CONSISTENT if |c_pot - c_need| <= 2 MeV (about 15 % of either);
- the corpus term is TOO STIFF / TOO SOFT otherwise, with the difference reported.
No term is added to the readout or the producer. Scope (a): one corpus derivation tested against one
readout; a miss does not exclude a potential half of another form.

## Addendum 11 (2026-12-19, before running): does pion-range Wigner exchange supply the missing stiffness?

After Addenda 9 and 10, the readout needs a total symmetry coefficient of
c_total = a_kin + c_cells + 8.143 = 11.674 + 10.479 + 8.143 = 30.296 MeV, while the corpus contact-force
reading (arm L1) gives a_kin + c_pot = 23.003 MeV. The Hugenholtz-Van Hove split (Lean
HvhEffectiveMassQuadratic.lean) says a potential that rises with momentum (m* < m) adds stiffness. A
finite-range attractive Wigner force does that through its exchange term. The corpus range is the pion
Compton length, R0_FM = lambda-bar_pi (coulomb_energy.R0_FM). Nothing is fitted.

Model, fixed now (Hartree-Fock, spin-saturated, 4 species p-up, p-down, n-up, n-down):
- k_F from the corpus FCC density: eps_F = 35.0231 MeV (Addendum 9), k_F = sqrt(2 m_N eps_F)/(hbar c),
  m_N the model nucleon mean; k_p = k_F (1 - delta)^(1/3), k_n = k_F (1 + delta)^(1/3).
- Force: Wigner Yukawa, V~(q) = t0 mu^2/(q^2 + mu^2), mu = 1/a. Primary arm a = lambda-bar_pi; secondary,
  labelled, a = lambda-bar_pi/2 (two-pion range). Contact limit (mu -> infinity) is reported as a check: it
  must reproduce L1 exactly.
- Energy density: kinetic (bare m_N) + (1/2) t0 rho^2 - (1/2) sum over species t0 mu^2 I(k_s)/(2 pi)^6,
  I(K) = int_0^{2K} 4 pi q^2 Vlens(q)/(q^2 + mu^2) dq, Vlens(q) = (pi/12)(4K + q)(2K - q)^2 (volume of the
  overlap of two balls of radius K at distance q).
- t0 is fixed by E/A(delta = 0) = -a_vol with a_vol = 12.975 MeV (the readout's own, Addendum 10), the same
  normalisation as L1.
- S_HF = (1/2) d^2(E/A)/d delta^2 at delta = 0 (mpmath). Also reported: m*/m at k_F from the HF
  single-particle potential, and the HVH terms.
Verdict (primary arm):
- CLOSES if |S_HF - 30.296| <= 2;
- STIFFENS (partly closes) if S_HF >= 23.003 + 2 and not CLOSES;
- NO GAIN otherwise.
Diagnostic, not scored: the same with a_vol = 15.8. Scope (a): one force shape at one corpus range; a fail
does not exclude other momentum dependence.

## Addendum 12 (2026-12-19, before running): which cells carry the isovector stiffness, and what x0 do the edges imply?

Lean `ZeroRangeChannelWeights.lean` (sorry-free) derives, from S-wave channel counting, the pair weights of a
zero-range force t(1 + x P_sigma): 4 w_like = 1 - x, 8 w_pn = 4 + 2x, so w_like/w_pn = (1 - x)/(2 + x) and,
under random mixing, isovector/volume = (2x + 1)/3, the L1 factor. The readout's edges carry exactly this
two-weight structure (b_un for pn, b_like = b_un * w_like_ratio for like pairs, w_like_ratio derived from braid
weights in tetrahedral_3d_simplicial_binding.py). So the edges imply x0_e = (1 - 2r)/(1 + r), r = w_like_ratio,
with nothing fitted. Disclosure: the corpus records w_like/pn = 0.788 (bean qou-8d6i 3x), seen before this
addendum, which gives x0_e about -0.32 and an L1 Lane term c_pot(x0_e) = ((2 x0_e + 1)/3)(a_vol + (9/5) a_kin)
of about 4 MeV. So the expected answer to part 2 is TOO SOFT; the new information is part 1.

Sample and method: the 79 Addendum-8 nuclides, G arm (ascend from production; S_G must reproduce
virial-half.witness.json to 1e-9 MeV). Split S_G into edges, faces, tetrahedra, hinges. For each part, global
OLS on [A, A^(2/3), (N-Z)^2/A] gives a_part and c_part (c = minus the (N-Z)^2/A coefficient).
1. Report c_part for each cell type and their sum (= c_cells = 10.479).
2. x0_e from r; c_pot(x0_e) against c_need = 18.621 (Addendum 10), CONSISTENT iff within 2 MeV.
3. Edge check: EDGES FOLLOW ZERO-RANGE iff |c_e/a_e - (2 x0_e + 1)/3| <= 0.05 (random-mixing prediction;
   the ground-state arrangement may move it, which is what this checks).
Scope (a). Nothing is wired.

Addendum 12, deviation (recorded before the rerun): the first run stopped on its own reproduction rule,
max |S_G - reference| = 4.78e-9 MeV against the 1e-9 limit. The reference S_G values in
virial-half.witness.json are stored at 12 significant digits, about 1e-9 MeV absolute at S of 1,600 MeV, so the
limit was tighter than the stored precision. The limit is changed to 1e-8 MeV (the Addendum-10 rule's own
scale); no result of the first run was computed or seen.

## Addendum 13 (2026-12-19, before running): does the corpus chiral-OPE tensor stiffness close the rest?

After Addendum 9 (readout + corpus Pauli ladder) the G-arm isobar asymmetry coefficient is -8.14 MeV
(P arm -14.59). Addendum 12 put 92 % of the cells' own stiffness in the mixed-only cells and found the edges
are a central zero-range force. The S = 1 tensor channel is not in any cell weight. The corpus has a derived,
zero-fit tensor symmetry stiffness: the delocalized chiral one-pion-exchange tensor term on the FCC lattice,
Lean `ChiralOpeFccTensorSymmetryStiffness.lean` (sorry-free), value in
`computations/probes/bulk_coefficients_derived/tensor.json`, field
`chiral_ope_derived.a_T_chiral_ope_U_R40_midpoint_85dps` = 2.9337217... MeV (reading U; inputs g_A^(0) and
f_pi from the corpus, no measured binding). It was already used this way in symmetry_isospin_state RESULTS §6.

Test: B13 = B9 - a_T^U (N - Z)^2 / A, read from the stored witnesses (no recomputation of S).
1. Isobar regression as in Addendum 9 on B13, both arms. P1 arithmetic check: the mean asymmetry coefficient
   moves by a_T^U within 0.5 MeV.
2. Verdict on the G arm coefficient c13: CLOSES if |c13| <= 2; PARTLY CLOSES if |c13| <= 6; DOES NOT CLOSE
   otherwise. Expected before running: about -5.2, PARTLY CLOSES.
3. Band errors (mean |error| and signed) on the rescore sample, before (B9) and after (B13).
Diagnostic only, not scored: reading D (5.867 MeV, the other corpus reading). The primary arm is U because it
is the one the corpus already used; this choice is made before seeing any result.
Caveat: the tensor term and the central cells are treated as additive; no cell weight is known to contain a
tensor piece, but that is a reading, not a proof. Scope (a). Nothing is wired.

## Preregistration 2026-12-25, FCC site-sum Coulomb rerun of Addendum 7 (written and committed before the rerun)

Why: PR #12890 moved the production `coulomb_energy_mev(Z, A)` (A >= 5) to the FCC site sum
(docs/audits/2026-12-07-coulomb-production-site-sum.md). `coulomb_shape_probe.py` calls it live but reads B and
the shell term from witnesses computed with the old ball Coulomb, so a plain rerun is inconsistent: E_C moves
(e.g. 160Ho 404.01 -> 561.03 MeV) while dB does not, and the shell control becomes B_old - (S - E_C_new). The
Addendum 7 text and result are not rewritten; they stand as the result on the old Coulomb.

Known before this preregistration (stated so it can be discounted): the coordinator reported that the plain,
inconsistent rerun gives E_C 404.01 -> 561.03 MeV for 160Ho, flips the condition "|r_C| exceeds |r_shell| by 0.02"
to false, and leaves the verdict NOT SUPPORTED. No number of the consistent rerun defined below has been seen.

Ground-state input (chosen now, not by outcome): the strong parts S do not depend on the Coulomb term (the swap
ascent and the integer program maximise S alone), so they are reused exactly as committed:
- arm G: S_gs_MeV from `ground-state-readout.witness.json`;
- arm IP: S_best = max(S_swap_MeV, S_ip_exact_MeV) from `ground-state-exact-maximum.witness.json` as committed
  (HiGHS 1.16.1, 300 s limit; where HiGHS stopped on the limit this is a lower bound, as before). The integer
  program is NOT re-solved.
Recomputed with the current production code, same formula as ground_state_readout.py / rescore_exact_maximum.py:
E_C = coulomb_energy_mev(Z, A) (no shape argument), B = S - E_C + ShellTerm.delta_b(Z, N, S - E_C), shell = B - (S - E_C),
dB = B_AME - B, B_AME from the committed ground-state-readout witness. Sample: the same 14 nuclides with A 151 to 300.
Output: new witness `coulomb-shape-fcc.witness.json` from a new producer `coulomb_shape_fcc_probe.py`; the old
producer and `coulomb-shape.witness.json` are left untouched.

Reproduction check (structural, not numeric): valid iff (R1) for each of the 14, E_C equals `E_C_corpus_MeV` of
`computations/mass-table-comprehensive.witness.json` at its 6 printed decimals (both on the FCC site sum), and
(R2) the IP-arm S_best taken from the exact-maximum witness equals S_best_MeV of the committed
`ground-state-exact-maximum-rescore.witness.json` for each of the 14 (the inputs are the committed ones). If either
fails the run is void and reported as void.

Test, per arm, unchanged from Addendum 7: Pearson r_C = r(dB, E_C), controls r_A, r_S = r(dB, A^(2/3)), r_sh =
r(dB, shell). SUPPORTED iff r_C <= -0.9 AND |r_C| >= |r_ctl| + 0.02 for each control; otherwise NOT SUPPORTED with
the failing conditions named. The least-squares slope of dB on E_C is reported as a diagnostic only. No condition
or threshold is dropped. Scope (a) as before. Numerics: mpmath at the probe's compute precision (correlations are
irrational; no value is claimed exact), no float64.

## Preregistration 2026-12-26, deterministic node limit for the exact-maximum rerun (written and committed before the rerun)

Why: Addenda 4 and 5 stop HiGHS after 300 s of wall time. How far a time limit gets depends on the machine,
so a rerun of the committed `ground-state-exact-maximum.witness.json` (19 of 28 rows stopped on the time
limit, `n_swap_optimal` 1) cannot reproduce it, and the witness lacks provenance fields. Owner card
2026-12-26 22:02Z chose "Deterministic node limit" over a second 300 s run.

The one change, fixed now: each nuclide's integer program stops on a branch-and-bound node limit instead of
a time limit. HiGHS 1.16.1, `mip_max_nodes = 1757`, `threads = 1`, `random_seed = 0`, and no time limit.
1757 is the node count HiGHS reached in 300 s on the largest of the 28 (Z = 114, N = 176), measured
2026-12-26 in this container before this text was written. It was chosen to match the old budget at its
hardest point. It was not chosen by any outcome: no binding error, S value or optimality verdict of a
node-limited run has been seen. With one thread and a fixed seed the search is deterministic, so the same
inputs give the same rows on any machine.

Unchanged: the model, the 28 nuclides, the exact mpmath re-scoring of each arrangement, and the optimality
test (IP value not above swap + 1e-9 MeV and dual bound not above swap + 1e-6 MeV). A row whose status is
not Optimal stays a lower bound and is reported as one. All 28 rows are recomputed from a fresh checkpoint.
The witness records `mip_max_nodes`, `threads` and `random_seed`, and still records `time_limit_s` (now null).

Reported: per nuclide the new status, S_ip and dual bound beside the committed 300 s values, and
`n_swap_optimal` old and new. Downstream witnesses that read this one (`ground-state-exact-maximum-rescore`,
`coulomb-shape`, `coulomb-shape-fcc`) are NOT regenerated in this run; any value of theirs that would move
is listed, and regenerating them is the owner's call.
