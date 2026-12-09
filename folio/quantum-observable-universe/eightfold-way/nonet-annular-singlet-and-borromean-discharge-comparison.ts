import { remark } from "../../schema/builders";

export default remark({
  label: "rem:nonet-annular-singlet-and-borromean-discharge-comparison",
  title:
    "Zero-parameter $85$-dps vector $\\omega\\text{--}\\phi$ ideal mixing, structural pseudoscalar $\\eta\\text{--}\\eta'$ annular-blob scales, and orientation-indexed Borromean $\\Delta m_{\\mathfrak{n}\\mathfrak{p}}$ benchmarks",
  interprets: "prop:nonet-annular-singlet-and-borromean-discharge",
  uses: [
    "prop:nonet-annular-singlet-and-borromean-discharge",
    "prop:meson-octet-decomposition",
    "prop:baryon-octet-decomposition",
  ],
  cites: [
    "martin-saleur1994",
    "gellmann1962",
    "okubo1962",
    "cottingham1963",
    "codata2022",
    "pdg2024",
  ],
  tags: [
    "eightfold-way",
    "meson-nonet",
    "eta-prime",
    "vector-mesons",
    "nucleon-mass-splitting",
    "benchmarks",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "85-dps proton-pinned zero-parameter benchmark comparison for `prop:nonet-annular-singlet-and-borromean-discharge`, certified in `computations/probes/eightfold-nonet-annular-and-cottingham-np-probe.witness.json` (`0` float64, `0` fitted parameters; proton-pinned `[2,2]` hook weight `w_{[2,2]}(q_0) = 0.166048952125...` certified via `LawvereCut.Cut ℚ` in `QOU/EightfoldWay/beta4_hook.lean`, and additive-pivot `FlavorSplitSubstrateMass` supersession certified in `QOU/EightfoldWay/FlavorSplitSubstrateMass.lean`). Full relativistic Born Cottingham `(I_0, I_2)` dispersion evaluation is tracked separately under `qou-w4m3`.",
    },
  ],
});
