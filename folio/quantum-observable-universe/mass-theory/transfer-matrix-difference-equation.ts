import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:transfer-matrix-difference-equation",
  title: "A transfer matrix solves a second-order linear difference equation",
  lean: { ref: "qou:QOU.TransferMatrixLie.transfer_matrix_difference_equation" },
  uses: ["def:transfer-matrix-operator"],
  cites: ["iwahori1964"],
  tags: ["transfer-matrix", "hecke-algebra", "difference-equation", "cayley-hamilton"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Lean: `QOU.TransferMatrixLie.transfer_matrix_difference_equation` (sibling `.lean`, over any commutative ring, no sorry) bundles `transfer_sq`, `transfer_pow_recurrence` and the root identities `transfer_char_roots`; the closed form for $T = \\sigma$ is `QOU.Conjectures.pow_eq_heckeCoeff` and `heckeCoeff_closed`.",
    },
  ],
});
