import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mass-and-volume-of-figure-eight",
  title: "The mass and the volume of the figure-eight knot",
  interprets: "prop:mass-is-two-colour-trace",
  lean: { ref: "qou:QOU.MassTheory.ColouredTraceRingMass.figureEight_mass_and_volume" },
  uses: ["prop:mass-is-two-colour-trace", "def:mass-identity", "prop:log-mass-slope-not-volume"],
  cites: ["rolfsen", "thurston1978"],
  tags: ["mass", "coloured-jones", "figure-eight", "hyperbolic-volume"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "The formula for the mass is `figureEight_mass` in `QOU/MassTheory/FigureEightRingMass.lean`. The limit is `volume_conjecture_figureEightBraid`. `figureEight_mass_and_volume` in `QOU/Transcendental/MassTheory/FigureEightMassAndVolume.lean` states both for the same braid. That the closure is $4_1$ and that $2\\,\\mathrm{Cl}_2(\\pi/3)$ is its volume are cited." },
  ],
});
