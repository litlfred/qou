import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-beta-c-k-recursion-from-habiro-q-difference",
  renamedFrom: ["conj:q-beta-c-k-recursion-from-habiro-q-difference"],
  title:
    "$c_k$ precision-ladder recursion: the ladder as a finite sum of $q$-exponentials (a reading)",
  uses: [
    "meqou-foundations:prop:q-difference-coefficient-recursions",
    "lem:hahn-exton-second-order-qdifference",
    "prop:q-beta-over-e0-classical-vanishing",
    "meqou-geometry-and-mass:prop:t-beta-markov-frobenius-collapse",
    "meqou-foundations:prop:alpha-em-habiro-bar-involution",
    "meqou-foundations:rem:markov-trace-inductive-limit",
    "meqou-geometry-and-mass:prop:coloured-jones-q-holonomic",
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
    "reading",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 18:37Z, verbatim option \"Apply all, one PR per group\" (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMTYxy6EDPi1j9JpaMqRgHPy, \"Apply the verdicts for the Habiro-Plancherel, surreal and predicted-spectra conjectures?\"), applying Carl's Jan 1 rule (ruling PR #22398): conjecture to remark, marked as a reading. The hypothesis is on F = Q_beta/(Q_A cos alpha_eff), which is not a defined ring element, so the statement is a reading. The implication \"finite sum of q-exponentials => depth-d recursion for N_k\" is already meqou-foundations:prop:q-difference-coefficient-recursions (item 3, Lean QOU.QBeta.QDifferenceLadder.ladder_recursions), which the text cites. The Lean ref QOU.QBeta.CKRecursion.HabiroLadderRecursion (a class: the statement of the recursion) is dropped from the block, and so is proofs: rem:q-bessel-c-k-recurrence-cfinite (a remark is not proved); the Lean file, with habiroLadderRecursion_heat, stays. Pre-edit text in fsh-guts retired-text/habiro-plancherel-relabels-2027-01-01." },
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
