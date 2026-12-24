import { conjecture } from "../../schema/builders";

export default conjecture({
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **VACUOUS-LEAN.** The retitling as a categorical dictionary conjecture is right: 𝔖_q, the transfer matrix and the Hilbert completion are not constructed, so this is not the Clay problem. The Lean `YangMillsMassGap` takes the transfer-matrix spectrum as free data and is instantiated by the crossing-graded model; `HasYangMillsMassGap` has a free `mass_gap_holds : Prop`. A gap over all braid classes would also need inf_β 𝔪(β) > 0, which fails if real zeros of Markov traces accumulate at q₀; no argument is given. Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
  ],
  label: "conj:yang-mills-mass-gap",
  title: "Continuum transfer-operator and Hilbert-completion conjecture over $q(x) > 1$ patches",
  tracking: ["qou-ii2k", "qou-yzp7", "qou-s028"],
  lean: {
    ref: "qou:QOU.LiftingDescent.MassGap.YangMillsMassGap",
    validation: "not_checked",
  },
  tags: [
    "tier:famous",
    "yang-mills",
    "mass-gap",
    "vacuum",
    "spectral-gap",
    "millennium",
    "kummer",
    "gm-torsion",
  ],
  cites: ["jaffe2006", "leitner2026"],
  uses: [
    "rem:ym-quantum-pressure-and-bogomolny",
    "ident:ym-categorical-dictionary",
    "quantum-observable-universe:prop:vacuum-state",
    "quantum-observable-universe:prop:crossing-energy-gap",
    "quantum-observable-universe:rem:aether-gm-torsion",
    "quantum-observable-universe:rem:kummer-filtration-obstruction",
    "quantum-observable-universe:conj:qou-obstruction-reduction",
  ],
});
