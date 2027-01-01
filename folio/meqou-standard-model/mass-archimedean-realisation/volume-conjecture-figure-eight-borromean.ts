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
    ref: "qou:QOU.Knot.FigureEightVolume.volume_conjecture_figureEight_borromean",
    validation: "leanok",
  },
  uses: ["meqou-geometry-and-mass:thm:figure-eight-borromean-volume-conjecture", 
    "conj:kashaev-volume-conjecture",
    "meqou-geometry-and-mass:def:habiro-ring",
    "meqou-geometry-and-mass:thm:coloured-jones-twist-knots",
    "meqou-geometry-and-mass:thm:borromean-n-dim-jones",
    "meqou-geometry-and-mass:thm:figure-eight-complement",
    "thm:borromean-complement",
  ],
  cites: [
    "kashaev1997",
    "murakami-murakami2001",
    "andersen-hansen2006",
    "garoufalidis-le-2011",
    "vanderveen2008",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-23", body: "2026-12-23: explicit bounds at every level replace `O(log N)`: `log_kashaev_three_halves_band` (N ≥ 36) and `abs_log_borromean_three_halves_le` (N ≥ 400), read off the sharp bands `log_kashaev_sub_vol_band` and `borromeanKashaev_band`, and now conjuncts of `volume_conjecture_figureEight_borromean`. The limit `−(1/4) log 3` is `tendsto_kashaev_constant`." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"The proof is formalised in Lean without `sorry`. The algebraic part is stated over the Habiro ring (for $4_1$); only the limit uses the real numbers, and that part sits in the transcendental layer of the formalisation (`FigureEightVolumeSqueeze`, `BorromeanVolume`). Two points of scope. The Lean statements are about the Habiro element and the explicit positive sums; that these equal the coloured Jones invariants at $\\zeta_N$ is Habiro's cyclotomic expansion \\cite{habiro2008} (for $B_3$ together with a sign check), cited and not itself formalised. No statement about the transcendence of the volumes is made.\"" },
  ],
});
