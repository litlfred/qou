import { prose } from "../../schema/builders";

export default prose({
  label: "prose:dune-hyperk-octant-binary-pair",
  title: "Octant and CP phase for DUNE and Hyper-Kamiokande: twelve mixing versions",
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-26",
      body: "Lean anchors: QOU.StandardModel.F9F10BringDiscreteBitsAndOrientationLock and QOU.StandardModel.F10OctantLeptogenesisSymmetryBridge. Witness: computations/standard_model/f10-octant-leptogenesis-symmetry.witness.json (fitted_parameters = 0, selected = none).",
    },
    {
      kind: "status",
      date: "2026-12-30",
      body: "Integrated PR #21867 (QOU.StandardModel.NeutrinoMSWDuneHyperKAndJunoBridge; witness computations/standard_model/neutrino-msw-dune-hyperk-juno.witness.json): Naumov-Harrison-Scott & Toshev matter invariance, solar MSW upturn (pp -0.22 sigma, 7Be -0.017 sigma vs Borexino), Daya Bay (+0.31 sigma), and DUNE/Hyper-K CP asymmetry.",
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
  ],
});
