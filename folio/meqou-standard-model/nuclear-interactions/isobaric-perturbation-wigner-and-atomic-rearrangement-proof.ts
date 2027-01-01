import { proof } from "../../schema/builders";

export default proof({
  label: "prf:isobaric-perturbation-wigner-and-atomic-rearrangement",
  of: "thm:isobaric-perturbation-wigner-and-atomic-rearrangement",
  title:
    "Proof of the pre-Archimedean shared-$A$ isobaric core cancellation, Wigner $\\mathrm{SU}(4)$ supermultiplet $\\alpha$-invariance and $\\beta^-$ linear kink, Racah--Lipkin--Nogami deformed gap bounds, and neutral-atom Thomas--Fermi--Scott $Q_{\\beta^-}$ boundary lift",
  uses: [
    "thm:isobaric-perturbation-wigner-and-atomic-rearrangement",
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:categorical-lagrangian",
    "meqou-foundations:def:aether-parameter",
    "prop:framing-spin-orbit-belt-scale",
    "prop:demand-stability",
    "thm:nilsson-deformed-shell-and-oddodd-pairing",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.IsobaricPerturbationWignerAndAtomicRearrangement.isobaric_perturbation_wigner_and_atomic_rearrangement_package",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Explanatory human-readable narrative proof matching Items 1-4 of `thm:isobaric-perturbation-wigner-and-atomic-rearrangement` 1-to-1 against `QOU.Nuclear.IsobaricPerturbationWignerAndAtomicRearrangement.isobaric_perturbation_wigner_and_atomic_rearrangement_package` at Stage T2 (`0` `sorry`, `0` custom axioms, `0` `[Field]`, `0` `Matrix`, `0` `ℝ`, `0` division `/`).",
    },
  ],
});
