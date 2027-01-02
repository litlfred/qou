import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:finite-colour-has-the-same-region-equations",
  title: "A highest state does not change the region equations",
  lean: { ref: "qou:MathlibExt.TileIntegral.peak_walls_iff_regions", validation: "leanok" },
  proofs: ["prf:finite-colour-has-the-same-region-equations"],
  uses: ["thm:region-equations-of-a-link-diagram"],
  tags: ["link-diagram", "nahm-equation", "finite-colour"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean, sorry-free, standard axioms: `peak_walls_iff_regions` in `MathlibExt/TileIntegral/Walls.lean`, from `wall_step`, `diagram_step_walls` (the exact equations with walls) and `peak_walls_iff`. `PeakWalls` is the equation at q = 1 with the factor of the walls on both sides, which is how the exact equation specialises. The condition at a wall on an arc between two regions is `isUnit_one_sub_div`." },
  ],
});
