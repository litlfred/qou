import { proof } from "../../schema/builders";

export default proof({
  label: "prf:kron-groebner-elimination",
  of: "prop:kron-groebner-elimination",
  title: "Proof of the Kron–Gröbner elimination proposition",
  uses: ["prop:kron-groebner-elimination", "def:electrical-network", "prop:kron-reduction"],
  lean: {
    ref: "qou:MathlibExt.Electrical.KronGroebnerElimination.kron_groebner_elimination_package",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-01",
      body: "Lean, sorry-free, by item in `MathlibExt/Electrical/KronGroebnerElimination.lean`. Item 1: `buchberger_kcl_spoly_mem_ideal`, `cleared_kron_degree_identity`, `buchberger_kcl_spoly_eq_cleared_kron`, `buchberger_kcl_spoly_eliminates_phi0`; Item 2: `buchberger_kcl_elimination_eq_kron_schur`; Item 3: `ohm_kcl_series_elimination`, `buchberger_degree2_series_resistance`, `ohm_kcl_quadratic_elimination`, `kennelly_cleared_spoly`, `kennelly_delta_to_star_exact`; Item 4: `block_kcl_elimination_eq_dirichlet_to_neumann`.",
    },
  ],
});
