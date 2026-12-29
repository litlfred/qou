import { remark } from "../../schema/builders";

export default remark({
  label: "rem:bring-genus-adams-cabling-three-generations-scope",
  title:
    "Physical identification of $T(2, 9)$ as the three-colour cabled gluon carrier and the topological Seifert versus holomorphic $S_5$-automorphism premise on Bring's curve",
  interprets: "thm:bring-genus-adams-cabling-three-generations",
  uses: [
    "thm:bring-genus-adams-cabling-three-generations",
    "rem:dictionary-flavor-layer",
  ],
  cites: ["seifert1950", "edge1978", "riera-rodriguez-1992", "braden-disney-hogg-2022"],
  tags: [
    "eightfold-way",
    "three-generations",
    "brings-surface",
    "gluon",
    "cabling",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "85-dps proton-pinned scope note (`computations/eightfold_way/sm-wall2-three-gen-bring-adams-cabling.witness.json`, `q0Anchor = 'proton'`, `0` float64, `0` fitted parameters, `selected = 'none'`) for `thm:bring-genus-adams-cabling-three-generations`, isolating `BringSeifertVsHolomorphicAutGenerationPremise` at `0` global instances.",
    },
  ],
});
