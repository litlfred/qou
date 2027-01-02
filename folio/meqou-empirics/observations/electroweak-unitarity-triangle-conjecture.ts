import { identification } from "../../schema/builders";

/**
 * Conditional physical-bridge hypothesis for Wave-4 Phase 1A (qou-w4e2):
 * packages 3x3 skew-Cayley CKM unitarity, correlated (Ft^*, tau_n^*) coupling cancellation,
 * and self-contained two-coupling projective Georgi-Quinn-Weinberg running.
 * Formalised as `ElectroweakTriangleAndWeinbergRGClass` with zero global instances.
 */
export default identification({
  label: "ident:electroweak-unitarity-triangle-and-weinberg-rg",
  title:
    "Nearest-neighbor $3 \\times 3$ skew-Cayley CKM generator hierarchy, correlated $(\\mathcal{F}t^\\star, \\tau_n^\\star)$ weak rates, and projective two-coupling Weinberg running",
  lean: {
    ref: "qou:QOU.StandardModel.ElectroweakTriangleAndWeinbergRG.ElectroweakTriangleAndWeinbergRGClass",
  },
  uses: [
    "meqou-standard-model:thm:electroweak-unitarity-triangle-and-weinberg-rg",
    "conj:alpha-em-two-loop-bloch-schwinger",
    "ident:electroweak-vev-fixed-point",
  ],
  cites: [
    "kobayashi-maskawa1973",
    "georgi-quinn-weinberg1974",
    "sirlin1980",
    "hardy-towner2020",
    "pdg2024",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/standard_model/electroweak_unitarity_triangle_probe.py",
    witness:
      "computations/standard_model/electroweak-unitarity-triangle.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: [
    "ckm-unitarity",
    "cayley-transform",
    "weinberg-angle",
    "renormalization-group",
    "beta-decay",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Tracked by bean qou-w4e2: packages the zero-instance hypothesis class `QOU.StandardModel.ElectroweakTriangleAndWeinbergRG.ElectroweakTriangleAndWeinbergRGClass` (constructive integer consistency `electroweakTriangleAndWeinbergRG_consistent` over `ℤ`) in `QOU/StandardModel/ElectroweakTriangleAndWeinbergRG.lean` and 85-dps witness `computations/standard_model/electroweak-unitarity-triangle.witness.json`.",
    },
  ],
});
