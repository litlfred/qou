import { conjecture } from "../../schema/builders";

export default conjecture({
  authorNotes: [
    {
      kind: "deprecated",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **FALSE (second form); VACUOUS-LEAN.** The ranks are said to be those of irreducible ℚ[S₅ × ⟨τ̂⟩]-modules. τ̂ is an involution, and the irreducible ℚ-representations of S₅ × C₂ have dimension ≤ 6 (S₅ irreps: 1,1,4,4,5,5,6, all realised over ℚ), so ranks 8, 20, …, 126 are impossible. The first form (sublattices of H₁^{⊕k(n)} with free k(n)) has any rank. Lean `MagicNumbersBring` has free `magicLattice`, satisfied by the identity. Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
  ],
  label: "conj:magic-numbers-bring",
  title:
    "Magic numbers $\\mathfrak{M} = \\{2, 8, 20, 28, 50, 82, 126\\}$ as ranks of $S_5$-stable Bring period sub-lattices",
  lean: {
    ref: "qou:QOU.Conjectures.MagicNumbersBring",
    validation: "not_checked",
  },
  uses: [
    "def:brings-coordinate-ring",
    "conj:homological-shell-condensation",
  ],
  cites: [
    "klein1884ikosaeder",
    "riera-rodriguez-1992",
    "kassel1995",
    "geckpfeiffer2000",
  ],
  tags: [
    "tier:E",
    "magic-numbers",
    "brings-surface",
    "period-lattice",
    "S5-symmetry",
    "shell-closure",
    "open-problem",
  ],
});
