import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nsi-q-deformed-kernel",
  title: "Proof that the $q$-deformed kernel has a hard singularity at $\\hbar_q$",
  uses: ["lem:nsi-q-deformed-kernel"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-07", body: "The proof derives the hard singularity of [2]_q/(r^2 - hbar_q^2) at r = hbar_q (matches Lean `nsi_q_kernel_hard_singularity`, sorry-free) and states the kernel identification as a hypothesis (Lean takes it from a field of `NsiQDeformedKernelContext`). The earlier claims 'infinite barrier' and 'strictly stronger than 1/r^2' were dropped: the pole is simple, so the kernel changes sign across it. The statement asserts the inheritance unconditionally, so it needs to name the hypothesis." },
  ],
});
