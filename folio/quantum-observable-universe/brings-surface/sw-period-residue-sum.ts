import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sw-period-residue-sum",
  lean: {
    ref: "qou:QOU.Brings.sw_period_eq_residue_sum",
    validation: "validated",
  },
  title: "The Seiberg–Witten period is an algebraic residue sum",
  cites: ["donagi1997"],
  uses: [
    "prop:mi-sw-abelianisation",
    "rem:brings-smoothness",
  ],
  proofs: ["prf:sw-period-residue-sum"],
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration sw_period_eq_residue_sum returns the period-residue identity as a field of the structure it takes as input; the identity itself, and its dependence on the enclosed pole set $E$, are not formalised.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Vanishing at every jet level — see `QOU.Brings.period_eq_zero_of_total_residue_vanishes`. Keystone label: the keystone `conj:sw-prolongation-period-eq-mean-qdim` still needs. The $z$-derivative coefficient map is — the operator `ddz` that `QOU.Brings.RamificationParityMonodromy` already defines for this exact setting —" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): , as it is by [The classical-jet prolongation of $\\lambda_{\\mathrm{SW}}$ is exact for $n \\ge 1$](#prop:sw-classical-jet-exactness)" },
  ],
});
