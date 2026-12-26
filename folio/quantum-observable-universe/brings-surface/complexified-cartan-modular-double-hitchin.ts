import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:complexified-cartan-modular-double-hitchin",
  title:
    "Complexified Cartan scaling, the modular-double tetrahedron, and the algebraic Milnor--Wood bound on Bring's surface",
  lean: {
    ref: "qou:QOU.BringsSurface.ComplexifiedCartanModularDoubleHitchinBridge.complexified_cartan_statement",
    validation: "not_checked",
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
      date: "2026-12-26",
      body: "Bean qou-kfjr: item 4 now also states that $2^{g-1}(2^g \\pm 1)$ are the Arf-invariant counts of quadratic refinements of the standard symplectic form on $\\mathbb{F}_2^{2g}$ ($136$ and $120$ on $\\mathbb{F}_2^8$), proved in `QOU.BringsSurface.ThetaArfCount` (`card_arf_refinements_closed`, `bring_theta_arf_counts`; product decomposition over the $g$ hyperbolic planes, no exhaustive search) and joined into `complexified_cartan_statement` through `spinCounts_eq_arf_counts`. The identification of theta characteristics with these refinements (Atiyah 1971, Johnson 1980), the Gysin sequence with $H_1(B) = \\mathbb{Z}^8$, and the Goldman and Verlinde readings stay cited in `rem:complexified-cartan-hitchin-context`.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Result-completeness drain (owner standing rule 2026-12-11, rules 3 and 4): kept items 1 and 3, the $A_5$ obstruction of item 2 and the algebraic Milnor--Wood bound of item 4 with the Fuchsian datum and the parity counts, all in the new bundle `complexified_cartan_statement` (lean.ref; the old ref `gysin_split_exact_bring_g4` proved exactness on a model type defined as $\\mathbb{Z}^8 \\oplus \\mathbb{Z}/6$). The uniformisation index, $H_1(T^1B)$, the Goldman and $w_2$ readings, the Verlinde match (a definition in Lean) and the $2/(3\\pi)$ density move to `rem:complexified-cartan-hitchin-context`. Title changed from \"... and the Fuchsian zero-mode ratio on Bring's surface\".",
    },
    {
      kind: "status",
      date: "2026-12-02",
      body: "Formalised across `QOU.BringsSurface.ComplexifiedCartanModularDoubleHitchinBridge` (`cartanDiag`, `cartanAdjoint_root_scaling`, `LoxodromicPolarSplit.polar_identities`, `gysin_split_exact_bring_g4`, `no_vonDyck245_surjection_to_A5`, `ModularDoubleQWeylTetrahedron.cross_comm_zpp`, `modularSwapEquiv`, `standardBishiftModularDouble`, `cleared_modular_double_casimir_comm`, `algebraic_milnor_wood_splitHiggs`, `goldman_strata_partition_g4`, `bring_spin_and_verlinde_counts`) over `[CommRing R]` / `ℤ` with zero transcendental imports (`outside boundary: 0`), and `QOU.Transcendental.BringsSurface.ComplexifiedCartanHitchinArchimedean` (`fuchsianZeroModeDensity_bring_eq_bringZeroModeValue`, resolving `qou-006b` / `qou-mokg` without opaque existentials). Companion 85-dps proton-pinned witness: `computations/probes/complexified-cartan-modular-double-hitchin.witness.json` (also certifying `QOU.StandardModel.AlphaEmParabolicCosetDim`, Q1-Option 2).",
    },
  ],
});
