import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:habiro-residue-sum-equivalence",
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Proved in Lean (bean qou-c74x, fill-lean wave): habiro_residue_sum_equivalence in QOU/MassTheory/MarkovTracePoleStructure.lean. For every Markov trace over a commutative ring with q = u^2, u and u^4+1 units and (u^4+1) z = u^6, it gives the cleared numerator N in Z[u] of tr(x), its finite Habiro expansion with deg a_k <= k (habiro_expansion, sequential division by 1 - u^(k+1)), the partial fractions P + A u^-e + B (u^4+1)^-m, and the equality of both evaluated forms with tr(x). The integer c of the old statement is 1. The Habiro ring and the embedding of Z[u] in it are toHabiro / toHabiro_injective in the same file. It had been restated as a conjecture by the result-completeness drain of 2026-12-11 (its lean.ref was a class that axiomatised the agreement).",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Restated as a conjecture by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rule 1), tracked by qou-c74x. The lean.ref is the class HabiroResidueSumEquivalence, which axiomatises the agreement. It also depends on prop:full-pole-structure-mass-trace and prop:gb-residue-spectral-sum. prop:borromean-h4-categorical-derivation listed it in uses[] without using it (removed). The prf: block is kept as a sketch.",
    },
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "**Convention-D 85-dps three-path witness wired (closes `qou-uabo`).** " +
        "Declared `computation` pointing to " +
        "`computations/markov/markov-pipeline-cross-validation.witness.json` " +
        "(`markov_pipeline_cross_validator.py`, 105 working / 85 output dps, " +
        "proton pin `q_at(105)`) and replaced the stale Schur–Weyl / " +
        "Convention-C decimals (`2.1225825095`, `1.5893934460`, `0.1774369242`) " +
        "with the verified Convention-D (`z_D = q_0^3 / (q_0^2 + 1)`) " +
        "evaluations across `p, n, D, T, 3He` via three genuinely independent " +
        "computational paths: Habiro cyclotomic series, exact `Q(u)` " +
        "Mittag-Leffler polar residue decomposition, and direct Hoefsmit " +
        "seminormal + Wenzl matrix trace (`rel_diff < 2e-99`).",
    },
    {
      kind: "note",
      date: "2026-11-20",
      body:
        "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): **Cross-validation infrastructure.** The check is run by\nthe formal derivation; output witness\n`markov-pipeline-cross-validation.witness.json` records:\n\n- Per-atom assertion `tr_M_at_q0_archimedean[atom]` with a relative\n  tolerance proportional to `AGREEMENT_RTOL = 1e-9`.\n- Diagnostic fields `realizer_value`, `term6_value`, `abs_diff`,\n  `rel_diff` for each common atom.\n- Asymmetric atom coverage (atoms present in only one input pipeline).\n\nThe validator skips when one of its inputs is absent (forward\ncompatibility), and uses the standard `WitnessBuilder` so\nthe formal derivation automatically reruns it whenever either input\nwitness changes.",
    },
    {
      kind: "note",
      date: "2026-11-20",
      body:
        "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): the Lean formalization does not take it as a premise",
    },
    {
      kind: "status",
      date: "2026-11-15",
      body:
        "**Witness-certified axiom removed from Lean (owner decision, bean " +
        "`qou-uabo`).** The Lean sibling no longer carries " +
        "`protonExample_archimedean_agreement_axiom` or the `protonExample` " +
        "instance. That axiom equated an opaque integer polynomial evaluated " +
        "at `√q₀` with the decimal `2.1225825095` read from a Python witness, " +
        "i.e. it put a witness-certified number into a formal premise. The " +
        "proton identity " +
        "is not claimed (its conjecture block was retired on 2026-12-27); " +
        "the cross-pipeline numerical agreement stays in this block's table.",
    },
  ],
  title:
    "Habiro completion ≡ Gröbner–Shirshov residue spectral sum (equivalence)",
  lean: {
    ref: "qou:QOU.MassTheory.MarkovTracePoleStructure.habiro_residue_sum_equivalence",
    validation: "not_checked",
  },
  uses: ["prop:full-pole-structure-mass-trace", "prop:gb-residue-spectral-sum", "prop:markov-trace-habiro-mittag-leffler"],
  proofs: ["prf:habiro-residue-sum-equivalence"],
  cites: ["habiro2004", "jones1987"],
  tags: [
    "habiro-ring",
    "cyclotomic-completion",
    "markov-trace",
    "residue",
    "spectral-sequence",
    "equivalence",
    "computational-witness",
  ],
  computation: {
    engine: "python",
    script: "computations/markov/markov_pipeline_cross_validator.py",
    witness: "computations/markov/markov-pipeline-cross-validation.witness.json",
    status: "verified",
  },
});
