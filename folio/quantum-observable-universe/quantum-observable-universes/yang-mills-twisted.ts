import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:yang-mills-twisted",
  title: "The Yang–Mills equation for a twisted trace",
  cites: ["yang-mills1954", "shaw1956thesis"],
  lean: { ref: "qou:QOU.Core.TwistedYangMills.equation_of_motion" },
  proofs: ["prf:yang-mills-twisted"],
  uses: ["def:categorical-action", "prop:variational-equations"],
  tags: ["variational", "yang-mills", "q-wedge"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Replaces item 2 of `conj:variational-einstein-yang-mills` (bean qou-veym), which assumed that the integral vanishes on covariantly exact forms. In the q-plane that forces q = 1 (`Plane.stokes_forces_one`). Audit: docs/audits/2026-12-27-einstein-yang-mills-variation.md." },
  ],
});
