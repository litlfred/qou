import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:borromean-complement",
  title: "The complement of the Borromean rings is two regular ideal octahedra, with volume $8G$",
  lean: { ref: "qou:QOU.Core.BorromeanComplement.borromean_quotient", validation: "not_checked" },
  proofs: ["prf:borromean-complement"],
  uses: ["meqou-geometry-and-mass:prop:borromean-ideal-octahedra-volume", "meqou-geometry-and-mass:thm:ideal-tetrahedron-volume"],
  cites: ["thurston1978"],
  tags: ["borromean", "hyperbolic-volume", "octahedron", "ideal-tetrahedron", "knot-complement", "catalan"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Bean `qou-brcp`, issue #20865. Lean, sorry-free, no axiom beyond Lean's standard three. `borromean_quotient` (module `QOU.Transcendental.BorromeanComplement.BorromeanQuotient`) states items 1 to 4 for `closureLink braidWord`; each octahedron is given as four tetrahedra around its axis (`octGluing`, with `cell` and `axisSign` for the signs). Items 1 to 3 are `closedBraid_hyperbolic` (issue #20563): `run_moves` for the 83 moves, `exists_octahedra` for the two octahedra, and the gluing equations of `octGluing` over every commutative ring with an `i` for which `1 + i` is a unit. Item 4: `QOU.Core.BorromeanComplement.PlacedGluing` over the Gaussian integers (`octFace`, `octCycle`, `octHol`, `octPairGroup`), `DOct_vertex_spec`, `DOct_conditions`, `exists_quotientMap_gluedTets`, `gluedTets_homeomorph`, `quotientVolume_borromean`.",
    },
  ],
});
