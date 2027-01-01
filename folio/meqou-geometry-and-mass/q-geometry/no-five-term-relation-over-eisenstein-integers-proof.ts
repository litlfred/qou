import { proof } from "../../schema/builders";

export default proof({
  label: "prf:no-five-term-relation-over-eisenstein-integers",
  of: "prop:no-five-term-relation-over-eisenstein-integers",
  title: "Proof: No five-term relation over a ring that maps to the field with three elements",
  uses: ["prop:no-five-term-relation-over-eisenstein-integers", "cor:figure-eight-bloch-class"],
  lean: { ref: "qou:QOU.Archimedean.FigureEightUniversalClass.addOrderOf_gen_eq_zero" },
});
