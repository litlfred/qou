import { proof } from "../../schema/builders";

export default proof({
  label: "prf:u1-equivariant-reduction",
  title: "Proof of $\\mathrm{U}(1)$-equivariant reduction of the exceptional divisor",
  lean: { ref: "qou:QOU.U1Reduction.u1_equivariant_reduction" },
  uses: ["prop:u1-equivariant-reduction"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: Steps 1 to 3 are the Lean theorem `QOU.U1Reduction.u1EquivariantReduction` (orbits are the level sets of the height, the image is $[-1,1]$, the fixed points are the poles, the action is free over the interior)." },
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean theorem `QOU.U1Reduction.u1EquivariantReduction` proves the orbit-space statements on the model $S^2 = \\{(w, z) \\in \\mathbb{C} \\times \\mathbb{R} : |w|^2 + z^2 = 1\\}$ with the rotation $(w, z) \\mapsto (uw, z)$, $|u| = 1$: the height $z = \\cos\\phi$ is a complete orbit invariant, its image is $[-1, 1]$, the fixed points are the poles $z = \\pm 1$, and over the interior only $u = 1$ fixes a point. The identification $[-1, 1] \\cong [0, \\pi]$ is $z = \\cos\\phi$." },
  ],
});
