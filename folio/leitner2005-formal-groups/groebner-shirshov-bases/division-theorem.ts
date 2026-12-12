import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:division",
  title: "Theorem 3.1.2",
  lean: { ref: "ugb:UGB.UnitalGroebner.MainTheorem.theorem2_free", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-12-04", body: "Lean: `UGB.UnitalGroebner.MainTheorem.theorem2_free` (ugb package, sorry-free) proves 1 and 2 with the divisibility reading of erratum E3.3, for $A = k\\langle G\\rangle$ the free algebra and a unital system whose S-polynomials reduce to zero (the condition of Theorem 3.1.3). An arbitrary $A$ with an admissible system is not covered." },
  ],
  tags: ["groebner-shirshov", "normal-forms", "freeness"],
  uses: ["def:admissible-system"],
  tracking: ["qou-s7qb"],
  provedIn: { cite: "leitnerpawloski2004", locator: "§2, Thm. 2" },
  cites: ["leitner2005", "leitnerpawloski2004"],
});
