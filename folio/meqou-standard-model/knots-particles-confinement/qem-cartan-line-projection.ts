import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:qem-cartan-line-projection",
  lean: { ref: "qou:QOU.QuantumNetworks.qem_cartan_line_projection" },
  title: "Electroweak Cartan projection onto the abelian $Q_{\\mathrm{EM}} = T_3 + Y$ line",
  uses: ["meqou-foundations:def:electrical-network", "meqou-foundations:prop:kron-reduction"],
  cites: ["dipper-james1986", "baez-huerta2010"],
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
    {
      kind: "status",
      date: "2026-12-25",
      body:
        "Hypercharge convention switched to Q = T_3 + Y (PDG, Y_H = 1/2; owner card 2026-12-25). Previous wording used Q_EM = T_3 + Y/2 with eigenvalues (-1, -1, -2, 1/3, 1/3, 4/3, -2/3); now (-1/2, -1/2, -1, 1/6, 1/6, 2/3, -1/3). Q_EM values, Tr Q^2 = 16/3, Tr T_3^2 = 2 and the vanishing traces are unchanged. Lean `hyperchargeChannel`/`qemChannel` in `MathlibExt/Electrical/CartanMaxwellContinuumLimit.lean` rescaled to match.",
    },
  ],
});
