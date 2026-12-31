import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:skew-primitive-coproduct-braid-commutation",
  title: "Skew-primitive coproducts commute with braid generators on any number of strands",
  proofs: ["prf:skew-primitive-coproduct-braid-commutation"],
  uses: ["prop:quantum-schur-weyl-duality"],
  lean: {
    ref: "qou:QOU.StandardModel.BraidedColour.sig_comm_skewPow",
  },
  cites: ["jimbo1986", "kassel1995"],
  tags: ["braided-monoidal", "skew-primitive", "schur-weyl"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body:
        "Pulled up to Volume 0 under bean qou-axp1 (Tranche A2) from Annex C prop:skew-primitive-braid-commutation. Proved sorry-free in QOU/StandardModel/ColourBridge.lean:1034 (sig_comm_skewPow, sig_comm_skewPow_braided).",
    },
  ],
});
