import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tangent-torsor-lift",
  title: "Torsors under a tangent group: lifting and averaging",
  lean: { ref: "qou:QOU.LiftingDescent.tangent_torsor_lift",
    validation: "not_checked",
  },
  uses: ["prop:jet-prolongation"],
  proofs: ["prf:tangent-torsor-lift"],
  tags: ["tangent-group", "torsor", "non-abelian-cohomology", "partition-of-unity", "brane-tower"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "New block for the Lean module QOU/LiftingDescent/TangentTorsors.lean (bean qou-plof, frenkel1957): tangentExtension, exists_tangent_lift, LinearContraction, tangent_rel_iff, tangent_map_bijective, tower_map_bijective (bean qou-658f; owner tapped \"Style is good, do the rest\" on 2026-12-25). No sorry, no axiom." },
    { kind: "status", date: "2026-12-26", body: "Re-review fix 2026-12-26 (hidden hypothesis, owner standing rule 2026-12-11 case 2): part 3 now states that a linear contraction is natural in T, the field LinearContraction.naturality of the Lean; the proof of part 3 says where it is used." },
    { kind: "status", date: "2026-12-26", body: "Re-review round 2 fix 2026-12-26 (agreement fail, fix22-review-v1: lean.ref stated part 4's first sentence only): new bundle tangent_torsor_lift (split-extension facts of tangentExtension, exists_tangent_lift, tangent_rel_iff for every linear contraction, tangent_map_bijective, tower_map_bijective); lean.ref repointed. Statement and proof unchanged." },
  ],
});
