import { proof } from "../../schema/builders";

export default proof({
  label: "prf:psd-trace-orthogonality",
  of: "prop:psd-trace-orthogonality",
  title: "Proof that no block of a nuclear braid is both trace-dominant and PSD-dominant",
  uses: ["prop:psd-trace-orthogonality", "def:dominant-blocks", "meqou-foundations:prop:murphy-basis"],
  lean: { ref: "qou:QOU.MassTheory.NucleusTraceOrthogonality.nucleus_traceOrthogonal", validation: "leanok" },
  cites: ["mathas1999"],
});
