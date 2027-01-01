import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:vorticity-as-face-holonomy",
  title: "Discrete vorticity is the abelian case of a face holonomy",
  lean: { ref: "qou:QOU.FluidDynamics.DECYekutieli.vorticity_as_face_holonomy" },
  proofs: ["prf:vorticity-as-face-holonomy"],
  uses: ["prop:discrete-energy-circulation"],
  cites: ["yekutieli2015"],
  tags: ["vorticity", "holonomy", "discrete-exterior-calculus", "nonabelian-stokes"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.FluidDynamics.DECYekutieli.vorticity_as_face_holonomy. Axioms propext, Classical.choice, Quot.sound at most. Issue #21123." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `DECYekutieliStokes` (`sum_signedVal_eq`, `faceHolonomy_abelian`, `faceHolonomy_perm_abelian`, `faceHolonomy_eq_vort`)." },
  ],
});
