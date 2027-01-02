import { definition } from "../../schema/builders";

/**
 * Hypothesis behind the conditional min-rule binding row (owner card 2026-12-04, "Add it as a
 * Conditional row"; KG rule req:math-sci-discipline#conditional-admission). Axiomatised as a
 * content-bearing Lean class with no instance.
 */
export default definition({
  label: "def:per-nucleon-port-budget",
  renamedFrom: ["conj:per-nucleon-port-budget"],
  title: "Per-nucleon port budget of the binding network",
  lean: { ref: "qou:QOU.Nuclear.NuclearBindingConjectures.PerNucleonPortBudget" },
  uses: ["prop:min-rule-largest-local-budget"],
  tags: ["binding", "port-cap", "colour-ports"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Was def:per-nucleon-port-budget. Its hypothesis is a choice of the model, so under the one-rule ruling of 2027-01-01 it is a definition, and the accuracy row that rests on it is Selected (owner card tap 2027-01-02 09:27:09Z, \"Yes, all three, one PR\", card cmsg_01CLiYvjTLE97k3bqmy2GDQM6SeHCoTvEdeWyyCVCKvnGW). Old text in fsh-guts retired-blocks/one-rule-2027-01-02-observations. No number changed." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"(owner card 2026-12-04, \"Add it as a Conditional row\")\"" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): prop:ckm-web-port-cap-and-mode-sum" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`PerNucleonPortBudget.budget`) | (`min_rule_maximal`) | Lean: class `PerNucleonPortBudget` and theorems `PerNucleonPortBudget.budget`, `min_rule_budget`, `min_rule_maximal` in [`NuclearBindingConjectures.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/NuclearBindingConjectures.lean)." },
    { kind: "note", date: "2026-12-07", body: "Tracked by bean qou-kmz2." },
  ],
});
