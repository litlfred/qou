import { proof } from "../../schema/builders";

export default proof({
  label: "prf:crossing-changes-on-two-strand-ladder",
  of: "prop:crossing-changes-on-two-strand-ladder",
  title: "Proof: Crossing changes along the two-strand torus ladder",
  uses: ["prop:crossing-changes-on-two-strand-ladder"],
  lean: { ref: "qou:QOU.EightfoldWay.Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting.torusKnotBraid_unknots_in_g_steps" },
});
