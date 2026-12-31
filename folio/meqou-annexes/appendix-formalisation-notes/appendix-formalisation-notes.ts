import { chapter, section } from "../../schema/builders";

/**
 * Annex E: Formal Verification Architecture, MathlibExt, and Reservoir Libraries.
 *
 * Documents the four-tier knowledge-graph DAG (`Mathlib -> MathlibExt ->
 * 6 Reservoir Libraries -> QOU`), the constructivist `[CommRing R]`
 * kernel trust boundary (`0` custom `axiom`, `0` `sorry`), the Tier-A
 * `MathlibExt` upstreaming subgraphs (dilogarithm/Bloch, jets, Hurwitz
 * divided powers, periods, spectral sequences, fibrations, gerbes), and
 * the six standalone Tier-B Lean 4 Reservoir community libraries.
 */
export default chapter({
  tabLabel: "E",
  title: "Formal Verification Architecture, MathlibExt, and Reservoir Libraries",
  label: "app:formalisation-notes",
  sections: [
    section({
      title: "Four-tier knowledge-graph DAG, constructivist ring stratification, and kernel trust boundary",
      label: "sec:lean-dag-trust-boundary",
      blocks: [
        "formalisation-coverage",
        "commring-constructivist-trust-boundary",
        "q-step-identities",
        "q-step-identities-proof",
        "base-ring-normalisation-constraint",
        "mass-side-kernel-formalize-first-gates",
        "mass-tower-deeper-fillers",
        "confinement-nf-structure-forcing-table-data",
        "strong-cp-real-q-orientation-and-edm-bounds-comparison",
        "hochschild-koszul-cohomology-deformation-exhaustion-comparison",
      ],
    }),
    section({
      title: "Tier-A MathlibExt core upstreaming subgraphs",
      label: "sec:lean-mathlib-upstreaming",
      blocks: [
        "intro-lean-mathlib-upstreaming",
      ],
      subsections: [
        section({
          title: "Clausen and Bloch--Wigner dilogarithm infrastructure",
          label: "sec:lean-mathlib-dilog",
          blocks: [
            "intro-lean-mathlib-dilog",
            "three-substantive-mathlib-fillers",
            "cl2-pentagon-unit-circle",
            "cl2-pentagon-unit-circle-proof",
            "clausen-function-mathlib-filler",
            "clausen-function-mathlib-filler-table1-data",
            "clausen-function-mathlib-filler-table2-data",
            "bloch-wigner-mathlib-filler",
            "bloch-wigner-mathlib-filler-table1-data",
            "bloch-wigner-mathlib-filler-table2-data",
            "bloch-wigner-mathlib-filler-table3-data",
            "upstream-mathlib-additions",
            "upstream-mathlib-additions-proof",
            "upstream-mathlib-additions-table1-data",
            "upstream-mathlib-additions-table2-data",
            "mathlib-upstreaming-laurent-pl-links",
          ],
        }),
        section({
          title: "Bloch-group quotients, crystal combinatorics, and categorical MathlibExt subgraphs",
          label: "sec:lean-mathlib-bloch-pentagon",
          renamedFrom: ["sec:lean-mathlib-algebraic-homological"],
          blocks: [
            "intro-lean-mathlib-bloch-pentagon",
            "bloch-group-quotient-construction",
            "bloch-group-quotient-construction-proof",
            "bloch-group-quotient-construction-table-data",
            "li11-depth-reduction",
            "li11-depth-reduction-proof",
            "type-b-folded-crystal-combinatorics-table-data",
            "mathlib-ext-jets-periods-homotopy-gerbes",
          ],
        }),
      ],
    }),
    section({
      title: "Tier-B: Six standalone Lean 4 Reservoir community libraries",
      label: "sec:lean-community-libraries",
      blocks: [
        "intro-lean-community-libraries",
        "lean-community-libraries-dag",
        "lean-lib-hecke-temperley-lieb",
        "lean-lib-twisted-frobenius-hopf",
        "lean-lib-toric-conic-opt",
        "lean-lib-compact-quantum-metrics",
        "lean-lib-q-calculus",
        "lean-lib-braid-knot-octonion",
      ],
    }),
  ],
});
