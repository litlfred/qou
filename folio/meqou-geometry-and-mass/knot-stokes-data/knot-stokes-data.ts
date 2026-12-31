import { chapter, section } from "../../schema/builders";

/**
 * The $q$-Series Stokes Data of $4_1$ and $5_2$.
 *
 * Promoted from Annex H (`appendix-knot-stokes-data`) into Volume 1
 * (`meqou-geometry-and-mass`) under bean `qou-axp1` Tranche A6a: exact
 * trace-field, saddle sum rule, unimodular Stokes matrices, Borel
 * resurgence singularities, and tetrahedron-index Stokes constants of the
 * hyperbolic knots $4_1$ and $5_2$, particle-free for non-Standard-Model reuse.
 */
export default chapter({
  title: "The $q$-Series Stokes Data of $4_1$ and $5_2$",
  label: "chap:knot-stokes-data",
  sections: [
    section({
      title: "Exact $5_2$ trace-field, saddle sum rule, and chirality spectrum",
      label: "sec:fivetwo-habiro-identities",
      blocks: [
        "intro-fivetwo-habiro-identities",
        "habiro-tail-star-identity",
        "habiro-tail-star-identity-proof",
        "fivetwo-trace-field",
        "fivetwo-trace-field-proof",
        "fivetwo-cubic-field",
        "fivetwo-cubic-field-proof",
        "fivetwo-trace-field-arithmetic",
        "fivetwo-saddle-sum-rule",
        "fivetwo-saddle-sum-rule-proof",
        "fivetwo-saddle-integral",
        "fivetwo-saddle-integral-proof",
        "fivetwo-bar-odd-arithmetic-home",
        "fivetwo-dt-spectrum-split",
        "fivetwo-dt-spectrum-split-proof",
      ],
    }),
    section({
      title: "Unimodular Stokes matrices, level-seven transport, and Borel resurgence",
      label: "sec:fivetwo-stokes-and-collision-sdp",
      renamedFrom: ["sec:collision-height-sdp"],
      blocks: [
        "intro-fivetwo-stokes-and-collision-sdp",
        "fivetwo-stokes-unimodular",
        "fivetwo-stokes-unimodular-proof",
        "figure-eight-stokes-leading",
        "figure-eight-stokes-leading-proof",
        "figure-eight-borel-singularity",
        "figure-eight-borel-singularity-proof",
        "figure-eight-borel-all-singularities",
        "figure-eight-borel-all-singularities-proof",
        "fivetwo-stokes-connection",
        "fivetwo-stokes-connection-proof",
        "fivetwo-borel-singularities",
        "fivetwo-borel-singularities-proof",
        "ggm-figure-eight-wronskian-all-indices",
        "ggm-figure-eight-wronskian-all-indices-proof",
        "garoufalidis-wheeler-modularity-on-generators",
        "garoufalidis-wheeler-modularity-on-generators-proof",
        "garoufalidis-wheeler-pochhammer-monodromy",
        "garoufalidis-wheeler-pochhammer-monodromy-proof",
        "fivetwo-level-seven-ladder",
        "fivetwo-level-seven-ladder-proof",
        "fivetwo-three-sevens",
        "fivetwo-envelope-transport",
        "fivetwo-envelope-transport-proof",
        "fivetwo-discriminant-vanishes",
        "fivetwo-discriminant-vanishes-proof",
      ],
    }),
    section({
      title: "The tetrahedron index and the Stokes constants of $4_1$ and $5_2$",
      label: "sec:tetrahedron-index-stokes",
      blocks: [
        "intro-tetrahedron-index-stokes",
        "tetrahedron-index-triality",
        "tetrahedron-index-triality-proof",
        "tetrahedron-index-degree",
        "tetrahedron-index-degree-proof",
        "tetrahedron-index-block-product",
        "tetrahedron-index-block-product-proof",
        "figure-eight-index-stokes-entry",
        "figure-eight-index-stokes-entry-proof",
        "figure-eight-constant-from-index",
        "figure-eight-constant-from-index-proof",
        "fivetwo-constants-from-index",
        "fivetwo-constants-from-index-proof",
        "fivetwo-series-recursion",
        "fivetwo-series-recursion-proof",
      ],
    }),
  ],
});
