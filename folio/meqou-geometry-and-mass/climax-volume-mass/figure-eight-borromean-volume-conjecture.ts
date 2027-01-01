import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:figure-eight-borromean-volume-conjecture",
  title: "Volume conjecture with explicit finite-$N$ bands for the figure-eight knot and Borromean rings",
  lean: {
    ref: "qou:QOU.Knot.FigureEightVolume.volume_conjecture_figureEight_borromean",
    validation: "leanok",
  },
  uses: [
    "def:habiro-ring",
    "thm:coloured-jones-twist-knots",
    "thm:figure-eight-complement",
    "lem:figure-eight-kashaev-squeeze",
    "prop:borromean-ideal-octahedra-volume",
  ],
  proofs: ["prf:figure-eight-borromean-volume-conjecture"],
  cites: ["kashaev1997", "murakami-murakami2001", "andersen-hansen2006", "garoufalidis-le-2011", "vanderveen2008"],
  tags: ["volume-conjecture", "kashaev", "habiro", "clausen", "hyperbolic-volume"],
});
