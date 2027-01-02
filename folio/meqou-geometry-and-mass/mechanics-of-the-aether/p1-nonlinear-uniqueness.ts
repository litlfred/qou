import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:q-ns-nonlinear-uniqueness",
  renamedFrom: ["prop:q-ns-nonlinear-uniqueness"],
  lean: { ref: "qou:QOU.FluidDynamics.p1_nonlinear_uniqueness", validation: "not_checked" },
  title:
    "Nonlinear estimates and uniqueness for the $q$-Navier--Stokes system",
  uses: [
    "prop:q-fourier-model-spectral-sobolev",
    "conj:q-ns-wellposedness",
  ],
  tags: [
    "nonlinear-estimate",
    "uniqueness",
    "enstrophy",
    "gronwall",
    "energy-method",
    "regularity",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Open; tracked by bean qou-6cf9 (prove or refute)." },
    {
      kind: "note",
      date: "2026-08-07",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The Lean module " +
        "`lean/QOU/Transcendental/FluidDynamics/p1_nonlinear_uniqueness.lean` uses " +
        "`Real.exp`. These are real-analytic constructs with no " +
        "generic-`CommRing` counterpart, so the `ℝ` specialisation is " +
        "forced by the statement itself rather than chosen. The block " +
        "therefore sits on the archimedean side of the §7c wall by " +
        "construction.",
    },
  ],
});
