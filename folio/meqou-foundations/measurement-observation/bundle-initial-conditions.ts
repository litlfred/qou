import { definition } from "../../schema/builders";

export default definition({
  label: "def:bundle-initial-conditions",
  defines: ["bundle-initial-conditions"],
  title: "Bundle initial conditions",
  tags: ["bundle", "initial-conditions", "open-strand", "knot", "categorical", "configuration-space"],
  lean: { ref: "qou:QOU.BundleInitialConditions",
    validation: "not_checked",
  },
  uses: ["def:localized-knot", "def:categorical-point", "def:quantum-universe-model"],
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Owner card answer 2027-01-02, verbatim option \"Yes, closed case beside it (Recommended)\": open strands become the definition, one extra sentence keeps the closed case. The Lean record BundleInitialConditions formalises the closed case for finitely many knots." },
  ],
});
