import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:figure-eight-complement",
  title: "The complement of the figure-eight knot is two regular ideal tetrahedra, with volume $2\\,\\mathrm{Cl}_2(\\pi/3)$",
  lean: { ref: "qou:QOU.Core.FigureEightComplement.figureEight_complement", validation: "not_checked" },
  proofs: ["prf:figure-eight-complement"],
  uses: ["prop:gluing-criterion", "thm:ideal-tetrahedron-volume", "prop:ideal-gluing-presentation"],
  cites: ["thurston1978", "riley1972", "riley1975"],
  tags: ["hyperbolic-volume", "ideal-tetrahedron", "figure-eight", "knot-complement"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Bean `qou-f8cp`, issue #20802. Lean, sorry-free, no axiom beyond Lean's standard three. `figureEight_complement` (module `QOU.Transcendental.FigureEightComplement.HyperbolicStructure`) states items 1 to 3 for the drawn knot `Word.drawnLink` of the word `0 0 1 0`, for any half twists (`exists_half_twists` gives some). `Word.figureEight_opp` compares this diagram with the planar-diagram code. Step 1: `Word.exists_drawn_complement`, `Word.half_twist_crossing`, `Word.figureEight_table`. Step 2: `QOU.Core.FigureEightComplement` (`minimalPeriod_figGluing`, `figSide_next`, `sum_turn`, `edgeProd_figGluing`, `curve_figGluing`) and `tetrahedra_hyperbolic`, from `gluing_criterion`. Step 3: `D41_conditions`, `exists_quotientMap_gluedTets`, `gluedTets_homeomorph`, `pairGroup₄₁`, `quotientVolume_figureEight_proved`.",
    },
  ],
});
