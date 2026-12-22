import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-orbifold-signatures",
  title: "Orbifold signatures of the symmetry quotients of Bring's surface",
  lean: { ref: "qou:QOU.Brings.OrbifoldSignatures.orbifold_signatures_statement" },
  uses: ["prop:bring-harmonic-types", "prop:bring-reflection-parity"],
  tags: ["brings-surface", "orbifold", "representation-theory", "quotients"],
  proofs: ["prf:bring-orbifold-signatures"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-22",
      body: "Bean `qou-a56g`: (i) and (iii) are proved in Lean for every subgroup $H$ of $S_5$. The cone points and the orbifold Euler characteristic come from counting orbits of $H$ on the cosets that are the cells (`QOU/BringsSurface/BringConePoints.lean`), and `MathlibExt/SubgroupsS5.lean` proves that every subgroup is conjugate to exactly one of 19. `quotient_signature` (`QOU/BringsSurface/BringQuotientClassification.lean`) puts the two together, so neither Burnside's lemma nor the enumeration probe is an input. Still open on the bean: the table of the reflecting quotients.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Result-completeness drain (owner standing rule 2026-12-11, rules 3 and 4): the statement keeps what is derived from the action (cone points and genera of the 19 orientable quotients, their orbifold Euler characteristic, and the fixed-point criterion for $(g,c)$). The table of the 19 reflecting quotients, which the Lean only checks for consistency (`sigRefl` is probe data), moves to `rem:bring-orbifold-reflection-quotients`. lean.ref names the new bundle `orbifold_signatures_statement` (`QOU/BringsSurface/BringOrbifoldSignaturesStatement.lean`).",
    },
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "Bean `qou-u81q`, owner card 2026-11-28 (\"Both\"). Lean, sorry-free: `QOU/BringsSurface/BringOrbifoldSignatures.lean`. The cone points of every `B/H` are derived from class distributions and fixed-cell counts. The `B/(H × c)` table is computed by `computations/probes/bring_orbifold_signatures_probe.py` and checked in Lean for consistency (orbifold Euler characteristic, mirror criterion, valid underlying surfaces); it is not derived there. The class distributions of the 19 subgroup classes come from the enumeration probe of `bring-symmetry-quotients`.",
    },
  ],
});
