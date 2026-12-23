import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:wenzl-bridge-jimbo-model",
  title: "The Wenzl bridge for the Jimbo model $V = K^d$: the Markov trace is unique and equals the Wenzl trace",
  lean: {
    ref: "qou:QOU.MassTheory.WenzlBridgeJimboModel.wenzl_bridge_jimbo_model",
  },
  proofs: ["prf:wenzl-bridge-jimbo-model"],
  cites: ["jimbo1986", "wenzl1988"],
  tags: ["wenzl-bridge", "markov-trace", "uniqueness", "schur-weyl-duality", "jimbo-r-matrix"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-19",
      body: "Split out of conj:wenzl-bridge-applicability-qou on the owner's card of 2026-12-19 (bean qou-11n7): this is the part that is proved, for the concrete Jimbo model. The identification of an arbitrary aether's fibre-functor trace with the Jimbo trace stays in the conjecture.",
    },
  ],
});
