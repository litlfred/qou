import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:confinement-sdp",
  title:
    "Confinement as semidefinite program with matrix Frobenius positivity",
  lean: { ref: "qou:QOU.Mathlib.SDPStrongDuality.confinement_strong_duality",
    validation: "not_checked",
  },
  uses: ["prop:confinement-lp", "rem:hecke-algebra-from-braiding"],
  cites: ["boyd-vandenberghe-2004"],
  provedIn: {
    cite: "boyd-vandenberghe-2004",
    locator:
      "§5.9 (conic Lagrangian dual, strong duality and complementary slackness for semidefinite programs under Slater's strict-feasibility condition)",
  },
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
