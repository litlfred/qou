import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sw-period-residue-sum",
  lean: {
    ref: "qou:QOU.Brings.period_eq_zero_of_total_residue_vanishes",
    validation: "validated",
  },
  title: "The Seiberg–Witten period is an algebraic residue sum",
  cites: ["donagi1997", "forster1981", "ahlfors1979"],
  provedIn: { cite: "forster1981", locator: "Thm. 10.21 (residue theorem on a compact Riemann surface); the bounding-cycle form, the classical-jet vanishing and the bar-symmetry of the branch locus are argued in prf:sw-period-residue-sum" },
  uses: [
    "conj:mi-sw-abelianisation",
    "rem:brings-smoothness",
  ],
  proofs: ["prf:sw-period-residue-sum"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain (owner standing rule 2026-12-11): the residue-sum identity is the residue theorem, cited (provedIn forster1981); its Lean formalisation is tracked by bean qou-w8z3. The statement and proof no longer rely on conj:mi-sw-abelianisation (now a conjecture, qou-mgbh): $\\lambda_{\\mathrm{SW}}^{(n)}$ enters as a meromorphic form with poles at the branch points." },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration period_eq_zero_of_total_residue_vanishes takes the period-residue identity as a field of the structure SWPeriodResidue and derives from it that a vanishing residue total forces a vanishing period; the identity itself, and its dependence on the enclosed pole set $E$, are not formalised. The former lean.ref sw_period_eq_residue_sum is a projection of that field.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Vanishing at every jet level — see `QOU.Brings.period_eq_zero_of_total_residue_vanishes`. Keystone label: the keystone `conj:sw-prolongation-period-eq-mean-qdim` still needs. The $z$-derivative coefficient map is — the operator `ddz` that `QOU.Brings.RamificationParityMonodromy` already defines for this exact setting —" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): , as it is by [The classical-jet prolongation of $\\lambda_{\\mathrm{SW}}$ is exact for $n \\ge 1$](#prop:sw-classical-jet-exactness)" },
  ],
});
