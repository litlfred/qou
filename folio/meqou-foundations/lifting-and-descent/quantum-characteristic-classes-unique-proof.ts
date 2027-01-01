import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-characteristic-classes-unique",
  title: "Proof of uniqueness of quantum characteristic classes",
  uses: ["prop:quantum-characteristic-classes-unique"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration `QOU.QuantumCharClasses.defect_cohomologous` checks the displayed identity on the \u010cech data of a fixed cover: for two lifts $\\xi, \\xi'$ through a homomorphism with central kernel that agree downstairs, $\\xi'\\xi^{-1}$ is kernel-valued and the two defects differ by its coboundary. Independence of the cover under refinement is cited and not formalised." },
  ],
  citedSteps: [{ cite: "yekutieli2010" }],
});
