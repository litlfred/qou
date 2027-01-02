import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:region-equations-of-a-link-diagram",
  title: "At the peak the phases cancel, and each region has one polynomial equation",
  lean: { ref: "qou:MathlibExt.TileIntegral.peak_iff_regions", validation: "leanok" },
  proofs: ["prf:region-equations-of-a-link-diagram"],
  uses: ["thm:crossing-is-a-phase-times-five-tiles"],
  cites: ["cho2013-optimistic", "yoon2018-potential", "kim-kim-yoon2018"],
  tags: ["nahm-equation", "link-diagram", "gluing-equations"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Lean, sorry-free, standard axioms: `peak_iff_regions`, from `cross_at_one`, `cross_eq_corner` and `peak_iff_corner`. `Peak` is written there with both sides as polynomials; the form with exponents of both signs in the text is the same equation, because all factors are units. The comparison with the edge equations of the octahedral decomposition is the separate proposition on octahedron edges; the topology is cited." },
  ],
});
