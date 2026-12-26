import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fixed-occupation-no-hopping",
  title: "If one site has a fixed number of nucleons, a hop to it has no component between such states",
  lean: { ref: "qou:CAR.hop_compression" },
  proofs: ["prf:fixed-occupation-no-hopping"],
  uses: ["conj:site-packed-charge"],
  tags: ["bond-network", "fermion", "hopping", "exchange"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, bond-network cluster). Lean, sorry-free: `CAR.number_bilinear`, `CAR.hop_compression`, `CAR.pairTransfer_compression` (part a), `CAR.hop_mul_hop`, `CAR.exch_apply` (b), all in `QOU.Nuclear.PackedNetworkNoTransfer`. `PackedNetwork.packedPair_spec` gives the nonzero projection in the exterior algebra (over a nontrivial commutative ring)." },
  ],
});
