import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pimsner-popa-tl6-tl9",
  title: "The Pimsner–Popa constant of $\\mathrm{TL}_6 \\subset \\mathrm{TL}_9$ with the Jones trace is $[2]_q^{-6}$",
  lean: { ref: "qou:QOU.Confinement.PimsnerPopaTL.pimsnerPopaIneq_TL_iff",
    validation: "not_checked",
  },
  uses: ["thm:jones-markov-trace"],
  cites: ["pimsner-popa-1986", "jones1983", "goodman-delaharpe-jones1989"],
  proofs: ["prf:pimsner-popa-tl6-tl9"],
  tags: ["pimsner-popa", "temperley-lieb", "conditional-expectation", "jones-trace", "bratteli-diagram"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.Confinement Lean module with no block (bean qou-luez, epic qou-qm2d). Module: lean/QOU/Confinement/PimsnerPopaTL.lean, no sorry and no axiom. The equivalence is pimsnerPopaIneq_TL_iff; the direction 'λ = δ⁻⁶ works' is pimsnerPopaIneq_TL, from the general inequality MathlibExt.PimsnerPopa.condExp_ge_smul and the column inequality QOU.Confinement.PimsnerPopaGap.ppColumn_le; the converse is MathlibExt.PimsnerPopa.le_of_condExp_ge at the block (6,3), where PimsnerPopaGap.slack vanishes. The Bratteli data (embed, smallDim, bigIdx, smallIdx) and the weights jonesWeight are definitions in PimsnerPopaGap.lean; that this multimatrix model is TL₆ ⊂ TL₉ is the standard description, not a Lean theorem. Lean is over ℝ (base-ring strangler). The sibling module PimsnerPopaGap.lean also evaluates bounds at q₀; none of that enters this block." },
  ],
});
