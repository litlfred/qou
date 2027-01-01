import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:figure-eight-borromean-volume-conjecture",
  renamedFrom: ["thm:volume-conjecture-figure-eight-borromean"],
  title: "The volume conjecture for the figure-eight knot and the Borromean rings",
  tags: [
    "volume-conjecture",
    "kashaev",
    "habiro",
    "clausen",
    "hyperbolic-volume",
  ],
  lean: {
    ref: "qou:QOU.Knot.FigureEightVolume.volume_conjecture_figureEight_borromean",
    validation: "leanok",
  },
  uses: [
    "def:habiro-ring",
    "thm:coloured-jones-twist-knots",
    "thm:borromean-n-dim-jones",
    "thm:figure-eight-complement",
    "prop:borromean-ideal-octahedra-volume",
    "lem:figure-eight-kashaev-squeeze",
  ],
  proofs: ["prf:figure-eight-borromean-volume-conjecture"],
  cites: [
    "kashaev1997",
    "murakami-murakami2001",
    "andersen-hansen2006",
    "garoufalidis-le-2011",
    "vanderveen2008",
  ],
});
