# Proposed scope note for the beta-decay accuracy table (Table 3.4b), for owner accept or reject

Status: PROPOSAL ONLY. Nothing in ACCURACY.md, its generator or any witness changes in this PR. Accepting means one small follow-up edit to the generator (`scripts/generate-accuracy-scorecard.py`, the Table 3.4b assessment paragraph) adding the footnote below; rejecting means closing this PR.

## Wording (footnote under Table 3.4b, headline numbers unchanged)
"Parents that AME2020 lists as unbound or weakly bound against neutron emission (one-neutron separation energy below 2 MeV: 41 of the 1,009 transitions, 12 of them unbound), or with a mass-excess uncertainty above 100 keV (81 transitions), are 99 of the 1,009 transitions (9.8 %) and carry 27.7 % of the squared Q error. They are listed in the witness `computations/probes/beta_scope_drip_line/beta-scope-drip-line.witness.json`. Excluding them moves the median signed error only from -6.09 to -5.72 MeV and leaves the correlation of the error with |N-Z|/A at -0.57 (from -0.63), so the accuracy of the table is not an artefact of the neutron-rich edge; the headline median is computed over all 1,009 transitions."

## Evidence
- Probe, preregistration (committed before the run, ee9be74) and result: PR 13772, `computations/probes/beta_scope_drip_line/`, result commit 9aede6b. Predictions C1 and C2 confirmed (the five worst cases 20B, 29F, 28F, 15Be, 13Be are all in the flagged set; enrichment 2.82); C3 and C4 falsified (excluding the set does not explain the error).
- The table already requires measured parents, so no AME extrapolated ("#") value enters (flag F1 = 0).
- This note is a scope statement, not a model change and not an exclusion.

## Choices for the owner (default if no answer: nothing changes)
1. Accept as a footnote (recommended; judgement, not a finding: it costs one generator edit and moves no number).
2. Accept as a separate column listing the flagged set (costs a table layout change in the generator and the scorecard check).
3. Reject (the table stays as is; the tail is documented only in PR 13772).
