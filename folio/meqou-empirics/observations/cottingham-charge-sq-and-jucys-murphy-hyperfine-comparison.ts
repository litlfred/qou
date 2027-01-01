import { remark } from "../../schema/builders";

export default remark({
  label: "rem:cottingham-charge-sq-and-jucys-murphy-hyperfine-comparison",
  title:
    "Diagnostic Cottingham versus lattice $\\Delta E_{\\mathrm{EM}}(\\mathfrak{n} - \\mathfrak{p})$ sign comparison and heavy-meson spin-hyperfine origin-density ratio $|\\psi_{b\\bar{b}}(0)|^2 / |\\psi_{c\\bar{c}}(0)|^2$",
  interprets: "meqou-standard-model:thm:cottingham-charge-sq-and-jucys-murphy-hyperfine",
  uses: [
    "meqou-standard-model:thm:cottingham-charge-sq-and-jucys-murphy-hyperfine",
    "meqou-standard-model:prop:baryon-octet-decomposition",
    "meqou-standard-model:prop:nonet-annular-singlet-and-borromean-discharge",
  ],
  cites: [
    "cottingham1963",
    "borsanyi-et-al-2015",
    "de-rujula-georgi-glashow1975",
    "codata2022",
    "pdg2024",
  ],
  tags: [
    "eightfold-way",
    "nucleon-mass-splitting",
    "cottingham-formula",
    "hyperfine-splitting",
    "quarkonium",
    "benchmarks",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Wave-16 F28 multi-isotope CREMA/deuterium HFS and F37 exact 4x FCC vs SC O(k^4) isotropy (#22080): added 185.94x muonic Zemach amplification reproducing CREMA 2S HFS (-0.44 to +0.69 sigma) and deuterium +137.83 ppm Bohr-Weisskopf shift (P_D = 4.53-5.64 percent, exact isoscalar invariance) as downstream consistency, plus exact top-down 12-neighbor FCC 4x O(k^4) cubic-harmonic suppression (1/144 vs 1/36 (d/a)^2, anisotropy 0.170 percent at d/a = 1/2). Backed by MultiIsotopeHFSAndFccQuarticIsotropyBridge and 130/120-dps dual-engine witness (max_diff 5.86e-118, 0 fits, 0 fake retirements).",
      see: "docs/audits/2026-12-30-vol1234-wave16-track2-generic-genus.md",
    },
    {
      kind: "status",
      date: "2026-12-17",
      body: "85-dps proton-pinned comparison boundary (`computations/eightfold_way/sm-wall4-cottingham-jm-hyperfine.witness.json`, `q0Anchor = 'proton'`, `0` float64, `0` fitted parameters, `selected = 'none'`) for `thm:cottingham-charge-sq-and-jucys-murphy-hyperfine`, keeping `CottinghamIntraNucleonScale4BPremise` and `HeavyMesonJucysMurphyHyperfine4CPremise` at `0` global instances.",
    },
  ],
});
