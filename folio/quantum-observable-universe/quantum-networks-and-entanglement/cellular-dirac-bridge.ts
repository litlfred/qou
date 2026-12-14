import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cellular-dirac-bridge",
  title: "The odd Dirac operator of a cell complex",
  tags: ["dirac", "laplacian", "hodge", "cell-complex", "graph", "electrical-network", "ring-level"],
  cites: ["eckmann1944", "lim2020", "kenyon2002"],
  lean: {
    ref: "qou:MathlibExt.Electrical.CellDiracBridge.cell_dirac_bridge",
    validation: "leanok",
  },
  uses: [
    "def:odd-dirac-operator",
    "thm:odd-dirac-square-laplacian",
    "def:electrical-network",
  ],
  proofs: ["prf:cellular-dirac-bridge"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-10",
      body:
        "Specialises the odd-Dirac theorem (MathlibExt/CategoryTheory/OddDirac.lean, re-exported at stage T2 by QOU/PreTranscription/T2OddDirac.lean) in Mathlib's matrix category Mat R and identifies the result with MathlibExt/Electrical/CellDiracDuality.lean (diracB, dirac_even_sq, dirac_odd_sq). Lean: MathlibExt/Electrical/CellDiracBridge.lean, sorry-free; axioms propext, Quot.sound and Classical.choice, the last from Mathlib's category instance on Mat R only.",
    },
  ],
});
