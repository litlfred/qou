import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:coloured-jones-five-two-braid",
  title: "The coloured Jones polynomials of a closed braid for the knot 5_2",
  tags: ["coloured-jones", "five-two", "braid-closure", "twist-knots"],
  lean: {
    ref: "qou:QOU.Mass.QuantumSl2.FigureEightClosure.fiveTwo_braid_diagram",
    validation: "leanok",
  },
  uses: ["thm:coloured-jones-twist-knots"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Lean: `fiveTwo_braid_diagram` gives the state sum of the diagram as $[N] J_N$ and the coloured Jones polynomial of the braid as $J_N$ at the inverse variable, for every commutative ring and every unit. Step 1 is `value_word52` with the loop lemma `natE_kk_hookE`, step 2 is `rCheck_mul_rotL_pow`, step 3 is `trace_word52`, step 4 is `normValue_word52`. That the closure of the braid is the knot $5_2$ is not part of this Lean statement; up to a mirror image it is `fiveTwo_polygon` in the proof of `thm:volume-conjecture-four-one-five-two`.",
    },
  ],
});
