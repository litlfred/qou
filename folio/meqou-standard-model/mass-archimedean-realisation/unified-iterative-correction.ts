import { remark } from "../../schema/builders";

export default remark({
  label: "rem:unified-iterative-correction",
  renamedFrom: ["prop:unified-iterative-correction"],
  title:
    "Unified iterative LP-dual correction: per-step Wedderburn " +
    "projection over all partitions $\\lambda \\vdash k$ for " +
    "$k = 2, \\ldots, K$, starting at $A = 1$ (no special cases)",
  lean: { ref: "qou:QOU.Archimedean.ConfinedKnotBinding.Unified.unified_iterative_correction",
    validation: "not_checked",
  },
  uses: [
    "rem:wigner-np-pairing",
    "prop:partition-shadow-prices",
    "meqou-foundations:def:q-resolvent",
  ],
  cites: [
    "kerov1996",
    "feray-meliot2012",
    "satula1997",
    "ame2020",
  ],
  tags: [
    "wigner-energy",
    "iterative-correction",
    "partition-22",
    "q-hook-walk",
    "binding",
    "restartable-witness",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Remark: the block defines the unified correction; its support beyond the inequality u_lambda >= 0 is a comparison with AME2020. Its one proved part, the minimality of the subtrahend 1/[k]_q!, is argued in the text. The Lean unified_iterative_correction covers only the telescoping for the single partition (2,2)." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration unified_iterative_correction proves that the step increments telescope to $\\Delta_{22}\\,w_{22}\\,(L_A - 2)$ for the single partition $(2,2)$; the per-partition formula $B_\\lambda(Z, N)$ for general $\\lambda$ and the vanishing of $u_\\lambda$ on one-dimensional blocks are not formalised." },
    { kind: "caveat", date: "2026-10-11", body: "Two inconsistent definitions of $C_\\lambda$: `rem:unified-iterative-correction` uses $C_\\lambda = m_e\\,H_q(\\lambda)$ (the $q$-hook product), while the retired shadow-price conjecture (fsh-guts) carries $C_\\lambda = w_\\lambda\\,h/2$ as the class field `C_eq`. At $(2,2)$ these give $6.2893$ MeV and $m_e w h/2 = 0.00887$ MeV; no stated map relates them. Neither is derived: the hook value is asserted universal and fails for six of the seven mass-formula coefficients, and the factorisation $u^*_\\lambda = C_\\lambda S_\\lambda(Z,N,A)$ is a class field the stated LP cannot produce, since its dual constraints carry no $(Z,N)$." },
    { kind: "status", date: "2026-09-12", body: "The producer `hecke_core_legacy.unified_iterative_correction` sums over every enumerated λ and applies the q-Laplacian resolvent `ρ_λ(s_*)`; omitting the resolvent moves the total by 4.12× at A=2 and 9.87× at A=4. `u_λ` is not a Frobenius LP shadow price (`QOU.ParticleInteractions.y_0_eq_zero_of_radical`). `QOU.MassTheory.UICFunctionalSelection.gate_not_a_function_of_displayed_data`: the displayed summand is even in the trace, so a sign gate on it is not a function of the displayed data. The totals are wrong-signed against AME2020.", see: "docs/audits/2026-09-12-uic-functional-resolution.md" },
  ],
});
