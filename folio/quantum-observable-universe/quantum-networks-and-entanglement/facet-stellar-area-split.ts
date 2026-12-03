import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:facet-stellar-area-split",
  lean: { ref: "qou:MathlibExt.Electrical.FacetStellarCotan.cotEnergy2_eq" },
  title: "Stellar refinement of a facet with cotangent weights: area additivity, energy proportional to area, and the doubled Kennelly star",
  uses: ["prop:kennelly-stellar-exact", "prop:kron-reduction"],
  proofs: ["prf:facet-stellar-area-split"],
  tags: ["electrical-network", "kron-reduction", "star-mesh", "kennelly", "refinement", "cotangent-weights"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-03",
      body:
        "Thread \"Test recursive facet subdivision with energy by area\" (owner question: does a 1→3 facet split with energy shared by area work recursively?). Lean, sorry-free (lean-direct exit 0, standard axioms only): `MathlibExt/Electrical/FacetStellarCotan.lean` — item 1 `area2_stellar_add`, item 2 `cotEnergy2_eq`, `child_share`, item 3 `linear_precision`, item 4 `split_sum`, `Tri.leafEnergies_sum`, item 5 `doubledKennelly_reversed_kronExact`, and `qBarycentre_weights`. Not proved in Lean: that the cotangent refinement at the q-barycentre IS the doubled reversed Kennelly star (60-digit probe only). Probe and preregistration: project files `facet-subdivision-energy/`. The choice of q-centre is deferred by the owner (2026-12-03, \"Defer, test all three\").",
    },
  ],
});
