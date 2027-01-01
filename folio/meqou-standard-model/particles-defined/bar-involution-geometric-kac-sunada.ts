import { remark } from "../../schema/builders";

export default remark({
  label: "rem:bar-involution-geometric-kac-sunada",
  interprets: "meqou-foundations:def:bar-involution",
  title: "Photon readouts under the bar-involution",
  lean: { ref: "qou:QOU.BarInvolutionVacuumRing.bar_fixed_coeff" },
  uses: [
    "meqou-foundations:def:bar-involution",
    "meqou-foundations:prop:q-integers-over-vacuum-ring",
    "cor:photon-response-hears-chirality",
  ],
  cites: ["kac1966", "sunada1985"],
  tags: ["bar-invariance", "kac-sunada", "isospectral", "vacuum-ring", "chirality"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-14",
      body: "Restated as two proved facts on owner card 2026-12-14 (\"Split into two proved facts\"; issue #14309). Lean: `QOU.BarInvolutionVacuumRing.bar_fixed_coeff`, `bar_symmetric_power`; `QOU.PhotonAudibilityRing.response_hears_bar`. The earlier text (orientation-averaging readings, \"the physical theory must hear the bar-symmetrised spectrum\", and the Fricke paragraph) is in fsh-guts at retired-blocks/braids-and-knots/2026-12-14/.",
    },
  ],
});
