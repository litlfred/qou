import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-canonical-ring-serre-duality",
  title: "Proof of the canonical ring and Serre duality of Bring's curve",
  uses: ["prop:bring-canonical-ring-serre-duality", "prop:aether-classical-limit-canonical-ring"],
});
