import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cone-sum-figure-eight-volume",
  title: "The figure-eight volume as a double Jackson sum over a cone",
  uses: ["meqou-geometry-and-mass:prop:figure-eight-volume-below-five-two"],
  cites: ["riley1972", "zagier-dilogarithm"],
  lean: { ref: "qou:QOU.MassTheory.ConeSumFigureEight.cone_sum_figure_eight_volume" },
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "New proposition. It proves the facts that rem:hbar-square-cone-jackson cited: D is continuous on all of C (`continuous_blochD`, new: the points 0 and 1), D vanishes on R, and 2D(e^{i pi/3}) is the volume of H^3 modulo Riley's group (`quotientVolume_figureEight_proved`, already on main)." },
  ],
  tags: ["jackson-derivative", "figure-eight", "bloch-wigner", "archimedean"],
});
