import { proof } from "../../schema/builders";

export default proof({
  label: "prf:confinement-nf-structure-forcing",
  of: "prop:confinement-nf-structure-forcing",
  title: "The sign channel is a pole-order maximiser below the largest trace",
  uses: ["prop:confinement-nf-structure-forcing"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "New with the restatement (owner card tap 2027-01-02 22:05Z, \"Yes, all ten, four PRs\"). Lean `QOU.BraidKnot.ConfinementLocalisation.sign_below_trivial` proves the value comparison; the pole bound q^{-l} Z[q^2] is cited from Dipper-James. Independent read 2027-01-02: no gap." },
  ],
  citedSteps: [{ cite: "dipper-james1986" }],
  tags: ["hecke-algebra", "specht-module", "lp-duality", "confinement"],
});
