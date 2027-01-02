import { remark } from "../../schema/builders";

export default remark({
  label: "rem:bring-figure-eight-depth-2-witness",
  renamedFrom: ["conj:bring-figure-eight-depth-2-witness"],
  title: "Reading: the figure-eight volume as a depth-2 grouplike value (50-digit numerical check)",
  computation: {
    engine: "mpmath",
    script: "computations/gb_depth_period_bring_fig8.py",
    witness:
      "computations/gb-depth-period-bring-fig8.witness.json",
    status: "verified",
  },
  uses: [
    "conj:gb-depth-period-correspondence",
    "meqou-foundations:def:brings-coordinate-ring",
    "meqou-geometry-and-mass:thm:finite-volume-rogers-complex-volume",
  ],
  cites: [
    "thurston1978",
    "neumann-zagier1985",
    "bloch2000",
    "suslin1991",
    "kashaev1997",
  ],
  tags: [
    "depth-2",
    "figure-8-knot",
    "bring",
    "hyperbolic-volume",
    "bloch-wigner",
    "clausen",
    "graded-mikusinski",
    "numerical-witness",
    "50-digit-precision",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card of 2027-01-01, option tapped \"A Yes, one rule (Recommended)\": a reading or a statement with an undefined term becomes a remark marked as a reading. Kind conjecture -> remark; no number changed. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-lot-two/`. The Lean class `QOU.BraidKnot.BringFigureEightDepth2Witness` equates two free real numbers and states nothing; it is no longer cited. The computation record is unchanged." },
    {
      kind: "status",
      body: "**Numerically discharged at 50 digits via mpmath** (witness above).\n**Conjectural** as a structural identification of *the* depth-2\ngrouplike value with Vol(4_1), conditional on\n[`conj:gb-depth-period-correspondence`](#conj:gb-depth-period-correspondence).\nThe witness rules out coarse numerical drift to relative precision\n$\\sim 10^{-37}$.\n\nA future cross-validation at full 50-digit precision would compute\n$\\mathrm{Cl}_2(\\pi/3)$ via Lobachevsky integral\n$-\\int_0^{\\pi/3} \\log|2\\sin t|\\,dt$ using `mpmath.quad`, independent\nof the polylog series machinery — currently deferred.",
    },
  ],
});
