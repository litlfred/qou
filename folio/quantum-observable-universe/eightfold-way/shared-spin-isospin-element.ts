import { conjecture } from "../../schema/builders";

/**
 * The magnetic and axial channels read one spin-isospin element G (issue #10950).
 * Axiomatised as a content-bearing class with no instance.
 */
export default conjecture({
  label: "conj:shared-spin-isospin-element",
  title: "One spin-isospin element for the magnetic and axial channels",
  lean: { ref: "qou:QOU.StandardModel.NucleonMagneticMoment.SharedSpinIsospinElement" },
  uses: ["def:constituent-magnetic-moment"],
  tags: ["magnetic-moment", "axial-coupling", "nucleon"],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Tracked by bean qou-wk5c (open work on this conjecture)." },
  ],
});
