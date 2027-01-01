import { definition } from "../../schema/builders";

/**
 * The magnetic and axial channels read one spin-isospin element G (issue #10950).
 * A choice of the model, recorded as a Lean class with no instance.
 */
export default definition({
  label: "def:shared-spin-isospin-element",
  renamedFrom: ["conj:shared-spin-isospin-element"],
  title: "One spin-isospin element for the magnetic and axial channels",
  lean: { ref: "qou:QOU.StandardModel.NucleonMagneticMoment.SharedSpinIsospinElement" },
  uses: ["def:constituent-magnetic-moment", "prop:nucleon-q-tensor-element"],
  tags: ["magnetic-moment", "axial-coupling", "nucleon"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card tap of 2027-01-01 19:55:52Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQM7i4tTQWFrcaxQJYDjdHaW8, option \"Yes, all twelve\"). Kind conjecture -> definition: the statement is a choice of the model. The Lean class is kept as the formal statement of the choice and has no instance. No number changed. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-sm-annex-eightfold/`." },
    { kind: "status", date: "2026-12-15", body: "Restated after the braid pullback. Owner card tap 2026-12-15T17:32:41Z, verbatim option \"Add proposition, fix mu_n\" on \"Choose how to restate the shared spin-isospin conjecture\". The braid side is now prop:nucleon-q-tensor-element (proved); the neutron reads -q^2 G, so mu_n = 1/6 - q^2 G/2, and the Lean class SharedSpinIsospinElement gains q in its neutron equation. The old wording is in fsh-guts (superseded-wording/2026-12-15-braid-pullback-c)." },
    { kind: "status", date: "2026-12-07", body: "Tracked by bean qou-wk5c (open work on this conjecture)." },
  ],
});
