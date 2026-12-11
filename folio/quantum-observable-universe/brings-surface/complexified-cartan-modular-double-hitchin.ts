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
      date: "2026-12-11",
      body: "Result-completeness drain (owner standing rule 2026-12-11, rules 3 and 4): kept items 1 and 3, the $A_5$ obstruction of item 2 and the algebraic Milnor--Wood bound of item 4 with the Fuchsian datum and the parity counts, all in the new bundle `complexified_cartan_statement` (lean.ref; the old ref `gysin_split_exact_bring_g4` proved exactness on a model type defined as $\\mathbb{Z}^8 \\oplus \\mathbb{Z}/6$). The uniformisation index, $H_1(T^1B)$, the Goldman and $w_2$ readings, the Verlinde match (a definition in Lean) and the $2/(3\\pi)$ density move to `rem:complexified-cartan-hitchin-context`. Title changed from \"... and the Fuchsian zero-mode ratio on Bring's surface\".",
    },
    {
      kind: "status",
      date: "2026-12-02",
      body: "Formalised across `QOU.BringsSurface.ComplexifiedCartanModularDoubleHitchinBridge` (`cartanDiag`, `cartanAdjoint_root_scaling`, `LoxodromicPolarSplit.polar_identities`, `gysin_split_exact_bring_g4`, `no_vonDyck245_surjection_to_A5`, `ModularDoubleQWeylTetrahedron.cross_comm_zpp`, `modularSwapEquiv`, `standardBishiftModularDouble`, `cleared_modular_double_casimir_comm`, `algebraic_milnor_wood_splitHiggs`, `goldman_strata_partition_g4`, `bring_spin_and_verlinde_counts`) over `[CommRing R]` / `ℤ` with zero transcendental imports (`outside boundary: 0`), and `QOU.Transcendental.BringsSurface.ComplexifiedCartanHitchinArchimedean` (`fuchsianZeroModeDensity_bring_eq_bringZeroModeValue`, resolving `qou-006b` / `qou-mokg` without opaque existentials). Companion 85-dps proton-pinned witness: `computations/probes/complexified-cartan-modular-double-hitchin.witness.json` (also certifying `QOU.StandardModel.AlphaEmParabolicCosetDim`, Q1-Option 2).",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Owner ruling 2026-12-11 (Formalise now); partial. The old `BringUnitTangentH1 := (Fin 8 → ℤ) × ZMod 6` built the item-2 isomorphism into a type. New Lean, sorry-free: `QOU.BringsSurface.UnitTangentGysin.bring_unit_tangent_h1` in `QOU/BringsSurface/BringUnitTangentGysin.lean` proves, for any group H in an exact sequence ℤ → H → ℤ⁸ → 0 whose fibre class has order 6, that H ≃ ℤ⁸ × ℤ/6 (`gysin_split`), with the 120 darts and χ = −6 taken from the map (`BringMapChain.bring_chi`); `gysin_hypotheses_consistent` shows the hypotheses are satisfiable. Cited, not formalised: the Gysin sequence of the circle bundle, the Euler class of T¹B being χ(B), and H₁(B) ≅ ℤ⁸. Items 1, 3 and 4 remain proved at the declarations listed in the note above; they could not be collected into one theorem here because `ComplexifiedCartanModularDoubleHitchinBridge` imports `Mathlib.RingTheory.PowerSeries.Derivative`, whose olean is missing from this machine's Mathlib cache. Item 4's identification of Euler numbers with Goldman components and the theta-characteristic and Verlinde counts are cited formulas. Tracked in bean `qou-kfjr`.",
    },
  ],
});
