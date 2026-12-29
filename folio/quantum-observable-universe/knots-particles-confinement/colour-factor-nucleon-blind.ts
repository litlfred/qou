import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-factor-nucleon-blind",
  title: "A colour factor on the strand does not separate the neutron from the proton",
  defines: ["colour-tensor-representation"],
  tags: [
    "nucleon",
    "proton",
    "neutron",
    "colour",
    "hecke-algebra",
    "weight-space",
    "negative-result",
  ],
  lean: { ref: "qou:QOU.Confinement.colour_factor_nucleon_blind",
    validation: "not_checked",
  },
  uses: ["def:nucleon-hecke-element", "def:up-quark", "def:down-quark"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Item 3 moved to the ruled label (d on K = q, 2026-12-05): K_p = q^{-1}, K_n = q, so tau_n = q^2 tau_p. Before, it read q^2 tau_n = tau_p with K_p = q. The Lean theorem states the new form directly. Owner card of 2026-12-26, option \"Yes, fix both and open a PR\"." },
    { kind: "status", date: "2026-12-07", body: "Lean ref repointed from tauNc_eq (item 3 only) to QOU.Confinement.colour_factor_nucleon_blind (colour-factor-nucleon-blind.lean), which states items 1 to 3. Matches the statement. Sorry-free; axioms propext, Classical.choice, Quot.sound." },
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "Sorry-free (lean-direct exit 0, `#print axioms` shows only propext, Classical.choice, Quot.sound). " +
        "Lean: `QOU.Nuclear.ColourTensorNucleonBlind` — `intertwine_rhoc` (part 1), " +
        "`trace_colour_insert_eq` (part 2), `tauNc_eq` (part 3). It extends " +
        "`QOU.QBeta.NucleonSplitSingleElement.trace_rhoB_eq_trace_rhoA` (no colour factor). " +
        "Thread \"Split n from p with a coloured invariant\"; survey in " +
        "`docs/audits/2026-11-28-np-coloured-invariant-survey.md`.",
      see: "docs/audits/2026-11-28-np-coloured-invariant-survey.md",
    },
    {
      kind: "note",
      date: "2026-11-28",
      body:
        "Scope (a) negative: it constrains these objects and these functionals (a trace against a weight " +
        "that is a scalar on each flavour weight space, one element for both nucleons). It does not exclude " +
        "different elements for n and p, different representations for u and d, or a functional that is not " +
        "such a trace. No measured value enters the statement or the proof.",
    },
  ],
});
