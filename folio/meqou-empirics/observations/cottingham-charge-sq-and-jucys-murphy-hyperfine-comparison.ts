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
      kind: "status",
      date: "2026-12-17",
      body: "85-dps proton-pinned comparison boundary (`computations/eightfold_way/sm-wall4-cottingham-jm-hyperfine.witness.json`, `q0Anchor = 'proton'`, `0` float64, `0` fitted parameters, `selected = 'none'`) for `thm:cottingham-charge-sq-and-jucys-murphy-hyperfine`, keeping `CottinghamIntraNucleonScale4BPremise` and `HeavyMesonJucysMurphyHyperfine4CPremise` at `0` global instances.",
    },
  ],
});
