import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "lean.ref repointed from not_hecke_baer_star_generic_sketch to baerStar_of_proper_semisimple: a finite-dimensional semisimple algebra over a field with a proper *-ring structure is Baer-* (left annihilators A p, right annihilators p' A, p and p' projections); baerStarRing_of_proper_semisimple is the class form. Not formalised: the anti-involution σ_i ↦ σ_i⁻¹ as a StarRing instance on H_n(q), and the semisimplicity criterion [k]_q ≠ 0 (cited, Dipper–James 1987). Sorry-free; axioms propext, Classical.choice, Quot.sound.",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body: "The Lean declaration not_hecke_baer_star_generic_sketch refutes an over-general sketch (2×2 matrices over Z/2 with the trivial involution are not Baer-*) and does not state this proposition. baerStarRing_matrix_rclike proves M_n(k) with the conjugate transpose is Baer-* for k = R or C (sorry-free). Not formalised: a *-isomorphism from H_n(q) onto a sum of matrix blocks carrying the anti-involution to the conjugate transpose. The formaliser should prove: a finite-dimensional semisimple algebra with a proper antilinear anti-involution is Baer-*.",
    },
  ],
  label: "prop:hecke-baer-star-generic",
  title:
    "Iwahori--Hecke algebra $H_n(q)$ is a Baer-*-ring at generic $q$",
  lean: {
    ref: "qou:QOU.BraidKnot.HeckeBaerStarGeneric.baerStar_of_proper_semisimple",
    validation: "not_checked",
  },
  // rem:vc-as-depth-2-instance dropped from uses[] 2026-11-20 (owner choice, bean qou-tm3c):
  // not cited in the statement or proof. A remark carries no premise; the edge only put this block
  // downstream of a conjecture.
  uses: [],
  cites: ["dipper-james1987"],
  tags: [
    "baer-star",
    "hecke-algebra",
    "wedderburn",
    "bar-involution",
    "projection-generated",
    "annihilator-structure",
    "graded-mikusinski-foundation",
  ],
});
