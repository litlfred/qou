import { proof } from "../../schema/builders";

export default proof({
  label: "prf:confinement-operator-selection",
  title: "Topological selection of the Borromean confinement operator",
  uses: ["prop:confinement-operator-selection"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"the Lean proof carries it out by compiled evaluation of the decision procedure, with the generators indexed $\\sigma_1, \\sigma_2$ in place of $\\sigma_0, \\sigma_1$.\"" },
  ],
});
