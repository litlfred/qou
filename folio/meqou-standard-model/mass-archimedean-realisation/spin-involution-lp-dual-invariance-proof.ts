import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:spin-involution-lp-dual-invariance",
  title: "Proof of Spin involutions on Frobenius algebras leave the LP-dual shadow price invariant",
  uses: ["prop:spin-involution-lp-dual-invariance"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Step 5 no longer uses strong duality: it moves the dual constraint by $\\sigma$, as `LPData.dfeas_transfer` and `LPData.dual_var_invariant` do (module `QOU.MassTheory.Backing.SpinInvolutionLPDualInvariance`)." },
    { kind: "status", date: "2026-12-18", body: "Reviewed as a full proof (bean qou-skf0, 2026-12-18): the QA sketch-candidate flag was checked; any deferred step is written out here, or the flagged wording is commentary outside the proof." },
  ],
});
