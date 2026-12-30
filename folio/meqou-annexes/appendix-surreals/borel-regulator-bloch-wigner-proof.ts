import { proof } from "../../schema/builders";

export default proof({
  label: "prf:borel-regulator-bloch-wigner",
  title: "Proof: Borel's regulator on $K_3$ is the Bloch–Wigner function",
  uses: ["thm:borel-regulator-bloch-wigner", "thm:suslin-bloch-group", "thm:borel-rank-theorem"],
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "Lean, all in QOU/Transcendental/MathlibExt: straight simplices in `StraightClass` and `StraightTraceClass`; the volume form in `StraightVolumeForm`; the limit in `IdealLimit`, `IdealTetrahedron` and `IdealVolumeDilogarithm` (`exists_crossIntegral_eq`); $\\mathrm{GL}_2$ in `StraightBlochWigner` (`traceStraight_eq`); all sizes in `StableStraightClass` and `StraightComplexPlace`; spanning in `BlochWignerRegulator`; the comparison with group cohomology in `StraightComparison` (`levelForm_eq_levelStraight`); the constant in `BorelBlochWigner` (`constant_ne_zero`)." },
  ],
});
