import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:borromean-baryon-mass-formula",
  title:
    "Borromean baryon mass formula with common Borromean term $\\mathfrak{m}_{\\mathcal{B}_3}(q)$",
  lean: {
    ref: "qou:QOU.Borromean.MassFormula",
    validation: "not_checked",
  },
  uses: [
    "def:borromean-baryon",
    "def:typed-crossing-operator",
    "conj:graded-hecke-energy-truncation-bound",
  ],
  cites: [
    "thurston1978",
    "kashaev1997",
    "murakami-murakami2001",
  ],
  tags: [
    "tier:E",
    "borromean",
    "baryon",
    "mass-formula",
    "topological-mass",
    "lambda-scale",
    "common-scale",
    "open-problem",
    "substrate-only",
    "vol-form",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Restated symbolically (owner ruling 2026-12-11, verbatim option \"Symbolic + remark (Recommended)\"). `QOU.Borromean.MassFormula` is now the conjecture itself, `∃ c, ∀ B, mass B = c + m_e · S(B)`, over any commutative ring with masses, Skein terms and m_e as symbols; proved: the common term cancels in every mass difference, and the conjecture is equivalent to orientation-independence of mass − m_e·S. Retired: the decimal volumes, the ℝ class BorromeanCommonScale with CODATA-fitted defaults, the zero placeholder skeinContribution, the rfl shape theorem and the field-only class. The 1015 ppm agreement, the two λ_scale targets and the witness moved to rem:borromean-baryon-mass-formula-measured-comparison. The §7c note of 2026-08-08 is superseded: the Lean is now ring-first. Open, not touched: delta-skein-substrate-identity.lean still carries its own copy of the decimal volume.",
    },
    {
      kind: "note",
      date: "2026-08-08",
      body: `(Superseded 2026-12-11.) **Base ring (§7c) — \`ℝ\` is load-bearing.** \`volBorromean := 7.32772474\` and \`vol_4_1 := 2.0298832128\` are decimal hyperbolic volumes, and \`BorromeanCommonScale\` carries \`positive : value > 0\`. Decimal geometric constants and an ordering field are archimedean by construction — this block sits on the observable side of the wall, where a mass formula belongs.`,
    },
  ],
});
