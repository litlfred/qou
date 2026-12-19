import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ug-first-order",
  title: "Proposition 3.2.3",
  lean: { ref: "leitner2005:PoissonAlgebra.ordSym_mul", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-12-04", body: "Lean: `PoissonAlgebra.ordSym_mul` (`Leitner2005/Algebra/Lie/OrderedSymbol.lean`). Let $A$ be a $k$-algebra with elements $x_\\alpha$ and a central $\\varepsilon$ that kills commutators, with $x_\\alpha x_\\beta = x_\\beta x_\\alpha + \\varepsilon\\,\\varphi([x_\\alpha, x_\\beta])$, where $\\varphi : S\\mathfrak{g} \\to A$ sends $x^I$ to the ordered product. Then $\\varphi(a)\\varphi(b) = \\varphi(ab) + \\varepsilon\\,\\varphi(\\pi_<(a, b))$ for all $a, b$. With $A = U\\mathfrak{g}_\\lambda/\\lambda^2$ and $\\varepsilon = \\lambda$ this is (3.2.3.1) read through the PBW identification. The file does not construct $U\\mathfrak{g}_\\lambda$ or prove PBW. Sorry-free; `#print axioms` gives only `propext`, `Classical.choice`, `Quot.sound`." },
  ],
  proofs: ["prf:ug-first-order"],
  tags: ["pbw", "first-order-deformation", "skewed-poisson"],
  uses: ["ug-lambda", "skewed-bracket-formula", "prop:skewed-biderivation"],
  cites: ["leitner2005"],
});
