import { conjecture } from "../../schema/builders";

/**
 * The axial and magnetic spin-isospin elements agree within the large-N_c relative
 * correction 1/N_c^2 (owner card 2026-12-05, option C). Weaker than
 * conj:shared-spin-isospin-element, which asserts exact equality. No instance.
 */
export default conjecture({
  label: "conj:shared-g-within-large-nc-band",
  title: "The axial and magnetic spin-isospin elements agree within the large-$N_c$ band",
  lean: { ref: "qou:QOU.StandardModel.NucleonMagneticMoment.SharedGWithinLargeNcBand" },
  uses: ["conj:shared-spin-isospin-element", "def:constituent-magnetic-moment"],
  tags: ["magnetic-moment", "axial-coupling", "nucleon", "large-nc"],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Tracked by bean qou-wk5c (open work on this conjecture)." },
  ],
});
