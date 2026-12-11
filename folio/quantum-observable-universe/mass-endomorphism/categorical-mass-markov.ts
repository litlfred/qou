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
  lean: { ref: "qou:QOU.SchurWeyl.CategoricalMassMarkovStatement.categorical_mass_markov",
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
    {
      kind: "status",
      date: "2026-12-07",
      body: "lean.ref repointed from the definition singleLevelMass to categorical_mass_markov (BraidKnotOctonion/CategoricalMassMarkovStatement.lean): the descended pairing on A = H_n/rad is non-degenerate and no algebra homomorphism A → K equals ∫_A (n ≥ 2, characteristic 0), and the pairing on H_n(q) itself is degenerate for n ≥ 3 (wtrace_degenerate_of_three_strands, any field). The mass stays a definition. The framing-corrected invariance is proved on the Jimbo braid carrier (JonesNormalisation: jonesFn_conj, jonesFn_peel, jonesFn_peel_neg), not on this carrier. Sorry-free; axioms propext, Classical.choice, Quot.sound.",
    },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration CategoricalMassMarkov is a structure holding an additive endomorphism and a family of sections, with additivity and orbit lemmas only; the equality of single-level categorical mass with |∫_A ρ(β_K)| is not formalised there. Since 2026-12-04 the lean.ref points at singleLevelMass (BraidKnotOctonion/MarkovQuotientCounit.lean), which states the mass as a definition; no_algHom_eq_quotTrace excludes the former hypothesis ∫_A = ε for a bialgebra counit. Relating ρ(β) on the braid-group carrier to the Hecke carrier there is open." },
    {
      kind: "note",
      body:
        "Lean sibling is archimedean by construction (AGENTS.md §7c): Term 1 of the unified mass formula is the real absolute value `term_one := |tr_M T_w|` (in MeV), so the Markov algebra is typed over `Module ℝ` with `tr_M : A →ₗ[ℝ] ℝ`. The ordering/absolute-value content lives on the observable side of the substrate→archimedean wall — the mass is a genuine real observable, not a gratuitous ℝ-specialisation of otherwise-generic Markov-trace combinatorics.",
    },
  ],
});
