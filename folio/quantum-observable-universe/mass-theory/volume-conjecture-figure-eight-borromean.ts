import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:volume-conjecture-figure-eight-borromean",
  title: "The volume conjecture for the figure-eight knot and the Borromean rings",
  tags: [
    "volume-conjecture",
    "kashaev",
    "habiro",
    "clausen",
    "hyperbolic-volume",
  ],
  lean: {
    ref: "qou:QOU.Knot.FigureEightVolume.kashaev_saddle_volume",
    validation: "leanok",
  },
  uses: [
    "conj:kashaev-volume-conjecture",
    "def:habiro-ring",
  ],
  cites: [
    "kashaev1997",
    "murakami-murakami2001",
    "andersen-hansen2006",
    "habiro2008",
    "garoufalidis-le-2011",
    "vanderveen2008",
  ],
});
