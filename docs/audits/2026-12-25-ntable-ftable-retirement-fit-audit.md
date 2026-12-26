# Fit audit of the Dec 19–25 N-table and F-table retirements (2026-12-25)

Audit only: it changes no row, label, witness, statement or Lean. It proposes relabels; the owner decides what happens to each row. Format follows `docs/audits/2026-12-17-stage-t2-fit-audit.md` (#15434): every retiring producer or Lean module cited by the retiring PR was read, and every ingredient classed as selected, measured input, unexplained literal, literature import, or derived.

Requested by the project coordinator 2026-12-25 (restart map: "These waves have had no such audit"). Rules applied (owner): no fitting; no empirical value in a formal proof; never choose between alternatives by how well they match measurement. A comparison with measurement is fine; a measured or fitted value used inside a derivation is not.

Repository state: origin/main at `c111686de37` (parts N, F) and `d23d40c1879` (independent check).

## Summary

| Row | Retired by | Verdict |
|---|---|---|
| N20 | #18966 | NOT CLOSED: rests on "N36 + totality"; totality was half of N20, the other half is dropped; N36 is a former named choice cited to DHR, not extended to slot levels |
| N43 | #18952 (#18928, #18925; extended #19188/#19189) | NOT CLOSED: imports the Walecka QHD-I ω-type vector field that the 2026-12-13 owner ruling declined; linear scalar law chosen over ZM1/Exp/QMC by the magic-number miss; f_π and chiral f0(500) added |
| N44 | #18952 | NOT CLOSED or RELABEL Conditional: two new premises (sixth-root powers; ℤ/3 grading of N34) |
| N63 | #18966 | NOT CLOSED (one-line check): the Wilsonian a^(D−4) weight assumes couplings dimensionless in lattice units, the premise restated |
| N66 | #18934 | NOT CLOSED: the domain-wall clause is "absorbed into N64", which does not state it |
| N69 | #18952 | NOT CLOSED: the Lean assumes both requirements and proves them equivalent to E_Z; uniqueness only mod the (1,1,1) block on the cited trace |
| F5 | #18952 | CLEAN (provisional), label Conditional |
| F8 | 39f2e684bbb | CLEAN as a merge into N34 (active) |
| F12 | #18952 | CLEAN (provisional) |
| F13 | #18966 | CLEAN, conditional on N64 (active) |
| F14 | 39f2e684bbb | CLEAN as a merge into N64 |
| F18 [d≤4] | #18966 | NOT CLOSED, circular: (115,−333,218) = −(1,1,1)×(123,−95,−210), so T(B) = −1320(N_H−1) by construction |
| F19 | #18966 | RELABEL: merged into F2 (Selected) |
| F20 | ffcd0c65476 (#19172/#19173) | NOT CLOSED: R_Bor chosen over R_4 because R_4 falls below CODATA (probe lines 566–569, 703–707) |
| F21 | #18966 | CLEAN, conditional on the reading A = h·1 |
| F22 | 61200d8b387 / dc36ea373d5 | RELABEL: measured input PDG M_Z |
| F23 | 87abff6373c → e218867179c | NOT CLOSED: FLAG form factors, lattice R_FF, PDG meson masses still inputs |
| F24 | ebe720956a6 | RELABEL: measured inputs CODATA G, GM_sun |
| F25 | 14b9cdd4212 | RELABEL: PDG M_Z + R_Bor lineage |
| F28 | 18a59ed495e | RELABEL Conditional (inherits the F20 R_Bor selection) |
| F29 | 268730afbf7 | NOT CLOSED: Lean takes the continuum laws as hypotheses; probes unchanged |
| F30 | 5d24e784387 | NOT CLOSED: renames (`Q_alpha_AME_MeV` → `Q_alpha_exp_MeV`); PDG masses read back from the comparison dict |
| F26, F27 (open) | — | baselines undercount (lower-case `gm_sun_si`, `codata()`, Planck parameters) |
| #19006 | merged 2026-12-25 | rule violation: `FTableMasterFrontierBridge.lean` states the CODATA-derived δG_MEC = 0.132863 as a conjunct (lines 510–511, 595) |

**Ratchet.** `scripts/external-formula-ratchet.py` (#19120) matches variable names only, case-sensitively, in `*_probe.py`, and has no `--admit`; three retiring commits narrowed its rules. A rename drains a hit. Re-running the original rules on main gives 59 files against 11 today. A draft value-based patch is described in the last section (not applied).

The independent check confirmed F20, F18, the #19006 literal, N69 and the ratchet behaviour from source before reading the parts.

## Part N: N rows (except N43, N63)

This is an audit only. No row, label, witness or code was changed. Repo state: origin/main `c111686de37`. Register: `folio/quantum-observable-universe/introduction/intro-named-choices.md` (the "register" below). The line numbers below are in origin/main unless another commit is named.

### How the rows were found

I compared the Retired group of the register at `82cb852a181` (the last commit before 2026-12-19) with origin/main. The new retired defterms are **N66, N43, N44, N69, N20, N63**. No other N row changed status in the window. N69 was itself added on 2026-12-19 (`e824bccc888`). This part covers N66, N44, N69 and N20.

- #18998 (independence and countermodel capstone) adds only `NTableTenRootIndependenceAudit.lean` for the 10 active rows. It asserts no retirement and has no countermodel for any retired row.
- #19033 (Batch #4 sharpening) says "Zero retirements & zero baseline change". It did not touch the N66, N44, N69, N20, N23, N25 or N36 rows (checked by a row diff, `29c913f48f1` to `b8482a0e4a6`).

### Verdicts

| Row | Retired by | What closes it | Measured input inside? | Verdict |
|---|---|---|---|---|
| N66 | `39f2e684bbb` (#18934, owner approval 2026-12-24 22:35Z) | `QOU.StandardModel.NTableCrossRowEquivalences` (#18922) | none | **NOT CLOSED.** The leftover choice ("the hopping runs along an extra direction with a boundary") is said to be "absorbed into N64", but N64 does not state it. Proposed label: keep counted, or Conditional on the domain-wall premise. |
| N44 | `72bf78d2afa` (#18952, batch 2) | `QOU.Nuclear.N44AndN69AlgebraicClosures` §1–2 (#18941) | none | **NOT CLOSED, or RELABEL to Conditional.** The closure assumes cell factors are natural-number powers of a sixth root `r`, and that each factor carries the ℤ/3 grading of N34. Both are new premises, not consequences. |
| N69 | `72bf78d2afa` (#18952, batch 2) | same module, §3–4 | none | **NOT CLOSED.** The Lean takes both of N69's chosen requirements as hypotheses and proves they are equivalent to `E_Z`. That restates N69; it does not derive it. Uniqueness also fails on the cited rank-2 Markov trace. |
| N20 | `29c913f48f1` (#18966, batch 3) | `QOU.StandardModel.NTableWave6WaveBHardRoots` §1 (#18957) | none (the number `q_* ≈ 1.573` is computed, not measured) | **NOT CLOSED.** The closure uses totality, which was half of N20, as an unnamed input. The other requirement (one-generator quadratic level algebra) is dropped. Its "cited premise N36" is the former named choice N36, an adopted premise under another name, and nothing proved connects it to slot levels. |

No retirement in this part uses a fitted or measured value inside the derivation. The defects are structural: an assumption is renamed or a hypothesis is moved somewhere else. The only measured quantity I found is the proton-anchored calibration `q0_proton_85dps = 1.10997858…`. It appears only in numerical evaluations, in the witnesses `computations/nuclear/n44-n69-algebraic-closures.witness.json:92,122` and `computations/standard_model/ntable-wave6-wave-b-hard-roots.witness.json:88,95`. The retirement arguments do not use it, so it is a comparison or illustration, not a derivation input. Class: measured input, not load-bearing.

### N66 (Merged into N32, N18, N64)

- **Old row** (`82cb852a181`, register line 20) ended with: "What remains chosen is that the hopping runs along an extra direction with a boundary." It already cited the root-flip `S(q⁻¹,z) = −S(q,z⁻¹)` (`DeckInvolution.sym_deck`), the zero mode `φ_m = φ_0 q^{-2m}` with `q⁻¹φ_m = φ_0 K_m` (`DomainWallZeroMode.zeroMode_level`), and the dispersion `|Q|(|Q|+4) − (z−z⁻¹)²` (`DeckInvolution.sym_mul_sym`).
- **New row** (line 58) restates the same three facts as items (i)–(iii) and then says the boundary-hopping clause is "absorbed into N64".
- **Lean** (`NTableCrossRowEquivalences.lean`): `n66_n32_root_flip_and_factor` (line 96), `n66_n64_dispersion_bulk_gap_lock` (line 114), `n66_n18_domain_wall_eq_slot_levels` (line 137), `n66_zero_mode_shifted_eq_n18_slot` (line 160). Each is a polynomial identity in `q` and `q⁻¹`. They show that the symbols match the N18, N32 and N64 expressions. None of them derives that a domain wall, an extra direction or a boundary must exist, which is the part of the Nielsen–Ninomiya evasion that N66 chose.
- **N64 row** (line 16): the only "wall" text there is the root-wall layer spacing of the `A₄*` lattice. N64 has no extra direction, no boundary and no Kaplan clause. The only N66 mention in it is the `h² = |Q|(|Q|+4)` lock. The N32 row only says "Consistent with former N66".
- **Ingredient classes:** root-flip, zero-mode profile and dispersion are derived (proved before the window). The domain-wall / extra-direction premise is selected and has no home row after the merge.
- **Verdict:** NOT CLOSED. The retirement drops the choice the old row named as remaining.

### N44 (Derived from N18, N34 and the Ocneanu–Jones trace)

- **Old row** (`82cb852a181`, line 18) said: "What N44 chooses is one number, the split between tetrahedral and octahedral factors." `T2N44SplitIndependence.lean` (header, lines 17–50) proves the split is free. Its countermodels are the sixth-root splits `(r⁻³,r⁻³)`, `(r⁻²,r⁻⁴)` and `(r⁻⁴,r⁻²)` with `q = r⁶`.
- **Lean** (`N44AndN69AlgebraicClosures.lean`):
  - `colour_triality_fixed_iff_aether` (line 173) is a correct fixed-ring statement on `R[r]/(r³ − s)`.
  - `n44_colour_singlet_four_way_equivalence` (lines 227–236) has hypotheses `ha_eq : wT * r ^ a = 1`, `hb_eq : wO * r ^ b = 1` with `a b : ℕ` (line 232). So the cell factors are assumed to be natural-number powers of a sixth root from the start. A general split, such as `w_T = q^{-t}` for real `t`, or any factor that is not a monomial in `r`, is outside the hypothesis space and is never excluded.
  - Exclusion of the rival splits needs each cell factor to have zero ℤ/3 triality. The module itself notes (lines 34–35) that the product `w_T w_O = q⁻¹` is already colour-neutral. Giving `r` the triality of the fundamental W (line 88, field `a1`) is an identification by definition. Nothing in N34 (`Λ³W ≅ 1`) says that a cube root of the aether half-step `s` carries colour charge.
- **Ingredient classes:** fixed-ring theorem and five-class ladder (`n44_five_class_half_twist_shares`, line 331) are derived. The monomial sixth-root ansatz is selected. "Each nuclear-bond cell factor must be colour-singlet in `R[r]/(r³−s)`" is a selected Reading. The mirror-symmetry projectors in the new row (from #18922 `n44_higher_cell_minimal_mirror_bridge`, CrossRow line 413) are derived and are not used in the closure.
- **Verdict:** NOT CLOSED as "Derived". It closes only once two new premises are granted: the monomial sixth-root ansatz and per-cell colour triality. Proposed label: Conditional (colour-triality bond premise). The 2026-12-11 owner ruling (`.ts` line 117) reinstated N44 when an earlier retirement "reappeared as a hypothesis, ansatz or new selection rule". The same pattern applies here.

### N69 (Merged into N26 and retired N23)

- **Old row** (`39f2e684bbb`, line 18): "What is chosen is the pair of requirements on the charge part: it commutes with H₃, and it has the same trace as the vertex against the idempotents of the shapes (3) and (1,1,1)."
- **Lean:**
  - `h3_n69_plus_trace_uniquely_forces_n23_EZ` (lines 622–636) has hypotheses `hZ` (Y commutes with s and t, which is requirement 1), `hS` and `hN` (trace matching on S and N, which is requirement 2), and `htr` (total trace). Its conclusion is that Y satisfies the `E_Z` block equations.
  - `h3_n69_unique_eq_n23_EZ` (line 681) gives uniqueness only up to the factor `τ(S)τ(N)τ(M)[3]!`.
  - `h3_rank2_markov_alt_vanishes` (line 607) proves `τ(N) = 0` on the rank-2 Jones–Ocneanu trace. That is the register's cited trace, so on it uniqueness holds only modulo the (1,1,1) block (as the header says at line 62).
  - `tower_n23_center_expectation_implies_n69` (line 813) proves the converse.
  - Together these show that N69 is equivalent to "the charge part is `E_Z`". The requirements remain assumptions. The new row restates requirement 1 as "internal electron-braid gauge invariance".
- **N23** (line 31) is "Derived" for the mass-tower colour–fidelity chart (braid-class invariance of the chart). Nothing cited extends that to the electron-vertex charge readout, which is N69's subject.
- **Ingredient classes:** H₃ centre, idempotents, `τ(e·M) = 0` and `Z_V` centrality are derived (CommRing, sound). "Charge part commutes with H₃ and preserves the (3) and (1,1,1) traces" is selected, unchanged.
- **Verdict:** NOT CLOSED. It is a correct equivalence proof, not a derivation. Proposed label: keep N69 counted, or merge it explicitly as a premise stated in N23's row (for vertices).

### N20 (Retired into the exclusion principle, "former N36")

- **Pre-retirement row** (`29c913f48f1^`, line 12; content from `440c1159e63` on 12-20 and `db7d74fea8e` on 12-23): "What N20 still chooses is these two requirements". The two requirements are:
  1. each level is a quadratic algebra on one generator, free in each degree;
  2. its character has a value at every fugacity (totality).

  Exterior on the weights of V was already derived from axiom 3(b).
- **Lean** (`NTableWave6WaveBHardRoots.lean`):
  - `n20_borromean_markov_sign_change_in_one_two` (line 93) evaluates `t` at q = 1 and q = 2.
  - `n20_bosonic_pole_vs_exterior_positivity` (lines 123–134) proves `1 − q^{2m+1}K_m = 0` and `1 + xK_m ≥ 1`. These are elementary sign facts. The fact that the symmetric character has no value at `x = w⁻¹` was already in the pre-retirement row.
  - The module's own verdict (line 35) is "closes cleanly into cited premise N36 (DHR exclusion) **+ totality**". Totality is requirement 2 of N20, so N20 was not discharged. Requirement 1 is not mentioned anywhere.
  - The exterior factor is only labelled "N36"; no theorem links the slot-level `ψ` to the matter-pair exclusion.
  - The Markov-root sign change does nothing in the argument: the bosonic pole sits at `x = q^{2m+1}` for every q. The claim that `x = 1/R̂_k` "diverges across `q_*`" is not proved in this module.
- **Is N36 an assumption under another name?** Yes.
  - N36 was a counted named choice. It moved to "cited premise" on 2026-12-09 (`0ad6682ac1f`).
  - The premise (line 152) cites DHR superselection statistics. That is a theorem under AQFT axioms that are not QOU's axioms, so inside QOU it works as an adopted physical premise (literature import).
  - Its scope is the two-strand pair channel of matter strands, giving `Λ²5`. The pre-retirement N20 row says outright that slot levels "are not weights of V". Using N36 for slot levels widens its scope without proof.
- **Verdict:** NOT CLOSED. Proposed label: keep counted, or relabel "Conditional on totality plus the exclusion principle extended to slot levels".

### Did the #15697 rewording (N28, N26, N20) survive?

#15697 merged 2026-12-19 as `90ea79f9433`.

- **N28: kept.** The "real form is not a further choice … compact real form O(SU_q(2)) … signature (1,3), θ timelike … SU_q(1,1) θ spacelike" sentence is in the current row (line 13). Only the Lean name `T2CentralMetricRealForm` moved to `intro-named-choices.ts` authorNotes (#18934 voice scrub). The row has since grown considerably (more than doubled), mostly with HS-vs-BM material.
- **N26: kept.** The Heisenberg/Milnor sentence (`γ₂P₃`, `P₃/Z ≅ F₂ → Heis(ℤ)`, length ≥ 6, Witt rank one) is present in line 5. The Lean name `T2BorromeanHeisenbergMilnor` was moved to `.ts`.
- **N20: lost, in part.**
  - Still present: the exterior reading `1 + xK_m` of `Λ(ψ)`, `ψ² = 0`, and divided-power Euler positivity.
  - Dropped by #18966: "the Koszul dual of the symmetric level character (equivalently, the exclusion sign of q)", the base-ring "t-adic convergence of the slot series at every fugacity in ℤ[q,q⁻¹]", and "independent of the Borromean Markov root". The new text instead leans on the Markov root.
  - Also dropped: the later 12-20 and 12-23 content, namely the symmetric-or-exterior dichotomy, the remark that intermediate statistics are not quadratic, and "what N20 still chooses is these two requirements". Only the axiom-3(b) sentence on V survives (end of line 64).
- **Side effect:** N25 (line 33) still reads "Derived from N20". N25 therefore now rests on a retired row whose closure is disputed above.

## N43 (from the N43/N63 thread)

**Retirement:** PR #18952 "ntable(closure-batch-2): retire N43, N44, N69, F5, F12", merged 2026-12-24 23:46Z. It rests on
PR #18928 (`QOU.Nuclear.RelativisticMeanFieldMagicNumbers`, probe `computations/nuclear/rmf_magic_numbers_n43_probe.py`, audit
`docs/audits/2026-12-24-n43-zero-fit-rmf-magic-numbers.md`) and PR #18925 (`CantedIsovectorRmfBindingCollapse`). It was later
extended by #19188/#19189 (`N43N47MicroscopicSigmaOmegaAndHe5Bridge`: Sakurai VMD, chiral f0(500), f_π).

**Ruling cited:** owner-rulings row dated 2026-12-24: Owner, verbatim (22:50Z): "Close what you can." This is a general
authorisation. It does not mention N43, a vector field, or the 2026-12-13 ruling. No other row after 2026-12-13 addresses an
N43 vector field. The rows from 2026-12-18 (#15637) and 2026-12-20 ("N43 unchanged (PR 15666)") keep N43 counted.

**2026-12-13 ruling:** "N43 stays counted; no new vector field is added." Owner card tap 22:22Z, verbatim "Leave N43 counted".

**What the retirement uses (from the probe and the audit):**
1. **The Walecka QHD-I σ–ω mean field** (Walecka 1974; Serot–Walecka 1986). U_V = +359.04 MeV is an ω-type vector self-energy
   coupled to the identity. This is the vector channel that the 2026-12-13 card declined to add. It is imported from QHD and is
   not built in the corpus.
2. **The linear scalar coupling law M* = M_N − g_S σ.** It was chosen over the soft models (ZM1, Exp, Guichon QMC) because those
   fail the seven-magic-number chamber. That is a choice between alternatives by their miss.
3. **Inputs.**
   * Computed by QOU: M_N (the probe checks it against CODATA M_N), ħc from the exact SI rationals, m_π through Cal_π (N47 d_FCC),
     and B_sat^QOU = 16.6249 MeV from the FCC bond sum.
   * Measured or external: #19188 adds f_π (Sakurai VMD 2C_V²f_π² = 9M_N²) and a chiral f0(500) scalar.
4. **Supporting coincidences.** C_SO^RMF agrees with the Kenyon–Reeb coupling ρ_q(q₀−1)/2 to 0.0945 %, and the full-atlas binding
   median is 0.434 %. Both are numerical agreements, not derivations.

**Relation to merged #15666.** That PR proves that the Lorentz-split factor 2 holds exactly only where the Reeb source vanishes.
The retirement uses both the RMF split (W_SO = U_V − U_S) and the Reeb coupling, as agreeing numbers. That is consistent with
#15666 only if the two are alternative readings, not a sum. The merged row does not say which.

**Verdict.** The conflict is real. The retirement adds the vector channel the owner declined on 2026-12-13, and it selects the
scalar law by the magic-number fit. The only later authority is the general "Close what you can." Nothing was changed on main.

### N63 (one line, from the N43/N63 thread)

The retirement into N64 rests on a Wilsonian a^(D−4) weight, which assumes the couplings are dimensionless in lattice units: the same premise in other words, not a derivation. The no-invertible-mass-scale lemma (#15637) appears in the row correctly as an equivalence.

## Part F: F rows

Repo state audited: `origin/main` @ `c111686de37` (files read with `git show`/`git grep` on origin/main; the ratchet was re-run on an archive copy).
Format follows `docs/audits/2026-12-17-stage-t2-fit-audit.md` (#15434). This was a breadth pass: one line per producer where the answer was clear. Rows marked "provisional" mean the Lean was not read in full.

### Verdict table

| Row | Retired by | Verdict | One-line reason |
|---|---|---|---|
| F5 | #18952 (cites #18929 `ElectroweakF1F4F5CustodialBridge`) | CLEAN, provisional; label **Conditional** | Algebraic ordering of the five 4-dim reps. The choice of (3,1) rests on the premise of non-trivial custodial SO(3)_V bosonic admissibility. No measured input found. |
| F8 | 39f2e684bbb (register only; cites `JointVolumeCartanF8Bridge`) | CLEAN as a **merge into N34**, which is still active | Volume form ⇒ tr₅(Q²)=4/3. No measured input. This is a merge, not a closure. |
| F12 | #18952 (cites #18941 `N44AndN69AlgebraicClosures`) | CLEAN, provisional | Hecke H₃(q) algebra only. |
| F13 | #18966 (cites #18942) | CLEAN, conditional on **N64** (active) | N ≤ 12/20 follows from the D ≤ 4 cut (N64) plus strand caps. |
| F14 | 39f2e684bbb (register only) | CLEAN as a **merge into N64** | q²S_cell = \|Q\| is ring algebra. But the "one datum" (G) still enters downstream as CODATA (see F26). |
| F18 [d≤4] | #18966 (cites `NTableRootReductionN70F18Bridge`) | **NOT CLOSED — circular** | The triangle weights (115,−333,218) are the normal to (1,1,1) and to the N_H=1 SM slopes (123,−95,−210). So "T(B)=0 ⇔ N_H=1" holds by construction: it picks N_H=1 *because* it reproduces the SM. Label: **Selected**. |
| F19 | #18966 (cites #18945 `NTableWave4F16F6F2F19N63Closures`) | RELABEL → **merged into F2 (Selected)** | 2k_4C = k_R needs the Pati–Salam geometric-mean premise, and k_R=14 is F2, which by its own row text was "picked … against sin²θ_W". k=6 is excluded "against the E871 bound", which is a choice made by measurement (redundant if the lock holds). |
| F20 | register (ffcd0c65476, #19172/#19173) | **NOT CLOSED** | `R_Bor` is "uniquely selected over classical R_4" *because* the R_4 arms fall 10–16 % below CODATA (`f20_borromean_pion_cloud_and_recoil_bridge_probe.py:23-26, 567-569, 668-672, 704-706`). That is choosing between alternatives by match. |
| F21 | #18966 (cites #18942 `SecondDoubletOddDirection`) | CLEAN, conditional on the reading A = h·1 | Hyperbolic A²>0 and Nakayama q²≠q⁻². Algebraic. |
| F22 | dc36ea373d5 / 61200d8b387 | RELABEL: **Measured input (M_Z)** | Δα_had is now computed from QOU VMD+SVZ (genuine). But M_Z = 91.1876 (PDG) enters every step through `M_Z_anchor`. The sirlin probe reads M_Z *from* `COMPARISON_BOUNDARY_EXPERIMENTAL`. Arms are picked (α_s `QOU_upward_N52`, v `sigma_minus_1`). |
| F23 | 87abff6373c → e218867179c (13→0) | **NOT CLOSED** | FLAG f₊(0), a DLM-2015 lattice R_FF, and PDG M_B/M_D/M_D*/M_D0/M_π/M_K/heavy-baryon masses are still inputs inside the R(D*), D-semileptonic, f_P and HQET predictions. They come in under `EXP_BOUNDARY`/`PDG24_*` names, which the regex does not match. |
| F24 | ebe720956a6 (3→0) | RELABEL: crust part genuine, **Measured inputs G, GM_sun remain** | G comes from `scipy codata()` and lower-case `gm_sun_si` (both evade the case-sensitive F26 regex). There is a QMC 0.18 literal and multiple EOS arms. |
| F25 | 14b9cdd4212 (11→0) | RELABEL: **Measured input (M_Z) + R_Bor lineage** | Δ_R^V is QOU VMD (largely genuine). But M_Z_anchor is PDG, and g_A/μ_p come from the R_Bor arm (F20 selection). The rule was narrowed in the retiring commit. |
| F28 | 18a59ed495e (1→0) | RELABEL: **Conditional** (on the R_Bor selection, Sachs-dipole shape, and a two-arm midpoint) | The empirical r_Z = 1.045 and CODATA μ_p are only comparisons (probe :231, :346). But the input radii come from R_Bor (selected by match, see F20). The F28 regex was rewritten in the same commit. |
| F29 | 268730afbf7 (64→0) | **NOT CLOSED** | The 19 Lean modules take the continuum laws as *hypotheses* (e.g. `hCh`, the Chandrasekhar formula; the quadrupole luminosity) and prove ring rearrangements. The probes are unchanged (additive cross-check blocks only). The ratchet exempts any probe whose text contains a module name plus a witness filename. Label: **Literature import (algebraically re-checked)**. |
| F30 | 5d24e784387 (15→0) | **NOT CLOSED** | The drains are renames: `Q_alpha_AME_MeV`→`Q_alpha_exp_MeV`, with Arms A–D still evaluated at experimental Q_α. The PDG M_Z/M_B/M_D/M_K/M_π are read back from the "comparison boundary" dict as prediction inputs. |
| F26 (not retired, 11) | — | baseline **undercounts** | At least 4 more probes use IAU GM_sun as `gm_sun_si`, and G comes in through `codata()`. |
| F27 (not retired, 2) | — | baseline **undercounts** | The Planck Ω_b h², Ω_c h², h, η_B, N_eff, and T₀ written as 272548/100000 are inputs that the regex misses. |
| #19006 frontier cert | merged 2026-12-25 | No retirement; **rule violation** | The Lean capstone states the CODATA value `132863` as an integer conjunct (`FTableMasterFrontierBridge.lean:495-510`): an empirical value inside a formal proof. |

### What "0" means: the drain-only ratchet (#19120, `scripts/external-formula-ratchet.py`)

- It is a **case-sensitive regex scan of variable names/strings** in `computations/{standard_model,nuclear}/*_probe.py` only. It does not scan helper modules (`codata_constants.py`, `qou_qhd1_rmf_alpha_masses.py`, …) or `computations/probes/`. A value drains when it is **renamed**: `M_Z_PDG` → `M_Z_anchor`/`EXP_BOUNDARY["M_Z_GeV"]`; `GM_sun` → `gm_sun_si`; `T_CMB =` → `T_g0 =`/`T0_mp =`; `Q_alpha_AME` → `Q_alpha_exp`; `f_D_FLAG` → `EXP_BOUNDARY["flag2024_…"]`.
- **The rules were narrowed in the retiring commits themselves.** F28 (`18a59ed495e`) removed `Zemach|zemach|r_Z\s*=`. F22 (`61200d8b387`) removed `Delta_alpha_had|delta_alpha_had|KNT19`. F25 (`14b9cdd4212`) removed `Delta_R_V|DELTA_R_V|Hardy-Towner`. F29 (`268730afbf7`) added a Lean/witness-mention exemption (`_verify_f29_substrate_bridge`: a QOUSubstrate module name plus a `qou-substrate-*.witness.json` string anywhere in the probe text, with a sorry-free module, clears F29). Some narrowing is legitimate, because QOU's own derived "Zemach" variables would otherwise be flagged.
- **Re-scan of main with the original #19120 rules** (`git show 04a320ce440:scripts/external-formula-ratchet.py`): F22 4 files, F25 7, F28 2, F29 43, F26 11, F27 2 (59 files), against today's 11 files (F26 11, F27 2). Some of the original-rule hits are false positives on QOU-named variables. The F23 and F30 rules were never changed, so their 0 is purely the rename effect.
- The pattern `arb/mpf(COMPARISON_BOUNDARY…|EXP_BOUNDARY…[…])` appears in **22 probe files**. Many of these are pulls, but the ones listed below feed predictions.

### Per-row evidence

**F18 [d≤4]** — `lean/QOU/StandardModel/TriangleThresholdChargeClassification.lean:56-62` defines `smTriangle = 115 α₁⁻¹ − 333 α₂⁻¹ + 218 α₃⁻¹`. Check: (115,−333,218)·(1,1,1)=0 and ·(123,−95,−210)=0, where the second vector is the SM slopes at N_g=3, N_H=1. So `T(B(N_g,N_H)) = −1320(N_H−1)` (`NTableRootReductionN70F18Bridge.lean:418-445`) is zero at N_H=1 by construction. The same file (:27-28) records that the *empirical SM triangle is ≈ −1217 ≠ 0*, so T=0 is not a physical requirement the SM meets. The custodial-bidoublet half (F5) is a premise. The d=6 addendum uses numeric M_{H2}, M_4C, M_R built from M_Z (PDG; see F22).

**F19** — `NTableWave4F16F6F2F19N63Closures.lean:286` (geometric mean M_4C² = M_Z M_R, a premise) and `:316-334` (`256(q²−1)⁴<1` on 1<q≤1.112; algebra, CLEAN). The k=6 exclusion is stated "against the E871 bound" (register F19 row). Bottom–tau equality is "imposed" (register).

**F20** — Producer `computations/standard_model/f20_borromean_pion_cloud_and_recoil_bridge_probe.py`. Eight arms: R_Bor/R_4 × m_q × f_π (:384-397). The pass criterion `borromean_envelope_encloses_codata_and_eliminates_classical_R4` (:668-672) and `selection_rationale` (:704-706) select R_Bor by CODATA match. The CODATA moments (:370-379) are comparison only. The canonical value is one arm ("+0.050 % on canonical", :26). Classes: R_Bor/arm choice = **selected (by match)**; ΔM_Δ, f_π, R_Bor formula = derived; Cloudy-Bag/Peierls–Yoccoz = literature import. The upstream `nucleon_cloudy_bag_radii_probe.py` headline also mixes arms: r_E from `R_Bor/mq_Mp_over_3/ND_eff_vmd` (:858-860), axial r_A from `R_4/mq_Mp_over_q3/GT` (:862-863).

**F22** — `qou_hadronic_dispersion_and_analytical_sirlin_mw_probe.py`:
- M_Z from `w_qcd[...]["M_Z_anchor_GeV_85dps"]` (:155). This traces to `qcd_running_alpha_s_and_r_ratio_bridge_probe.py:384`, then to `electroweak_precision_mw_and_zwidth_bridge_probe.py:264` (`M_Z = arb("91.1876")`, exported as `"M_Z_anchor_GeV"` at :607). **Measured input outside the three calibrations.** The register's own label text says the three-calibration discipline forbids this.
- m_e and m_μ are hard-coded (:166-167). These are Cal_e and CAL-2, so allowed.
- `14.594` (:249) is a literature 3-loop Δρ coefficient: literature import.
- α_s arm `QOU_upward_N52` (:160) and v arm `sigma_minus_1_custodial_SU2R` (:161): selected arms.
- KNT19/PDG Δα (:304-306) are comparison only. No 0.0276x remains as an input anywhere (git grep).
- `sirlin_delta_r_veltman_top_screening_and_mw_probe.py:288`: `M_Z = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["M_Z_GeV"])` is used in the M_W prediction.
- Lean `QOUHadronicDispersionAndAnalyticalSirlinMW.lean:47-183` takes Sakurai VMD, SVZ duality and the Sirlin relation as hypotheses (`hSak`, `hVmd`, `hSVZ`, `h1`, `h2`), so it does not touch the numeric inputs.

**F23** — The register claims all 13 inputs are eliminated. Inputs still present:
- `ckm_row_unitarity_w_two_and_d_semileptonic_probe.py:232-238`: PDG M_D0, M_π, M_K, M_D*, M_Ds* and FLAG `flag2024_fplus_D_pi_0` / `fplus_D_K_0`, used in the D→π/K kernel (:244-250).
- `b_to_d_dstar_lfu_ratios_and_vub_vcb_probe.py:447-466`: PDG M_B, M_D, M_D* kinematics and `bar_Lambda = M_B − m_b_pole2`, which feeds the R(D)/R(D*) prediction cited in the F23 row as "−0.37σ". At :703, `R_FF_lat = EXP_BOUNDARY["dlm2015_lattice_R_FF"]` (a lattice form factor) is used in the yield prediction (:736).
- `qou_heavy_light_decay_constants_and_bag_factors_probe.py:119-122, 416-422`: PDG `MESON_MASSES_GEV` and `bar_Lam_W9 = M_B − m_b` in one f_P arm. The other arm is pure-bag.
- `heavy_baryon_hqet_rlambdac_bridge_probe.py:436-460`: `PDG24_HEAVY_SPECTRUM_MEV`, i.e. the full charm/bottom baryon spectrum plus M_N and M_Δ, as inputs to the mass-difference universality.
- `charm_d0_mixing_double_gim_and_uspin_cp_probe.py:298-300`: PDG M_B, M_D0.
- `qou_proton_gluon_momentum_and_strange_sigma_probe.py:286-291`: PDF and lattice values used only in pulls. OK.

**F24** — The crust EOS (BPS/NV) and universal-relation fits are no longer present (git grep for those names returns only comparisons). Remaining measured inputs:
- `neutron_star_f_mode_asteroseismology_and_fpeak_probe.py:333`: G from `codata("Newtonian constant of gravitation")`.
- The same probe at :364, plus `direct_urca_…:200`, `boguta_bodmer_unified_rmf_probe.py:914`, `lambda_hypernuclei_…:967`: `gm_sun_si = 1.3271244e20` (IAU). None of these is in the F26 baseline.
- `neutron_star_rmf_eos_tov_probe.py:650`: `codata()` G. At :703, the QMC polarisability `0.18` is a literature literal.
- Five EOS arms (:20-24).
- GW170817 m_tot is read from the comparison dict as the system specification (:444).

**F25** — `qou_inner_radiative_correction_delta_rv_probe.py:332` uses M_Z_anchor (PDG). At :342-344, g_A and μ_p/μ_n come from the `borromean` arms (F20 selection). SGPR/Ma24 values (:539-545) are comparison only. The original-rule rescan still hits 7 probes (`nuclear_wave19_superallowed…`, `triton_axial_mec…`, `electroweak_unitarity_triangle`, `neutron_lifetime_pathway_a_closure`, `nucleon_relativistic_dirac_quenching`, `nucleon_two_body_pion_cloud_moments`, `superallowed_ft_and_solar_pp_bridge`). Not classified one by one; some are likely QOU-named variables.

**F28** — `cloudy_bag_zemach_radius_and_pure_21cm_hyperfine_probe.py`:
- Inputs come only from QOU witnesses (:132-176): R_Bor radii, two f_π arms averaged to a midpoint (:155-157, :163-165).
- The Sachs-dipole form factor (:41-55) is an assumption (literature import).
- The Fermi+Breit+Kroll–Pollock HFS formula (:178-189) is literature QED.
- The 1.045/CREMA/Mainz values (:224-233) are comparison only.
- The result is +0.67 % off the H-maser value, which is honest.
- `bound_state_qed_positronium_lamb_bridge_probe.py:138` `mu_p_codata` is a side-by-side comparison arm (:215, :350).

**F29** — Example `QOUSubstrateAstroAndGRContinuumBridge.lean`:
- `fermi_sea_ultrarelativistic_polytrope_n3_eos` takes `hFermi` and `hPress` as hypotheses.
- `critical_mass_planck_factorization_cleared` takes `hCh` (the Chandrasekhar mass formula) as a hypothesis.
- Pillar 3 assumes `5c⁵P = 32Gμ²a⁴Ω⁶`.
- Commit `e932e170a15` adds 24 lines and removes 0 in `chandrasekhar_limit_and_polytrope_stability_bridge_probe.py`. The additions are a witness cross-check and the strings `"substrate_derivation_lean_module"`/`"f29_wave3_substrate_bridge"`, which trigger the exemption. The continuum evaluation still uses CODATA m_u (:328), IAU GM_sun (:325) and CODATA G (:315).
- So "derived from QOU's discrete substrate" is overstated. The formulas are still imported, and only their algebra is checked.

**F30** — Commit `8d3f3eaad31` renames `"Q_alpha_AME_MeV"` → `"Q_alpha_exp_MeV"` in 3 nuclear probes. Arms A–D are "evaluated at experimental Q_alpha_exp_MeV", and only Arm E uses Q^QOU (commit diff text). `qou_qhd1_rmf_alpha_masses.py` (Arm E) uses Cal_e, Cal_π and a Walecka QHD-I solve (literature model). `M_PI_PM_MEV_VALIDATION` is imported (:44, :89), so check whether that is Cal_π. Kinematic PDG masses still used as inputs:
- `sirlin…:288` (M_Z)
- `b_to_d…:447-449`
- `ckm_row…:232-236`
- `b_mixing_and_rare_decay_fcnc_bridge_probe.py:439-470` (m_Bs, m_Bd, m_K0, Δm_K, τ's)
- `charm_d0…:298-300`
- `bjorken_polarized_and_gdh_spin_sum_rules_probe.py:258-267` (m_p, m_n, κ_p/κ_n CODATA from the comparison dict)

**F27 (not retired)** — Inputs the baseline misses:
- `cosmology_relic_neutrino_and_recombination_bridge_probe.py:299` (T=2.72548), :343-350 (Ω_b h²=0.02237, Ω_c h²=0.1200, h=0.6736, commented "recorded in comparison_boundary"), :364 (η_B=6.12e-10), :311 (N_eff=3.044 literature).
- `bbn_primordial_helium_bridge_probe.py:106` (η_B=6.143e-10).
- `blackbody_stefan_boltzmann_wien_and_cmb_probe.py:221` (T₀ = 272548/100000).
- The row's "only T_CMB,0 and H₀ remain at 2 probes" is understated.

**#19006** — `FTableMasterFrontierBridge.lean`. Seven theorems of cross-row algebra. It retires nothing. The F20 conjunct (:495-510) hard-codes `11704 < 132863 ∧ 123785 < 132863 < 141324`, which is the CODATA δG_MEC.

### Proposed labels (not applied)
- F18: Selected (N_H=1 by SM reproduction).
- F19: merged into F2 (Selected).
- F20: Selected (R_Bor by CODATA match).
- F22, F25: Measured-input (M_Z).
- F23, F30: Measured-input / External input; re-open.
- F24: Measured-input (G, GM_sun) under F26.
- F28: Conditional on F20.
- F29: Literature import (algebra checked); re-open.
- Ratchet: case-insensitive names, scan helpers, freeze the rule set, and drop the mention-based F29 exemption.

## Independent check

Verifier: a subagent working read-only on `origin/main` @ `d23d40c1879` (merge of #19229). Repo: `litlfred/qou`. The PR numbers come from merge-commit subjects. `gh api` on `qou-private` returned 404, so PR metadata was not fetched. I formed each verdict from the source before I opened `part-*.md`. The comparison with the parts is in the last section.

---

### Claim 1: F20 selects R_Bor over R_4 by comparing to measurement. **CONFIRMED**

File: `computations/standard_model/f20_borromean_pion_cloud_and_recoil_bridge_probe.py`. It was added in `98ee33c560f` and merged by #19172 (`6c8d8fd66c2`). The row was retired in `ffcd0c65476`, "retire F20 as free value… (folding #19173 into #19172)".

- Lines 23-27 (docstring): the 8-arm audit "eliminates the classical q -> 1 radius R_4 (-10.9% to -15.8% below CODATA) and locks … R_Bor … onto CODATA δG_MEC = 0.132863".
- Lines 566-569 (code):
  ```python
  encloses_codata = bool(bor_env_min < exp_dg_req < bor_env_max)
  r4_eliminated = all(bool(v < exp_dg_req * arb("0.92")) for v in r4_4_3ch_py) and bool(
      max(r4_4_3ch_py) < min(bor_4_3ch_py))
  ```
  `exp_dg_req` (lines 370-375) is built from CODATA μ_p/μ_n. The arm is "eliminated" when its value falls below 92% of the measured value.
- Lines 667-673: the assertion `borromean_envelope_encloses_codata_and_eliminates_classical_R4` passes only if the CODATA value sits inside the R_Bor envelope and every R_4 arm is more than 8% low.
- Lines 703-707, `"selection_rationale"`: "R_Bor … is uniquely selected over classical q->1 R_4 (all 4 R_4 arms fall -10.9% to -15.8% low…)". The only reason given for choosing R_Bor over R_4 is the distance from measurement. The structural reasons in the same rationale (`m_q = M_p/3`, `f_pi = ħ_q M_p`) justify the other two axes, not the radius.
- Lines 31-32 and 749-751 say the CODATA values are "NEVER fed into any prediction". That holds for the arithmetic of each arm. It does not hold for the choice of arm. `protocol.selected = "none"` (line 682) contradicts the `selection_rationale` that follows it.

Verdict: the selection is made by comparison to measurement. No structural argument for R_Bor over R_4 appears anywhere in the probe. All four cited line ranges are correct to within ±1 line.

### Claim 2: F18 triangle weights are built so that T(B)=0 ⇔ N_H=1. **CONFIRMED**

Lean: `folio/quantum-observable-universe/lean/QOU/StandardModel/NTableRootReductionN70F18Bridge.lean`. Definitions are at lines 129-137, the identity theorem is at 418-419 and the iff is at 437-438. The source row is `appendix-standard-model/qou-full-tower-uv-and-curved-incompleteness-of-sm27.md:4`. It names T "the single-doublet unification triangle form" and gives no derivation of the coefficients. Retired in #18966 (`bd2699d968a`).

Arithmetic, checked by hand:
- `B(N_g,N_H) = (40N_g+3N_H, 40N_g−220+5N_H, 40N_g−330)`. At (3,1) this is **(123, −95, −210)**, which is 30 × the SM one-loop slopes (41/10, −19/6, −7).
- The weights sum to 115 − 333 + 218 = 0, so T kills (1,1,1). Every N_g term is 40N_g·(1,1,1), which is why T is "independent of N_g".
- T(123, −95, −210) = 14145 + 31635 − 45780 = **0**.
- (1,1,1) × (123, −95, −210) = (−115, 333, −218) = **−(115, −333, 218)**. The weights are exactly the normal to the plane spanned by (1,1,1) and the N_H=1 slope vector.
- T(B) = 345N_H − 1665N_H + 73260 − 71940 = **−1320(N_H − 1)**.

So the theorem `f18_nh_eq_one_iff_triangle_zero` is true, but it holds by construction. A normal built from the N_H=k slope vector would "force" N_H=k in the same way. No measured gauge-coupling input appears. A physical unification test would need α_i(M_Z) and the matching scale, and those are absent. The SM one-loop couplings do not unify in any case.

### Claim 3: #19006 hard-codes the CODATA δG in a Lean theorem. **CONFIRMED**

File: `folio/quantum-observable-universe/lean/QOU/StandardModel/FTableMasterFrontierBridge.lean` (commit `d8189edb73e`, merged by #19006 as `57885e3732c`).
- Lines 494-498 (docstring): "Legacy F20 bracket [3565, 11704] sits strictly below CODATA 132863; Cloudy Bag 8-arm bracket [123785, 141324] strictly encloses 132863" (integers × 10⁻⁶).
- Lines 510-511 sit in the **statement** of `f20_mec_narrowing_and_nuclear_collective_bridge`: `((11704 : ℤ) < 132863 ∧ (123785 : ℤ) < 132863 ∧ (132863 : ℤ) < 141324 ∧ (141324 : ℤ) * 3565 * 287 < 11704 * 123785 * 100)`. The proof is `by decide` at line 529.
- Line 595 repeats the literal in the master theorem's conjunct "(11) F20: Cloudy Bag narrowing, CODATA enclosure". Line 57 is a docstring.
- 132863 is δG_MEC = 0.132863. In the F20 probe it is computed from CODATA 2022 μ_p/μ_n as `exp_g_mag_req − g_cov` (lines 370-375). It is therefore measurement-derived, through a QOU g_cov. It is not a pure CODATA constant, but the repo labels it "CODATA".

Verdict: a measured value is in a theorem statement. The conjunct is a closed integer comparison with no link to any QOU quantity. It certifies nothing about the model and only makes the enclosure claim look certified. The task named the second bracket `123785 < 132863 < 141324`; the file reads `123785 < 132863 ∧ 132863 < 141324`, which is the same claim.

### Claim 4: N69 Lean is a restatement, with uniqueness only up to the (1,1,1) block on the rank-2 trace. **CONFIRMED** (one nuance)

File: `folio/quantum-observable-universe/lean/QOU/Nuclear/N44AndN69AlgebraicClosures.lean`, from #18941 (`a1c43ba5205`). Retired in #18952 (`2860a9d156d`).
- `h3_n69_plus_trace_uniquely_forces_n23_EZ` (lines 622-676) takes both of N69's requirements as hypotheses. `hZ` says Y commutes with s and t (centrality). `htr`, `hS` and `hN` say τ(Y)=τ(X), τ(SY)=τ(SX) and τ(NY)=τ(NX) (trace preservation). From these it concludes the three block equations that define N23's E_Z. The only real content is that the M block follows from completeness, q⁻³S + q³N + M = [3]!. That is a correct lemma, but it shows only that the two requirements characterise E_Z. It does not show why a charge readout must satisfy them, so it restates the choice rather than deriving it. The register at `intro-named-choices.md:63` says exactly this in prose: "any … P … that commutes … and preserves the trace … is uniquely … E_Z".
- Nuance: the Lean proves one direction, N69 hypotheses ⇒ E_Z equations. The converse is a separate theorem (`tower_n23_center_expectation_implies_n69`, docstring line 68). So "equivalent" holds only across the two theorems together.
- Uniqueness, `h3_n69_unique_eq_n23_EZ` (lines 681-~760): it concludes `(τ(S)·τ(N)·τ(M)·[3]!) • (Y₁ − Y₂) = 0`, which gives Y₁ = Y₂ only if all four factors are regular. `h3_rank2_markov_alt_vanishes` (lines 605-610) proves τ(N) = 0 for the rank-2 Jones–Ocneanu trace, (1, z, z²) with (q²+1)z = q³. That is the Markov trace cited as premise N13 (`intro-named-choices.md:24`). On that trace the conclusion is vacuous (0 • (Y₁−Y₂) = 0). From the block equations, α₁₁₁(Y) is unconstrained, so Y is determined only modulo the (1,1,1) block N. The module docstring admits this at lines 61-62 ("Y ≡ E_Z(X) (mod N) on the rank-2 … trace"). The register row at line 63 says "uniquely" with no caveat.

### Claim 5: the ratchet matches names only, so renaming drains a hit. **CONFIRMED**

File: `scripts/external-formula-ratchet.py`, added in `04a320ce440` (#19120). It runs in CI through `scripts/compute-qa.py:90-91`.
- Line 151: `COMPILED = {fid: [re.compile(p) for p in pats] …}`. There is no `re.IGNORECASE`, so matching is case-sensitive.
- Line 272: `for p in sorted(d.glob("*_probe.py"))`. Only `computations/{standard_model,nuclear}/*_probe.py` is scanned (`SCAN_DIRS`, line 29). Helper modules are not scanned.
- Lines 140-149: F30 is a list of name tokens such as `Q_alpha_AME` and `M_pi_PDG`. Most other rules are author or acronym strings. Only a few rules (F22, F25, F28) match values.
- There is no `--admit`. `--write` (lines 437-444) rewrites the baseline from the current scan, including growth, and the rules carry no hash. A PR can edit `F_RULES` and re-baseline in one commit, and CI will pass.
- Concrete drain: `8d3f3eaad31` ("drain Part 2 … F30 8->3") renamed `"Q_alpha_AME_MeV": fmt(q_ame)` to `"Q_alpha_exp_MeV": fmt(q_exp)` in `computations/nuclear/alpha_spectrum_preformation_probe.py`. Lines 265-277 still take `q_exp` from `ame_by_za[...]["mass_excess_keV"]` (AME2020) and pass it into `froman_prolate_wkb_half_life(zd, ad, q_exp, …)` to predict half-lives. A pure-QOU `q_qou` arm was added alongside, but the AME-fed prediction remains.
- A second escape found by the patch: `computations/standard_model/electroweak_f1_f4_f5_custodial_bridge_probe.py:232-243` loads `A_pdg = arb(COMPARISON_BOUNDARY["pdg2024_alpha_em_inv_MZ"])` and feeds it into the model function `gqw_sin2(A_pdg, …)`. The current ratchet cannot see this.

#### Proposed fix: `ratchet-fix.patch` (not applied)

The patch is against `scripts/external-formula-ratchet.py` and is 402 lines. It applies cleanly with `patch -p1` (dry run checked), and its extended `--self-test` passes.
1. **Case-insensitive** rules (`re.IGNORECASE`). The scan covers all `*.py` in the scan dirs, not just `*_probe.py`.
2. **Value-based tags `VAL:<source path>`.** A registry, `docs/audits/measured-constants-registry.json`, is built by `--build-registry` from `computations/data/ame2020.json` and the CODATA witnesses. It holds 15,607 values of 6 or more significant digits. A numeric literal of 6 or more significant digits that matches a registry entry is flagged when it appears **outside** a `COMPARISON_BOUNDARY*` / `EXP_BOUNDARY` / `experimental*` assignment or dict key. Renaming a variable cannot drain the hit.
3. **AST taint tracking.** Sources are names matching `ame|codata|pdg|nubase|exp|obs|measured|empirical`, subscripts of `COMPARISON_BOUNDARY` / `EXP_BOUNDARY` / `ame_by_za`, and string literals naming AME/CODATA/PDG files. Taint propagates through assignments and for-loops to a fixed point. `EXP_FLOW` fires when a tainted value is an argument to a function defined in or imported into the module, other than reporting helpers (`fmt*`, `*pull*`, `rel_pct`, `sigma`, …). `EXP_SELECT` fires on a tainted `if`/`while`/ternary test, a `min`/`max`/`sorted` key, or an assignment to `*select*|*eliminat*|*lock*|*best*|*winner*`. This catches F20's `r4_eliminated`.
4. **Rule edits need `--admit`.** The baseline stores `rules_sha256`, a hash of F_RULES, the safe-sink lists, the significant-digit threshold and the registry. `--check` fails with `RULES-CHANGED` on any mismatch. `--write` refuses to grow the baseline or change the fingerprint unless given `--admit "<reason>"`, which is appended to `docs/audits/external-formula-admissions.jsonl` for review.
5. **Self-tests added** for: a lower-case rename, AME data fed into a model function (and not flagged when only compared), selection by measurement, a renamed measured literal (and not flagged inside the boundary), and a registry edit without `--admit`.

Dry run on `origin/main`: 261 files flagged, compared with the current 11. Tags: EXP_SELECT 203, EXP_FLOW 181, F29 80 (higher because matching is now case-insensitive and helpers are scanned), VAL 52, F26 15, F30 10, F27 6. Both motivating probes, F20 and alpha_spectrum, get `EXP_FLOW` and `EXP_SELECT`.
- `EXP_SELECT` over-flags pass/fail checks such as `if abs(rel) < tol`. Before merging, either restrict it to selection-named targets and min/max keys, or accept one admitted baseline and enforce drain-only from there.
- Flipping the patch on needs one `--build-registry --write --admit "initial baseline"` commit. That is outward-facing and is not done here.

---

### Comparison with `part-f-rows.md` / `part-n-rows.md`

(Filled in after the independent verdicts above.)

I opened the parts only after writing the sections above. `part-f-rows.md` audited `origin/main` @ `c111686de37`; I audited `d23d40c1879`.

| Claim | Parts' verdict | Mine | Agreement / differences |
|---|---|---|---|
| F20 | NOT CLOSED, "Selected (R_Bor by CODATA match)" (part-f :17, :43, :105) | CONFIRMED | Same. The parts cite lines 23-26 / 567-569 / 668-672 / 704-706. The exact spans are 23-27 / 566-569 / 667-673 / 703-707. I add one point: `protocol.selected = "none"` (:682) contradicts the `selection_rationale`. |
| F18 [d≤4] | NOT CLOSED, circular (part-f :15, :39) | CONFIRMED | Same arithmetic. part-f traces the weights to `TriangleThresholdChargeClassification.lean:56-62` (`smTriangle = 115α₁⁻¹ − 333α₂⁻¹ + 218α₃⁻¹`). I checked that file: its theorem `smTriangle_threshold_exact` (lines 66-73) is stated so that "both the unified coupling aUV and total UV log-span tUV cancel identically", i.e. the weights are chosen to kill (1,1,1) and the SM slopes (123,−95,−210). That strengthens the finding. The weights are exactly (1,1,1)×B(3,1), up to sign. |
| #19006 | rule violation (part-f :28, :100) | CONFIRMED | Same. I add that the conjunct also appears in the master theorem at line 595, and that 132863 is computed from CODATA μ_p/μ_n minus QOU g_cov. |
| N69 | NOT CLOSED, restatement; uniqueness fails on the rank-2 trace (part-n :18, :42-53) | CONFIRMED | Same, and the line numbers match. Both note that the converse direction is a separate theorem (line 813). I add that the register row (line 63) says "uniquely" without the mod-N caveat that the Lean header (lines 61-62) gives. |
| Ratchet | case-insensitive, scan helpers, freeze rules, drop the F29 mention exemption (part-f :30-34, :111) | CONFIRMED | Same diagnosis. My patch implements case-insensitive matching, helper scanning and the rule freeze (fingerprint plus `--admit`). It also adds value-based (`VAL:`) and data-flow (`EXP_FLOW` / `EXP_SELECT`) detection. It does **not** remove the F29 Lean+witness exemption, which part-f recommends. That would be a one-line change: delete the `_verify_f29_substrate_bridge` call in `scan_tree`. I found a second concrete escape not in the parts: PDG α_em⁻¹(M_Z) fed into `gqw_sin2` in `electroweak_f1_f4_f5_custodial_bridge_probe.py:232-243`. |

No disagreements on any verdict.

## Proposed ratchet fix (not applied)

A draft patch (project file `ntable-fit-audit-2026-12-25/ratchet-fix.patch`) adds value-based detection: numeric literals and imports matched against a registry of measured constants (CODATA, PDG, AME2020, Planck, IAU), data flow from the `COMPARISON_BOUNDARY` / `EXP_BOUNDARY` dicts into prediction code, case-insensitive name matching, and `--admit` for any rule edit. Its self-tests pass, but on main it flags 261 files (11 today) and over-flags pass/fail checks, so it needs tuning or one admitted baseline before it can gate. It should also drop the exemption for probes that only mention a Lean module and a witness (268730afbf7).

## Cross-checks from other threads (2026-12-25)

### F2, F19, F11 (quark-mass thread)
Audits: litlfred/qou#19238 (k_R = 14 / F19), #19239 (premise B / #19208). Beans PR #19250 (qou-qk25, qou-qd25, note on qou-p5b1).

- **F2 (k_R = 14).** Agree with part-f-rows: it is not derived. #19015 picks the rung nearest a PDG corridor, #19173 needs evenness plus maximality, and open #19222 assumes k > 12 from measured bounds. #18966 moved F2 from Fit to Open with no owner ruling. We propose F2 = Fit/Selected (the same thing as your "Selected").
- **F19 (k window).** Agree that "merged into F2" is acceptable only if the evenness premise 2k_4C = k_R is stated. Under any gauge reading, M_4C >= M_{B-L} excludes k_4C < k_R/2 (R4, PR 15476). So the lock is a premise, and the E871 cut is a choice made by measurement. Ledger row 26 still cites F19, and ACCURACY.md line 427 contradicts lines 553-554; fix both together.
- **F11 (c10 = [3]_q^2).** It was retired by PR 15476 into the named hypothesis "premise B" (class BarEvenVertexConjugateMass, Carl's tap Dec 18). #19208 does not derive B: dirac_cstar_hermitian unfolds to B's conclusion. Count B wherever F11 used to be counted.

### F16 and ρ₀ (electroweak hypercharge and Higgs thread)

- **F16.** On the Higgs vacuum the Jucys–Murphy word acts as a scalar (Lean `HiggsCovariantShadowObstruction.lean`, branch `claude/huev-rho-custodial-2026-12-25`, not yet on main). So the F16 label "covariant-derivative vertex word" does not hold for the Higgs. The algebra F16 proves is correct; only the label overreaches. Proposed: RELABEL.
- **ρ₀ = 1 in #19212** is assumed, not derived.

### Ratchet follow-ups

The rename guard for the strict ratchet is in #19318, and the warn-only value-based audit is in #19316. Neither changes a row.

## Beans (one per finding, branch `cat/cat-harness/beans`, tag `fit-audit-2026-12-25`)

N rows (parent qou-nt00): qou-yu95 N20, qou-vcai N43, qou-iuhz N44, qou-4ty0 N63, qou-ef5s N66, qou-qfdt N69.
F rows and infrastructure (parent qou-myts): qou-2laq F18, qou-25xo F20 (and F25/F28 lineage), qou-znn7 F22/F25 M_Z, qou-tvtd F23, qou-5qyl F24, qou-0ylb F29, qou-r4q4 F30, qou-wkex F26/F27 undercount, qou-rd3i #19006 literal, qou-0r6z ratchet renames.
