import { chapter, section } from "../../schema/builders";

/**
 * Chapter: One strand of any degree.
 *
 * The general theory, one short section per piece (definition, example,
 * theorem, meaning), for a strand of degree k over a commutative ring. It
 * names no particle and proves nothing twice: each statement links to the
 * page that has the proof. Only the last section, on link diagrams, has its own
 * theorems. M is the double crossing throughout, T is time.
 */
export default chapter({
  title: "One Strand of Any Degree",
  label: "chap:one-strand-of-any-degree",
  sections: [
    section({
      title: "Time",
      label: "sec:strand-time",
      blocks: [
        "strand-chapter-intro",
        "strand-time",
      ],
    }),
    section({
      title: "The aether",
      label: "sec:strand-aether",
      blocks: [
        "strand-aether",
      ],
    }),
    section({
      title: "Antistrand, cap and cup",
      label: "sec:strand-antistrand",
      blocks: [
        "strand-antistrand",
      ],
    }),
    section({
      title: "Crossing, the parameter q, and exclusion",
      label: "sec:strand-crossing",
      blocks: [
        "strand-crossing",
      ],
    }),
    section({
      title: "The Koszul pair and the Dirac operator",
      label: "sec:strand-dirac",
      blocks: [
        "strand-dirac",
      ],
    }),
    section({
      title: "The volume form",
      label: "sec:strand-volume-form",
      blocks: [
        "strand-volume-form",
      ],
    }),
    section({
      title: "Laws of motion",
      label: "sec:strand-laws",
      blocks: [
        "strand-laws",
      ],
    }),
    section({
      title: "Carrier, phase and force",
      label: "sec:strand-phase-force",
      blocks: [
        "strand-phase-force",
      ],
    }),
    section({
      title: "Trace and mass",
      label: "sec:strand-trace-mass",
      blocks: [
        "strand-trace-mass",
      ],
    }),
    section({
      title: "Two strands together",
      label: "sec:strand-two-together",
      blocks: [
        "strand-two-together",
      ],
    }),
    section({
      title: "Where the hyperbolic volume comes from",
      label: "sec:strand-hyperbolic-volume",
      blocks: [
        "strand-hyperbolic-volume",
      ],
    }),
    section({
      title: "From a link diagram to Nahm's equation",
      label: "sec:link-diagram-nahm",
      blocks: [
        "link-diagram-intro",
        "crossing-is-a-phase-times-five-tiles",
        "crossing-is-a-phase-times-five-tiles-proof",
        "one-quantum-gives-five-tiles",
        "one-quantum-gives-five-tiles-proof",
        "several-kinds-of-quanta",
        "several-kinds-of-quanta-proof",
        "link-diagram-integral",
        "region-equations-of-a-link-diagram",
        "region-equations-of-a-link-diagram-proof",
        "crossing-region-factors-figure",
        "regions-are-octahedron-edges",
        "regions-are-octahedron-edges-proof",
        "finite-colour-has-the-same-region-equations",
        "finite-colour-has-the-same-region-equations-proof",
        "links-from-braid-words",
        "links-from-braid-words-proof",
        "figure-eight-regions-figure",
        "figure-eight-by-hand",
        "glued-octahedra-have-the-link-group",
        "glued-octahedra-have-the-link-group-proof",
        "sphere-condition-from-a-count",
        "sphere-condition-from-a-count-proof",
        "bloch-class-under-the-moves",
        "bloch-class-under-the-moves-proof",
        "degree-k-crossing-is-a-product-of-passes",
        "degree-k-crossing-is-a-product-of-passes-proof",
        "link-diagram-of-degree-k",
        "link-diagram-of-degree-k-proof",
        "solutions-from-representations",
        "solutions-from-representations-proof",
        "all-solutions-come-from-representations",
        "all-solutions-come-from-representations-proof",
        "general-position-can-be-reached",
        "general-position-can-be-reached-proof",
        "figure-eight-in-degree-three",
        "figure-eight-in-degree-three-proof",
        "trefoil-in-degree-three",
        "trefoil-in-degree-three-proof",
        "link-diagram-moves",
        "link-diagram-conventions",
      ],
    }),
  ],
});
