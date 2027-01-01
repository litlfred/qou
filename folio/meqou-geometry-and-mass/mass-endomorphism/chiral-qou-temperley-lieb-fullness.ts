import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:chiral-qou-temperley-lieb-fullness",
  renamedFrom: ["prop:wenzl-bridge-applicability-qou", "conj:wenzl-bridge-applicability-qou"],
  title: "Temperley--Lieb fullness, Hecke action, and unique Markov trace for chiral QOUs",
  lean: {
    ref: "qou:QOU.MassTheory.WenzlBridgeAether.wenzl_bridge_aether",
    validation: "leanok",
  },
  uses: ["meqou-foundations:def:quantum-observable-universe", "meqou-foundations:thm:crossing-from-loop-value", "meqou-foundations:prop:weight-model", "meqou-foundations:thm:comodule-universe", "meqou-foundations:thm:universe-with-given-loop-value"],
  proofs: ["prf:chiral-qou-temperley-lieb-fullness"],
  cites: ["wenzl1988", "kauffman1987", "jones1987"],
  tags: ["temperley-lieb", "wenzl-bridge", "markov-trace", "qou-axioms"],
});
