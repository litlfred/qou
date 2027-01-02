import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:volume-conjecture-well-posed",
  title: "The volume conjecture compares two invariants of a link, and it holds for the Borromean rings",
  tags: ["volume-conjecture", "hyperbolic-volume", "borromean-rings", "coloured-jones"],
  lean: {
    ref: "qou:QOU.VolumeConjecture.volume_conjecture_wellPosed",
    validation: "leanok",
  },
  uses: [
    "thm:hyperbolic-volume-topological-invariant",
    "thm:borromean-complement",
    "meqou-geometry-and-mass:thm:borromean-n-dim-jones",
    "meqou-geometry-and-mass:thm:figure-eight-borromean-volume-conjecture",
  ],
  foreshadows: ["conj:kashaev-volume-conjecture"],
  cites: ["garoufalidis-le-2011", "vanderveen2008", "culler1986"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Lean: `volume_conjecture_wellPosed`. Item 1 is `HasHyperbolicVolume.eq_of_homeomorph` (from `volume_eq_of_homeomorph`), item 2 is `volumeConjectureFor_iff`, item 3 is `volumeConjectureFor_borromean`. The conjecture itself is `QOU.VolumeConjecture`. Bean qou-vcdf.",
    },
  ],
});
