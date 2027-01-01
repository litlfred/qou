import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:chern-simons-orientation",
  title: "The Chern–Simons invariant changes sign with the orientation",
  lean: { ref: "qou:QOU.HyperbolicVolume.Neumann.chern_simons_orientation", validation: "leanok" },
  proofs: ["prf:chern-simons-orientation"],
  uses: ["meqou-geometry-and-mass:prop:hyperbolic-cs-orientation-sign", "thm:complex-volume-rogers", "def:special-singular-frame-field", "thm:chern-simons-exists"],
  cites: ["mostow1968", "prasad1973"],
  tags: ["hyperbolic-volume", "chern-simons", "chirality"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Proved in Lean with no hypothesis left (bean qou-csor). Item 1: `IsComplexVolume.mirror`, `IsComplexVolume.translate`. Item 2: `IsChernSimons.exists_add_eq`. Item 3: `IsChernSimons.amphichiral`." },
  ],
});
