import { definition } from "../../schema/builders";

export default definition({
  label: "def:wz-carrier-fibre-surface-mass",
  renamedFrom: ["conj:wz-carrier-fibre-surface-mass"],
  title:
    "$W$ and $Z$ carrier masses on their fibre surfaces: $M_Z/M_W = (P_3/P_2)\\,([2]_q/2)^2$",
  lean: {
    ref: "qou:QOU.StandardModel.CarrierFibreSurfaceMassRatio.WZCarrierFibreSurfaceMass",
  },
  uses: [
    "meqou-standard-model:ident:electroweak-higgs-torus-link-triplet",
    "meqou-foundations:prop:two-strand-torus-conway-genus",
  ],
  cites: ["atiyah1988", "kassel2008", "turaev1994", "lickorish1997", "degrassi-gambino-giardino2015"],
  tags: [
    "appendix",
    "standard-model",
    "electroweak",
    "weinberg-angle",
    "torus-link",
    "tqft",
    "open-problem",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 09:25:30Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMMvR5Z5xhGg7PXwwnrQsrwy), verbatim option \"Cite the Lean, no number change\", on \"Three more premises are proved free; what should the pages say?\"; consequence, verbatim: \"W/Z fibre-surface notes say rules 1 and 3 are proved free over a model of S0 to S2; Higgs footnote cites the Plancherel freeness. Small math PR.\" Two sentences added after the framing-shift sentences. Lean: `QOU.StandardModel.EWChoicesOverSMModel` (`rule1_free_over_model`, `rule3_free_over_model`, with the model `sm_model` from `axioms_of_datum`; `wz_choice_over_model` pairs the framing shift with the same model). No number changed. Audit docs/audits/2027-01-02-ew-gaps-formalize.md." },
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 23:46:13Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMASpf5Ntq1S9mCq4bkbNwUz), option \"Name it free, show both\": the framing shift of rule 2 is free, proved independent of the axioms S0-S2 and of rules 1 and 3 (Lean `QOU.StandardModel.WZFibreSurfaceChoiceIndependence`: `wz_choice_independent`, `framed_cross`, `plancherelTwoP_cassini`). Two sentences added after the balancing paragraph. The accuracy row keeps 0.231250 shown; its footnote adds the leptons'-bit reading 0.17928, read from the kappa-hat witness (`twist_readings`). No number changed. Audit docs/audits/2027-01-01-wz-fibre-surface-choice.md." },
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card tap of 2027-01-01 19:55:52Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQM7i4tTQWFrcaxQJYDjdHaW8, option \"Yes, all twelve\"). Kind conjecture -> definition: the statement is a choice of the model. The Lean class is kept as the formal statement of the choice and has no instance. No number changed. The mass ratio is its proved consequence (`wz_mass_ratio`). The page now says that the ratio was found by comparison with the measured masses (docs/audits/2026-12-13-higgs-braided-properties.md, \"The data select k = 2\"). The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-sm-annex-eightfold/`." },
    { kind: "status", date: "2026-12-26", body: "Owner card 2026-12-26 21:11:39Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMR8MNVAxKWFx2Wd4wL9CAZV), option \"Yes, small math PR\": the balancing no-go is recorded. Balancing holds for every framing shift f of the two-strand carrier, so it cannot fix premise 2 (cable framing k+1); the spin-1 reading gives M_Z/M_W = q²D². Lean: `twist_channels_pow`, `symmetriser_eigen`, `wz_mass_ratio_spin_one`. Bean qou-3run." },
    { kind: "status", date: "2026-12-26", body: "Owner card 2026-12-26 16:37:47Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMTriVTzEKyyBhZf8hK81tAs), option \"Name premise, show both\": premise 2 is stated as the W/Z-only orientation bit (CarrierMirrorWord), one extra full twist under the symmetrising trace, opposite to the leptons' N5/N32 bit; the shared-bit reading (M_Z/M_W = (P2/P1)D², ŝ² = 0.17928) is shown beside 0.2312497. Lean: `mirror_reading_eq_twist`, `wz_mass_ratio_shared_bit`. Tracking bean qou-3run." },
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Lean support cited there: CarrierMassOnFibreSurface, StepFromHeckeTrace, MassLinear." },
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Owner card 2026-12-18 15:49:59Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMFkdFeDykJdmCo2PLX7YhGb), option \"Promote, record t28 negative\": the sin²θ_W(M_Z) MS-bar row (on-shell M_W/M_Z + full-SM κ̂) is Conditional on this block and on ident:electroweak-higgs-torus-link-triplet. Lean: `QOU/StandardModel/CarrierFibreSurfaceMassRatio.lean` — zero-instance classes `CarrierMassOnFibreSurface`, `StepFromHeckeTrace`, `MassLinear`, bundled as `WZCarrierFibreSurfaceMass`; proved over `[CommRing R]` (`0` `sorry`, no ℝ, no measured value): `wz_mass_ratio`, `wz_mass_ratio_laurent`, `hw_mass_ratio`, `hz_mass_ratio`, `mass_ratio_of_linear`, `fibre_weight_ratio`, `wzCarrierFibreSurfaceMass_consistent`. The sewing lemma that forces the raw Euler weight is in PR #15477 (unmerged) and is cited in prose, not imported. Tracking bean: to file (beans tooling not reachable from this session).",
    },
  ],
});
