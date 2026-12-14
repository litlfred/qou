# What the pair-mean definition would move (2026-12-14)

Owner card tap 19:52Z, *"PR, then draft pair-mean card"*. Follows `2026-12-14-np-n-production-sector.md` Part 2:
under the undressed K-jump reading, the dressed nucleon functional is the pair mean `[2]t/6`, not the four-sector
`tr_M(V³)` of the production identity. Preregistration `computations/probes/np_c3_proof/PREREGISTRATION-pair-mean-impact.md`
(commit `81ccdaf53`, pushed first). Probe `probe_pair_mean_impact.py`, output `result_pair_mean_impact.json`
(mpmath 50 dps). The `m_p/m_e` pin is CAL-1; the other CODATA/AME values are comparison only. Nothing wired.

| quantity | now (`tr_M`) | pair mean `[2]t/6` |
|---|---|---|
| `q₀` (solved from the CAL-1 `m_p/m_e` pin) | 1.1099785827513808 (reproduces the witness) | 1.1102424162385625 (`+2.64 × 10⁻⁴`) |
| `m_μ/m_e = Vol(4₁)/ℏ²` (CAL-2 carrier) | 206.768326, `+0.21 ppm` | 205.877666, **−0.431 %** |
| `m_n − m_p` (C3 cell) | 1.276089 MeV, −1.333 % | 1.276760 MeV, −1.281 % |
| `Q_β` | 0.765090 MeV, −2.204 % | 0.765761 MeV, −2.118 % |

**Prediction held.** The re-solved `q₀` moves by `2.6 × 10⁻⁴`, which moves the muon carrier by −0.43 %. That is about
20,000 times its present agreement. The n–p row improves by only 0.05 points.

**Scope of a change.** Every producer that reads the proton-pinned `q₀` would need regenerating: the master atlas,
ACCURACY.md and the witnesses. A grep for the pin helpers under `computations/` matches about 1,275 files; they were
not checked one by one.

**This does not decide the definition.** The numbers are a comparison. The question for the owner is which object is
a nucleon's dressed mass: the four-sector average (current: it includes the `uuu` and `ddd` sectors), or the
nucleon-pair mean (needed if the K-jump is undressed).
