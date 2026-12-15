import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:reeb-hodge-continuum-maxwell-limit",
  lean: { ref: "qou:QOU.QuantumNetworks.reeb_hodge_continuum_maxwell_limit" },
  title: "Discrete exterior Maxwell laws on cell complexes and the $O(a^2)$ Reeb--Hodge continuum limit",
  uses: [
    "prop:twisted-discrete-quantum-pressure", "def:electrical-network", "thm:qem-cartan-line-projection"],
  cites: ["weyl1923", "maxwell1873treatise2", "dorfler-bullo2013"],
  proofs: ["prf:reeb-hodge-continuum-maxwell-limit"],
  tags: [
    "electrical-network",
    "discrete-exterior-calculus",
    "hodge-star",
    "reeb-metric",
    "maxwell-equations",
    "continuum-limit",
    "poynting-theorem",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Lean, sorry-free over generic `[CommRing R]` and `[Field K]` (`0` `ℝ`/`ℂ` imports): `MathlibExt/Electrical/CartanMaxwellContinuumLimit.lean` (`DiscreteCellComplex`, `d0T_comp_d1T`, `discrete_gauss_magnetic_and_faraday`, `discrete_gauge_invariance`, `discrete_ampere_implies_charge_continuity`, `discrete_ibp_curl`, `discrete_poynting_energy_balance`, `second_diff_eq_a_sq_second_deriv_add_O_a4`, `reeb_hodge_anisotropy_and_continuum_wave_error`) and sibling `reeb-hodge-continuum-maxwell-limit.lean` (`QOU.QuantumNetworks.reeb_hodge_continuum_maxwell_limit`).",
    },
  ],
});
