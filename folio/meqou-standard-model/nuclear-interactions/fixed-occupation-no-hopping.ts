import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fixed-occupation-no-hopping",
  title: "If one site has a fixed number of nucleons, a hop to it has no component between such states",
  lean: { ref: "qou:QOU.Nuclear.PackedNetwork.fixed_occupation_every_item" },
  proofs: ["prf:fixed-occupation-no-hopping"],
  uses: ["conj:site-packed-charge"],
  tags: ["bond-network", "fermion", "hopping", "exchange"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Nuclear.PackedNetwork.fixed_occupation_every_item (QOU/Nuclear/FixedOccupationEveryItem.lean); before, it named hop_compression only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21324." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-v1a8, bond-network cluster). Lean, sorry-free: `CAR.number_bilinear`, `CAR.hop_compression`, `CAR.pairTransfer_compression` (part a), `CAR.hop_mul_hop`, `CAR.exch_apply` (b), all in `QOU.Nuclear.PackedNetworkNoTransfer`. `PackedNetwork.packedPair_spec` gives the nonzero projection in the exterior algebra (over a nontrivial commutative ring)." },
  ],
});
