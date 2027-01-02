import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tetrahedral-drift-sweedler-euler",
  renamedFrom: ["prop:tetrahedral-drift-sweedler-mean-and-euler-operator"],
  title: "Tetrahedral drift cancellation, Sweedler geometric mean uniqueness, and the Euler derivation $q\\,\\partial_q$ on $R[q, q^{-1}]$",
  lean: {
    ref: "qou:QOU.StandardModel.TransferChannelCalculus.tetrahedral_sweedler_euler_package",
    validation: "trivial",
  },
  uses: [],
  cites: ["reshetikhin-turaev1990"],
  proofs: ["prf:tetrahedral-drift-sweedler-euler"],
  computation: {
    engine: "python+mpmath",
    script: "computations/standard_model/sm_ffz_vertex_row34_mirror_probe.py",
    witness: "computations/standard_model/sm-ffz-vertex-row34-mirror.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: ["tetrahedral", "laurent-polynomial", "euler-derivation", "ring-first"],
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-12-29",
      body: "The Lean `tetrahedral_sweedler_euler_package` collects ring identities on the four tetrahedral bond vectors (the drift sum vanishes, the second moment is isotropic), uniqueness of a positive square root under stated hypotheses, the Leibniz rule for the Euler derivation on Laurent polynomials, and four identities in `R[T, T⁻¹]`; the vanishing off-diagonal moment is a property of the chosen vectors, and the drift and pressure readings are names on these identities. Marked trivial under the owner ruling of 2026-12-22 (RT-3 rank 3, owner card 2026-12-29); bean qou-da6d.",
    },
    {
      kind: "status",
      date: "2027-01-01",
      body: "Moved from Annex C (`prop:tetrahedral-drift-sweedler-mean-and-euler-operator`) under bean `qou-axp1` Tranche A5a (owner move-not-copy ruling, 2027-01-01); kind (`proposition`) and `validation: \"trivial\"` preserved from source.",
    },
  ],
});
