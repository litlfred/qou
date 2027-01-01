import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:weak-equiv-invariance",
  label: "rem:weak-equiv-gns-vectors",
  title: "GNS vectors across brane levels",
  uses: ["prop:weak-equiv-invariance", "prop:vacuum-state"],
  authorNotes: [
    { kind: "refined-framing", date: "2026-12-27", body: "The closing claim that the GNS data seen from two levels would agree is withdrawn (owner card 2026-12-27): descent is not multiplicative, so only values of single observables agree." },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Moved from the statement of prop:weak-equiv-invariance (owner standing rule 2026-12-11, rule 3: an unproved trailing claim becomes a remark). The GNS construction needs the vacuum state to be positive, which prop:vacuum-state does not establish.",
    },
  ],
  tags: ["vacuum-state", "gns", "weak-equivalence"],
});
