import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:polar-bound-not-fixed",
  title: "No distance bound of the polar placement is singled out",
  lean: { ref: "qou:QOU.Nuclear.PolarBoundFree.exists_bound_with_other_placement" },
  uses: ["def:prolate-fcc-quadrupole-wkb", "prop:polar-placement-needs-bound"],
  proofs: ["prf:polar-bound-not-fixed"],
  tags: ["prolate-deformation", "fcc-lattice", "model-choice"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Bean qou-pb35. Lean, sorry-free, over the integers, for every finite non-empty core and every way of breaking ties. The alpha half-lives for the polar and for the radial placement are in computations/probes/alpha_decay_shape_versions_probe.py." },
  ],
});
