import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:facet-stellar-area-split",
  lean: { ref: "qou:MathlibExt.Electrical.FacetStellarCotan.facet_stellar_area_split_full" },
  title: "Stellar refinement of a facet with cotangent weights: area additivity, energy proportional to area, and the doubled Kennelly star",
  uses: ["meqou-foundations:prop:kennelly-stellar-exact", "meqou-foundations:prop:kron-reduction"],
  proofs: ["prf:facet-stellar-area-split"],
  tags: ["electrical-network", "kron-reduction", "star-mesh", "kennelly", "refinement", "cotangent-weights"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-03",
      body:
        "Thread \"Test recursive facet subdivision with energy by area\" (owner question: does a 1→3 facet split with energy shared by area work recursively?). Lean, sorry-free (lean-direct exit 0, standard axioms only): `MathlibExt/Electrical/FacetStellarCotan.lean` — item 1 `area2_stellar_add`, item 2 `cotEnergy2_eq`, `child_share`, item 3 `linear_precision`, item 4 `split_sum`, `Tri.leafEnergies_sum`, item 5 `doubledKennelly_reversed_kronExact`, `qBarycentre_weights`, and `aff_qBarycentre_eq_kennelly` (the affine potential at the Kennelly q-barycentre is the Kennelly-leg-weighted mean of the corner potentials). The cotangent refinement at the q-barycentre is the doubled reversed Kennelly star: `qBarycentre_refinement_doubledKennelly` (with `kenPt`, `kenSigma_eq`, `kenPt_oldSide_ab`, `kenPt_leg_a`, `kenPt_rotate`, `qBarycentre_eq_kenPt`). The flip and √3-subdivision results in the reading remark are 60-digit measurements, not claims. Probe and preregistration: project files `facet-subdivision-energy/`. The adopted q-centre is the Kennelly q-barycentre (owner card, 2026-12-03, \"Kennelly q-barycentre\"); centroid and circumcentre remain recorded as tested alternatives. 2026-12-07: `facet_stellar_area_split_full` (same file) conjoins items 1–6 in the asserted generality (items 1–3 over `[CommRing R]`, items 4–6 over `[Field K]`) and is now the `lean.ref`, replacing `cotEnergy2_eq`, which carried item 2 only. The consequence sentence of item 3 (harmonic extension at `p`, elimination returns the parent) is argued in prose and not separately formalised.",
    },
  ],
});
