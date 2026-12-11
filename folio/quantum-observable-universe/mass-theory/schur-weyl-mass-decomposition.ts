import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:schur-weyl-mass-decomposition",
  tracking: ["qou-m9sh"],
  title:
    "Schur–Weyl decomposition of the atomic mass trace",
  lean: {
    ref: "qou:QOU.BraidKnot.SchurWeylMassDecomposition",
    validation: "not_checked",
  },
  uses: [
    "prop:markov-pair-z2",
    "prop:shell-schur-weyl-self-duality",
  ],
  cites: ["wenzl1988", "jimbo1986", "macdonald1995"],
  provedIn: {
    cite: "wenzl1988",
    locator:
      "§3, Thm. 3.4 and Cor. 3.6 at level r = 2 (quantum-trace / Schur–Weyl decomposition of the Temperley–Lieb Markov trace over ≤2-row partitions with Schur/hook-content weights s_λ(q,q⁻¹)/[2]_q^n; R-matrix duality in jimbo1986)",
  },
  proofs: ["prf:schur-weyl-mass-decomposition"],
  tags: [
    "schur-weyl",
    "wedderburn",
    "mass",
    "hook-product",
    "partition",
    "hecke-algebra",
  ],
  computation: {
    engine: "python",
    script: "computations/atom_level_wedderburn_tower.py",
    witness:
      "computations/atom-level-wedderburn-tower.witness.json",
    status: "verified",
    requires: ["mpmath", "numpy", "scipy"],
  },
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Cited result (owner card 2026-12-11, verbatim option \"Cite + Lean bean (Recommended)\"): the result is proved in wenzl1988 (see provedIn), and this paper does not re-prove it in Lean. The lean.ref `QOU.BraidKnot.SchurWeylMassDecomposition` is a structure whose decomposition field carries the identity; it is a wrapper and proves nothing. Formalising the cited theorem in Lean is bean qou-m9sh." },
    {
      kind: "status",
      date: "2026-12-09",
      body: "The level-$2$ quantum-trace / Schur–Weyl decomposition $\\mathrm{tr}_M(x) = \\sum_{\\ell(\\lambda)\\le 2} (s_\\lambda(q,q^{-1})/[2]_q^n)\\chi^\\lambda(x)$ and its hook-content closed form are cited (`provedIn`) to Wenzl §3, Thm. 3.4 / Cor. 3.6 ($r=2$), Jimbo (1986), and Macdonald Ch. I, §3.",
    },
    {
      kind: "note",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`, `qou-z9ws`): `2026-08-30-context-classes-hand-adjudicated.lean` records the empty-partition witness that prompted retiring the `QOU.BraidKnot.schur_weyl_mass_decomposition` context wrapper.",
      see: "docs/audits/2026-08-30-context-classes-hand-adjudicated.lean",
    },
    {
      kind: "caveat",
      date: "2026-09-06",
      body:
        "**Two false axioms deleted from the sibling `.lean`.** " +
        "`a_eq_one_three_channels_axiom` (partitions of 3 number 3) and " +
        "`additive_wedderburn_missing_partitions_axiom` both quantified " +
        "over every `SchurWeylMassDecomposition` as though its " +
        "`partitions` field were the complete partition list. It is free " +
        "data: the only field relating it to anything, `decomposition`, is " +
        "satisfiable for any list by choosing `markovTrace` to match, so " +
        "the list can be empty. Refuted by " +
        "`not_a_eq_one_three_channels` and " +
        "`not_additive_wedderburn_missing_partitions`. The cited " +
        "combinatorics is not in dispute -- 3 is the number of partitions " +
        "of 3 -- but neither Lean statement said that. A statement that " +
        "did would quantify over `Nat.Partition 3`, or the structure would " +
        "carry a completeness field; that refactor is not guessed at here.",
      see: "docs/audits/2026-09-06-q-analysis-uniqueness-axioms-are-false.md",
    },
  ],
});
