import { proof } from "../../schema/builders";

export default proof({
  label: "prf:chern-simons-orientation",
  title: "Proof: the Chern–Simons invariant changes sign with the orientation",
  uses: ["prop:chern-simons-orientation", "thm:complex-volume-rogers"],
  cites: ["meyerhoff1986"],
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "Lean: the steps are listed in `QOU.Transcendental.HyperbolicVolume.Neumann.Orientation`. The reflection: `mirror_smul`, `measurePreserving_mirror`, `density_mirror`, `ClosedCurve.torsion_mirror`, `FrameField.exists_mirror`. The translation: `FrameField.exists_translate`, `ClosedCurve.torsion_translate`. That the invariant is well defined: `IsChernSimons.exists_sub_eq`." },
  ],
});
