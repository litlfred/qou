import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fundamental-object-simple-observable-quotient",
  of: "prop:fundamental-object-simple-observable-quotient",
  title: "Naturality of the braiding, cancellation of $q - q^{-1}$, and the cup–cap round trip",
  uses: [
    "prop:fundamental-object-simple-observable-quotient",
    "thm:braiding-naturality-simplicity-and-euler-divided-powers",
    "def:snake-identity",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.fundamental_object_simple_observable_quotient",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body: "Machine-checked item by item in `QOU/StandardModel/N68ChiralityTranscribedSimplicity.lean`.",
    },
  ],
});
