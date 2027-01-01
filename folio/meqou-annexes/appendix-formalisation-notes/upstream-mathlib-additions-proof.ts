import { proof } from "../../schema/builders";

export default proof({
  label: "prf:upstream-mathlib-additions",
  of: "prop:upstream-mathlib-additions",
  title: "Proof of the upstream Mathlib additions",
  uses: ["prop:upstream-mathlib-additions"],
});
