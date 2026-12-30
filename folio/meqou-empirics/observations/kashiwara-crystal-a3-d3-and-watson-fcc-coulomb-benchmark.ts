import { remark } from "../../schema/builders";

export default remark({
  label: "rem:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb-benchmark",
  title:
    "Conditional Watson--FCC Green's function and zero-parameter Thomson--blob Coulomb benchmarks",
  interprets: "meqou-standard-model:prop:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb",
  uses: [
    "meqou-standard-model:prop:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb",
  ],
  cites: [
    "watson1939-triple",
    "cserti2000",
    "cook-dallacasa1987",
    "ame2020",
    "codata2022",
  ],
  tags: [
    "coulomb",
    "mirror-nuclei",
    "fcc-lattice",
    "greens-function",
    "ame2020",
    "benchmark",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): WatsonFccThomsonBlobCoulombClass, prop:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb" },
    {
      kind: "status",
      date: "2026-12-02",
      body: "85-dps comparison-boundary evaluation (`0` fitted parameters, `0` `float64`, conditional on `WatsonFccThomsonBlobCoulombClass` in `QOU/Nuclear/KashiwaraCrystalAndA3D3RootLattice.lean`) backed by `computations/probes/watson_cserti_fcc_greens_coulomb_probe.py` and `computations/probes/watson-cserti-fcc-greens-coulomb-probe.witness.json`.",
    },
  ],
});
