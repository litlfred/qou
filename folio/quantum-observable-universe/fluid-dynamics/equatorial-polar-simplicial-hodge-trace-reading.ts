import { remark } from "../../schema/builders";

export default remark({
  label: "rem:equatorial-polar-simplicial-hodge-trace-reading",
  title: "The face-incidence counts of item 2 as traces of combinatorial Hodge Laplacians",
  interprets: "thm:equatorial-polar-kinetic-and-simplicial-hodge",
  uses: ["thm:equatorial-polar-kinetic-and-simplicial-hodge"],
  cites: ["eckmann1944", "horak-jost2013"],
  tags: ["simplicial-hodge", "fluid-dynamics"],
  lean: { ref: "qou:MathlibExt.SimplicialHodgeLaplacian.trace_laplacian_succ" },
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: The trace identities are cited here and are not part of the Lean formalisation, which proves the linear identities under the incidence relations only." },
    {
      kind: "status",
      date: "2026-12-22",
      body: "Formalised (bean qou-hd2t). The Lean module `MathlibExt.SimplicialHodgeLaplacian` defines the signed coboundary of a finite simplicial complex over any commutative ring, proves $\\delta\\delta = 0$ and the adjointness of the codifferential, and computes the diagonal entries (`laplacian_zero_diagonal`, `laplacian_succ_diagonal`) and the traces (`trace_laplacian_zero`, `trace_laplacian_succ`, with $3F + 4N_\\alpha$ and the hollow $3F$ as cases). This supersedes the 2026-12-18 note.",
    },
    {
      kind: "status",
      date: "2026-12-18",
      body: "Cited reading, not formalised. Item 2 of the theorem proves only the linear face-incidence identities (`simplicial_hodge_general_face_grading`, `simplicial_hodge2_glued_tetrahedral_trace`); the trace statements below are the standard diagonal-entry count of the combinatorial Laplacian with unit weights (Eckmann 1944; Horak and Jost 2013) and are not in the Lean. Formalisation tracked by bean qou-hd2t.",
    },
  ],
});
