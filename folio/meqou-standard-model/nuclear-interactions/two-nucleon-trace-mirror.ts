import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-nucleon-trace-mirror",
  title: "Mirror symmetry of the traces over two nucleon labels, and their range",
  lean: { ref: "qou:QOU.QBeta.PairTermSectorSymmetry.readout_sectorSymm" },
  proofs: ["prf:two-nucleon-trace-mirror"],
  uses: ["prop:two-block-full-twist-mirror", "meqou-foundations:def:writhe-character", "prop:nucleon-word-sector-trace"],
  tags: ["hecke-algebra", "isospin", "charge-symmetry", "two-nucleon"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-v1a8, mean crossings, mirror traces and colour cluster). Lean, sorry-free: `halfTwist_conj_core`, `halfTwist_conj_core_pow` and `readout_sectorSymm` in `PairTermSectorSymmetry` (a, for any ring with a trace, an automorphism and a unit D with the stated relations; that the six-strand operators satisfy them, that the image of Y is in H and that the map is a bijection are on paper only). The sixteen integers behind the table are `T_one_*`, `T_s2_*`, `T_s1s2i_*`, `T_s2s3i_*` in `TwoBlockExchangeNotCoulomb`, computed at q = 2 with the weight K and strands counted from 0; the determinant and the step to Q(q) are on paper only. For part (b) the trace on one block is the linked proposition, and the product step is on paper only." },
  ],
});
