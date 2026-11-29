import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:graded-observational-completeness-and-inner-outer-ca",
  title:
    "Inner versus outer cellular-automaton decidability, guarded jet fixed points, and graded Gödel completeness across accuracy orders",
  lean: {
    ref: "qou:QOU.Information.boolJetTower_graded_completeness_capstone",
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
    "prop:q-game-of-life",
    "def:computational-horizon",
    "thm:geometry-of-incompleteness",
    "prop:incompleteness-implies-horizon",
    "def:jet-horizon",
    "def:observable-subcategory",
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
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration boolJetTower_graded_completeness_capstone proves the four laws for the single concrete Boolean jet tower boolJetTower; the theorem for an arbitrary observational accuracy tower of a reversible cellular universe is not formalised." },
  ],
});
