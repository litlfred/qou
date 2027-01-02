import { definition } from "../../schema/builders";

/**
 * The residual conjecture of the electron-shell capacity program: the shell
 * state space IS the self-square V ⊗ V of the angular object, rather than
 * merely having a dimension that agrees with it.
 *
 * Isolated by the owner ruling of 2026-06-20
 * (docs/audits/2026-06-20-shell-2n2-from-self-square-no-second-su2.md §Residual
 * conjecture): "the shell state space *is* the self-square [n]_q² of the
 * angular element (the V⊗V coproduct). Everything else is exact."
 *
 * Lean sibling carries the conjecture as a content-bearing class per
 * AGENTS.md §3b, plus the exact q-Clebsch-Gordan identity it needs and the
 * sub-shell decomposition derived from it.
 */
export default definition({
  label: "def:shell-space-is-self-square",
  renamedFrom: ["conj:shell-space-is-self-square"],
  title:
    "The orbital object of a shell: the self-square of the angular object",
  lean: {
    ref: "qou:QOU.Molecular.ShellSpaceIsSelfSquare",
    validation: "not_checked",
  },
  uses: [
    "prop:shell-capacity-self-square",
  ],
  tags: [
    "shell-capacity",
    "self-square",
    "q-clebsch-gordan",
    "coproduct",
    "no-second-su2",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Relabelled conj:shell-space-is-self-square -> def:shell-space-is-self-square under the owner's one-rule card of 2027-01-01 (relayed by swarm manager #2, verbatim option: \"A Yes, one rule (Recommended)\"); `renamedFrom` kept; the earlier text is in the Recycle Bin at fsh-guts/retired-readings/conjecture-relabel-2027-01-01/. The block is an identification: the orbital object has no definition independent of the self-square. The Lean class ShellSpaceIsSelfSquare carries that identification as a hypothesis; qCG_self_square is proved for every n. Bean qou-cjl3; evidence docs/audits/2027-01-01-conjecture-lot-ntable-worker.md." },
    { kind: "note", date: "2026-12-15", body: "Relocated from prose when conj:orbital-space-normal-bundle went to the Recycle Bin (audit 2026-11-28 P0: false as stated; issue #14945): **Relation to the normal-bundle model.** [The orbital space at shell $n$ is the space of framing-$k$ sections of the normal bundle](#conj:orbital-space-normal-bundle) describes the same space $\\mathcal{O}_n$ geometrically, as framing-$k$ sections of the trefoil's normal bundle in :refterm[Bring's surface]{#brings-surface} cut off by a $q$-Laplacian eigenvalue bound. The two are independent descriptions of one object: the present conjecture supplies its categorical structure, the normal-bundle conjecture its geometric realisation. Establishing an isomorphism between them would close both at once." },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **NOT-A-CONJECTURE (definition in disguise).** 𝒪_n has no definition independent of V_{j_n}⊗V_{j_n}; the Lean class is \"shellDim n = [n]² (cleared)\" for a free `shellDim`. The identity [n]² = Σ[2ℓ+1] is the q-Clebsch–Gordan rule, proved (`qCG_self_square`). Content would come from an independent 𝒪_n, e.g. the normal-bundle conjecture. Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): proved for every $n$ in the Lean sibling as `qCG_self_square`." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The Lean sibling records this as `subshell_decomposition_of_self_square`, derived from the conjectural hypothesis rather than assumed alongside it, together with a concrete refuting witness `not_selfSquare_linear` showing that the class is not satisfied by an arbitrary dimension function." },
    {
      kind: "note",
      body: "Before `qCG_self_square`, only the $q = 1$ integer specialisation $\\sum_{\\ell<n}(2\\ell+1) = n^2$ was formalised; the $q$-deformed statement had been checked symbolically for $n = 1,\\ldots,8$ in `computations/shell_capacity_chebyshev_bridge.py`.",
    },
  ],
});
