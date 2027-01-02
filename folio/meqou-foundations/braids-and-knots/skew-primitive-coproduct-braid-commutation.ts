import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:skew-primitive-coproduct-braid-commutation",
  renamedFrom: ["prop:skew-primitive-braid-commutation"],
  title: "Skew-primitive coproducts commute with braid generators on any number of strands",
  proofs: ["prf:skew-primitive-coproduct-braid-commutation"],
  uses: ["prop:quantum-schur-weyl-duality"],
  lean: {
    ref: "qou:QOU.StandardModel.BraidedColour.skew_every_item",
  },
  cites: ["jimbo1986", "kassel1995"],
  tags: ["braided-monoidal", "skew-primitive", "schur-weyl"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.StandardModel.BraidedColour.skew_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21249." },
    {
      kind: "status",
      date: "2026-12-13",
      body: "Sorry-free (`QOU/StandardModel/ColourBridge.lean`, Part 4: `sig_comm_skewPow`, `sig_comm_skewPow_braided`; axioms propext, Quot.sound) in a general monoidal preadditive category.",
    },
  ],
});
