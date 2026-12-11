import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lagrange-resolvent-transform",
  of: "prop:lagrange-resolvent-transform",
  title: "Proof of the diagonal action and the n = 5 power-sum constraints",
  uses: ["prop:lagrange-resolvent-transform"],
  lean: { ref: "qou:BraidKnotOctonion.lagrange_resolvent_transform" },
});
