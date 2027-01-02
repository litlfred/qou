import { remark } from "../../schema/builders";

export default remark({
  label: "rem:fujita-miyazawa-3n-bbn-qvalues-comparison",
  renamedFrom: ["meqou-empirics:rem:fujita-miyazawa-3n-bbn-qvalues-comparison"],
  title:
    "Zero-fit Fujita--Miyazawa $\\Delta(1232)$ two-pion-exchange closure along the Tjon line and Ikeda $\\alpha$-clusters, primordial $12$-reaction fusion $Q$-values, and the $d + d$ mirror-branch charge-symmetry-breaking convention analysis",
  interprets: "prop:fujita-miyazawa-3n-bbn-qvalues",
  uses: [
    "prop:fujita-miyazawa-3n-bbn-qvalues",
    "prop:deuteron-and-hall-post-three-body",
    "meqou-standard-model:prop:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb",
  ],
  cites: [
    "fujita-miyazawa1957",
    "hall-post1967",
    "machleidt-holinde-elster1987",
    "ericson-weise1988",
    "gasser-leutwyler-rusetsky2021-plb",
    "de-rujula-georgi-glashow1975",
    "ame2020",
    "codata2022",
    "pdg2024",
    "ame2020tables",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/nuclear/fujita_miyazawa_3n_and_bbn_qvalues_probe.py",
    witness: "computations/nuclear/fujita-miyazawa-3n-and-bbn-qvalues.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  tags: [
    "fujita-miyazawa",
    "three-nucleon-force",
    "tjon-line",
    "alpha-cluster",
    "big-bang-nucleosynthesis",
    "comparison-boundary",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "85-dps proton-anchored zero-fit comparison witness (`computations/nuclear/fujita-miyazawa-3n-and-bbn-qvalues.witness.json`, `QOU_WITNESS_STRICT_FLOAT64=1`, `0` float64, `selected = 'none'`) evaluating `prop:fujita-miyazawa-3n-bbn-qvalues` (`FujitaMiyazawaSimplicialThreeBodyClass` in `QOU/Nuclear/FujitaMiyazawaThreeBodyAndBbnQValues.lean`) across the parameter-free Fujita--Miyazawa $\\Delta(1232)$ two-pion-exchange arms on $B({}^2\\mathrm{H}, {}^3\\mathrm{H}, {}^3\\mathrm{He}, {}^4\\mathrm{He}, {}^6\\mathrm{Li}, {}^7\\mathrm{Li}, {}^7\\mathrm{Be}, {}^{12}\\mathrm{C}, {}^{16}\\mathrm{O})$, all 12 primordial BBN fusion reaction $Q$-values, the 12 preregistered light-ion fuel reactions, and the $d + d$ mirror-branch charge-symmetry-breaking convention audit for bean `qou-w7a1`.",
    },
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-8 integration of PR #21978 (QOU.Nuclear.PrecisionBBNLightElementsLithiumAndQSensitivityBridge; " +
        "witness precision-bbn-light-elements-lithium-and-q-sensitivity.witness.json): zero-fit " +
        "4He Y_p = 0.24531 (+0.11 sigma), 3He/H (-0.09 sigma), D/H (+1.37 sigma), honest 7Li " +
        "problem (2.46-2.85x explicitly open), and constructive kappa_(Delta m_np) = +37.04 locking " +
        "|Delta q / q_0| <= 7.31e-5 (73 ppm) at z ~ 4e8 (t ~ 3 min).",
    },
  ],
});
