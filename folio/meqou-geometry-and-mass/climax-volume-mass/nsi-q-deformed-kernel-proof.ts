import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nsi-q-deformed-kernel",
  title: "Proof that the $q$-deformed kernel has a hard singularity at $\\hbar_q$",
  uses: ["lem:nsi-q-deformed-kernel"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-07", body: "The proof derives the hard singularity of [2]_q/(r^2 - hbar_q^2) at r = hbar_q (matches Lean `nsi_q_kernel_hard_singularity`, sorry-free) and states the kernel identification as a hypothesis (Lean takes it from a field of `NsiQDeformedKernelContext`). The pole is simple, so the kernel changes sign across it." },
  ],
  lean: { ref: "qou:QOU.BraidsAndKnots.NsiKernel.nsi_kernel_every_item" },
});
