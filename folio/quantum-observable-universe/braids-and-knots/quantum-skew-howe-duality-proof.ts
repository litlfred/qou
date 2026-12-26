import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-skew-howe-duality",
  title: "Proof that colour shapes pair with transposed flavour shapes",
  uses: ["prop:quantum-skew-howe-duality", "prop:explicit-central-idempotent", "prop:hoefsmit-seminormal-form"],
});
