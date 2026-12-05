import { chapter, section } from "../../schema/builders";

/**
 * Chapter: Hyperbolic volume as a limit of Markov traces.
 *
 * Three speculative identifications that read the hyperbolic volume of a
 * knot complement as the archimedean shadow of discrete Hecke traces,
 * through the Kashaev limit, the Φ_q tower and the poles of the
 * q-Pochhammer product. Each was written with the scalar density
 * ρ_q = 1/ħ_q², which the main monograph replaces with the operator-valued
 * mass endomorphism tower.
 *
 * Moved from the main monograph's mass-theory chapter on 2026-12-03
 * (owner: "if junk goes to fsh-guts repo branch, if salvagable, do a
 * light clean up put in speculations"; issue #11104).
 */
export default chapter({
  title: "Hyperbolic Volume as a Limit of Markov Traces",
  label: "chap:volume-trace-bridges",
  sections: [
    section({
      title: "Volume, density and the Kashaev limit",
      label: "sec:volume-trace-bridges",
      blocks: [
        "kashaev-volume-density",
        "phi-q-tower-jsj-bridge",
        "algebraic-geometric-dilog-equivalence",
      ],
    }),
  ],
});
