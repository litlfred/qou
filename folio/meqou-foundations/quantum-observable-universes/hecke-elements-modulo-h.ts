import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-elements-modulo-h",
  title: "Elements of the Hecke algebra modulo $h$",
  lean: { ref: "qou:QOU.IwahoriHecke.HOrder.hasHOrder_mul_iff" },
  proofs: ["prf:hecke-elements-modulo-h"],
  uses: ["prop:hecke-standard-basis", "prop:young-symmetrisers-over-any-ring"],
  cites: ["humphreys1990", "geckpfeiffer2000"],
  tags: ["hecke-algebra", "classical-limit", "full-twist"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-xlfx, group 5). Lean: HeckeTemperleyLieb/HeckeHOrder.lean has eps_eq_zero_iff (first sentence of part 1), HasHOrder.order_eq (uniqueness of k and of the value of E at h = 0), hasHOrder_mul_iff and dvd_of_symbol_mul_eq_zero (part 2); HeckeTemperleyLieb/B3CrossBlock.lean has Z_mul_sub and Z_mul_word (part 3). Generators are numbered from 0 there. The existence of k, the uniqueness of E and the orders in the example are on this page only; a script checked its formula at h = 2/3." },
  ],
});
