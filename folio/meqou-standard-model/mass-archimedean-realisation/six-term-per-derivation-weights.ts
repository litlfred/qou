import { definition } from "../../schema/builders";

export default definition({
  label: "def:six-term-per-derivation-weights",
  renamedFrom: ["conj:six-term-per-derivation-weights"],
  title: "The six-term assembly of the binding energy",
  lean: {
    ref: "qou:QOU.BraidKnot.SixTermPerDerivationWeights.binding_assembly",
    validation: "not_checked",
  },
  uses: [
    "def:six-term-mass-expression",
    "meqou-geometry-and-mass:prop:chirality-dual-space-derivation",
    "prop:full-pole-structure-mass-trace",
  ],
  cites: ["ame2020", "codata2022"],
  computation: {
    engine: "python",
    script: "computations/sweeps/paper_six_term_isotope_sweep.py",
    witness: [
      "computations/sweeps/paper-six-term-isotope-sweep.witness.json",
      "computations/codata-masses.witness.json",
    ],
    status: "verified",
  },
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Conjecture to definition: the assembly and its scales are chosen (owner card tap 2027-01-02 10:11:57Z, \"Yes, apply all the verdicts\", card cmsg_01CLiYvjTLE97k3bqmy2GDQM4mGEnYANhS3N9qbzbSZH32; verdicts in docs/audits/2027-01-02-archimedean-mass-conjectures.md). No number changed. Old text in fsh-guts/retired-blocks/one-rule-2027-01-02-mass-archimedean/." },
    {
      kind: "deprecated",
      date: "2026-11-28",
      body: "Conjecture audit M2 (docs/audits/2026-11-28-conjecture-audit-M2.md): verdict EMPIRICAL-IN-STATEMENT. A definition whose E_{0,beta} is the CODATA Q_beta; the Lean file is import-only; binding errors are large (4He -69%). Kept for the record; not to be reworked on its old basis.",
    },
    {
      kind: "caveat",
      date: "2026-11-16",
      body: "The headline 0.184% mean error is on TOTAL atomic mass with a CODATA nucleon baseline. On binding energy (same Table 3) the assembly gives D +3.7% but 3H -50.9%, 3He -22.3%, 4He -69.2%, 6Li -41.3%, 7Li -40.1%, 9Be -35.5%. The 'zero empirical fits' wording was replaced: no parameter is tuned, but E_{0,beta} is the CODATA Q_beta (CAL-2 proxy), not the ruled z_D base. Mass-pipeline flag; numbers unchanged.",
    },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The Lean module `lean/QOU/BraidKnot/SixTermPerDerivationWeights/binding_assembly.lean` " +
        "carries `atomic_mass` and the six per-derivation `term_weights` as physical quantities. " +
        "The `ℝ` is therefore forced by the statement itself rather than " +
        "chosen, so the block sits on the archimedean side of the §7c wall " +
        "by construction.",
    },
  ],

});
