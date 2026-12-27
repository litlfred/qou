import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tangent-torsor-lift",
  title: "Proof that torsors lift to the tangent group and that averaging makes the lift unique",
  uses: ["prop:tangent-torsor-lift"],
});
