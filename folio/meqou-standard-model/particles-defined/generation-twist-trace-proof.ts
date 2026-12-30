import { proof } from "../../schema/builders";

export default proof({
  label: "prf:generation-twist-trace",
  title: "Proof of the generation-twist trace recurrence",
  of: "prop:generation-twist-trace",
  uses: ["prop:generation-twist-trace"],
  lean: { ref: "qou:QOU.MassTheory.GenerationTwistTrace.generation_twist_trace_every_item" },
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: they are not part of the Lean statement." },
  ],
});
