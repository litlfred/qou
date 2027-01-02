import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:graded-observational-completeness-and-inner-outer-ca",
  title:
    "Inner versus outer cellular-automaton decidability, guarded jet fixed points, and graded completeness across accuracy orders",
  lean: {
    ref: "qou:QOU.Information.graded_observational_completeness",
    validation: "not_checked",
  },
  proofs: ["prf:graded-observational-completeness-and-inner-outer-ca"],
  tags: [
    "goedel",
    "completeness",
    "incompleteness",
    "cellular-automaton",
    "lawvere-fixed-point",
    "guarded-recursion",
    "jet-horizon",
    "accuracy-tower",
    "observer-back-action",
  ],
  uses: [
    "meqou-geometry-and-mass:def:computational-horizon",
    "meqou-geometry-and-mass:thm:geometry-of-incompleteness",
    "meqou-geometry-and-mass:prop:incompleteness-implies-horizon",
    "meqou-geometry-and-mass:def:jet-horizon",
    "meqou-geometry-and-mass:def:observable-subcategory",
    "def:horizon-functor",
  ],
  cites: [
    "goedel1930",
    "goedel1931",
    "turing1936",
    "loeb1955",
    "lawvere1969",
    "lawvere1973",
    "pudlak1986",
    "wolpert2008",
    "birkedal2012",
    "toffoli1980",
  ],
  computation: {
    engine: "python+mpmath",
    script: "computations/probes/graded_godel_ca_inner_outer_probe.py",
    witness: "computations/probes/graded-godel-ca-inner-outer-probe.witness.json",
    status: "verified",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Clause 5 added (bean qou-0ck4): completeness of natural deduction for uninterpreted atoms and arbitrary hypothesis sets, with compactness and conservative pullback (`QOU/InformationTheory/BoundedObservationalCompleteness.lean`). It answers the 2026-12-07 reading note, that the calculus of clause 4 may check every admissible point." },
    { kind: "note", date: "2026-12-07", body: "Lean ref moved from boolJetTower_graded_completeness_capstone, which instantiates clauses 2–4 on boolJetTower only, to QOU.Information.graded_observational_completeness, which states all four clauses in the generality of the statement: any outer observer, any fixed-point-free counter-action, the counter-intent gate, any coherent transcription, any guarded feedback operator, any admissible stages. Reading note: ProvableOn has a stage-exhaustion rule (a finitary ω-rule over the finite stage), so completeness in clause 4 is completeness of a calculus that may check every admissible point; it is not first-order completeness in Gödel's 1930 sense." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration boolJetTower_graded_completeness_capstone proves the four laws for the single concrete Boolean jet tower boolJetTower; the theorem for an arbitrary observational accuracy tower of a reversible cellular universe is not formalised." },
  ],
});
