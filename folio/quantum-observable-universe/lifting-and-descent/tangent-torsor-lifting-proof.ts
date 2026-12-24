import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tangent-torsor-lifting",
  title: "Proof that torsors lift through the brane tower",
  uses: ["prop:tangent-torsor-lifting", "prop:jet-prolongation"],
});
