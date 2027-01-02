import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:hecke-normal-words-basis",
  title: "Normal words are a basis of the Hecke algebra",
  lean: {
    ref: "qou:QOU.SchurWeyl.HeckeGS.normalWords_basis_card",
    validation: "not_checked",
  },
  uses: [],
  cites: ["kangleeleeoh2002"],
  proofs: ["prf:hecke-normal-words-basis"],
  tags: ["hecke-algebra", "normal-form", "basis"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Stated on its own so that the Gröbner--Shirshov basis of the Hecke algebra does not rest on a later volume (owner card 2027-01-01). The same Lean theorem serves prop:shell-closure-normal-form, whose parts 1 and 2 contain this lemma." },
  ],
});
