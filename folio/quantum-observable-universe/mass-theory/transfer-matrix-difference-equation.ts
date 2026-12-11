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
      date: "2026-11-28",
      body: "Owner card choice 2026-11-28 21:43Z, *\"Everything, plus Baxterised R(u)\"* (thread \"Relate transfer matrices to Lie algebra and photon\"; review doc https://claude.ai/artifact/Uq287qia8aKztLdtfhaWsj). Lean: `QOU.TransferMatrixLie.transfer_sq`, `transfer_pow_recurrence` (sorry-free, lean-direct exit 0), over any commutative ring. The closed form for $c = 1$, $d = 0$ was checked symbolically for $n \\le 7$ and is not in Lean.",
    },
  ],
});
