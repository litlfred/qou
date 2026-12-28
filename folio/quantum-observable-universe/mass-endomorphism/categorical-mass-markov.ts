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
    { kind: "note", date: "2026-12-28", body: "The single-level mass is the trace itself, with values in K, no absolute value (owner card tap 2026-12-28 05:53Z, \"Open it, then drop the modulus\"). Lean: MarkovQuotientCounit.singleLevelMass. The absolute value belongs to the comparison with measurement (def:mass-identity). conj:hecke-mass-trace and the brane-tower formulas keep theirs." },
    { kind: "note", date: "2026-12-11", body: "Result-completeness drain (owner standing rule 2026-12-11, rules 2 and 3). The statement now names the hypotheses of the Lean declaration (field of characteristic zero, q non-zero and not a root of unity, n ≥ 2 for items 1–2 and n ≥ 3 for item 3) and lists exactly its three items; the definition of the single-level mass is unchanged (singleLevelMass). The braid-class invariance of the framing-corrected value, proved only on the Jimbo braid carrier, and the modulus/bar-parity section moved to rem:categorical-mass-markov-framing; the history note in that section was dropped from the prose. lean.ref unchanged: QOU.SchurWeyl.CategoricalMassMarkovStatement.categorical_mass_markov; sorry-free, axioms propext, Classical.choice, Quot.sound. Bean qou-um8z: relate the Jimbo state sum to wtrace so the invariance lands on this carrier." },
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
    {
      kind: "note",
      date: "2026-12-11",
      body:
        "Reviewer follow-up. (i) The proof's 'Which blocks survive' now gives the argument the Lean uses (HeckeTemperleyLieb/OcneanuWeight.lean, ocneanuWeight_conventionD_eq_zero_of_three_rows): the Ocneanu content product, whose cell factor at z = q^3/(q^2+1) is q^{2i}(q^{2(c+2)} - 1)/(q^2+1), c = j - i (checked with sympy), vanishing exactly at content -2, i.e. at the cell (2,0) of every shape with three or more rows; two-row shapes have c >= -1. The Jimbo state sum / quantum Schur–Weyl reading moved to a marked aside in rem:categorical-mass-markov-framing (uses updated: the proof no longer uses prop:quantum-schur-weyl-duality, the framing remark does). (ii) The orphan sibling categorical-mass-markov.lean (namespace QOU.BraidKnot, class MarkovAlgebra) is NOT this block's Lean; its docstring now says so, names categorical_mass_markov as the ref, and corrects its false claim that the quotient is one-dimensional (the block's A has dimension Catalan C_n). The previous note calling that sibling 'archimedean by construction' describes the abstract class only and does not bear on this block's lean.ref, which is over a field of characteristic zero. (iii) The proof now says the statement passes to the quotient H_n(q)/rad, which is the Temperley–Lieb algebra. lean.ref unchanged; Lean unchanged apart from the sibling's docstring.",
    },
  ],
});
