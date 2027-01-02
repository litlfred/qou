import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:triangulation-states-euler",
  title: "The index of a triangulation is the Euler characteristic of its states",
  lean: { ref: "qou:QOU.QBeta.TetrahedronStates.triangulation_states" },
  proofs: ["prf:triangulation-states-euler"],
  uses: ["def:triangulation-index-states", "prop:tetrahedron-index-triality", "prop:tetrahedron-index-degree", "prop:figure-eight-index-stokes-entry"],
  cites: ["dimofte-gaiotto-gukov2013", "garoufalidis-gu-marino2023peacock", "garoufalidis-hodgson-rubinstein-segerman2015"],
  tags: ["tetrahedron-index", "euler-characteristic", "figure-eight", "stokes"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "New (owner card tap 2027-01-02 16:57:35Z, \"Yes, and keep shells open\", card cmsg_01CLiYvjTLE97k3bqmy2GDQMTELzqGBvJNypVAHimUfHuz; docs/audits/2027-01-02-definitions-for-shells-and-stokes.md). Lean, sorry-free: tet_low and tet_euler (a), glue_euler (b), pairs_finite and figureEight_euler (c). One web search found no differential on these states in the literature. No number changed." },
  ],
});
