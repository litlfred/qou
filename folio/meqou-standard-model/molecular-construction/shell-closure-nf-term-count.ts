import { conjecture } from "../../schema/builders";

/**
 * Shell closure is detectable from NF term count in the quotient atom model.
 */
export default conjecture({
  authorNotes: [
    {
      kind: "deprecated",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **FALSE (Lean form); INTENT-MISMATCH; VACUOUS-LEAN.** The Lean class (term count constant between consecutive magic numbers) contradicts the block's own table: Z = 4, 5 are both non-magic but n(4) = 6, n(5) = 24 (`QOU.Audit.ChunkC.shellClosure_contradicts_table`). The .md states a different claim (γ-bands with decimal thresholds 1.2/1.4/3/4 on Z ≤ 8), which is a numerical pattern. The colocated file still had `instance canonical` with n ≡ 0. Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): (witness [`chebyshev-pairing-engine.witness.json`](../../../computations/chebyshev-pairing-engine.witness.json))." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "conj:shell-closure-nf-term-count",
  title: "Shell closure from NF term count",
  lean: { ref: "qou:QOU.Molecular.ShellClosureNFTermCount",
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
