import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:schur-weyl-mass-decomposition",
  title:
    "Schur–Weyl decomposition of the atomic mass trace",
  lean: {
    ref: "qou:QOU.SchurWeyl.MarkovWeights.schur_weyl_mass_decomposition",
    validation: "leanok",
  },
  uses: [
    "meqou-geometry-and-mass:prop:two-row-schur-weyl-markov-decomposition", "prop:markov-pair-z2",
    "prop:shell-schur-weyl-self-duality",
  ],
  cites: ["wenzl1988", "jimbo1986", "macdonald1995"],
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
    script: "computations/tr_m_atom_via_transfer.py",
    witness: "computations/tr-m-atom-via-transfer.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-22",
      body: "`lean.ref` names one theorem for the whole statement, `schur_weyl_mass_decomposition`: the Markov trace exists, it is the weighted sum of the irreducible characters for every $n$ and every $x \\in H_n(q)$, the weights have the hook-content form, and they vanish when $\\lambda$ has a third row, over any commutative ring in which $q$ and every $1 - q^m$, $m \\neq 0$, are units. $\\chi^\\lambda$ is the character of the irreducible module of shape $\\lambda$ in Hoefsmit's form. The first derivation in the proof uses no cited result, so `provedIn` is removed; the second derivation, through quantum Schur–Weyl duality, is extra.",
    },
    {
      kind: "status",
      date: "2026-12-22",
      body: "`lean.ref` now points at `markov_trace_eq_sum_schur` (`lean/BraidKnotOctonion/SchurWeylMarkovWeights.lean`): every Markov trace with parameter $z = q^3/(q^2+1)$ equals $\\sum_{\\lambda \\vdash n} s_\\lambda(q, q^{-1})\\,[2]_q^{-n}\\, \\chi^\\lambda(x)$ for every $n$ and every $x \\in H_n(q)$, over any commutative ring in which $q$ and every $1 - q^m$, $m \\neq 0$, are units; this includes $\\mathbb{Q}(q)$. Here $s_\\lambda(q, q^{-1})$ is the sum over semistandard tableaux with two letters, and $\\chi^\\lambda$ is the trace of Hoefsmit's seminormal representation. `schurTwo_eq_hook_content` gives the hook-content form, `schurTwo_eq_zero_of_three_rows` the vanishing for three or more rows, and `exists_markovTraceFamily` the existence of such a trace. No `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound` only. The theorem holds for every $x$, so the atomic braid enters only as a special case and is not modelled in this file. Not formalised: that the seminormal representation is the Specht module, and the quantum Schur-Weyl duality of the second derivation in the proof. Beans qou-p48p, qou-m9sh. The older `SchurWeylMassDecomposition`, which assumes the identity, stays in the sibling file.",
    },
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
