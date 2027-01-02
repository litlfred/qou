import { conjecture } from "../../schema/builders";

/**
 * The number of normal-form terms of the quotient atom.
 */
export default conjecture({
  tracking: ["qou-cj07"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Equality proved exactly for every Z <= 20 (was: computed for Z <= 14). Script computations/quotient_atom_term_count_modp.py; note docs/audits/2027-01-02-quotient-atom-term-count-z20.md. Owner card 2027-01-02, \"Yes, one PR\". Old text in fsh-guts (retired-blocks/meqou-standard-model/shell-closure-nf-term-count-2027-01-02)." },
    {
      kind: "status",
      date: "2027-01-01",
      body: "Growth of $|c_Z|$ corrected on the owner's card of 2027-01-01: it increases within each parity, not from each $Z$ to the next ($c_1 = 1$ and $|c_2| = q - q^{-1}$, which is below 1 for $q$ near 1).",
    },
    {
      kind: "status",
      date: "2027-01-01",
      body: "Statement replaced on the owner's card of 2027-01-01: the three ranges of the growth ratio were false (the table had 30 terms at Z = 6; the count is 24, `QOU.Molecular.QuotientAtom.termCount_five_six_laurent`). The Lean carrier is now the new statement as an open proposition; the upper bound is `quotientAtom_termCount_le`. The older notes describe the former statement. Open conjecture, tracked by bean qou-cj07.",
    },
    {
      kind: "deprecated",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **FALSE (Lean form); INTENT-MISMATCH; VACUOUS-LEAN.** The Lean class (term count constant between consecutive magic numbers) contradicts the block's own table: Z = 4, 5 are both non-magic but n(4) = 6, n(5) = 24 (`QOU.Audit.ChunkC.shellClosure_contradicts_table`). The .md states a different claim (γ-bands with decimal thresholds 1.2/1.4/3/4 on Z ≤ 8), which is a numerical pattern. The colocated file still had `instance canonical` with n ≡ 0. Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): (witness [`chebyshev-pairing-engine.witness.json`](../../../computations/chebyshev-pairing-engine.witness.json))." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "conj:shell-closure-nf-term-count",
  title: "Term count of the quotient atom",
  lean: { ref: "qou:QOU.Molecular.NormalFormConjectures.QuotientAtomTermCount",
    validation: "not_checked",
  },
  uses: ["def:electron-shell-braid-capacity"],
  cites: ["iwahori1964", "jones1987"],
  tags: [
    "tier:E",
    "normal-form",
    "quotient-ideal",
    "hecke-algebra",
    "shell-closure",
  ],
});
