import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cottingham-np-split",
  lean: {
    ref: "qou:QOU.EightfoldWay.DiquarkQuadrupoleIsobaricIdentity.diquark_quadrupole_and_cottingham_type_b_package",
    validation: "leanok",
  },
  title:
    "Diquark squared-charge quadrupole $S_3$ cancellation, $\\mathrm{SU}(6)$ spin--flavour polarization contrast, Pell-hyperbola Euclidean Cottingham reduction, and $O(Q^{-11})$ dipole power counting",
  uses: [
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "prop:type-b-higgs-pole-split",
    "prop:borromean-diquark-quadrupole-split",
  ],
  cites: [
    "cottingham1963",
    "gasser-leutwyler1975",
    "walker-loud-carlson-miller2012",
    "gasser-hoferichter-leutwyler-rusetsky-2020",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/eightfold_way/cottingham_and_type_b_np_split_probe.py",
    witness: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  proofs: ["prf:cottingham-np-split"],
  tags: [
    "cottingham",
    "isospin",
    "diquark",
    "quadrupole",
    "type-b-hecke",
    "beta-decay",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Owner card 2026-12-11, verbatim \"Extend the Dec 7 rule to all\": the cited Lean is restated symbolic in q (and in the masses); its q0-window, decimal-q0 and measured-mass enclosures are retired to fsh-guts (retired-lean/q0-windows-2026-12-11). The evaluation at q_0 stays in prose (Evaluation at q0), with no Lean." },
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Proved at Stage T2 over arbitrary `[CommRing R]` / `[IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ`, `outside boundary: 0`) in `QOU/EightfoldWay/DiquarkQuadrupoleIsobaricIdentity.lean` (`qIsoCleared_full_S3_trace_zero`, `su6_spin_flavor_weighted_contrast`, `su6_unpolarized_flavor_contrast_zero`, `qIsoCleared_eq_chargeQuad_on_quark_alphabet`, `cottingham_angular_partial_fraction`, `cottingham_pell_hyperbola_identities`, `ghlr_sub_wlcm_born_cleared_eq_pauli_f2`, `cottingham_uv_power_counting_cleared`, `cottingham_type_b_strong_pos_and_em_pullback`, and bundled package `diquark_quadrupole_and_cottingham_type_b_package`), paired with single-theorem Stage-T5 Archimedean companion `QOU/Transcendental/EightfoldWay/CottinghamElasticBornReal.lean` (`cottingham_born_exact_asymptotics_and_bracket`, `debt: 0`) and 85-dps witness `computations/eightfold_way/cottingham-type-b-np-split.witness.json` for bean `qou-w4m3` (`RT-04`, `RT-05`).",
    },
  ],
});
