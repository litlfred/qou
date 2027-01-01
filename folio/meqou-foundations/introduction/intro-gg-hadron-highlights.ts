import { table } from "../../schema/builders";

/**
 * Reader-facing introduction summary of the ruled gamma-gamma hadron and H_6(q)
 * nuclear junction invariants evaluated at proton-anchored q_0 = 1.109978582751380808
 * (bean qou-intr). Backed by QOU/PhotonU1NeutralCut.lean,
 * QOU/MassTheory/NucleusBondValence.lean,
 * computations/probes/gg_photon_cut/u1-neutral-cut-d2.witness.json,
 * computations/probes/gg_deuteron_bond/gg-deuteron-bond.witness.json,
 * computations/master-atlas-80dps.witness.json, and
 * docs/audits/2026-11-28-ka-b4-pauli-wigner-saturation-synthesis.md.
 */
export default table({
  label: "tbl:intro-gg-hadron-highlights",
  title: "From two photons to nucleons and nuclei",
  uses: [
    "meqou-empirics:prop:gamma-gamma-generates-particles",
    "meqou-standard-model:def:borromean-baryon",
    "meqou-annexes:prose:master-atlas-calibration-jacobian",
    "meqou-annexes:tbl:master-atlas-hadrons",
    "meqou-annexes:app:knot-periodic-table",
    "meqou-standard-model:ex:nucleon-hecke-element-normal-form",
    "meqou-standard-model:rem:calibration-inputs",
  ],
  cites: ["codata2022", "pdg2024", "ame2020tables"],
  tags: ["introduction", "hadrons", "gamma-gamma", "summary-table"],
});
