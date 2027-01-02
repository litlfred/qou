import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:five-two-complement",
  title: "The complement of the knot $5_2$ is three ideal tetrahedra of one shape, with volume $3\\,D(y)$",
  lean: { ref: "qou:QOU.Core.FiveTwoComplement.fiveTwo_complement", validation: "not_checked" },
  proofs: ["prf:five-two-complement"],
  uses: [
    "thm:figure-eight-complement",
    "prop:gluing-criterion",
    "prop:five-two-volume-constant",
    "prop:five-two-four-ideal-tetrahedra",
    "thm:ideal-tetrahedron-volume",
    "prop:ideal-gluing-presentation",
  ],
  cites: ["thurston1978", "riley1972", "culler2024"],
  tags: ["hyperbolic-volume", "ideal-tetrahedron", "five-two", "knot-complement"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Bean `qou-52cp`, issue #20841. Lean, sorry-free, no axiom beyond Lean's standard three. `fiveTwo_complement` (module `QOU.Transcendental.FiveTwoComplement`) states items 1 to 3 for the drawn knot `Word.drawnLink` of the word `0 0 0 1 1`, for any half twists (`exists_half_twists` gives some). `Word.fiveTwo_code` compares this diagram with the planar-diagram code, up to a mirror image. Step 1: `Word.exists_drawn_complement` and `exists_three_tetrahedra`, which reads `ftGluing` as a row of three flips (`QOU.Core.FiveTwoStack`: `stack_flip`, `stack_start`, `stack_end`, `stack_respects`, `stack_only`) and applies the general theorem `exists_stack_bridge` on rows that start with the second flip of a crossing. Step 2: `fiveTwo_complete` and `vol_range_of_isIdealTet`. Step 3: `D52_conditions`, `exists_quotientMap_gluedTets`, `gluedTets_homeomorph`, `pairGroup₅₂`, `quotientVolume_fiveTwo_proved`.",
    },
  ],
});
