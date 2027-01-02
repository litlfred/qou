import { remark } from "../../schema/builders";

export default remark({
  label: "rem:vacuum-epsilon",
  renamedFrom: ["conj:vacuum-epsilon"],
  title: "Reading: an $\\varepsilon$-relaxed vacuum loop",
  tags: ["surreal-numbers", "vacuum", "reading", "open-problem"],
  uses: ["meqou-geometry-and-mass:def:mass-identity", "meqou-foundations:def:surreal-standard-part-functor"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card of 2027-01-01, option tapped \"A Yes, one rule (Recommended)\": a known or proved fact plus a reading becomes a proposition with the reading in a remark; a reading or an undefined statement becomes a remark marked as a reading. The previous conjecture text is in the Recycle Bin at `fsh-guts/retired-blocks/appendix-surreals/2027-01-01-one-rule-restatements/`. The former statement asked every surreal universe to satisfy $E(\\text{unknot}) = \\varepsilon > 0$ in a block that derives $E(\\text{unknot}) = 0$; it had no truth value until the changed energy is defined. Its Lean target `QOU.AppendixSurreals.VacuumEpsilon'` (an existence statement over `opaque` declarations) is no longer cited; a remark carries no Lean." },
    { kind: "status", date: "2026-12-22", body: "Earlier: the Lean target was moved from the placeholder class `VacuumEpsilon` (field `residual = 0`, inhabited by `⟨0, rfl⟩`) to `VacuumEpsilon'`." },
  ],
});
