import { remark } from "../../schema/builders";

export default remark({
  label: "rem:few-body-tensor-hall-post-comparison",
  renamedFrom: ["meqou-empirics:rem:few-body-tensor-hall-post-comparison"],
  title:
    "Zero-fit dipole-regularized ${}^3S_1\\text{--}{}^3D_1$ deuteron observables, exclusion of the dressed charge-radius hard-wall trap, and Hall--Post $K_3$ triton and helion envelopes",
  interprets: "prop:deuteron-and-hall-post-three-body",
  uses: [
    "prop:deuteron-and-hall-post-three-body",
    "meqou-standard-model:prop:borromean-diquark-quadrupole-split",
    "meqou-standard-model:prop:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb",
    "meqou-standard-model:prop:jucys-murphy-four-row-wigner-cusp",
  ],
  cites: [
    "hall-post1967",
    "machleidt-holinde-elster1987",
    "ericson-weise1988",
    "ame2020",
    "codata2022",
    "pdg2024",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/nuclear/deuteron_triton_coupled_tensor_probe.py",
    witness: "computations/nuclear/deuteron-triton-coupled-tensor.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  tags: [
    "deuteron",
    "triton",
    "helium-3",
    "tensor-force",
    "one-pion-exchange",
    "hall-post",
    "comparison-boundary",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`DeuteronAndHallPostThreeBodyClass`)" },
    {
      kind: "status",
      date: "2026-12-09",
      body: "85-dps proton-anchored zero-fit comparison witness (`computations/nuclear/deuteron-triton-coupled-tensor.witness.json`, `QOU_WITNESS_STRICT_FLOAT64=1`, `0` float64, `selectedArm = 'none'`) evaluating `prop:deuteron-and-hall-post-three-body` (`DeuteronAndHallPostThreeBodyClass` in `QOU/Nuclear/DeuteronAndHallPostThreeBody.lean`) across the parameter-free Machleidt--Holinde--Elster dipole-regularized one-pion-exchange and Coester Compton-core arms on shifted geometric Reeb $q$-grids and uniform rational grids, certifying Sylvester-inertia unbinding of the $r_p(q_0) = 4\\bar\\lambda_p \\approx 0.8412\\;\\mathrm{fm}$ hard-wall control and reporting $(B({}^2\\mathrm{H}), P_D, r_m, Q_d, B({}^3\\mathrm{H}), B({}^3\\mathrm{He}))$ for bean `qou-w4d5`.",
    },
  ],
});
