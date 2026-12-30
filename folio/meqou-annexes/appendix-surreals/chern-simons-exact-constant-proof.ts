import { proof } from "../../schema/builders";

export default proof({
  label: "prf:chern-simons-exact-constant",
  title: "Proof: the constant in Neumann's formula for a triangulation with ordered vertices",
  uses: ["prop:chern-simons-exact-constant", "thm:complex-volume-rogers", "prf:complex-volume-rogers"],
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "Lean: the steps are listed in `QOU.Transcendental.HyperbolicVolume.Neumann.ComplexVolumeExact`. The part modulo three: `GluingFlags.exists_sum_faces`, `VertexOrder.exists_sum_faces`, `exists_sum_rogQuad_of_order`. The part modulo two: `GluingSignParity.total`, `Signs.sum_eq_number`, `LabelData.exists_signs`. The value: `Surgery.exists_eq_of_signs`." },
  ],
});
