import { proposition } from "../../schema/builders";

/**
 * At the colour point z_3 = q^5/(1+q^2+q^4) of the one Ocneanu weight on the Hecke tower, every
 * shape with four or more rows has weight zero and the colour singlet (1,1,1) has a unit weight.
 */
export default proposition({
  label: "prop:sm-colour-homfly-level-three",
  title: "The colour point of the Ocneanu trace keeps three rows and the colour singlet",
  uses: ["prop:sm-colour-schur-weyl-commutant", "meqou-foundations:prop:quantum-schur-weyl-duality"],
  lean: {
    ref: "qou:QOU.SchurWeyl.colour_point_every_item",
  },
  cites: ["wenzl1988", "orellana1998", "crampe-poulain-dandecy2020"],
  tags: ["appendix", "standard-model", "color", "hecke", "markov-trace"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "colour_point_every_item moved to lean/BraidKnotOctonion/ColourPointEveryItem.lean and now also states that every Markov trace at z_N is the normalised weighted trace of the Jimbo action. Issue #21250." },
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.SchurWeyl.colour_point_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21250." },
    {
      kind: "status",
      date: "2026-12-23",
      body:
        "The reading of level N as the U_q(gl_N) quotient was cited; it is proved. New BraidKnotOctonion/LevelTraceFactors.lean, any commutative ring with q·qi = 1 and the quantum dimension invertible: levelFamily, tr_eq_level, tr_mul_eq_zero_of_jimboEnd_eq_zero. Already on main: QOU.SchurWeyl.JimboGL.jimboTrace_eq_wenzl (Wenzl's weights, any field, q not a root of unity) and QOU.SchurWeyl.QuantumGL.quantum_schur_weyl_duality.",
    },
    {
      kind: "status",
      date: "2026-12-13",
      body:
        "Proved, sorry-free (`lean/BraidKnotOctonion/OcneanuWeightColourPoint.lean`, on top of the corpus bridge `ocneanuWeight_wenzlZR`). First step of the owner " +
        "card 2026-12-13 '3: Full tower, HOMFLY skein'; preregistered as test T8 on bean qou-z4wf. The " +
        "reading of level N as the U_q(gl_N) quotient is cited, not proved. conj:sm-colour-stabilizer-action " +
        "stays open.",
    },
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «(`ocneanuWeight_wenzlZR`, already in the corpus)» | «*Consequence (not stated formally here).*» | «(`wenzlWeight_eq_zero_iff`) gives» | «**Formal statements.** Item (1) is `ocneanuWeight_colourPoint_eq_zero_of_four_rows`. Item (2) is `ocneanuWeight_colourPoint_oneCubed_isUnit` and `ocneanuWeight_colourPoint_oneCubed_ne_zero`. The identification $z_{N+1} = q^{2N+1}/[N+1]_Q$ of the corpus parameter $Q^{N+1}/(q[N+1]_Q)$ is `wenzlZR_succ`. These are in `BraidKnotOctonion/OcneanuWeightColourPoint.lean`, over a generic commutative ring. The cell identity is `ocneanuNumFactor_wenzlZR` and the level-$N$ bridge is `ocneanuWeight_wenzlZR`, both in `BraidKnotOctonion/OcneanuMarkovTraceEveryZ.lean`; the vanishing criterion `wenzlWeight_eq_zero_iff` is in `HeckeTemperleyLieb/WenzlWeightLevelR.lean`.» | «(`markov_ocneanuWeight`, `BraidKnotOctonion/OcneanuMarkovTraceEveryZ.lean`)» | «That identification is cited from the literature; its Lean statement is pending.»" },
  ],
});
