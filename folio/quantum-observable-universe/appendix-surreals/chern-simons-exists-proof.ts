import { proof } from "../../schema/builders";

export default proof({
  label: "prf:chern-simons-exists",
  title: "Proof: the Chern–Simons invariant exists",
  uses: ["thm:chern-simons-exists", "def:special-singular-frame-field"],
  cites: ["meyerhoff1986"],
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "Lean: the steps are listed in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`. Step 1: `exists_isFundamentalDomain_of_torsionFree`, `exists_cusp_normal`, `exists_cuspData`. Step 2: `exists_turn_function`, `exists_half_phase`, `exists_cusp_model`, `CuspData.exists_cusp_field`, `CuspData.exists_cuspFrame`. Step 3: `exists_unitary_of_vector`, `exists_equivariant_ne_zero`, `CuspFrame.exists_section`, `CuspFrame.exists_frameField`. Step 4: `TurnSection.TubeFrame.exists_form`, `TurnSection.TubeFrame.Form.integral_div`, `TurnSection.TubeFrame.Form.exists_density_bound`, `FrameField.exists_density`. Step 5: `IsChernSimons.exists_sub_eq`." },
  ],
});
