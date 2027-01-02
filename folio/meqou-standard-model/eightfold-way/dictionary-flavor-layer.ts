import { remark } from "../../schema/builders";

/**
 * Consolidated knot–particle–force dictionary with flavor layer.
 *
 * This remark synthesizes the eightfold-way classification developed
 * in this chapter with the knot-particle dictionary from Ch 9.
 * It adds the flavor quantum numbers (I₃, Y) to the existing
 * dictionary entries and notes which entries have derived vs open
 * charge assignments.
 */
export default remark({
  label: "rem:dictionary-flavor-layer",
  title: "The knot--particle--force dictionary: flavor supplement",
  interprets: "meqou-foundations:prop:three-fold-quantum-schur-weyl-channels",
  lean: {
    ref: "qou:QOU.Eightfold.HyperbolicMesonClaspAndDiquarkSplit.framedMesonClaspDatum_injective",
  },
  uses: [
    "rem:knot-particle-dictionary",
    "meqou-foundations:prop:a2-from-three-strands",
    "rem:flavor-charge-assignments",
    "prop:meson-octet-decomposition",
    "meqou-foundations:prop:three-fold-quantum-schur-weyl-channels",
    "prop:color-su3-from-g2",
    "prop:four-homogeneous-nearly-kahler-models",
  ],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/eightfold_way/eightfold_flavour_cartan_wigner_spinor_probe.py",
    witness:
      "computations/eightfold_way/eightfold-flavour-cartan-wigner-spinor.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Owner card taps by Carl, 2026-12-26: 13:12:03Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM4ZtW16ujmMHUm2HxYRrynC), verbatim \"The doublet; h is its A+ part\" (the T(2,8) word carries the Higgs doublet H, the boson h is its bar-even A+ part, 4_1 is the Higgs mass mechanism); and 14:17:20Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM65R8QtkHasmi3fmeLxMZG1), verbatim \"Restate both definitions\" (def:higgs-boson is the A+ part of the T(2,8) word; def:higgs-field is the Higgs mass mechanism, symbol \\mathfrak{K}_H). Former wording: \"$W$, $Z$ and Higgs bosons to the torus links $T(2,4)$, $T(2,6)$, $T(2,8)$,\". Wording only: no number, statement, label or Lean changed." },
    { kind: "status", date: "2026-12-25", body: "Hypercharge convention (owner card 2026-12-25, \"Q = T₃ + Y everywhere\"; docs/audits/2026-12-25-hypercharge-pdg-convention.md). Flavour hypercharge column Y renamed Y_s." },
    {
      kind: "note",
      date: "2026-11-23",
      body: "Framed meson clasp injectivity (`qou-8fw2`, `qou-3ttt`, `qou-qpj9`, `qou-8fl1`): `QOU/EightfoldWay/HyperbolicMesonClaspAndDiquarkSplit.lean` proves `Dmeson_K0_generationPair_swapped` (`D̄⁰ ↦ (4,2) ≠ (2,4) ↤ K⁰`), `claspMarkovTrace_separates_Dbar0_K0`, and `framedMesonClaspDatum_injective` across all five dictionary mesons (`pion`, `kaon`, `etaPhi`, `Dmeson`, `K0`).",
    },
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-12 integration of PR #22023 (QOU.StandardModel.CharmMixingDirectCPAndGammaAngleBridge; " +
        "witness charm-mixing-direct-cp-and-gamma-angle.witness.json): unitarity-triangle angle " +
        "gamma = 65.50 deg (-0.036 sigma), exact quartic GIM cancellation in D^0 mixing, and " +
        "strictly negative Delta A_CP sign lock.",
    },
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/dictionary-flavor-layer-0.svg", blockIndex: 0, hash: "23e461b5ae60" },
  ],

});
