import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:tetrahedron-plaquette-hinge-spectral-bridge",
  lean: { ref: "qou:QOU.QuantumNetworks.tetrahedron_plaquette_hinge_spectral_bridge" },
  title: "Simplicial facet–cycle dichotomy, non-abelian Stokes hinge folding, and spectral loop-current scaling",
  uses: [
    "meqou-foundations:def:electrical-network",
    "meqou-foundations:prop:kron-reduction",
    "meqou-foundations:prop:kron-groebner-elimination",
    "meqou-foundations:prop:suq2-kirchhoff-gyrator-right-hand-rule",
    "meqou-foundations:prop:electrical-collision-rewrite-bridge",
    "prop:high-energy-impact-folding-rebound",
  ],
  cites: [
    "weyl1923",
    "lyons-peres2016",
    "dorfler-bullo2013",
    "yekutieli2015",
  ],
  proofs: ["prf:tetrahedron-plaquette-hinge-spectral-bridge"],
  tags: [
    "electrical-network",
    "kron-reduction",
    "non-abelian-stokes",
    "tetrahedron",
    "hinge-fold",
    "spectral-multiplier",
    "loop-current",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): an input with no Lean" },
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Lean, sorry-free over `[CommRing R]`, `[Field K]`, and `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` (`0` `ℝ`/`ℂ` imports, `0` square roots): `QOU/Nuclear/TetrahedronPlaquetteAndSpectralBindingBridge.lean` (`simplex_counts_A2_A3_A4`, `k3_vs_k4_facet_cycle_dichotomy`, `kron_and_hinge_fold_identities`, `yekutieli_hinge_stokes_factorization`, `hinge_frob_frustration_lower_bound`) and `QOU/MassTheory/MTower/SpectralLoopCurrentBridge.lean` (`flux_twisted_resolvent_deriv_eq_current`, `cubic_casimir_generating_series`, `spectral_pole_enhances_k1_by_inv_hbar_cubed`, `spectral_current_rerouting_binding`), packaged in sibling `tetrahedron-plaquette-hinge-spectral-bridge.lean`. Certified 85-dps witness: `computations/probes/k4_colour_tower_slots_k2/k4-colour-tower-slots-k2.witness.json` (Bean `qou-rmkn`).",
    },
  ],
});
