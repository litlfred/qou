import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:stochastic-carrier-obstructions",
  title: "Two carriers of the crossing that cannot be made stochastic",
  lean: { ref: "qou:HeckeTemperleyLieb.StochasticCarrier.stochastic_carrier_obstructions" },
  proofs: ["prf:stochastic-carrier-obstructions"],
  uses: ["prop:hecke-crossing-stochastic-tick"],
  cites: ["kuniba-maruyama-okado2016", "kuniba-maruyama-okado2016-multispecies-totally", "bellingeri2004"],
  tags: ["tetrahedron-equation", "stochastic-matrix", "surface-braid-group", "exclusion-process"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "lean.ref is HeckeTemperleyLieb.StochasticCarrier.stochastic_carrier_obstructions (bean qou-tcat), one theorem for (a), (b) and (c). (a) holds for every matrix whose diagonal has sum zero (exists_neg_diag_of_sum_zero). (b) and (c) are for any linear representation with a functional (exists_character, carrier_scalars_eq_one), so the case of n strands is proved. In Lean the word in (c) is the product of the list of generators times the product of the reversed list. That the word is a commutator in the braid group of the torus is cited and enters as a hypothesis." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `KMOThreeDRGauge` (`rblock11_sq`, `gauge_diag`, `no_stochastic_gauge_of_opposite_diag`, `rblock11_no_stochastic_gauge`, `lblock_no_stochastic_gauge`), `SurfaceBraidMarkovCharacter` (`chi_conj`, `chi_commutator`, `chi_braid_eq`, `torus_forces_one`). The torus relation is cited and enters Lean as the hypothesis sigma^k = [a,b]." },
  ],
});
