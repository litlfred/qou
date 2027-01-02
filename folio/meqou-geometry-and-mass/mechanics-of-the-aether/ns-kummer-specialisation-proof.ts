import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ns-kummer-specialisation",
  of: "prop:ns-kummer-specialisation",
  title: "Kummer class of the unit tangent bundle of a closed surface",
  uses: ["prop:ns-kummer-specialisation", "lem:bring-cone-reeb-quaternionic-twist"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "New with the restatement of the block as a proposition (owner card 2027-01-01). The cohomological steps are proved here from the exponential and Kummer sequences; Poincare-Hopf is cited (Milnor-Stasheff, Cor. 11.12, the locator recorded on the reference record). Lean (`QOU.FluidDynamics.ns_kummer_specialisation`, in the MathlibContrib package) covers item 3 and the divisibility arithmetic only: it takes the criterion of item 2 as a hypothesis and does not formalise the sheaf cohomology." },
  ],
  citedSteps: [{ cite: "milnor-stasheff1974" }],
  tags: ["kummer", "euler-characteristic", "line-bundle"],
});
