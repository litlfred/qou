import { definition } from "../../schema/builders";

export default definition({
  label: "def:formal-group-law",
  title: "Definition 4.1.1 (Formal group laws)",
  lean: { ref: "qou:QOU.FormalGroups.FormalGroupLaw", validation: "not_checked" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean: `QOU.FormalGroups.FormalGroupLaw R ι` (qou package, `QOU/LiftingDescent/FormalGroupLaw.lean`) is 4.1.1.1 over a commutative ring, with the condition (a) stated as $F(x,0) = x = F(0,x)$, which is equivalent; `FormalGroupLaw.IsComm` is 4.1.1.2. Morphisms (4.1.1.3) and inverses (4.1.1.5) are not formalised. Existing declarations, not re-checked in this session." },
  ],
  tags: ["formal-group-law", "commutative", "inverse"],
  uses: [],
  cites: ["leitner2005", "hazewinkel1978", "dieudonne1973"],
});
