import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-h1-multiplicity-plane",
  renamedFrom: ["prop:ckm-fibre-is-h1-multiplicity-plane"],
  title: "The rank-two multiplicity plane of Bring's first cohomology",
  uses: [
    "lem:bring-map-euler-characteristic",
    "meqou-foundations:prop:transcription-fibre-rank-two",
  ],
  cites: ["riera-rodriguez-1992", "farkas-kra1992"],
  lean: { ref: "qou:MathlibExt.BringMirrorCohomology.multiplicity_plane" },
  tags: ["brings-surface", "cohomology", "hodge", "commutative-ring"],
});
