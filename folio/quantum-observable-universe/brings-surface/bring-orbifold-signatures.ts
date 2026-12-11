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
      date: "2026-12-11",
      body: "Result-completeness drain (owner standing rule 2026-12-11, rules 3 and 4): the statement keeps what is derived from the action (cone points and genera of the 19 orientable quotients, their orbifold Euler characteristic, and the fixed-point criterion for $(g,c)$). The table of the 19 reflecting quotients, which the Lean only checks for consistency (`sigRefl` is probe data), moves to `rem:bring-orbifold-reflection-quotients`. lean.ref names the new bundle `orbifold_signatures_statement` (`QOU/BringsSurface/BringOrbifoldSignaturesStatement.lean`).",
    },
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "Bean `qou-u81q`, owner card 2026-11-28 (\"Both\"). Lean, sorry-free: `QOU/BringsSurface/BringOrbifoldSignatures.lean`. The cone points of every `B/H` are derived from class distributions and fixed-cell counts. The `B/(H × c)` table is computed by `computations/probes/bring_orbifold_signatures_probe.py` and checked in Lean for consistency (orbifold Euler characteristic, mirror criterion, valid underlying surfaces); it is not derived there. The class distributions of the 19 subgroup classes come from the enumeration probe of `bring-symmetry-quotients`.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Supporting module (owner ruling 2026-12-11, Formalise now; partial; not the lean.ref): `QOU.Brings.OrbifoldSignaturesBlock.orbifold_signatures_block` in `QOU/BringsSurface/BringOrbifoldSignaturesBlock.lean`, sorry-free. The lean.ref bundle `orbifold_signatures_statement` covers the statement as it stands. This module derives in addition the fixed cells of every element of $S_5$, counted over the 120 darts for one element per class and carried to every conjugate by the dart bijection x ↦ yx, and identifies them with the inputs of the cone formula. Still not derived in Lean: the class distributions of the 19 subgroup classes (enumeration probe), the Burnside and orbit–stabiliser steps from fixed cells to cone points, and the table of the reflecting quotients (`rem:bring-orbifold-reflection-quotients`), which comes from the quotient complexes of the probe `computations/probes/bring_orbifold_signatures_probe.py`. A direct kernel computation of stabilisers over explicit subgroups ran out of memory on this machine. Tracked in bean `qou-a56g`.",
    },
  ],
});
