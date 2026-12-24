import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:division",
  title: "Theorem 3.1.2",
  lean: { ref: "ugb:UGB.UnitalGroebner.NormalFormsRing.isCompl_of_isUnital_of_isGroebnerBasis", validation: "leanok" },
  proofs: ["prf:division"],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "Proved here instead of cited: prf:division is the written version of `isCompl_of_isUnital_of_isGroebnerBasis` and `quotientBasis`. Issue #18683." },
    { kind: "status", date: "2026-12-22", body: "`lean.ref` now points at the general theorem, already in the ugb package: `UGB.UnitalGroebner.NormalFormsRing.isCompl_of_isUnital_of_isGroebnerBasis` proves 2 for every algebra $A$ over a commutative ring $k \\neq 0$ that is free on a well-ordered monomial basis, and every unital Gröbner–Shirshov basis $G$; `quotientBasis` (same file) gives 1, with the normal words as a basis of $A/I$. A normal word there is a basis monomial that is not $\\mathrm{LM}(u \\cdot g \\cdot v)$ for any $g \\in G$ and monomials $u, v$ with $u \\cdot g \\cdot v \\neq 0$, which is the divisibility reading of erratum E3.3. Sorry-free. Bean qou-s7qb. This supersedes the free-algebra scope in the note below." },
    { kind: "note", date: "2026-12-04", body: "Lean: `UGB.UnitalGroebner.MainTheorem.theorem2_free` (ugb package, sorry-free) proves 1 and 2 with the divisibility reading of erratum E3.3, for $A = k\\langle G\\rangle$ the free algebra and a unital system whose S-polynomials reduce to zero (the condition of Theorem 3.1.3). An arbitrary $A$ with an admissible system is not covered." },
  ],
  tags: ["groebner-shirshov", "normal-forms", "freeness"],
  uses: ["def:admissible-system"],
  cites: ["leitner2005", "leitnerpawloski2004"],
});
