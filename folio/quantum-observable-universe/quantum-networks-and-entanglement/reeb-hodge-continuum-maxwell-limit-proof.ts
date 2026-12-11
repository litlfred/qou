import { proof } from "../../schema/builders";

export default proof({
  label: "prf:reeb-hodge-continuum-maxwell-limit",
  of: "thm:reeb-hodge-continuum-maxwell-limit",
  title: "Proof of the discrete exterior Maxwell and Reeb--Hodge continuum limit theorem",
  uses: ["thm:reeb-hodge-continuum-maxwell-limit", "thm:qem-cartan-line-projection"],
  lean: { ref: "qou:MathlibExt.Electrical.reeb_hodge_anisotropy_and_continuum_wave_error" },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Lean, sorry-free by item in `MathlibExt/Electrical/CartanMaxwellContinuumLimit.lean`: Item 1 (`discrete_gauss_magnetic_and_faraday`, `discrete_gauge_invariance`), Item 2 (`d0T_comp_d1T`, `discrete_ampere_implies_charge_continuity`, `discrete_ibp_curl`, `discrete_poynting_energy_balance`), Item 3 (`second_diff_eq_a_sq_second_deriv_add_O_a4`), Item 4 (`reeb_hodge_anisotropy_and_continuum_wave_error`).",
    },
  ],
});
