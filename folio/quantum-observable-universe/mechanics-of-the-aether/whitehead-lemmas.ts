import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:whitehead-lemmas",
  title: "The Casimir homotopy, Whitehead's lemmas and Weyl's theorem",
  lean: { ref: "qou:LieCohomology.whitehead_lemmas", validation: "not_checked" },
  proofs: ["prf:whitehead-lemmas"],
  uses: [],
  cites: [],
  tags: ["lie-algebra-cohomology", "whitehead-lemma", "casimir", "complete-reducibility"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-frbn. lean.ref now names one theorem that states every item, in lean/MathlibExt/LieCohomology/WhiteheadStatement.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-27", body: "Lean, on the Chevalley-Eilenberg complex `LieCohomology.d`. Item 1: `LieCohomology.IsInvariantPair.casimirOp_lie`, `d_homotopy_add_homotopy_d`, `homotopy_d_zero`, `exists_d_eq`, `eq_zero_of_d_eq_zero` (module `MathlibExt.LieCohomology.CasimirHomotopy`, any commutative ring). Item 2: `exists_invariantPair_bijective` (`SemisimpleCasimir`), `exact_of_isIrreducible`, `eq_zero_of_isIrreducible`. Item 3: `whitehead_one`, `whitehead_two`. Item 4: `exists_isCompl_of_isSemisimple` (`Whitehead`). `Exact K L M n` says that every (n+1)-cocycle is a coboundary." },
  ],
});
