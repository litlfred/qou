import { definition } from "../../schema/builders";

export default definition({
  label: "def:triangulation-index-states",
  title: "The states of a triangulation",
  uses: ["prop:tetrahedron-index-triality", "prop:tetrahedron-index-degree"],
  cites: ["dimofte-gaiotto-gukov2013", "garoufalidis-hodgson-rubinstein-segerman2015"],
  tags: ["tetrahedron-index", "euler-characteristic", "graded-space"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "New (owner card tap 2027-01-02 16:57:35Z, \"Yes, and keep shells open\", card cmsg_01CLiYvjTLE97k3bqmy2GDQMTELzqGBvJNypVAHimUfHuz; docs/audits/2027-01-02-definitions-for-shells-and-stokes.md). Lean: QOU.QBeta.TetrahedronStates.tet (one tetrahedron), glue (any number), figureEight. No number changed." },
  ],
});
