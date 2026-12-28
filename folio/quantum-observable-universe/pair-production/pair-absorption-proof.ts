import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pair-absorption",
  title: "Proof that the diagram is one closed strand",
  uses: ["prop:pair-absorption", "prop:pair-carries-product"],
});
