import { remark } from "../../schema/builders";

export default remark({
  label: "rem:nonet-annular-singlet-and-borromean-discharge-comparison",
  title:
    "Zero-parameter $85$-dps vector $\\omega\\text{--}\\phi$ ideal mixing, structural pseudoscalar $\\eta\\text{--}\\eta'$ annular-blob scales, and orientation-indexed Borromean $\\Delta m_{\\mathfrak{n}\\mathfrak{p}}$ benchmarks",
  interprets: "meqou-standard-model:prop:nonet-annular-singlet-and-borromean-discharge",
  uses: [
    "meqou-standard-model:prop:nonet-annular-singlet-and-borromean-discharge",
    "meqou-standard-model:prop:meson-octet-decomposition",
    "meqou-standard-model:prop:baryon-octet-decomposition",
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
    { kind: "note", date: "2026-12-11", body: "Owner card 2026-12-11, verbatim \"Extend the Dec 7 rule to all\": the cited Lean is restated symbolic in q (and in the masses); its q0-window, decimal-q0 and measured-mass enclosures are retired to fsh-guts (retired-lean/q0-windows-2026-12-11). The evaluation at q_0 stays in prose (Evaluation at q0), with no Lean." },
    {
      kind: "status",
      date: "2026-12-09",
      body: "85-dps proton-pinned zero-parameter benchmark comparison for `prop:nonet-annular-singlet-and-borromean-discharge`, certified in `computations/probes/eightfold-nonet-annular-and-cottingham-np-probe.witness.json` (`0` float64, `0` fitted parameters; proton-pinned `[2,2]` hook weight `w_{[2,2]}(q_0) = 0.166048952125...` evaluated at q_0 in prose; `QOU/EightfoldWay/beta4_hook.lean` proves the symbolic bound `w_{[2,2]}(q) ≤ 1/6`, and additive-pivot `FlavorSplitSubstrateMass` supersession certified in `QOU/EightfoldWay/FlavorSplitSubstrateMass.lean`). Full relativistic Born Cottingham `(I_0, I_2)` dispersion evaluation is tracked separately under `qou-w4m3`.",
    },
  ],
});
