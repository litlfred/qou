import { theorem } from "../../schema/builders";

export default theorem({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `em_spectral_completeness` proves that over a ring with two eigenvalues whose difference is a unit there are two nonzero orthogonal idempotent $2 \\times 2$ matrices summing to the identity; that these are the central idempotents of $\\mathrm{End}_{\\mathbf{C}}(A \\otimes A)$, its freeness of rank $2$, the identification $V_- \\cong \\mathbf{1}$, and the spectral decomposition of $c_{A,A}$ are not formalised." },
  ],
  label: "thm:em-spectral-completeness",
  title:
    "Two-strand spectral completeness over a commutative ring $R$",
  lean: {
    ref: "qou:QOU.Archimedean.em_spectral_completeness",
    validation: "not_checked",
  },
  uses: ["prop:wedderburn-trace-identity"],
  computation: {
    engine: "python",
    script: "computations/rt_c23_singlet_sign_core.py",
    witness: "computations/rt-c23-singlet-sign-core.witness.json",
    status: "verified",
  },
  tags: [
    "spectral-completeness",
    "wedderburn",
    "central-idempotent",
    "frobenius",
    "commutative-ring",
    "two-strand",
    "gauge-channel",
    "uniqueness",
  ],
});
