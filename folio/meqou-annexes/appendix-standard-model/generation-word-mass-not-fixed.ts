import { remark } from "../../schema/builders";

/**
 * The generation word does not fix the word masses m_k: two consistent rules disagree, and at
 * q = 1 every braid-class word mass is generation-independent, so the lepton-square lock fails
 * under shared weights; per-generation weights need a cube-root extension instead.
 */
export default remark({
  label: "rem:generation-word-mass-not-fixed",
  title: "The generation word does not fix the quark word masses",
  uses: [
    "prop:quark-word-mass-determinant",
    "prop:charm-lock-coefficient-from-bar-even-mass",
    "meqou-geometry-and-mass:def:mass-identity",
    "meqou-standard-model:rem:knot-particle-dictionary",
  ],
  tags: ["standard-model", "quarks", "generations", "scope", "negative"],
  authorNotes: [
    { kind: "note", date: "2027-01-01", body: "Owner card tap 2027-01-01 18:16Z, \"Yes, add the note and open the PR\". F and m_1 now carry the division by [2]^2 of def:mass-identity. Ratios of word masses, and so every conclusion, are unchanged." },
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "Prose only, no Lean. Records the S2 no-go of the quark-mass-conditionals attack " +
        "(exact sympy over Q(q), 39/39 checks): R0 (own knot, unknot) gives m_k = 1; R1 (corpus " +
        "braid-class mass F of the descent link T(2,2k+2)) gives m_1 = (q^2+1)(q^8+q^4-q^2+1)/q^12; " +
        "both are consistent, so m_1 is not forced. The q -> 1 evaluation argument shows " +
        "m_2 = [3]^2 m_1 fails for every braid-class rule under shared weights; under per-generation " +
        "weights (owner card 2026-12-26, decision cmsg_01CLiYvjTLE97k3bqmy2GDQM1uHMv7qCcTpoAKP3aw8ppu) " +
        "(x_2/x_1)^3 is not a cube in Q(q) for R1. No measured value used.",
    },
  ],
});
