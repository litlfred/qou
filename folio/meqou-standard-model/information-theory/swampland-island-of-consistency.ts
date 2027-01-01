import { remark } from "../../schema/builders";

export default remark({
  label: "rem:swampland-island-of-consistency",
  title: "Swampland correspondence: Bring rigidity and the island of consistency",
  interprets: "meqou-geometry-and-mass:lem:brings-euler-characteristic",
  uses: ["meqou-geometry-and-mass:lem:brings-euler-characteristic", "meqou-foundations:def:brings-surface", "meqou-geometry-and-mass:thm:descartes", "meqou-geometry-and-mass:rem:brings-is-qou-passage"],
  tags: [
    "swampland",
    "island-of-consistency",
    "mostow-rigidity",
    "brings-surface",
    "weak-gravity-conjecture",
    "external-program",
  ],
  cites: ["vafa2005", "arkani-hamed2007", "mostow1968", "prasad1973"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The derivation of $\\chi_{\\mathrm{eu}}(M_0) = -6$ is Lean-checked." },
  ],
});
