"""Pion-range Wigner exchange and the symmetry energy (PREREGISTRATION.md Addendum 11).

    python3 -u yukawa_exchange_probe.py
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import averaged_strong_readout_probe as base  # noqa: E402
from averaged_strong_readout_probe import mp, fmt, set_compute_dps  # noqa: E402
from coulomb_energy import HBAR_C_MEV_FM, R0_FM  # noqa: E402

C_TOTAL_NEED = mp.mpf("30.296")
C_L1 = mp.mpf("23.003")


class Gas:
    def __init__(self, m_n, eps_f, a_vol, mu):
        self.hc = mp.mpf(HBAR_C_MEV_FM)
        self.kap = self.hc ** 2 / (2 * m_n)            # hbar^2/2m in MeV fm^2
        self.kf = mp.sqrt(eps_f / self.kap)
        self.mu = mu
        rho = 2 * self.kf ** 3 / (3 * mp.pi ** 2)
        kin0 = mp.mpf(3) / 5 * eps_f
        # E/A(0) = kin0 + t0 * coef0 = -a_vol
        coef0 = rho / 2 - 4 * (mp.mpf(1) / 2) * self.exch_unit(self.kf) / rho
        self.t0 = (-a_vol - kin0) / coef0

    def lens(self, K, q):
        return mp.pi / 12 * (4 * K + q) * (2 * K - q) ** 2

    def exch_unit(self, K):
        """mu^2 I(K)/(2 pi)^6, the per-species exchange energy density divided by -(1/2) t0."""
        mu = self.mu
        if mu is None:  # contact limit
            return (4 * mp.pi / 3 * K ** 3) ** 2 / (2 * mp.pi) ** 6
        i = mp.quad(lambda q: 4 * mp.pi * q ** 2 * self.lens(K, q) / (q ** 2 + mu ** 2), [0, 2 * K])
        return mu ** 2 * i / (2 * mp.pi) ** 6

    def e_per_a(self, d):
        kp = self.kf * mp.cbrt(1 - d)
        kn = self.kf * mp.cbrt(1 + d)
        rp, rn = kp ** 3 / (3 * mp.pi ** 2), kn ** 3 / (3 * mp.pi ** 2)
        rho = rp + rn
        kin = mp.mpf(3) / 5 * self.kap * (rp * kp ** 2 + rn * kn ** 2)
        pot = self.t0 / 2 * rho ** 2 - self.t0 * (self.exch_unit(kp) + self.exch_unit(kn))
        return (kin + pot) / rho

    def u_ex(self, k):
        mu, K = self.mu, self.kf
        f = lambda kp: (kp / k) * mp.log(((k + kp) ** 2 + mu ** 2) / ((k - kp) ** 2 + mu ** 2))
        return -self.t0 * mu ** 2 / (4 * mp.pi ** 2) * mp.quad(f, [0, K])

    def sym(self):
        return mp.diff(self.e_per_a, 0, 2) / 2


def arm(m_n, eps_f, a_vol, mu):
    g = Gas(m_n, eps_f, a_vol, mu)
    s = g.sym()
    out = {"t0_MeV_fm3": fmt(g.t0, 10), "S_HF_MeV": fmt(s, 10), "k_F_fm-1": fmt(g.kf, 10)}
    if mu is not None:
        du = mp.diff(g.u_ex, g.kf)
        m_over_mstar = 1 + du / (2 * g.kap * g.kf)
        out["mstar_over_m"] = fmt(1 / m_over_mstar, 8)
        out["hvh_mass_term_MeV"] = fmt(du * g.kf / 6, 8)
    return out


def main():
    set_compute_dps(30)
    s = json.loads((base.ROOT / "computations/mass-table-comprehensive.witness.json").read_text())["data"]["summary"]
    m_n = (mp.mpf(s["m_p_pred_MeV"]) + mp.mpf(s["m_n_pred_MeV"])) / 2
    pauli = json.loads((HERE / "pauli-ladder-readout.witness.json").read_text())
    eps_f = mp.mpf(pauli["eps_F_MeV"])
    a_vol = mp.mpf(json.loads((HERE / "virial-half.witness.json").read_text())["results"]["a_vol_MeV"])
    lam = mp.mpf(R0_FM)
    res = {}
    for name, mu, av in (("contact_check", None, a_vol), ("primary_a_lambda_pi", 1 / lam, a_vol),
                         ("secondary_a_lambda_pi_over_2", 2 / lam, a_vol),
                         ("diag_primary_a_vol_15p8", 1 / lam, mp.mpf("15.8"))):
        res[name] = arm(m_n, eps_f, av, mu)
        print(name, json.dumps(res[name]), flush=True)
    sp = mp.mpf(res["primary_a_lambda_pi"]["S_HF_MeV"])
    verdict = ("CLOSES" if abs(sp - C_TOTAL_NEED) <= 2 else
               "STIFFENS (partly closes)" if sp >= C_L1 + 2 else "NO GAIN")
    out = {"schema": "yukawa-exchange-probe/v1",
           "preregistration": "computations/probes/averaged_strong_readout_budget/PREREGISTRATION.md (Addendum 11)",
           "eps_F_MeV": pauli["eps_F_MeV"], "a_vol_MeV": fmt(a_vol, 10), "lambda_bar_pi_fm": fmt(lam, 12),
           "c_total_need_MeV": fmt(C_TOTAL_NEED, 6), "c_L1_MeV": fmt(C_L1, 6),
           "arms": res, "verdict_primary": verdict}
    print("verdict", verdict)
    (HERE / "yukawa-exchange.witness.json").write_text(json.dumps(out, indent=1) + "\n")


if __name__ == "__main__":
    main()
