import { prose } from "../../schema/builders";

export default prose({
  label: "prose:juno-ordering-and-mass-triad",
  title: "Reactor neutrino mass ordering, sub-percent solar mixing, and the neutrino mass triad",
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-26",
      body: "Lean anchors: QOU.StandardModel.F3BringDoubletMeanSelection and QOU.StandardModel.F3F6NeutrinoMassScaleTriadBridge. Witnesses: computations/standard_model/f3-bring-doublet-mean-selection.witness.json and computations/standard_model/f3-f6-neutrino-mass-scale-triad.witness.json (fitted_parameters = 0, selected = none).",
    },
    {
      kind: "status",
      date: "2026-12-29",
      body: "Owner card 2026-12-29 17:11Z ('Fix all the page errors', card cmsg_01CLiYvjTLE97k3bqmy2GDQMR7vZA3jxWC9KYfwW3b8xSy, bean qou-nurv): 16 tanh^2(ln q0) is m2/m3 and the splitting ratio is its square; normal ordering relabelled as assumed; JUNO comparison added from computations/standard_model/neutrino-juno-comparison.witness.json.",
    },
    {
      kind: "status",
      date: "2026-12-30",
      body: "Integrated PR #21867 (QOU.StandardModel.NeutrinoMSWDuneHyperKAndJunoBridge; witness computations/standard_model/neutrino-msw-dune-hyperk-juno.witness.json): JUNO effective dm2_ee identity and exact linear-cancellation O(Delta_21^3) normal-vs-inverted ordering phase discriminator.",
    },
    {
      kind: "status",
      date: "2027-01-01",
      body: "Bean qou-nurv: added the sentence on the two versions of the seesaw scale (43.56 meV and 40.61 meV with running), both excluded. Values from the f3-f6-neutrino-mass-scale-triad and neutrino-juno-comparison witnesses.",
    },
    {
      kind: "status",
      date: "2027-01-02",
      body: "Owner card tap by Carl 2027-01-02 16:20:40Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMBdByyRgJugfkiWMmNmpxPr), verbatim option \"Name it free, show both\" on \"The neutrino octant sign is proved free; how should the pages read?\" (consequence: \"Both octant branches stay; pages say the sign is proved free and not a convention. No number moves.\"). The page now says the octant sign epsilon_23 is free (Lean QOU.StandardModel.NeutrinoOctantSign.octant_free) and not a sign convention (stepInv23_trimaximal); the framing k_e was still chosen by the reactor angle. Audit docs/audits/2027-01-02-neutrino-octant-sign.md. No number changed.",
    },
    {
      kind: "status",
      date: "2027-01-02",
      body: "Owner card tap by Carl 2027-01-02 16:52:48Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMSF6em6eRMW7FkMma5dnnDX), verbatim option \"PR: Lean, note, and show all 12\": the charged-lepton framing and the multiple of the second step are free (Lean QOU.StandardModel.NeutrinoFramingFree), so the page shows all twelve versions with |k| <= 1 and no longer two picked by the reactor angle. Table from computations/standard_model/neutrino-framing-versions.witness.json. Audit docs/audits/2027-01-02-neutrino-framing-choice.md.",
    },
    {
      kind: "status",
      date: "2027-01-02",
      body: "The seesaw exponent 14 is named as one of eight versions. Table: computations/standard_model/every-version-quark-seesaw-kaon.witness.json. Note: docs/audits/2027-01-02-every-version-quark-seesaw-kaon.md.",
    },
  ],
});
