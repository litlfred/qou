import { proof } from "../../schema/builders";

export default proof({
  label: "prf:shared-cluster-octupole-alpha-and-spin-projected-beta",
  of: "thm:shared-cluster-octupole-alpha-and-spin-projected-beta",
  title:
    "Proof of pre-Archimedean shared-$(A - 4)$ discrete $\\alpha$-peel core cancellation, equilibrium virial deformation stabilization, lower-branch $2 \\times 2$ parity-projected octupole fixed points, cleared $P_4$ hexadecapole identities, and Land\\'e--Nordheim spin-projected Gallagher--Moszkowski $Q_{\\beta^-}$ narrowing",
  uses: [
    "thm:shared-cluster-octupole-alpha-and-spin-projected-beta",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.SharedClusterOctupoleAlphaAndSpinProjectedBeta.shared_cluster_octupole_alpha_and_spin_projected_beta_package",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Explanatory human-readable narrative proof matching Items 1-4 of `thm:shared-cluster-octupole-alpha-and-spin-projected-beta` 1-to-1 against `QOU.Nuclear.SharedClusterOctupoleAlphaAndSpinProjectedBeta.shared_cluster_octupole_alpha_and_spin_projected_beta_package` at Stage T2 (`0` `sorry`, `0` custom axioms, `0` `[Field]`, `0` `Matrix`, `0` `ℝ`, `0` division `/`).",
    },
  ],
});
