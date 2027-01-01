import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-universe-exists",
  title: "Proof of existence of quantum universes",
  uses: [
    "prop:quantum-universe-exists",
    "def:quantum-universe",
    "def:universal-frame",
    "prop:component-vacuum-sheaf",
  ],
});
