import { remark } from "../../schema/builders";

export default remark({
  label: "rem:type-b-muon-equipartition-discharge-comparison",
  title:
    "Unconditional $(2,1)$ color-singlet boundary-pole muon counterterm ($-1.025\\;\\mathrm{ppb}$, $-0.047\\,\\sigma$) and downstream $Q = 2/3$ Koide $m_\\tau / m_e$ convergence at the comparison boundary",
  interprets: "meqou-standard-model:thm:type-b-muon-equipartition-discharge",
  uses: [
    "meqou-standard-model:thm:type-b-muon-equipartition-discharge",
    "meqou-standard-model:thm:muon-n5-connector-and-frechet",
  ],
  cites: [
    "codata2022",
    "martin-saleur1994",
    "ariki1996",
    "wenzl1988",
    "koide1983prd",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/muon_type_b_discharge_verify.py",
    witness: "computations/probes/muon-type-b-discharge-verify.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  tags: [
    "muon-mass",
    "type-b-hecke",
    "blob-algebra",
    "color-singlet",
    "koide-relation",
    "comparison-boundary",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "85-dps proton-pinned verification (`computations/probes/muon-type-b-discharge-verify.witness.json`, `QOU_WITNESS_STRICT_FLOAT64=1`, `0` float64, `|ppm_err| = 0.001025 < 0.002`) for bean `qou-w5l6`: pure-`(2,1)` `H_3(R,q)` Borromean localization + `Mat2 R` Type-B reflection defect trace `tr(I_2 - T_0^{-1}) = 1 - q_0^{-2} = 0.1883462456` + `Z/3Z` color-singlet equipartition reduces proton-pinned `m_mu` error 206x from `+211.165 ppb` (`+9.701 sigma` vs direct CODATA 2022) to `-1.0250 ppb` (`-0.0471 sigma`, `105.65837539 +- 3.31e-8 MeV`), while collapsing the downstream `Q = 2/3` Koide `m_tau / m_e` drift between `R2a` (model `m_mu`) and `R1` (measured `m_mu`) from `+192.71 ppb` to `-0.898 ppb` (`3477.441633 +- 4.79e-8`, `+60.86 ppm`, `+0.920 sigma` vs CODATA 2022).",
    },
  ],
});
