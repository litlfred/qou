import { definition } from "../../schema/builders";

export default definition({
  label: "def:division-algorithm",
  title: "Division algorithm",
  lean: {
    ref: "ugb:UGB.UnitalGroebner.DivisionGeneral.division_algorithm",
    validation: "leanok",
  },
  tags: ["groebner-basis", "division", "algorithm"],
  meta: {
    paperLocation: "§2, pp. 4–5",
    formalStatus: "proved",
  },
  uses: ["def:admissible-system", "def:remainder-module", "def:divisibility"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "**Formal status: proved, for an arbitrary $I$.** `lean.ref` `UGB.UnitalGroebner.DivisionGeneral.division_algorithm` (`UGB/UnitalGroebner/DivisionGeneral.lean`, sorry-free, axioms propext/Classical.choice/Quot.sound) proves the algorithm's output for any commutative ring $R$, any $A$ free on a well-ordered monomial basis containing $1$, and any subset $I \\subseteq A$: $f = r + \\tilde f$ with $\\tilde f$ an $R$-combination of products $u \\cdot h \\cdot v$ ($h \\in I$) and $r \\in O(I)$ (`remainderModule`). The proof runs the algorithm by well-founded recursion on the leading monomial, with the paper's two branches. No unital or quasi-zero hypothesis is used; that $1 \\in \\mathcal{B}$ is what the `if` branch needs (if $\\LT(h) = \\LT(f)$, the test succeeds with $u = v = 1$). Done on the owner's direction of 2026-12-22 (\"No exceptions. Do everything as general as possible\"); bean qou-mcgr. The previous link, `UGB.GrobnerShirshov.reduce`, is the reduction function of the free-algebra development.",
    },
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), the unnumbered division algorithm, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "**Formal status: the linked Lean is a related statement, not this definition.** `UGB.GrobnerShirshov.reduce` is reduction by a rewriting system over a free algebra. The paper's algorithm divides by an arbitrary subset $I \\subseteq A$ of an algebra with an admissible system, and leaves the choice of $h_i$, $u_i$, $v_i$ open.",
    },
  ],
});
