import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:division",
  title: "Theorem 3.1.2",
  lean: { ref: "ugb:UGB.UnitalGroebner.NormalFormsRing.theorem2_unital", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-12-04", body: "Lean: `UGB.UnitalGroebner.MainTheorem.theorem2_free` (ugb package, sorry-free) proves 1 and 2 with the divisibility reading of erratum E3.3, for $A = k\\langle G\\rangle$ the free algebra and a unital system whose S-polynomials reduce to zero (the condition of Theorem 3.1.3). An arbitrary $A$ with an admissible system is not covered. Superseded 2026-12-22 by the next note." },
    { kind: "status", date: "2026-12-22", body: "Lean: `UGB.UnitalGroebner.NormalFormsRing.theorem2_unital` proves 1 and 2 for any algebra $A$ that is free over a nontrivial commutative ring on a basis indexed by a well-ordered set, and any unital Gröbner basis $G$. $\\tilde O(G)$ is spanned by the basis elements that are the leading monomial of no element of $I$, equivalently of no nonzero $u\\cdot g\\cdot v$ (`tildeIndex_eq_normalIdx`). This is the divisibility reading of erratum E3.3, with $\\mathrm{LM}(u\\cdot g\\cdot v)$ in place of $u\\cdot\\mathrm{LM}(g)\\cdot v$; the two agree when no product of basis elements vanishes." },
  ],
  tags: ["groebner-shirshov", "normal-forms", "freeness"],
  uses: ["def:admissible-system"],
  provedIn: { cite: "leitnerpawloski2004", locator: "§2, Thm. 2" },
  cites: ["leitner2005", "leitnerpawloski2004"],
});
