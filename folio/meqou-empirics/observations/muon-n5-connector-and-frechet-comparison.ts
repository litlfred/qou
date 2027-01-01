import { remark } from "../../schema/builders";

export default remark({
  label: "rem:muon-n5-connector-and-frechet-comparison",
  title:
    "Analytical proton-calibrated Fréchet Jacobian $J_{\\mu,12}$, sign trichotomy, and $11.99955$ Type-B Markov counterterm match at the comparison boundary",
  interprets: "meqou-standard-model:thm:muon-n5-connector-and-frechet",
  uses: ["meqou-standard-model:thm:muon-n5-connector-and-frechet"],
  cites: [
    "wenzl1988",
    "jones1987",
    "codata2022",
    "manin-marcolli2002",
    "pdg2024",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/muon_n5_connector_and_frechet_probe.py",
    witness: [
      "computations/probes/muon-n5-connector-and-frechet-probe.witness.json",
      "computations/probes/li2q-habiro-miller-speedup-benchmark-probe.witness.json",
    ],
    status: "verified",
    requires: ["mpmath"],
  },
  tags: [
    "muon-mass",
    "frechet-derivative",
    "figure-eight",
    "type-b-hecke",
    "comparison-boundary",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "85-dps proton-anchored Fréchet Jacobian and Type-B counterterm audit (`computations/probes/muon-n5-connector-and-frechet-probe.witness.json` and `_li_2_q_util.py` speedup benchmark `computations/probes/li2q-habiro-miller-speedup-benchmark-probe.witness.json`, `QOU_WITNESS_STRICT_FLOAT64=1`, `0` float64) for beans `qou-5p4m` and `qou-ca2a`: `J_{mu,12} = +0.005660273` (`eta_p = +0.1471125`), exact CODATA-matching `K_12^target = 11.99955232` (`delta_12 = 4.4768e-4`), and zero-parameter Type-B Markov boundary counterterm `12 - delta_k(q_0) = 11.99955015` (`delta_k = 4.4985e-4`), agreeing between linear Fréchet (`-1.0248 ppb`) and exact nonlinear solve (`-1.0250 ppb`, `-0.047 sigma`) to `0.00017 ppb`.",
    },
    {
      kind: "note",
      date: "2026-12-30",
      body: "Wave-18 Track-1 Precision SM muon lifetime, tau LFU, and Cabibbo anomaly audit (#22110): added pure zero-fit QOU G_F (-0.053 sigma PDG), tau_mu = 2.19697981 us (-0.585 sigma vs MuLan 2013; +0.469 sigma w/ CODATA m_mu), tau leptonic universality BR(tau->e) = 17.787 percent (-0.83 sigma HFLAV), and opposite-sign Delta_R^V vs delta_C first-row CKM Cabibbo audit (Delta_CKM = -0.00166 HT2020 -> -0.00089 QOU FCC). Backed by MuonLifetimeTauUniversalityAndCabibboAnomalyBridge and 130/125-dps dual-engine witness (0 fits, 0 fake retirements).",
      see: "docs/audits/2026-12-30-vol1234-wave18-general-tower-and-pillars.md",
    },
  ],
});
