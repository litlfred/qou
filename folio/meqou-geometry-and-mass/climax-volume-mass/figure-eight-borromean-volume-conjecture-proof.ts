import { proof } from "../../schema/builders";

export default proof({
  label: "prf:figure-eight-borromean-volume-conjecture",
  of: "thm:figure-eight-borromean-volume-conjecture",
  title: "Proof of the volume conjecture for the figure-eight knot and Borromean rings",
  uses: [
    "thm:figure-eight-borromean-volume-conjecture",
    "def:habiro-ring",
    "lem:figure-eight-kashaev-squeeze",
  ],
  lean: { ref: "qou:QOU.Knot.FigureEightVolume.volume_conjecture_figureEight_borromean" },
});
