import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:stochastic-carrier-obstructions",
  title: "Two carriers of the crossing that cannot be made stochastic",
  lean: { ref: "qou:QOU.FluidDynamics.KMOThreeDRGauge.no_stochastic_gauge_of_opposite_diag" },
  proofs: ["prf:stochastic-carrier-obstructions"],
  uses: ["prop:hecke-crossing-stochastic-tick"],
  cites: ["kuniba-maruyama-okado2016", "kuniba-maruyama-okado2016-multispecies-totally", "bellingeri2004"],
  tags: ["tetrahedron-equation", "stochastic-matrix", "surface-braid-group", "exclusion-process"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `KMOThreeDRGauge` (`rblock11_sq`, `gauge_diag`, `no_stochastic_gauge_of_opposite_diag`, `rblock11_no_stochastic_gauge`, `lblock_no_stochastic_gauge`), `SurfaceBraidMarkovCharacter` (`chi_conj`, `chi_commutator`, `chi_braid_eq`, `torus_forces_one`). The torus relation is cited and enters Lean as the hypothesis sigma^k = [a,b]; the case of n > 2 strands is argued in the text only." },
  ],
});
