import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-fourier-model-spectral-sobolev",
  title: "Proof of the discrete spectrum and Sobolev embedding in the $q$-Fourier model",
  lean: { ref: "qou:MathlibExt.DiagonalOperator.QFourier.q_fourier_model_every_item" },
  uses: ["prop:q-fourier-model-spectral-sobolev", "def:q-fourier-model"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (issue #17303). Former wording: **What the Lean covers.** `QOU.FluidDynamics.QFourierModel.q_fourier_model_spectral_sobolev` proves, for real $q > 1$: that $[k]_q^2 \\to \\infty$, from the bound $q^{k-1} \\le [k]_q$ (`qInt_ge_pow`); that $\\sum_{k \\ge 0} (1 + [k]_q^2)^{-1}$ converges; and the Cauchy--Schwarz inequality of part (c) on every finite set of modes. In the Lean, $[k]_q$ is the ring-first sum $\\sum_{j<k} q^j p^{k-1-j}$ over $k \\in \\mathbb{N}$, with $p$ standing for $q^{-1}$; the theorems hold for every $p \\ge 0$, and the case $pq = 1$ is the one used here. Not formalised, and argued only in the prose above: that this sum equals $[k]_q$ for $p = q^{-1}$; the negative modes, which enter through $[k]_q = [-k]_q$; the recursion $[k+1]_q = q[k]_q + q^{-k}$ and the monotonicity it gives; self-adjointness, non-negativity, the spectrum and the multiplicities; compactness of the resolvent of a diagonal operator whose entries tend to infinity; and the passage from finite sums to the full series, with continuity of the sum." },
  ],
});
