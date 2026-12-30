import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Reviewed 2026-12-07: the leading law is backed clause by clause by sorry-free theorems in `QOU/Transcendental/Information/IdealGasFreeEnergy.lean`, starting from the divided-power partition function $\\gamma_N(Uz) = U^N\\gamma_N(z)$: `freeEnergy_eq` ($F = -T(N\\log U + \\log\\gamma_N(z))$), `freeEnergy_scaling` ($F(U') - F(U) = -NT(\\log U' - \\log U)$), `pV_eq_NT` ($-xF'(x) = NT$, the ref) and `freeGas_anomaly_iff` (the corrected law $PV = NT(1 + c)$ holds for this free gas exactly when $c = 0$). A single collecting theorem is not added, to keep the module at one archimedean statement per the per-theorem transcendental ratchet. The 2026-11-15 failing review (Lean a structure, correction step a non-sequitur) predates the current Lean and the current proof, which no longer derives the correction; the corrected form is stated as a conjecture inside the block." },
    { kind: "caveat", date: "2026-11-29", body: "Until 2026-12-07 the Lean reference was `IdealKnotGas`, a structure carrying the gas data, not a theorem; the sibling theorems such as `ideal_gas_full` take the equation of state $P_qV_q = NT_q(1 + \\hbar_q^2\\langle\\mathfrak{S}_q\\rangle/[2]_q)$ as a hypothesis, so the equation of state for $N$ non-interacting particle knots is not derived." },
    { kind: "status", date: "2026-12-03", body: "The leading law is now derived in `QOU/Information/IdealGasSiteCounting.lean` (issue #11000), sorry-free and without an equation-of-state hypothesis, in divided powers (owner, 2026-12-03). Over any commutative semiring the configuration sum over $N$ knots on $U$ sites is $(Uz)^N$ (`partitionSum_eq`). The Gibbs partition function is the divided power $\\gamma_N(Uz)$ in a commutative ring with a `DividedPowers` structure, so no factorial is inverted: $N!\\,\\gamma_N(Uz) = (Uz)^N$ (`factorial_mul_dpPartition`) and $U^N\\gamma_N(U'z) = U'^N\\gamma_N(Uz)$ (`dpPartition_scaling`). The logarithm enters only at the archimedean step: $F = -T\\log\\gamma_N(Uz)$ gives $F(U') - F(U) = -NT(\\log U' - \\log U)$ exactly (`freeEnergy_scaling`, in `QOU/Transcendental/Information/IdealGasFreeEnergy.lean` behind the transcendental boundary), and $-xF'(x) = NT$ for the real extension (`pV_eq_NT`). Only the site count enters, so no volume is needed; $T$ is a free parameter. The anomaly-corrected law, stated as the class `AnomalyCorrectedScaling`, holds for this free gas only with zero correction (`freeGas_anomaly_iff`), so the correction still needs a site-count-dependent boundary term and remains unproved." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:quantum-ideal-gas-law",
  title: "Quantum ideal gas law",
  tags: [
    "ideal-gas",
    "statistical-mechanics",
    "equation-of-state",
    "q-anomaly",
    "noether",
    "hydrogen",
  ],
  lean: { ref: "qou:QOU.Information.IdealGasSiteCounting.pV_eq_NT",
    validation: "not_checked",
  },
  uses: ["prop:site-count-power-law", 
    "meqou-geometry-and-mass:def:quantum-pressure",
    "meqou-geometry-and-mass:def:quantum-volume",
    "meqou-geometry-and-mass:rem:noether-theorem-callout",
  ],
});
