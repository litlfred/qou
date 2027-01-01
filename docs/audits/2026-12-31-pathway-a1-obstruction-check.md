# Pathway A1 for the neutron–proton split: were the other four pathways ruled out independently?

Date: 2026-12-31. Main at `56f260f028` and later. Read-only check on the owner's card tap of 2026-12-31
(relayed), verbatim: *"B Check the reasons first"* ("One session checks whether the four reasons are proved
independently of the measured split, and when they were written. The label stays meanwhile."). No page was
changed.

## 1. Background

- 2026-12-09, PR #13302 (commit `438997c4c`): the producer
  `computations/eightfold_way/cottingham_inelastic_polarizability_probe.py` computes five pathways for
  $m_n - m_p$ and its witness records their errors against the measured split:

  | Pathway (witness key) | Predicted (MeV) | Error (keV) |
  |---|---:|---:|
  | `pathway_A1_typeB_wl_su6_foldy_darwin_reeb` | 1.29336788 | +0.035 |
  | `pathway_A2_typeB_wl_su6_foldy_darwin_4compton` | 1.29420560 | +0.873 |
  | `pathway_B_borromean_foldy_darwin_4compton` (B1) | 1.29122914 | −2.103 |
  | `pathway_B_borromean_foldy_darwin_reeb` (B2) | 1.29039334 | −2.939 |
  | `pathway_A3_typeB_wl_su6_dgg_em_quad_hyperfine` | 1.28612378 | −7.209 |

- 2026-12-17, PR #15419: the rows showing A1 were relabelled Selected (the closest of five).
- 2026-12-24, PR #18915 (commit `0fa36e38d`): `QOU.StandardModel.NPTwoSectorPathwayA` and
  `np_two_sector_pathway_a_probe.py` present A1 as Conditional and zero-fit, with
  `selection_status: uniquely_selected_by_structural_laws_zero_fit` and one reason against each other
  pathway. The same day, commit `8eefcb1f8` added
  `QOU.Nuclear.CottinghamDipoleAndThresholdObstruction` (`bare_qcd_isospin_lower_bound`).

## 2. Dates

| Item | First commit (GitHub API, path history) |
|---|---|
| The five pathways and their scores | 2026-12-09, `438997c4c` |
| Every reason against A2, A3, B1, B2 (Lean and producer) | 2026-12-24, `8eefcb1f8` and `0fa36e38d` |

The 2026-12-09 producer and its Lean module (`CottinghamInelasticAndBreitDarwin.lean`) contain none of the
reasons: a search for "Sachs", "radius lock", "lower bound", "4 m_e", "obstruction" and "eliminat" finds
nothing bearing on them. Local history is shallow, so the dates are the first commit of each file as the
API lists it, not a `git log -S` on each phrase.

**All four reasons were written fifteen days after the pathways were scored, and seven days after the rows
were relabelled Selected.**

## 3. The reasons, one by one

### A2: "violates the Sachs dipole radius lock"

- **Lean:** `sachs_dipole_radius_reeb_lock`, `foldy_darwin_reeb_denom_forced`,
  `pathwayA2_4compton_radius_mismatch_identity`, `pathwayA2_4compton_radius_inconsistency`
  (`NPTwoSectorPathwayA.lean`, lines 375 to 418). No axiom, no `sorry`.
- **Statement:** from the two hypotheses `Λ_D ^ 2 * r_p_sq = 12` (the dipole form-factor radius) and
  `q * Λ_D = m_p` (the "Reeb anchor"), the recoil denominator is `96 * q ^ 2`; and `128 ≠ 96 q²` unless
  `3 q² = 4`.
- **Uses the measured split?** No.
- **Independent?** No. The second hypothesis, `q * Λ_D = m_p`, is the choice that defines A1. A2 is the
  pathway that takes the other radius (four Compton lengths, denominator 128). The theorem shows that A2
  disagrees with A1's premise; it does not show that A1's premise is the right one. Assume the four-Compton
  radius instead and the same algebra makes A1 the inconsistent one. A pathway with the four-Compton radius
  in both places was not computed.
- **Verdict: not independent (circular), and later.**

### A3: "double-counts the magnetic Cottingham term"

- **Lean:** `pathwayA3_overshoot_obstruction` (line 452).
- **Statement:** `dm_DGG < dm_FD_Reeb → dm_static + dm_DGG < dm_static + dm_FD_Reeb`. That is: A3 gives a
  smaller number than A1.
- **Uses the measured split?** The theorem does not. Its docstring states the reason by the two errors
  against measurement ("`-7.21 keV` vs `+0.035 keV`"), and "overshoot" has no meaning except relative to
  the target.
- **Independent?** The claim that the quadrupole hyperfine term is already contained in the Walker–Loud
  integral is asserted in prose in the witness. No Lean statement and no computation shows it.
- **Verdict: not established. The Lean is not an obstruction; the double-counting claim is unproved, and
  later.**

### B1 and B2: "fails the lower bound of four electron masses and gives $m_n < m_p$"

- **Lean:** `pathwayB_cottingham_incompatibility` (line 443) and `bare_qcd_isospin_lower_bound`
  (`CottinghamDipoleAndThresholdObstruction.lean`, line 156); `typeB_strictly_dominates_borromean` (line 175).
- **Statements:** (i) `dm_Bor < abs_dm_EM → dm_Bor - abs_dm_EM < 0`. (ii) `5 * m_e < 2 * dm_net →
  3 * m_e < 2 * dm_EM → 4 * m_e < dm_QCD`. (iii) the Type-B strong term exceeds the Borromean one for
  every `q > 1` (a proved inequality between two model expressions).
- **Uses the measured split?** Yes. In (ii) the hypothesis `5 * m_e < 2 * dm_net` is the measured
  $m_n - m_p > 2.5\,m_e$ (the docstring writes it "`W₀ > 2.5`"), so the "four electron masses" threshold is
  derived from the measured split. In (i) the conclusion is used through the sign of $m_n - m_p$.
- **A second problem.** Statement (i) is evaluated for the Borromean strong term with the Walker–Loud
  electromagnetic term (`dm_bor_plus_WL_cottingham_MeV = -0.045`). That is not the pathway that was scored
  on 2026-12-09: B1 and B2 as scored give $m_n - m_p = +1.2912$ and $+1.2904$ MeV, positive, 2.1 and 2.9 keV
  low. The reason rules out a different combination from the one it is said to eliminate.
- **Note on the sign.** The owner's ruling of 2026-12-11 allows a sign to be tied to a yes/no observation
  (the neutron decays). That would cover the sign in (i) if (i) were about the scored pathway; it does not
  cover the threshold in (ii), which uses the size of the split.
- **Verdict: not independent (a hypothesis is the measured split; and the pathway ruled out is not the
  scored one), and later.**

## 4. Would the same reasons, applied evenly, rule out A1?

- The A2 reason is a consistency requirement between two radii. A1 satisfies it by taking the Reeb anchor in
  both places; a four-Compton pathway would satisfy it equally. It cannot choose between them.
- The A3 reason, as proved, says only "lower than A1"; it cannot apply to A1.
- The B reason needs the measured split as input. With that input any pathway far enough from the
  measurement fails, which is selection by closeness.
- A1's own premises are not derived: the anchor `q * Λ_D = m_p` is a hypothesis of every theorem that uses
  it, and the row is stated as conditional on `conj:cottingham-np-split` and
  `ident:type-b-higgs-pole-split`.

## 5. Summary

| Pathway | Reason given | Proved in Lean? | Uses the measured split? | Written before the scores? | Verdict |
|---|---|---|---|---|---|
| A2 | Sachs radius lock | yes, but assuming A1's anchor | no | no (15 days after) | not independent: circular |
| A3 | double counting | no (only "lower than A1") | docstring yes, theorem no | no | not established |
| B1, B2 | four-electron-mass bound; sign | yes, with the measured split as a hypothesis | yes | no | not independent; and not the scored pathway |

None of the four is "independent and earlier". On this evidence A1 remains the closest of five computed
pathways, with reasons for dropping the other four supplied afterwards; under the owner's rule of
2026-12-10 ("one selected ingredient makes the estimate selected") and the label of 2026-12-17 the rows
would read Selected, not Conditional. The label is the owner's decision.

## 6. Limits

- Dates are first commits of the files, from the API. A reason could in principle have been written
  earlier elsewhere (a note, a pull-request discussion); the search of the 2026-12-09 files and of
  `docs/coordination/owner-rulings.md` found none.
- The Lean statements were read, not rebuilt.
- Whether the quadrupole hyperfine term is in fact contained in the Walker–Loud integral (the A3 claim) was
  not worked out; only that it is not shown.

## 7. Literature

No literature search was run: this is a check of the repository's own record. The external formulas
involved (the Cottingham formula, the Walker–Loud subtraction, the Foldy–Darwin term, the dipole form
factor) are imported; the A1 rows are candidates for the status word External formula on that ground too,
which this check did not examine.

## 8. Owner answer, 2026-12-31

On this check the owner tapped, verbatim: *"A Selected, with a way back (Recommended)"*. Applied in the same
pull request: the two section-3 Pathway A1 rows (the split and the free-neutron decay energy), their two
Key-results lines and section 5.1 row 4 read Selected; the witness field `selection_status` is corrected at
its producer and the witness re-run (values unchanged); no number moved. The way back is tracked as
`qou-ef87`: derive the anchor `q * Λ_D = m_p`, and prove or drop the double-counting claim against A3; the
label is reopened only if both are proved without the measured split.

Not changed: rows that take Pathway A1 as an input (the unified free-neutron lifetime, the primordial helium
fraction, the reactor threshold). Under the rule "one selected ingredient makes the estimate selected" they
would follow; that is left for the owner.
