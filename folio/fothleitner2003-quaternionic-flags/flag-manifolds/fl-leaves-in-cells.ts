import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:fl-leaves-in-cells",
  title: "Conjecture (Proposition 5.6 of the source: tetraplectic leaves of $\\mathrm{Sp}(n)$)",
  tracking: ["qou-3saf"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Stated in the source as Proposition 5.6, whose proof rests on Lemma 5.5, false for n >= 3 (erratum E5.2). What is proved is in `rem:fl-leaves-in-cells-known`." },
  ],
  uses: ["def:fl-tetraplectic-leaf", "fl-bruhat-decomposition"],
  cites: ["fothleitner2003"],
});
