import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-mass-markov",
  title: "Categorical mass as Markov trace",
  uses: [],
  tags: [
    "mass",
    "categorical-trace",
    "markov-trace",
    "frobenius",
    "nakayama",
    "hecke-algebra",
  ],
  lean: { ref: "qou:QOU.SchurWeyl.MarkovQuotientCounit.singleLevelMass",
    validation: "not_checked",
  },
  computation: {
    engine: "python",
    script: "computations/canonical_isospin_pyhecke.py",
    witness:
      "computations/canonical-isospin-pyhecke.witness.json",
    status: "verified",
    requires: ["pyhecke"],
  },
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration CategoricalMassMarkov is a structure holding an additive endomorphism and a family of sections, with additivity and orbit lemmas only; the equality of single-level categorical mass with |∫_A ρ(β_K)| is not formalised there. Since 2026-12-04 the lean.ref points at singleLevelMass (BraidKnotOctonion/MarkovQuotientCounit.lean), which states the mass as a definition; no_algHom_eq_quotTrace excludes the former hypothesis ∫_A = ε for a bialgebra counit. Relating ρ(β) on the braid-group carrier to the Hecke carrier there is open." },
    {
      kind: "note",
      body:
        "Lean sibling is archimedean by construction (AGENTS.md §7c): Term 1 of the unified mass formula is the real absolute value `term_one := |tr_M T_w|` (in MeV), so the Markov algebra is typed over `Module ℝ` with `tr_M : A →ₗ[ℝ] ℝ`. The ordering/absolute-value content lives on the observable side of the substrate→archimedean wall — the mass is a genuine real observable, not a gratuitous ℝ-specialisation of otherwise-generic Markov-trace combinatorics.",
    },
  ],
});
