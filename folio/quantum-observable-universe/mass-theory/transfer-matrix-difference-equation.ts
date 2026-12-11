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
      body: "Lean ref repointed to the bundled `QOU.TransferMatrixLie.transfer_matrix_difference_equation` (sorry-free, any commutative ring), which adds the third sentence of the statement: `transfer_char_roots` (for a unit $q$, both $q$ and $-q^{-1}$ solve $s^2 = hs + 1$, and $cq + d$, $d - cq^{-1}$ have sum $ch + 2d$ and product $d^2 + cdh - c^2$), `transfer_char_value` (a character $\\sigma \\mapsto s$ sends $T$ to $cs + d$) and `transfer_char_root`. The closed form of $a_n$ after the proof is `QOU.Conjectures.heckeCoeff_closed` with `pow_eq_heckeCoeff` (`lean/QOU/Core/WeakSpectralCompleteness.lean`), in the cleared form $(q + q^{-1})a_n = q^n - (-q^{-1})^n$.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Lean: `QOU.TransferMatrixLie.transfer_matrix_difference_equation` (sibling `.lean`, over any commutative ring, no sorry) bundles `transfer_sq`, `transfer_pow_recurrence` and the root identities `transfer_char_roots`; the closed form for $T = \\sigma$ is `QOU.Conjectures.pow_eq_heckeCoeff` and `heckeCoeff_closed`.",
    },
  ],
});
