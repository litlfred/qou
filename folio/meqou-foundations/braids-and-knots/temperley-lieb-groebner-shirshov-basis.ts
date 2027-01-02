import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:temperley-lieb-groebner-shirshov-basis",
  title: "The Gröbner–Shirshov basis of the Temperley–Lieb algebra",
  lean: { ref: "qou:QOU.MathlibExt.TemperleyLiebGrobner.kim_lee_proposition_3_1" },
  proofs: ["prf:temperley-lieb-groebner-shirshov-basis"],
  uses: ["prop:hecke-groebner-shirshov-basis", "thm:jones-markov-trace", "prop:temperley-lieb-separable"],
  cites: ["kangleeleeoh2002", "kimlee2018", "jones1983"],
  tags: ["temperley-lieb", "groebner-shirshov-basis", "normal-form", "catalan-numbers"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-xlfx, group 6). Lean: HeckeTemperleyLieb/TemperleyLiebGrobnerBasis.lean, kim_lee_proposition_3_1: the order, the presentation by the rules, the basis of standard words, their form and their number. There m = n - 1 is the number of generators, counted from 0. Steps: isBlock_of_standard and standard_iff (the form of the words), exists_combination (every element is a combination of standard words modulo the rules), linearIndependent_standard. The last one uses linearIndependent_elt from TLRectBridge.lean; this page uses the count of diagrams instead." },
  ],
});
