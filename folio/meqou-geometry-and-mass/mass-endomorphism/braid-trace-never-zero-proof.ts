import { proof } from "../../schema/builders";

export default proof({
  label: "prf:braid-trace-never-zero",
  title: "Proof that the trace and the mass of a braid are never zero",
  uses: ["prop:braid-trace-never-zero", "def:mass-identity"],
  lean: { ref: "qou:QOU.Torsion.BraidTraceNeverZero.braid_trace_never_zero_every_item" },
});
