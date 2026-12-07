import { proof } from "../../schema/builders";

export default proof({
  authorNotes: [
    { kind: "caveat", date: "2026-12-07", body: "Proof rewritten: the divergence is now derived as a logarithmic blow-up of the two-point integral as the non-adjacent separation d decreases to hbar_q (kernel positive on the approach neighbourhood, local integral ~ (pi/sqrt det Q) log(1/eta)). Conditional on the statement's hypotheses (K) (kernel identification of lem:nsi-q-deformed-kernel) and (B) (rest of the two-point integral bounded below), now named in the statement. Reads the statement's 'approach' as approach to the exclusion radius hbar_q, which matches Lean `QOU.NonSelfIntersection` (MassTheory/MobiusEnergy.lean, energyBarrier field). The old line 'at q = 1 strands pass freely' was dropped: the classical Moebius energy also diverges at a double point. The lean.ref target `QOU.Braiding.non_self_intersection` returns its context field `claim_energy_diverges`." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prf:non-self-intersection",
  title: "Proof of Obstruction to self-intersection",
  uses: ["cor:non-self-intersection", "lem:nsi-q-deformed-kernel"],
  lean: { ref: "qou:QOU.NonSelfIntersection",
    validation: "not_checked",
  },
});
