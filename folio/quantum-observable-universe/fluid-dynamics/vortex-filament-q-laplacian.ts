import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:vortex-filament-q-laplacian",
  lean: { ref: "qou:QOU.FluidDynamics.VortexFilamentQLaplacian.vortex_filament_q_laplacian", validation: "not_checked" },
  title: "The $q$-Laplacian on a vortex filament",
  uses: ["def:aether-parameter"],
  proofs: ["prf:vortex-filament-q-laplacian"],
  cites: ["kassel1995"],
  tags: ["vortex", "q-laplacian", "eigenvalue", "spectral"],
  authorNotes: [
    { kind: "note", date: "2026-12-20", body: "Owner card 2026-12-20, 'Which operator is the q-Laplacian on a vortex filament?', option verbatim 'Square of q-Euler operator'. Item 1 of conj:discrete-vortex-spectrum (bean qou-kp44); items 2–3 of that block stay conjectural." },
    { kind: "status", date: "2026-12-20", body: "Machine-checked in `QOU/FluidDynamics/VortexFilamentQLaplacian.lean` over a commutative ring (`0` `sorry`, no field, no `classical`, axioms `[propext, Classical.choice, Quot.sound]`): existence `qEuler_isQEuler`; eigenvalues through the dilation relation `IsQEuler.apply_T`, `vortex_filament_q_laplacian`; discreteness `qintOf_sq_injective` (ordered ring, `q > 1`)." },
  ],
});
