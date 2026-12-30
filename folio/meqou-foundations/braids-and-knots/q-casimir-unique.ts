import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Restated over a commutative ring under the exact condition that no q^{2n} − 1 is a zero divisor (owner ruling 2026-12-23: reprove field proofs over a commutative ring); QOU/LiftingDescent/UqSl2Casimir.lean, casimirType_unique, with the action on highest-weight vectors in casimirType_smul. The centre is prop:q-casimir-centre." },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Superseded 2026-12-23 (see the status note of that date). Narrowed to the consistent proved part (owner standing rule 2026-12-11: partly broken → keep the proved part). The earlier text said both that C_q is unique and that any two such elements differ by a scalar; the uniqueness under the eigenvalue prescription is the result, proved in QCasimirUnique.eq_paperCasimir_of_hwValue (and form_unique) over any field with q not a root of unity. The description of the centre and the scalar freedom of central elements without the prescription is cited in rem:q-casimir-normalisation, not proved here. Bean qou-n2un.",
    },
    {
      kind: "caveat",
      date: "2026-11-15",
      body:
        "A former axiom `QCasimir.unique_up_to_scalar` claimed every central element of an arbitrary ring is C_q plus a scalar; it was false " +
        "(counterexample (1,0) in R_q × R_q, kept as QCasimir.not_unique_up_to_scalar_unconstrained). Bean qou-n2un.",
    },
  ],
  label: "prop:q-casimir-unique",
  title: "Uniqueness of the $q$-Casimir element among Casimir-type elements",
  lean: { ref: "qou:QOU.UqSl2.casimirType_unique",
    validation: "not_checked",
  },
  uses: ["prop:q-casimir-exists"],
  proofs: ["prf:q-casimir-unique"],
  tags: ["uniqueness", "casimir", "central-element"],
});
