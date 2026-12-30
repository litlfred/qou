import { remark } from "../../schema/builders";

export default remark({
  label: "rem:yukawa-resolvent-formfactor-a3-coulomb-shape-comparison",
  title:
    "Empirical $A = 3$ (${}^3\\mathrm{He}\\text{--}{}^3\\mathrm{H}$) Coulomb shape comparison boundary, $0s_{1/2}^2$ versus rigid-triangle convolution, and strong charge-symmetry-breaking headroom",
  interprets: "meqou-standard-model:thm:yukawa-resolvent-formfactor-a3-coulomb-shape",
  uses: [
    "meqou-standard-model:thm:yukawa-resolvent-formfactor-a3-coulomb-shape",
    "meqou-standard-model:prop:framing-spin-orbit-shell-and-yukawa-mirror-coulomb",
    "meqou-standard-model:rem:calibration-inputs",
  ],
  cites: [
    "nolen-schiffer1969",
    "koelink-swarttouw-1994",
    "ame2020",
    "angeli-marinova2013",
  ],
  tags: [
    "mirror-nuclei",
    "coulomb",
    "three-body",
    "cal-pi",
    "benchmarks",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/eightfold_way/eightfold_yukawa_resolvent_formfactor_a3_cde_probe.py",
    witness:
      "computations/eightfold_way/eightfold-yukawa-resolvent-formfactor-a3-cde.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "85-dps proton-pinned comparison boundary (`computations/eightfold_way/eightfold-yukawa-resolvent-formfactor-a3-cde.witness.json`, `q0Anchor = 'proton'`, `0` float64, `0` fitted parameters, `selected = 'none'`) for `thm:yukawa-resolvent-formfactor-a3-coulomb-shape`, keeping `ThreePoleBorromeanFormFactorPremise` at `0` global instances alongside the Jackson-lattice $q$-Hankel s-shell evaluation (`0.5200113`).",
    },
  ],
});
