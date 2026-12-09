# Wave-5 Mechanism 4 (`qou-w5m4`): Unit-Exact Inelastic Cottingham Polarizability & Breit–Darwin Recoil Audit

- **Anchor:** `q0Anchor = "proton"` (`q_0 = 1.10997858275138080759166909...`)
- **Precision:** `WORK_DPS = 95`, `OUT_DPS = 85`, `0` float64, `0` fitted parameters, `selected = none`
- **Companion Lean 4 Modules:**
  - `QOU/EightfoldWay/CottinghamInelasticAndBreitDarwin.lean` (Stage `T2`, `[CommRing R]`)
  - `QOU/Transcendental/EightfoldWay/CottinghamInelasticPolarizabilityReal.lean` (Stage `T5`, `debt = 0`)

## 1. Unit-Exact `(hbar c)^3` Magnetic-Polarizability Subtraction (Zero Double-`alpha_EM`)

- Derived isovector magnetic polarizability `beta_M^(n - p)(q_0)`: `+1.32146799 x 10^-4 fm^3`
- Stage-T5 dipole-4 (`Lambda^4 / 12`) & dipole-3 (`Lambda^4 / 4`) quadrature errors: `2.34083817734609916357792470693e-97`, `1.40450290640765949814675482416e-96`
- Dipole-4 subtraction `-(1/(16 pi)) Lambda_in^4 Delta beta_M / (hbar c)^3` at `m_rho`: `-0.11785826 MeV`
- Dipole-4 subtraction at `Lambda_D^Reeb = m_p / q_0`: `-0.17469648 MeV` (vs GLR 2021 `m_barS = -0.17(16) MeV`)
- WLCM dipole-3 subtraction `-(3/(16 pi)) M_0^4 Delta beta_M / (hbar c)^3` at `M_0 = Lambda_D^Reeb`: `-0.52408946 MeV`
- WLCM dipole-3 total EM self-energy: `-1.33482448 MeV` (vs WLCM 2012 `-1.30(47) MeV`)

## 2. Zero-Fit Sub-`2.5 keV` Relativistic Recoil Ledger vs CODATA 2022 (`1.29333251 MeV`)

| Zero-Fit Pathway (`selected = none`) | Recoil Shift (keV) | `Delta m_np` (MeV) | Error (keV) | Rel (%) | `m_n` (ppm) | `Q_beta` (%) |
|---|---:|---:|---:|---:|---:|---:|
| Pathway B (`#13268` Borromean + 4-Compton `127/128` Foldy-Darwin) | `-10.16715` | `1.291229140` | `-2.10336` | `-0.1626%` | `-2.2386` | `-0.2688%` |
| Pathway A1 (`#13260` Type-B + WL-SU(6) + Reeb `1/(96 q_0^2)` Foldy-Darwin) | `-11.02831` | `1.293367883` | `+0.03537` | `+0.00273%` | `+0.0376` | `+0.00452%` |
| Pathway A2 (`#13260` Type-B + WL-SU(6) + 4-Compton `127/128` Foldy-Darwin) | `-10.19059` | `1.294205601` | `+0.87309` | `+0.06750%` | `+0.9292` | `+0.11160%` |
| Pathway A3 (`#13260` Type-B + WL-SU(6) + DGG EM-quad hyperfine recoil) | `-18.27240` | `1.286123787` | `-7.20872` | `-0.5573%` | `-7.6724` | `-0.9214%` |
