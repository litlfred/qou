import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:figure-eight-chern-simons-zero",
  title: "The Chern–Simons invariant of the figure-eight knot is zero",
  lean: { ref: "qou:QOU.HyperbolicVolume.Neumann.figureEight_exists_chernSimons", validation: "not_checked" },
  proofs: ["prf:figure-eight-chern-simons-zero"],
  uses: ["meqou-geometry-and-mass:prop:figure-eight-cs-vanishing", "meqou-geometry-and-mass:thm:figure-eight-complement", "thm:chern-simons-exists", "prop:chern-simons-exact-constant", "prop:chern-simons-orientation"],
  tags: ["figure-eight", "chern-simons", "ideal-tetrahedron"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Proved in Lean with no hypothesis left (beans qou-f8cs and qou-ffex): the invariant of Riley's group exists, and every value that a special singular frame field gives is an integer multiple of $\\pi^2$. This replaces the citation of Neumann's computed value." },
  ],
});
