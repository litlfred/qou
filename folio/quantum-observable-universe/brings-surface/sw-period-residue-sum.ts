import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sw-period-residue-sum",
  lean: { ref: "qou:QOU.Transcendental.Brings.SWPeriodResidueSum.sw_period_residue_sum", validation: "leanok" },
  title: "The Seiberg–Witten period is an algebraic residue sum",
  cites: ["donagi1997", "forster1981", "ahlfors1979"],
  uses: [
    "conj:mi-sw-abelianisation",
    "rem:brings-smoothness",
  ],
  proofs: ["prf:sw-period-residue-sum"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Proved here (bean qou-w8z3): `sw_period_residue_sum` (`lean/QOU/Transcendental/BringsSurface/SWPeriodResidueSum.lean`). It gives the residue sum for every closed piecewise $C^1$ curve that avoids the poles, with winding number 1 around the poles in $E$ and 0 around the others; the residues of a form on $\\mathbb{P}^1$ summing to zero; residue zero for every derivative; six distinct branch points in the 2+4 position; and more than six partitions of $n$ for $n \\ge 5$. No `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound` only. Not in Lean: $H_1(\\mathbb{P}^1) = 0$, and the two decimal values of $|z|$ off the unit circle. The general theorem is `residue_theorem` (`lean/QOU/Transcendental/MathlibExt/ResidueTheorem.lean`). This supersedes the notes below; the sibling `.lean` file is the older partial model." },
    { kind: "status", date: "2026-12-11", body: "Fill-lean wave (bean qou-w8z3, partial): the circle case of the residue-sum identity is proved in Lean as prop:sw-period-residue-sum-circle (`QOU.Transcendental.Brings.SWResidue.circleIntegral_principal_parts`). The algebraic steps of prf:sw-period-residue-sum are in QOU/Core/SWBranchLocus.lean over a commutative ring: `branch_palindromic` and `branch_reduction` (bar-symmetry and the reduction to C), `cubic_values` (C(-2), C(-1), C(2), disc C = -80000), `branchPoly_separable` (Bezout certificate S Delta + T Delta' = 8000: six distinct poles) and `residue_lderiv_eq_zero` (classical-jet vanishing). The 2+4 position of the branch points relative to the unit circle is in Lean (fill-lean wave 3, 2026-12-11): `cubic_root_unique` (Core, over an ordered commutative ring: at most one root of C below -243/125) and `QOU.Transcendental.Brings.SWBranchPosition.branch_points_on_unit_circle` (one archimedean step, the intermediate value theorem: C has a unique real root w0 in (-2,-1), and exactly two zeros of Delta, a conjugate pair with z + 1/z = w0, lie on |z| = 1). Still cited, not in Lean: the residue theorem for a general bounding cycle." },
    { kind: "status", date: "2026-12-11", body: "Fix round after independent review (2026-12-11): the lean field (formerly `QOU.Brings.period_eq_zero_of_total_residue_vanishes`) is dropped. That declaration does not formalise the cited result (see the caveat or status note), so it could not serve as the Lean proof of the statement; the block is case (c), proved by the citation in provedIn, and its Lean formalisation is tracked by bean qou-w8z3. The sibling .lean file is kept as a partial model." },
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
