import { proof } from "../../schema/builders";

export default proof({
  label: "prf:casimir-quadratic-one-more-strand",
  of: "prop:casimir-quadratic-one-more-strand",
  title: "Proof: The quadratic equation of the Casimir when a strand is added",
  uses: ["prop:casimir-quadratic-one-more-strand"],
  lean: { ref: "qou:QOU.Nuclear.JimboEveryN.tensorV_cas_quadratic" },
});
