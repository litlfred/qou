import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cottingham-inelastic-breit-darwin",
  lean: {
    ref: "qou:QOU.EightfoldWay.CottinghamInelasticAndBreitDarwin.cottingham_inelastic_and_breit_darwin_package",
    validation: "leanok",
  },
  title:
    "Natural-unit $(\\hbar c)^3$ magnetic-polarizability Cottingham subtraction, spin-2 Compton cancellation, $\\mathrm{SU}(6)$ Breit--Darwin hyperfine mass-recoil, and relativistic Foldy--Darwin finite-radius dilution",
  uses: ["def:constituent-magnetic-moment"],
  cites: [
    "cottingham1963",
    "de-rujula-georgi-glashow1975",
    "walker-loud-carlson-miller-2012",
    "gasser-leutwyler-rusetsky-2020-epjc",
    "gasser-leutwyler-rusetsky2021-plb",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/eightfold_way/cottingham_inelastic_polarizability_probe.py",
    witness: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  proofs: ["prf:cottingham-inelastic-breit-darwin"],
  tags: [
    "cottingham",
    "polarizability",
    "hyperfine",
    "isospin",
    "eightfold-way",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Owner card 2026-12-11, verbatim \"Extend the Dec 7 rule to all\": the cited Lean is restated symbolic in q (and in the masses); its q0-window, decimal-q0 and measured-mass enclosures are retired to fsh-guts (retired-lean/q0-windows-2026-12-11). The evaluation at q_0 stays in prose (Evaluation at q0), with no Lean." },
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Proved at Stage T2 over arbitrary `[CommRing R]` and `[IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ/ℂ`, `outside boundary: 0`) in `QOU/EightfoldWay/CottinghamInelasticAndBreitDarwin.lean` (`polarizability_dipole4_and_wlcm_dipole3_cleared`, `glr_spin2_wilson_cancellation`, `su6_hyperfine_unlike_pair_cancellation`, `breit_darwin_first_order_hyperfine_recoil`, `breit_em_hyperfine_nucleon_contrast`, `constituent_kinetic_recoil_cleared`, `foldy_darwin_recoil_identities`, and bundled package `cottingham_inelastic_and_breit_darwin_package`), paired with single-theorem Stage-T5 Archimedean companion `QOU/Transcendental/EightfoldWay/CottinghamInelasticPolarizabilityReal.lean` (`cottingham_inelastic_dipole_integrals_and_sub_kev_enclosure`, `debt: 0`) and 85-dps witness `computations/eightfold_way/cottingham-inelastic-polarizability.witness.json` for bean `qou-w5m4`.",
    },
  ],
});
