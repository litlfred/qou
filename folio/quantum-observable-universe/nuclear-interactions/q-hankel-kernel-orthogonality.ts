import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-hankel-kernel-orthogonality",
  title: "Orthogonality and normalisation of the q-Hankel kernel",
  lean: { ref: "qou:QOU.Core.QHankelInversionCut.winSmall_kernel_orthonormal" },
  proofs: ["prf:q-hankel-kernel-orthogonality"],
  uses: ["prop:lattice-jacobi-window-identity"],
  cites: ["koornwinderswarttouw1992"],
  tags: ["q-bessel", "q-hankel-transform", "orthogonality"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, q-Hankel cluster). Lean, sorry-free: `QHankelInversionCut.winSmall_kernel_orthonormal`; `latticeBox` is G_n, `kernel` is H_n, `qExpEulerSum Q Q n` is E_n, and `WinSmall` is the order of quantifiers of the statement. The Lean proof stays in the ordered ring: `null_latticeBox_darboux_lower`, `null_latticeBox_darboux_raise` (2), `bottom_state_bound_tau` (3), `latticeBox_orthogonality_cut'` (Step 4), `winSmall_darboux_step` and `latticeBox_unit_normalization_cut` (Step 5). It assumes an archimedean ordered commutative ring in which positive elements are units, which is an archimedean ordered field. The remarks on K = R and on the Hahn–Exton function are not in this Lean theorem." },
  ],
});
