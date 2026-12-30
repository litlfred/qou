import { example } from "../../schema/builders";

export default example({
  label: "ex:braid-group-su2",
  title: "Braid group action on $\\mathbb{C}^2 \\otimes \\mathbb{C}^2$",
  lean: { ref: "qou:QOU.Braiding.SpinHalf.spin_half_braiding_every_item" },
  interprets: "def:braid-group",
  uses: ["ex:quantum-universe-su2", "def:braid-group"],
  tags: ["braid-group", "su2", "example"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elxv. Lean: BraidKnotOctonion/SpinHalfBraiding.lean, over every commutative ring with a unit q; the braiding, the action of the braid group and the splitting for every rank and number of strands. Corrected: the two mixed eigenvectors had q and q^-1 exchanged, and the splitting needs q + q^-1 to be a unit. In Lean the coefficients a, b on two strands are elements of the base ring." },
  ],
});
