import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wenzl-bridge-jimbo-model",
  of: "prop:wenzl-bridge-jimbo-model",
  title: "Proof of the Wenzl bridge for the Jimbo model",
  uses: ["prop:wenzl-bridge-jimbo-model"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: In Lean, Part 1 is `JimboGL.jimboMarkov`, Part 2 is `SeminormalRep.eq_wenzlWtrace_of_markov` (through `markovTrace_unique`), and Part 3 is `JimboGL.jimboTrace_eq_wenzl`. They are assembled in `wenzl_bridge_jimbo_model`." },
  ],
});
