import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:field-gs-criterion",
  title: "Proposition 3.1.6",
  lean: { ref: "leitner2005:GroebnerShirshov.isGroebnerBasis_of_LM", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-12-04", body: "Lean: `GroebnerShirshov.isGroebnerBasis_of_LM` (`Leitner2005/RingTheory/GroebnerShirshov/FieldNormalForms.lean`). Over a field, if $I$ is a two-sided ideal, $\\mathcal{G} \\subseteq I$, and every leading monomial of a nonzero $f \\in I$ is the leading monomial of some $u g v$ ($g \\in \\mathcal{G}$, $u, v$ basis elements), then $\\mathcal{G}$ generates $I$ and is a Gröbner basis in the sense of Def. 5.1 of Leitner–Pawloski. The hypothesis is stated through $\\mathrm{LM}(u g v)$, which equals $u\\,\\mathrm{LM}(g)\\,v$ in a free algebra with an admissible order. Sorry-free; `#print axioms` gives only `propext`, `Classical.choice`, `Quot.sound`." },
  ],
  tags: ["groebner-shirshov"],
  uses: ["def:admissible-system"],
  tracking: ["qou-abi9"],
  provedIn: { cite: "li2002", locator: "Ch. 2, §2.4, Prop. 4.2" },
  cites: ["leitner2005", "li2002"],
});
