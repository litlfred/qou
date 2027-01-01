import { remark } from "../../schema/builders";

export default remark({
  label: "rem:incoherent-transmission-premise",
  interprets: "prop:incoherent-transmission-composition",
  title: "Incoherent composition is a physical premise",
  uses: ["prop:incoherent-transmission-composition"],
  cites: ["landauer1970", "buttiker1986-series", "datta1995"],
  tags: ["transmission", "landauer", "cited-premise"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-13",
      body:
        "The premise is cited, not derived. The corpus has no mechanism that randomises the phase between scatterers (audit 2026-12-13 §5, row D5). The factor 4/3 in λ = (4/3) v_F τ is proved separately under an isotropy premise: QOU/Transcendental/Electrical/FluxAverage.lean (drude_landauer_factor).",
    },
  ],
});
