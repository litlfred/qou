import { remark } from "../../schema/builders";

export default remark({
  label: "rem:isobaric-perturbation-wigner-and-atomic-rearrangement-comparison",
  title:
    "Proton-anchored zero-parameter shared-$A$ isobaric perturbation, Cottingham $Q_n(q_0)$, Wigner $\\mathrm{SU}(4)$ linear kink, Lipkin--Nogami gap smoothing, and Thomas--Fermi--Scott $\\Delta B_e(Z)$ evaluation across $1{,}009$ composite $Q_{\\beta^-}$ transitions, $2{,}542$ bindings, and $1{,}051$ $Q_\\alpha$ emitters",
  interprets: "meqou-standard-model:thm:isobaric-perturbation-wigner-and-atomic-rearrangement",
  uses: [
    "meqou-standard-model:thm:isobaric-perturbation-wigner-and-atomic-rearrangement",
    "meqou-standard-model:conj:isobaric-qbeta-wigner-tfs",
    "meqou-standard-model:thm:nilsson-deformed-shell-and-oddodd-pairing",
    "meqou-standard-model:prop:cottingham-np-split",
    "meqou-standard-model:prop:framing-spin-orbit-shell-and-yukawa-mirror-coulomb",
    "meqou-standard-model:prop:simplicial-jm4-topological-regime-boundary",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "ame2020",
    "codata2022",
    "pdg2024",
    "wigner1937",
    "cottingham1963",
    "walker-loud-carlson-miller2012",
    "nilsson1955",
    "strutinsky1967",
    "gallagher-moszkowski1958",
    "bohr-mottelson-pines1958",
    "bohr-wheeler1939",
    "moller1995",
    "myers-swiatecki1969",
    "davies-nix1976",
    "nolen-schiffer1969",
    "froman1957",
    "thomas1927-tf",
    "roberts1968",
    "ame2020tables",
    "scott1952",
    "lipkin1960", "nogami1964"
  ],
  computation: {
    engine: "mpmath",
    script: "computations/nuclear/isobaric_qbeta_wigner_tfs_probe.py",
    witness: "computations/nuclear/isobaric-qbeta-wigner-tfs.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  tags: [
    "beta-decay",
    "alpha-decay",
    "wigner-su4",
    "cottingham-formula",
    "thomas-fermi",
    "nilsson-model",
    "comparison-boundary",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "85-dps proton-pinned zero-float64 twelve-arm comparison witness (`computations/nuclear/isobaric-qbeta-wigner-tfs.witness.json`, `0` fitted parameters, `selected = none`, pre-registered in `computations/nuclear/PREREGISTRATION_isobaric_qbeta_wigner_tfs.md`, `probe-float64-guard` clean, `nonexact-compute` 0 hits) for bean `qou-w7a5`: verifies Cottingham+Foldy-Darwin `Q_n(q_0) = 0.782369 MeV` (`+0.0045%` vs CODATA `0.782334 MeV`), positive TFS `Delta B_e(Z)` across `Z = 1..118` (`+42.36 eV` at `Z = 1` to `+17.58 keV` at `Z = 92`), exact `0.0` `Q_alpha` invariance across all `1,051` emitters, Wigner `SU(4)` ablation (`15.63%` pure `(N-Z)^2` parabola control vs `21.58%` full `|I|(|I|+4)` vs `9.986%` virial kinetic `I^2` + Wigner `|I|(|I|+4)`), sub-10% composite `1,009`-transition `Q_{beta^-}` closure at `9.986%` (`mean |Delta Q| = 642.00 keV`, `median |Delta Q| = 444.09 keV`, `odd-A = 10.26%`, `ee -> oo = 11.85%`, `oo -> ee = 8.736%`, `1,001 / 1,009` exothermic, `2,542`-nuclide binding median `0.8605%`, `Q_alpha(208Pb) = -0.437 MeV < 0`), and `596.38 keV` mean `|Delta Q|` (`10.11%` median) under cutoff-free `SimplicialRegimeBoundary` `A <= 16` routing.",
    },
  ],
});
