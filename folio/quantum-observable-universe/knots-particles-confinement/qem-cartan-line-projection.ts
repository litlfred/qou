import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:qem-cartan-line-projection",
  lean: { ref: "qou:QOU.QuantumNetworks.qem_cartan_line_projection" },
  title: "Electroweak Cartan projection onto the abelian $Q_{\\mathrm{EM}} = T_3 + Y/2$ line",
  uses: ["def:electrical-network", "prop:kron-reduction"],
  cites: ["dipper-james1986", "weinberg1990", "baez-huerta2010"],
  proofs: ["prf:qem-cartan-line-projection"],
  tags: [
    "electrical-network",
    "cartan-projection",
    "electromagnetic-charge",
    "gell-mann-nishijima",
    "colour-orthogonality",
    "anomaly-cancellation",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Lean, sorry-free over generic `[CommRing R]` and `[Field K]` (`char K ≠ 2, 3`, `0` `ℝ`/`ℂ` imports): `MathlibExt/Electrical/CartanMaxwellContinuumLimit.lean` (`weakT3Mat`, `trace_weakT3Mat`, `weakT3Mat_sq`, `card_genWeyl`, `qem_values_and_anomaly_neutrality`, `qem_colour_blind_and_trace_orthogonal`, `abelian_cartan_curvature_kills_commutator`) and sibling `qem-cartan-line-projection.lean` (`QOU.QuantumNetworks.qem_cartan_line_projection`).",
    },
  ],
});
