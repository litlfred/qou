import { remark } from "../../schema/builders";

export default remark({
  label: "rem:radial-star-self-consistent-qalpha-and-prolate-wkb-benchmark",
  title:
    "Empirical comparison of radial-star self-consistent $Q_\\alpha^\\star$ across $1{,}051$ emitters and Fr\\\"oman prolate $\\Lambda_{\\mathrm{FCC}}$ WKB half-lives",
  interprets: "meqou-standard-model:thm:radial-star-self-consistent-qalpha-and-prolate-wkb",
  uses: [
    "meqou-standard-model:thm:radial-star-self-consistent-qalpha-and-prolate-wkb",
    "meqou-standard-model:conj:star-homogenized-one-cell-kinetic-binding",
    "meqou-standard-model:conj:prolate-fcc-quadrupole-wkb",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/radial_star_qalpha_and_prolate_wkb_probe.py",
    witness:
      "computations/probes/radial-star-qalpha-and-prolate-wkb.witness.json",
    status: "verified",
    requires: ["mpmath", "flint"],
  },
  cites: [
    "ame2020",
    "codata2022",
    "pdg2024",
    "gamow1928",
    "mayer1949",
    "nilsson1955",
    "rasmussen-segall1956",
    "froman1957",
  ],
  tags: [
    "alpha-decay",
    "ame2020",
    "benchmark",
    "radial-star",
    "quadrupole",
    "prolate-deformation",
    "wkb",
    "actinides",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): forward-link [the radial-star valence-homogenized one-cell kinetic binding functional](#conj:star-homogenized-one-cell-kinetic-binding)" },
    {
      kind: "status",
      date: "2026-12-08",
      body: "85-dps proton-pinned comparison-boundary evaluation (`0` fitted parameters, `0` `float64`, `0` model-mixing) backed by `computations/probes/radial-star-qalpha-and-prolate-wkb.witness.json` and `QOU/Nuclear/RadialStarSelfConsistentQAlphaAndProlateWkb.lean` (bean `qou-ac5a`).",
    },
  ],
});
