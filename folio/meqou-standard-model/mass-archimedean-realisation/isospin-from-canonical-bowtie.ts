import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:isospin-from-canonical-bowtie",
  title:
    "Canonical $\\mathrm{SU}(2)_I$ isospin from the operator-valued $\\bowtie_K$ interface (regularised crystal extension)",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.IsospinFromCanonicalBowtie",
    validation: "not_checked",
  },
  uses: [
    "prop:crystal-isospin-degeneracy",
    "conj:inter-nucleon-channel-color-tube",
    "ident:flavor-split-aether-mass",
    "meqou-foundations:def:bar-involution",
  ],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/_li_2_q_util.py",
    witness:
      "computations/m-p-borromean-verification-50dps.witness.json",
    status: "verified",
  },
  cites: [
    "kashiwara1991",
    "wenzl1988",
    "lusztig1990",
    "wigner1937",
  ],
  authorNotes: [
    {
      kind: "deprecated",
      date: "2026-11-28",
      body: "Conjecture audit M2 (docs/audits/2026-11-28-conjecture-audit-M2.md): verdict NOT-A-CONJECTURE. A 305 ppm fit; the class holds whenever ratio := formula, so it asserts nothing. Kept for the record; not to be reworked on its old basis.",
    },
  ],
  tags: [
    "isospin",
    "duality-d9",
    "bowtie-interface",
    "regularised-crystal-functional",
    "bar-anti-symmetric-residue",
    "flavor-split",
    "axiom-class",
    "open-problem",
    "conditional-on-class",
  ],
});
