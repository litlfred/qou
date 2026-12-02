import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tetrahedron-plaquette-hinge-spectral-bridge",
  of: "thm:tetrahedron-plaquette-hinge-spectral-bridge",
  title: "Proof of the simplicial facet–cycle, non-abelian hinge-fold, and spectral scaling theorem",
  uses: [
    "thm:tetrahedron-plaquette-hinge-spectral-bridge",
    "def:electrical-network",
    "prop:kron-reduction",
    "prop:kron-groebner-elimination",
  ],
  lean: { ref: "qou:QOU.Nuclear.TetrahedronPlaquetteAndSpectralBinding.yekutieli_hinge_stokes_factorization" },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Lean, sorry-free by item in `QOU/Nuclear/TetrahedronPlaquetteAndSpectralBindingBridge.lean` and `QOU/MassTheory/MTower/SpectralLoopCurrentBridge.lean`: Item 1 (`simplex_counts_A2_A3_A4`, `k3_vs_k4_facet_cycle_dichotomy`, `kron_and_hinge_fold_identities`), Item 2 (`yekutieli_hinge_stokes_factorization`, `frobSq_transpose_mul_of_mul_transpose_eq_one`, `frobSq_add_le_two_mul`, `hinge_frob_frustration_lower_bound`), Item 3 (`flux_twisted_resolvent_deriv_eq_current`, `cubic_casimir_generating_series`, `spectral_pole_enhances_k1_by_inv_hbar_cubed`, `spectral_current_rerouting_binding`, `spectral_deuteron_scale_enclosures`, `k4_plaquette_and_hinge_enclosures`).",
    },
  ],
});
