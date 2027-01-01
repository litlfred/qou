import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:q-beta-c-k-recursion-from-habiro-q-difference",
  title:
    "$c_k$ precision-ladder recursion: the ladder as a finite sum of $q$-exponentials",
  lean: {
    ref: "qou:QOU.QBeta.CKRecursion.HabiroLadderRecursion",
    validation: "not_checked",
  },
  uses: [
    "meqou-foundations:prop:q-difference-coefficient-recursions",
    "lem:hahn-exton-second-order-qdifference",
    "prop:q-beta-over-e0-classical-vanishing",
    "meqou-geometry-and-mass:prop:t-beta-markov-frobenius-collapse",
    "meqou-foundations:prop:alpha-em-habiro-bar-involution",
    "meqou-foundations:rem:markov-trace-inductive-limit",
    "meqou-geometry-and-mass:prop:coloured-jones-q-holonomic",
  ],
  proofs: [
    "rem:q-bessel-c-k-recurrence-cfinite",
  ],
  cites: ["jones1987", "wenzl1988", "habiro2004cyclotomic", "koelink1994", "garoufalidis-le-2005"],
  computation: {
    engine: "sympy",
    script:
      "computations/qbeta/qbeta_c_k_recursion_scaffold.py",
    witness:
      "computations/qbeta/qbeta-c-k-recursion-scaffold.witness.json",
    status: "experimental",
  },
  tags: [
    "q-beta",
    "habiro",
    "precision-ladder",
    "recursion",
    "q-difference",
    "scaffolding",
    "categorical-derivation",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Restated (bean qou-xpmj). The conjecture asked for a recursion with constant coefficients for the c_k and derived it from a q-difference equation. That implication fails (`QDifferenceLadder.exists_ladder_without_recursion`). For a finite sum of q-exponentials the recursion holds for (q;q)_k c_k (`habiroLadderRecursion_heat`), with the sign (-1)^(j-1) in front of e_j, which the old text left out. What stays open is that the ladder is such a sum.",
    },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean reference HabiroLadderRecursion is a class: the statement of the recursion for a given ladder and kernel. An instance exists for finite sums of q-exponentials (habiroLadderRecursion_heat); none is claimed for the ladder of the paper.",
    },
    {
      kind: "status",
      body: "**Scaffolding.** The Lean structure + applyRecursion method form a\nworking recursion engine; the compute scaffold demonstrates two toy\nkernels (depth-1 geometric, depth-2 underdetermined-from-seeds-alone).\nThe categorical $F(q)$ construction remains the open keystone for the\n$1\\,\\mathrm{ppQ}$ target.",
    },
  ],
});
