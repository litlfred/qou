import { definition } from "../../schema/builders";

export default definition({
  label: "def:q-local-system",
  defines: ["q-local-system"],
  lean: { ref: "qou:QOU.QLanglands.gaugeAction", validation: "leanok" },
  title: "$q$-Local system",
  uses: [
    "quantum-observable-universe:def:aether-parameter",
  ],
  cites: ["aganagic2018", "birkhoff1913", "vanderput-reversat2007"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-03",
      body: "Rewritten along route 2 (owner ruling 2026-12-03, issue #11010): q is the multiplicative difference parameter. The earlier definition, a functor on the fundamental groupoid with non-identity monodromy on contractible loops, was inconsistent, since a functor sends an identity morphism to an identity.",
    },
  ],
  tags: ["geometric-langlands", "local-system", "q-difference"],
});
