import { proof } from "../../schema/builders";

export default proof({
  label: "prf:u1-equivariant-reduction",
  sketch: true,
  title: "Proof of $\\mathrm{U}(1)$-equivariant reduction of the exceptional divisor",
  uses: ["prop:u1-equivariant-reduction"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean theorem `QOU.U1Reduction.u1EquivariantReduction` proves the orbit-space statements on the model $S^2 = \\{(w, z) \\in \\mathbb{C} \\times \\mathbb{R} : |w|^2 + z^2 = 1\\}$ with the rotation $(w, z) \\mapsto (uw, z)$, $|u| = 1$: the height $z = \\cos\\phi$ is a complete orbit invariant, its image is $[-1, 1]$, the fixed points are the poles $z = \\pm 1$, and over the interior only $u = 1$ fixes a point. The identification $[-1, 1] \\cong [0, \\pi]$ is $z = \\cos\\phi$." },
  ],
});
