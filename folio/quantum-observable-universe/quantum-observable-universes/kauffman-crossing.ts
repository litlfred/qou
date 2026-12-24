import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:kauffman-crossing",
  title: "A crossing spanned by the identity and the cup-cap is the Kauffman crossing",
  proofs: ["prf:kauffman-crossing"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.kauffman_crossing",
    validation: "not_checked",
  },
  uses: ["def:snake-identity", "thm:vacuum-ring-sqrt-q", "thm:fundamental-object-simple"],
  cites: ["kauffman1987"],
  tags: ["fundamental-object", "braiding", "temperley-lieb", "loop-value"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Proved over any commutative ring. Lean: MathlibExt/QuantumSL2/KauffmanCrossing.lean. The coefficients of the identity in item 2 were found by a Groebner basis computation over the integers and are checked in kauffman_certificate. The hypothesis on the crossing is the conclusion of the Bridge A result over a domain (PR #18437).",
    },
  ],
});
