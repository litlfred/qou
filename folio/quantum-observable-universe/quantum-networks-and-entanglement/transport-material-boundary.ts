import { remark } from "../../schema/builders";

export default remark({
  label: "rem:transport-material-boundary",
  interprets: "prop:incoherent-transmission-composition",
  title: "Where transport stops being universal",
  uses: ["prop:incoherent-transmission-composition", "rem:incoherent-transmission-premise"],
  cites: ["beenakker1997", "savrasov1996", "ponce2016", "giustino2017", "willand2013", "trachenko2020", "giannozzi2009"],
  tags: ["transmission", "landauer", "material-boundary", "cited-premise"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-13",
      body:
        "Owner card 2026-12-13 16:56Z, \"Remark only\": the material inputs are stated as a boundary, not derived. Probe result in Lean: MathlibExt/Electrical/IncoherentTransmission.lean (probe_eq_incoh_half). Audit docs/audits/2026-12-13-metallic-conductance-draft-review.md §9–§10.",
    },
  ],
});
