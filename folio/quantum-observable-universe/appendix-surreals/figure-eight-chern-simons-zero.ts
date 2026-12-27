import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:figure-eight-chern-simons-zero",
  title: "The Chern–Simons invariant of the figure-eight knot is zero",
  lean: { ref: "qou:QOU.HyperbolicVolume.Neumann.figureEight_chernSimons", validation: "not_checked" },
  proofs: ["prf:figure-eight-chern-simons-zero"],
  uses: ["thm:figure-eight-complement", "prop:chern-simons-exact-constant", "prop:chern-simons-orientation"],
  tags: ["figure-eight", "chern-simons", "ideal-tetrahedron"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Proved in Lean with no hypothesis left (bean qou-f8cs): every value that a special singular frame field gives for Riley's group is an integer multiple of $\\pi^2$. This replaces the citation of Neumann's computed value." },
  ],
});
