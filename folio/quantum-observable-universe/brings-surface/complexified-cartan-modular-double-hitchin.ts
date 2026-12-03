import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:complexified-cartan-modular-double-hitchin",
  title:
    "Complexified Cartan scaling, the modular-double tetrahedron, and the Fuchsian zero-mode ratio on Bring's surface",
  lean: {
    ref: "qou:QOU.BringsSurface.ComplexifiedCartanModularDoubleHitchinBridge.gysin_split_exact_bring_g4",
    validation: "validated",
  },
  cites: [
    "edge1978",
    "riera-rodriguez-1992",
    "kashaev1998",
    "chekhov-fock1999",
    "faddeev-kashaev-volkov2000",
    "dimofte-gaiotto-gukov2013",
    "verlinde1988",
  ],
  uses: ["def:brings-surface", "lem:brings-euler-characteristic"],
  proofs: ["prf:complexified-cartan-modular-double-hitchin"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/probes/complexified_cartan_modular_double_hitchin_probe.py",
    witness:
      "computations/probes/complexified-cartan-modular-double-hitchin.witness.json",
    status: "verified",
  },
  tags: [
    "brings-surface",
    "cartan-decomposition",
    "modular-double",
    "hitchin-section",
    "verlinde-formula",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-02",
      body: "Formalised across `QOU.BringsSurface.ComplexifiedCartanModularDoubleHitchinBridge` (`cartanDiag`, `cartanAdjoint_root_scaling`, `LoxodromicPolarSplit.polar_identities`, `gysin_split_exact_bring_g4`, `no_vonDyck245_surjection_to_A5`, `ModularDoubleQWeylTetrahedron.cross_comm_zpp`, `modularSwapEquiv`, `standardBishiftModularDouble`, `cleared_modular_double_casimir_comm`, `algebraic_milnor_wood_splitHiggs`, `goldman_strata_partition_g4`, `bring_spin_and_verlinde_counts`) over `[CommRing R]` / `ℤ` with zero transcendental imports (`outside boundary: 0`), and `QOU.Transcendental.BringsSurface.ComplexifiedCartanHitchinArchimedean` (`fuchsianZeroModeDensity_bring_eq_bringZeroModeValue`, resolving `qou-006b` / `qou-mokg` without opaque existentials). Companion 85-dps proton-pinned witness: `computations/probes/complexified-cartan-modular-double-hitchin.witness.json` (also certifying `QOU.StandardModel.AlphaEmParabolicCosetDim`, Q1-Option 2).",
    },
  ],
});
