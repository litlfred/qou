import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:junction-words-order-the-isospin-channels",
  title: "Words at the junction of two nucleons order the isospin channels at q = 1",
  lean: { ref: "qou:QOU.Nuclear.JunctionIsospinSign.jword_rT_le" },
  proofs: ["prf:junction-words-order-the-isospin-channels"],
  uses: ["prop:vertex-words-carry-no-strand-sign", "prop:isospin-singlet-binds-more"],
  tags: ["photon-vertex", "isospin", "two-nucleon", "symmetric-group"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-v1a8, photon-vertex words cluster). Lean, sorry-free, in `JunctionIsospinSign` (strands numbered from 0): `jword_rT_le` (the inequality for every word), `jword_mem`, `junctionGroup_card`, `junctionGroup_even_fix` (a), `junctionGroup_classes` and `isoTr_rep0` to `isoTr_rep11` (b, sorted by the values of the traces; that these classes are the cycle types is on paper), `rT_V2V3_wrong` (c). There the trace is computed by counting cycles in the group algebra, with 18 P_T written in transpositions; that this count is the trace of the projector is on paper, and so is the argument in the proof, which is different. All values were also checked with explicit 64 by 64 operators." },
  ],
});
