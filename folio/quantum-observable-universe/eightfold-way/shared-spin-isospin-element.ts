import { conjecture } from "../../schema/builders";

/**
 * The magnetic and axial channels read one spin-isospin element G (issue #10950).
 * Axiomatised as a content-bearing class with no instance.
 */
export default conjecture({
  label: "conj:shared-spin-isospin-element",
  title: "One spin-isospin element for the magnetic and axial channels",
  lean: { ref: "qou:QOU.StandardModel.NucleonMagneticMoment.SharedSpinIsospinElement" },
  uses: ["def:constituent-magnetic-moment", "prop:nucleon-q-tensor-element"],
  tags: ["magnetic-moment", "axial-coupling", "nucleon"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Restated after the braid pullback. Owner card tap 2026-12-15T17:32:41Z, verbatim option \"Add proposition, fix mu_n\" on \"Choose how to restate the shared spin-isospin conjecture\". The braid side is now prop:nucleon-q-tensor-element (proved); the neutron reads -q^2 G, so mu_n = 1/6 - q^2 G/2, and the Lean class SharedSpinIsospinElement gains q in its neutron equation. The old wording is in fsh-guts (superseded-wording/2026-12-15-braid-pullback-c)." },
    { kind: "status", date: "2026-12-07", body: "Tracked by bean qou-wk5c (open work on this conjecture)." },
  ],
});
