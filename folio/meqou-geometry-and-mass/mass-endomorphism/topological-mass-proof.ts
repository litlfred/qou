import { proof } from "../../schema/builders";

export default proof({
  label: "prf:topological-mass",
  of: "prop:topological-mass-archimedean-bound",
  title: "Proof of the archimedean form of the bound on the mass",
  uses: [
    "lem:topological-mass-holonomy",
    "lem:topological-mass-eigenspace-decomp",
    "lem:topological-mass-transient-localisation",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Full proof (bean qou-skf0). It was a sketch for the trace form of the bound, which has its own proof prf:topological-mass-categorical." },
  ],
  lean: { ref: "qou:QOU.LiftingDescent.ArchimedeanBound.topological_mass_archimedean_bound" },
});
