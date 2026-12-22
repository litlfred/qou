import { definition } from "../../schema/builders";

export default definition({
  label: "def:jet-prefix-block-idempotent",
  renamedFrom: ["conj:jet-prefix-gb-filtration"],
  defines: ["jet-prefix-block-idempotent"],
  title:
    "Jet-level prefix as the block-idempotent component of the confinement filtration (candidate Term 6)",
  lean: {
    ref: "qou:QOU.MassTheory.JetPrefixBlockIdempotent.sum_idempotent",
  },
  uses: [
    "def:confinement-level",
    "conj:confinement-grading-correspondence",
  ],
  tags: [
    "jet-level",
    "prefix-formula",
    "gb-filtration",
    "block-idempotent",
    "term-6",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (issue #17303). Former wording: **What the Lean covers.** `QOU.MassTheory.JetPrefixBlockIdempotent` proves, for pairwise orthogonal idempotents in any ring, that their sum $\\varepsilon$ is idempotent (`sum_idempotent`), that $x \\mapsto x\\varepsilon$ is a projection (`mul_eps_idem`), and that the sums over disjoint level sets are orthogonal (`mul_eps_of_disjoint`)." },
    { kind: "status", date: "2026-12-15", body: "Restated in block idempotent form by owner card tap 17:27:58Z 2026-12-15, option \"Block idempotent form\" (thread \"Define and report the T3 braid conjectures\", issue #14939). The confinement filtration is ascending by whole blocks, so the graded piece is cut out by a central idempotent and nothing is Groebner-Shirshov; the denominator uses restriction multiplicities, since dim Res V = dim V. The prefix formula is now a definition. The old Lean ref qou:BraidKnotOctonion.jet_prefix_gb_filtration is superseded. Old text in fsh-guts under retired-blocks/t3-braid-pullback-2026-12-15." },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`, `qou-z9ws`): `2026-08-30-context-classes-are-inhabited-by-zero.lean` inhabits `QOU.BraidKnot.JetPrefixGbFiltrationContext` at `Unit` and `0 = 0`.",
      see: "docs/audits/2026-08-30-context-classes-are-inhabited-by-zero.lean",
    },
    { kind: "status", date: "2026-11-21", body: "Demoted from `conj:jet-prefix-gb-filtration` (owner, #8526, 2026-11-21; bean qou-tm3c). The evaluation formula for $a_k$ is not proved: the Lean names it as a proposition and does not assert it. A proof needs the Gröbner–Shirshov filtration of $H_{3A}(q)$, the symbol map and the partial Markov trace, none of which is formalised. The previously listed `conj:confinement-grading-correspondence` was not used." },
  ],
});
