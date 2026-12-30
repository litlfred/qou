import { definition } from "../../schema/builders";

export default definition({
  label: "def:special-singular-frame-field",
  title: "Special singular frame fields and the Chern–Simons invariant",
  defines: ["special-singular-frame-field"],
  lean: { ref: "qou:QOU.HyperbolicVolume.Neumann.FrameField", validation: "not_checked" },
  cites: ["meyerhoff1986", "neumann-cspaper"],
  tags: ["hyperbolic-volume", "chern-simons", "frame-field"],
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "Lean: the curves are `ClosedCurve`, the integral of $2h$ is `ClosedCurve.torsion`, the frame field is `FrameField`, the density of $h \\wedge e \\wedge f$ is `FrameField.IsDensity`, the complex volume is `IsComplexVolume`, and the invariant is `IsChernSimons`." },
  ],
});
