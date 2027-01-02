import { remark } from "../../schema/builders";

export default remark({
  label: "rem:spectral-sequence-collapse-centre-projection",
  title: "The mass as a sum over the centre's idempotents",
  interprets: "meqou-geometry-and-mass:prop:spectral-sequence-collapse",
  tags: ["mass", "markov-trace", "centre", "wedderburn", "spectral-sequence"],
  uses: [
    "meqou-geometry-and-mass:prop:spectral-sequence-collapse",
    "meqou-geometry-and-mass:prop:categorical-mass-markov",
    "meqou-foundations:thm:jones-markov-trace",
    "meqou-geometry-and-mass:prop:q-hecke-seminormal-character-closure",
    "meqou-foundations:prop:orthogonal-idempotent-stratified-functional",
    "meqou-geometry-and-mass:prop:bmw-section-infinite-curvature-rank",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-20",
      body: "Owner card 2026-12-20 ('How should the removed spectral-collapse corollary come back?'), option verbatim 'Restate as a remark, today's form'. Bean qou-wzjf. The earlier corollary and practical-consequence text is in the Recycle Bin; the refuted duality-of-strata paragraph is not restated. Every assertion cites a proved block, except the depth binning, which is stated as the content of two conjectures.",
    },
  ],
});
