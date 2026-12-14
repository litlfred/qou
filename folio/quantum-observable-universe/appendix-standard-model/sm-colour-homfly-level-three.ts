import { proposition } from "../../schema/builders";

/**
 * At the colour point z_3 = q^5/(1+q^2+q^4) of the one Ocneanu weight on the Hecke tower, every
 * shape with four or more rows has weight zero and the colour singlet (1,1,1) has a unit weight.
 */
export default proposition({
  label: "prop:sm-colour-homfly-level-three",
  title: "The colour point of the Ocneanu trace keeps three rows and the colour singlet",
  uses: ["prop:sm-colour-schur-weyl-commutant"],
  lean: {
    ref: "qou:QOU.SchurWeyl.ocneanuWeight_colourPoint_eq_zero_of_four_rows",
  },
  cites: ["wenzl1988", "orellana1998", "crampe-poulain-dandecy2020"],
  tags: ["appendix", "standard-model", "color", "hecke", "markov-trace"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-13",
      body:
        "Proved, sorry-free (`lean/BraidKnotOctonion/OcneanuWeightColourPoint.lean`, on top of the corpus bridge `ocneanuWeight_wenzlZR`). First step of the owner " +
        "card 2026-12-13 '3: Full tower, HOMFLY skein'; preregistered as test T8 on bean qou-z4wf. The " +
        "reading of level N as the U_q(gl_N) quotient is cited, not proved. conj:sm-colour-stabilizer-action " +
        "stays open.",
    },
  ],
});
