import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tannaka-krein-reconstruction",
  title:
    "Tannaka--Krein reconstruction of the quantum gauge group",
  cites: ["woronowicz1988", "deligne1990", "kassel1995"],
  tags: ["tannaka-krein", "reconstruction", "hopf-algebra", "fibre-functor"],
  proofs: ["prf:tannaka-krein-reconstruction"],
  lean: { ref: "qou:QOU.tannaka_krein_every_item",
    validation: "not_checked",
  },
  uses: ["prop:braiding-eigenvalue-extraction", "def:quantum-su2", "def:quantum-observable-universe", "def:tannaka-dual", "def:fundamental-object", "def:strand-degree", "prop:fundamental-strand-degree"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.tannaka_krein_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21237." },
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «([quantum SU(2)](#def:quantum-su2)); this is formalised separately.» | «That theorem is cited, its Lean statement pending, and its hypotheses»" },
  ],
});
