import { proof } from "../../schema/builders";

export default proof({
  label: "prf:beta-stability",
  title: "Proof of the beta-stability line",
  uses: ["prop:beta-stability", "def:skein-binding-lagrangian"],
});
