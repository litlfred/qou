import { remark } from "../../schema/builders";

export default remark({
  label: "rem:sg-conditions",
  title: "Remark 3.2.5 ($\\pi_<$ on $S\\mathfrak{g}$)",
  lean: { ref: "leitner2005:FormalGroup.StrongMult.strongMult_prim_iff", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean: the generator computation of 3.2.5.3 is the content of `FormalGroup.StrongMult.strongMult_prim_iff` and `prim_of_isStronglyMultiplicative` (`Leitner2005/RingTheory/FormalGroup/StrongMultiplicativity.lean`): on primitive $x, y$ the strong-multiplicativity equation at $(x,y)$ says exactly that $\\pi(x,y)$ is primitive. Those declarations existed before this edition; they were re-compiled on 2026-11-28 (`lean` 4.24.0, Mathlib `f897ebc`), sorry-free." },
  ],
  tags: ["strong-multiplicativity", "primitive-elements", "skewed-poisson"],
  uses: ["def:first-order-conditions", "skewed-bracket-formula", "prop:skewed-biderivation"],
  cites: ["leitner2005"],
});
