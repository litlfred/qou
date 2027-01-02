import { remark } from "../../schema/builders";

export default remark({
  label: "rem:symmetry-preserving-leptons",
  title: "Symmetry-preserving versus symmetry-broken lepton generators",
  tags: ["leptons", "generations", "symmetry", "s5", "torus-knot"],
  uses: [
    "meqou-geometry-and-mass:prop:s5-equivariant-torus-knots",
    "def:standard-model",
    "prop:three-generations-even-ladder",
  ],
  interprets: "meqou-geometry-and-mass:prop:s5-equivariant-torus-knots",
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-12-25",
      body: "Flagged for review by owner card 2026-12-25 18:04Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMAftGM2L4nYqUsha91ZCFaB, verbatim option \"Caveat + flag old odd-ladder block\"). This remark reads generations on the superseded odd ladder T(2,3), T(2,5), T(2,7) (the lepton words are the even ladder T(2,2k) since the owner ruling of 2026-12-04), chooses between the equivariant and topological criteria by the observed number of generations, and uses genus saturation at T(2,9). The S5 order test it builds on is numerical only: realising the monodromy fails (Lean EvenLadderMonodromyFixedPoints). Restate on the even ladder or retire to fsh-guts; not decided here.",
    },
  ],
});
