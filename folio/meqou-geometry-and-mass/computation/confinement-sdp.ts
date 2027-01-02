import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:confinement-sdp",
  title:
    "Confinement as semidefinite program with matrix Frobenius positivity",
  lean: { ref: "qou:QOU.ParticleInteractions.confinement_sdp_optimal_pair",
    validation: "not_checked",
  },
  uses: ["prop:confinement-lp", "meqou-foundations:rem:hecke-algebra-from-braiding"],
  cites: ["boyd-vandenberghe-2004"],
  tags: [
    "semidefinite-programming",
    "confinement",
    "psd-cone",
    "matrix-frobenius",
    "cross-channel-coupling",
    "multi-operator-binding",
    "sdp-duality",
    "spectral-gap",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-14",
      body: "Proved here (case (a)). Statement narrowed to the real matrix model it is proved in: $T$ symmetric, $\\pi_\\lambda$ positive semi-definite, $n_{\\mathrm{target}} > 0$; the Slater hypothesis is dropped because it always holds there. `lean.ref` moved from `QOU.Mathlib.SDPStrongDuality.confinement_strong_duality` to `QOU.ParticleInteractions.confinement_sdp_optimal_pair` (sibling `confinement-sdp.lean`), which proves the full statement (items 1-3 on the primal side, the $Z_i$ multipliers, strong duality, and complementary slackness as the matrix equation $\\Phi^*(T - y_0^* I) = 0$) from the data alone; axioms `propext`, `Classical.choice`, `Quot.sound`. It does not use `ConfinementSDPData` or its `strong_duality` field. The declaration is basis-free (strangler `matrix-to-end`, owner 2026-12-12): $\\Phi$, $T$, $\\pi_\\lambda$ are `Module.End ℝ (EuclideanSpace ℝ (Fin N))`, the pairing is `LinearMap.trace`, the $P_i$ are linear maps $\\mathbb{R}^2 \\to \\mathbb{R}^N$ with adjoint for transpose, and it is the instance of `confinement_sdp_optimal_pair_of_finrank` (any real inner-product space of dimension $N \\ge 1$). The proof is direct and spectral (a unit eigenvector for the least eigenvalue of $T$ gives the primal optimum, and pairing the dual slack with it bounds every dual point), so it no longer rests on the general conic-duality theorem `confinement_strong_duality`. The `provedIn` field (Boyd-Vandenberghe §5.9) is removed because the statement is machine-checked here; Boyd-Vandenberghe stays in `cites` and in the narrative proof's remark. Superseded statement sentence, verbatim: \"The primal optimum is attained whenever the program is feasible. If moreover the program is strictly feasible (there is $\\Phi_0 \\succ 0$ with $\\mathrm{tr}(\\Phi_0) = n_{\\mathrm{target}}$ satisfying items 1 and 2 strictly), then strong duality holds, the dual is attained, and complementary slackness applies as the matrix equation [...]\"",
    },
    {
      kind: "status",
      date: "2026-12-09",
      body: "General SDP conic duality, Slater strong duality, and matrix complementary slackness are cited (`provedIn`) to Boyd–Vandenberghe §5.9; `QOU.Mathlib.SDPStrongDuality.confinement_strong_duality` machine-checks the strong-duality specialisation over $\\mathbb{R}$.",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body: "Strong duality for the real program is now proved (bean `qou-yc05`): `QOU.Mathlib.SDPStrongDuality.confinement_strong_duality` — for symmetric $T$, PSD $\\pi_\\lambda$, $n_{\\mathrm{target}} > 0$ — gives a primal optimum, a dual optimum with $y_\\lambda = 0$ and $\\langle T, \\Phi^*\\rangle = n_{\\mathrm{target}}\\,y_0^*$, with no supplied field. `realConfinementSDP` instantiates the context of `confinement_sdp` from it (Slater: `realConfinementSDP_slater`). The `R_q`-valued class `HasConfinementSDPStrongDuality` cannot be discharged by any theorem (`not_forall_hasConfinementSDPStrongDuality`: its optimum fields are free). Proposal for the owner: point `lean.ref` at `confinement_strong_duality`. Applied 2026-12-07 on the owner's card (\"Do all of these\"): `lean.ref` now points at `confinement_strong_duality` (previously `QOU.ParticleInteractions.confinement_sdp`), and the `R_q` class was retired to the Recycle Bin (`fsh-guts/retired-decls/2026-12-07-owner-proposals/`).",
    },
    {
      kind: "caveat",
      date: "2026-12-07",
      body: "Strong duality is formalised over $\\mathbb{R}$: `QOU.Mathlib.SDPStrongDuality.confinement_strong_duality` proves, for symmetric $T$, PSD $\\pi_\\lambda$ and $n_{\\mathrm{target}} > 0$, a primal optimum $\\Phi^*$, a dual optimum $y_0^*$ (with $y_\\lambda = 0$) and $\\langle T, \\Phi^*\\rangle = n_{\\mathrm{target}}\\,y_0^*$. It is conditional on the class `SlaterSeparation`, which `slaterSeparation_real` proves over $\\mathbb{R}$. Complementary slackness and the per-block matrix shadow prices are not stated as separate theorems, and the program is the real one, not the Hecke program over $R_q$.",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body: "Superseded caveat of 2026-11-29, kept verbatim: \"The Lean declaration confinement_sdp returns strong duality $\\mathrm{primal} = n_{\\mathrm{target}}\\,y_0^*$ under Slater feasibility as a field of its context; strong duality, complementary slackness and the matrix shadow prices for the Hecke confinement program are not formalised.\"",
    },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`, `qou-z9ws`): `2026-08-30-context-classes-hand-adjudicated.lean` shows `HasBindingMultiplicity` (`ElectronShell.lean`) carries unconstrained data (`mu := fun _ => 2`), making `NobleGasMultiOperator` jointly vacuous.",
      see: "docs/audits/2026-08-30-context-classes-hand-adjudicated.lean",
    },
  ],
});
