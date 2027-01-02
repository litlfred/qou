import { proof } from "../../schema/builders";

export default proof({
  label: "prf:braid-trace-never-zero",
  title: "Proof that the trace and the mass of a braid are never zero",
  uses: ["prop:braid-trace-never-zero", "def:mass-identity"],
});
