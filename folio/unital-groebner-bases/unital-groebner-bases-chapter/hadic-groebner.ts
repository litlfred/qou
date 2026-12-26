import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:ugb-hadic-groebner",
  title: "Theorem (unital Gröbner bases in h-adically complete algebras)",
  lean: { ref: "ugb:UGB.Adic.hAdic_groebner_basis_theorem", validation: "leanok" },
  tags: ["groebner-basis", "buchberger", "h-adic", "completion", "deformation", "diamond-lemma"],
  meta: {
    formalStatus: "proved",
  },
  uses: [
    "def:ugb-hadic-setting",
    "lem:ugb-adic-topological-basis",
    "def:unital",
    "def:groebner-basis",
    "def:s-polynomial",
    "thm:buchberger",
  ],
  cites: ["hellstrom2007diamond", "bergman1978"],
  proofs: ["prf:ugb-hadic-groebner"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-23",
      body: "Not part of the source paper (Leitner & Pawloski). The h-adic extension of Theorems 2 and 8, statement approved on the owner's card of 2026-12-23 (\"Approve all four steps\"); bean qou-mcgr. Lean (`UGB/UnitalGroebner/Adic/`, sorry-free, axioms propext/Classical.choice/Quot.sound): (1) `normalMap_topologically_spanning` and `normalMap_complete_surjective`; (b)⇒(a) `normalEquiv` with `normalEquiv_of`; (a)⇒(b) `noTorsion_of_equiv`; (c)⇒(b) `noTorsion_of_hAdicSPolysReduce`; (b)⇒(c) `hAdicSPolysReduce_of_noTorsion`; the combined statement (c)⇒(a) is `hAdicNormalEquiv`, which `lean.ref` names. Non-vacuity: `UGB.Adic.Example` meets all the hypotheses at once over $\\mathbb{Z}_p$ with $h = p$.",
    },
  ],
});
