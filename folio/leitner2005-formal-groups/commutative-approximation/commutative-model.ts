import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:commutative-model",
  title: "Proposition 6.2.2 (The commutative algebra $C_x$)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.DistCommutativeModel.commutative_model", validation: "leanok" },
  proofs: ["prf:commutative-model"],
  authorNotes: [
    { kind: "note", date: "2026-12-04", body: "Lean: `Leitner2005.Thesis.DistCommutativeModel.commutative_model` (`Leitner2005/Thesis/DistCommutativeModel.lean`). 1-geometric coordinates are formalised as `IsOneGeometric G G'`: on each coordinate axis $G$ agrees with the product law $G' = \\prod H_i$. $C_x$ is `Cx G p`, the free algebra modulo $\\eta^p - R_<(\\eta)$ and all commutators, with $R_<(\\eta)$ the expansion of $\\eta^p$ in the multiplicative basis of Proposition 5.1.3. Under the further hypothesis that the $H_i$ are commutative (true over the field of the thesis), it proves $C_x \\cong \\mathrm{Dist}(\\prod H_i)$ as $k$-algebras and $C_x \\cong \\mathrm{Dist}(G)$ as $k$-modules. The proof goes through Proposition 5.2.2 for $\\prod H_i$, not through Buchberger's criterion as printed. Sorry-free; `#print axioms` gives only `propext`, `Classical.choice`, `Quot.sound`." },
  ],
  tags: ["commutative-approximation"],
  uses: ["rem:no-biderivation", "thm:buchberger-criterion", "def:multiplicative-basis"],
  cites: ["leitner2005"],
});
