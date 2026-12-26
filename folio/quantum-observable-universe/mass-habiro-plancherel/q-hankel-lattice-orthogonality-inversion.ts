import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:q-hankel-lattice-orthogonality-inversion",
  title: "Orthogonality, inversion and Plancherel for the $q$-Hankel kernel on the Jackson lattice, on cuts",
  lean: {
    ref: "qou:QOU.Core.QHankelInversionCut.winSmall_inversion",
    validation: "not_checked",
  },
  uses: [
    "lem:hahn-exton-second-order-qdifference",
    "rem:hahn-exton-connection-prior-art",
  ],
  cites: ["koornwinderswarttouw1992"],
  proofs: ["prf:q-hankel-lattice-orthogonality-inversion"],
  tags: [
    "q-bessel",
    "hahn-exton",
    "q-hankel-transform",
    "orthogonality",
    "plancherel",
    "cut-form",
    "ordered-ring",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "New block for a QOU.Core Lean module with no block (bean qou-whlc, epic qou-qm2d). Modules: lean/QOU/Core/QHankelPochhammer.lean, QHankelEulerCut.lean, QHankelSeriesCut.lean, QHankelPhiCut.lean, QHankelLatticeCut.lean, QHankelLatticeBoundsCut.lean, QHankelLatticeNegCut.lean, QHankelLatticeDarbouxCut.lean, QHankelCasoratianCut.lean, QHankelLatticeBottomCut.lean, QHankelWindowCut.lean, QHankelOrthogonalityCut.lean, QHankelNormCut.lean, QHankelUnitNormCut.lean, QHankelInversionCut.lean (import tree, including QOU.Nuclear.QHankelGreenIdentity, without sorry or axiom). Part 1 is winSmall_kernel_orthonormal; part 2 (the lean.ref) is winSmall_inversion; part 3 is winSmall_plancherel. Supporting steps: latticeBox_orthogonality_cut' (orthogonality of distinct dilates), latticeBox_unit_normalization_cut (the norm), winSmall_shifted_norm (shifted windows).",
    },
    {
      kind: "note",
      date: "2026-12-26",
      body: "Scope: the Lean states the window-small forms over an Archimedean ordered commutative ring with positive elements units, for any unit 0 < t ≤ 1. The identification of G/E(Q) with the Hahn–Exton function J_ν(p^k; p²) when t = p^ν, and hence with the q-Hankel transform of Koornwinder–Swarttouw, is explained in the statement and proof and is not a Lean statement (the real-number versions of the chain were retired to fsh-guts, retired-lean/transcendental-per-theorem/qhankel-stage4d). The Lean covers 0 < t ≤ 1, that is ν ≥ 0 in that reading; the cited paper allows ν > −1. Morita's connection formula (QOU.HahnExtonConnection.connection_formula) is a separate open relink under rem:hahn-exton-connection-prior-art (triage R4).",
    },
  ],
});
