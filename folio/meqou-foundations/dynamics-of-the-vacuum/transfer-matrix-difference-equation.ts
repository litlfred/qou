import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:transfer-matrix-difference-equation",
  title: "A transfer matrix solves a second-order linear difference equation",
  lean: { ref: "qou:QOU.TransferMatrixLie.transfer_matrix_difference_equation" },
  uses: ["prop:hecke-relations-from-braiding"],
  cites: ["iwahori1964"],
  tags: ["transfer-matrix", "hecke-algebra", "difference-equation", "cayley-hamilton"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal-check names: \"The formal check is `QOU.TransferMatrixLie.transfer_matrix_difference_equation`, which bundles the quadratic, the recurrence and the root identities.\"" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"both facts are proved for any commutative ring in `QOU.Conjectures.pow_eq_heckeCoeff` and `QOU.Conjectures.heckeCoeff_closed`.\"" },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Lean: `QOU.TransferMatrixLie.transfer_matrix_difference_equation` (sibling `.lean`, over any commutative ring, no sorry) bundles `transfer_sq`, `transfer_pow_recurrence` and the root identities `transfer_char_roots`; the closed form for $T = \\sigma$ is `QOU.Conjectures.pow_eq_heckeCoeff` and `heckeCoeff_closed`.",
    },
  ],
});
