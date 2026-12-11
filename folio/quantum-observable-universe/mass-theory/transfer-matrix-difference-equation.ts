import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:transfer-matrix-difference-equation",
  title: "A transfer matrix solves a second-order linear difference equation",
  lean: { ref: "qou:QOU.TransferMatrixLie.transfer_pow_recurrence" },
  uses: ["def:transfer-matrix-operator"],
  cites: ["iwahori1964"],
  tags: ["transfer-matrix", "hecke-algebra", "difference-equation", "cayley-hamilton"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-28",
      body: "Owner card choice 2026-11-28 21:43Z, *\"Everything, plus Baxterised R(u)\"* (thread \"Relate transfer matrices to Lie algebra and photon\"; review doc https://claude.ai/artifact/Uq287qia8aKztLdtfhaWsj). Lean: `QOU.TransferMatrixLie.transfer_sq`, `transfer_pow_recurrence` (sorry-free, lean-direct exit 0), over any commutative ring. The closed form for $c = 1$, $d = 0$ was checked symbolically for $n \\le 7$ and is not in Lean.",
    },
  ],
});
