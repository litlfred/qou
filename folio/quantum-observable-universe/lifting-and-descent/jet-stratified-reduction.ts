import { definition } from "../../schema/builders";

// Moved 2026-11-28 from folio/unital-groebner-bases/buchberger-and-pbw/
// (owner ruling "Restore to paper, move extras"): this block is QOU material
// and is not in Leitner-Pawloski (arXiv:math/0409565). Its empirical benchmark
// was split out into rem:jet-stratified-benchmark, so that no measured value
// sits in the definition.
export default definition({
  label: "def:jet-stratified-reduction",
  title: "Jet-stratified Gröbner--Shirshov reduction",
  lean: { ref: "qou:QOU.GrobnerShirshov.jet_stratified_correct",
    validation: "not_checked",
  },
  tags: [
    "groebner-basis",
    "jet-tower",
    "algorithm",
    "complexity",
    "descended",
    "transient",
  ],
  uses: [
    "unital-groebner-bases:def:division-algorithm",
    "unital-groebner-bases:def:groebner-basis",
    "unital-groebner-bases:def:admissible-system",
    "unital-groebner-bases:thm:buchberger",
    "unital-groebner-bases:cor:pbw",
  ],
});
