#!/usr/bin/env python3
"""Full shell-construction Q-value algorithm (rem:shell-construction-rules) at q0.

Q(Z, N) = |R_bare + Delta_shell + log_q W| * hbar_q * m_e / 3, with
  R_bare      = log_q(P_dau / P_par), the bare monotone transfer-matrix chain at
                the canonical Markov parameter z = q^3/(q^2+1) (same routine as
                master_atlas_jacobian_80dps._tm_log_abs_skein, Table A.3);
  Delta_shell = sum over proton and neutron outer shells of
                log_q tau(n_dau) - log_q tau(n_par), tau(n) = tr_M(sigma^n) in H_2(q)
                with tr(1) = 1, tr(sigma) = z; a magic count uses its closing shell size;
  W           = tr_M((sigma_1 sigma_2)^5) in H_3(q), the T_{3,5} weak vertex
                (Lean QOU.BraidsAndKnots.WeakVertexT35TraceClosedForm); about 1.1875 at q0.
The measured Q-values (AME2020) are read from Table A.3 for the comparison only;
nothing is fitted.  Writes shell-algorithm-qvalue.witness.json next to this file.
"""
from __future__ import annotations

import json
from pathlib import Path

from mpmath import log, mp, mpf
from qou_substrate.constants import M_E_MEV_STR, q_muon_at
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json  # noqa: E402

# Every quantity below is a closed form: R_bare and Delta_shell are log_q of
# rational functions of q, W is the Lean closed form, and q0 is the muon-pin
# closed form q = 1/(1 - sqrt(Vol(4_1)/(m_mu/m_e))), evaluated certified by
# qou_substrate. The only numerics is rendering them at q0, at the substrate's
# canonical compute precision (2026-12-26: replaces a local 50-dps cut, a
# 16-digit q0 literal and the CODATA-2018 m_e literal 0.51099895000).
set_compute_dps()
Q0 = q_muon_at()  # muon-pin q0 of the worked examples
M_E_MEV = mpf(M_E_MEV_STR)  # CODATA 2022
MAGIC = [0, 2, 8, 20, 28, 50, 82, 126]
AME_Q_MEV = {  # Table A.3 (tbl:master-atlas-decays), AME2020 column
    3: "0.01859202", 14: "0.1564765", 60: "2.8228058",
    90: "0.5459674", 137: "1.1756285", 210: "1.1611549",
}
NUCLEI = [(3, 1), (14, 6), (60, 27), (90, 38), (137, 55), (210, 83)]


def log_abs_skein(z_p: int, n_n: int, q: mpf) -> mpf:
    ha = q - 1 / q
    z = q**3 / (q**2 + 1)
    types = ["p"] * z_p + ["n"] * n_n
    a = z_p + n_n
    acc = mpf(0)
    for i in range(a - 1):
        m00, m01, m10, m11 = mpf(1), mpf(0), mpf(0), mpf(1)
        for j in range(i + 1, a):
            if types[i] == "p" and types[j] == "p":
                d = mpf(0)
            elif types[i] == "n" and types[j] == "n":
                d = -ha
            else:
                d = -ha / 2
            t00, t01, t10, t11 = ha + d, mpf(1), mpf(1), d
            m00, m01, m10, m11 = (m00 * t00 + m01 * t10, m00 * t01 + m01 * t11,
                                  m10 * t00 + m11 * t10, m10 * t01 + m11 * t11)
        v = z * m00 + m10
        if v != 0:
            acc += log(abs(v))
    return acc


def tau(n: int, q: mpf) -> mpf:
    h = q - 1 / q
    z = q**3 / (q**2 + 1)
    a, b = mpf(0), mpf(1)  # sigma^0 = 1
    for _ in range(n):
        a, b = a * h + b, a  # sigma^{k+1} = (a h + b) sigma + a
    return a * z + b


def weak_vertex(q: mpf) -> mpf:
    """W(q) = tr_M((sigma_1 sigma_2)^5) in H_3(q) = q^2 (q^12 + q^8 - 1) / (q^2 + 1)^2
    (Lean QOU.BraidsAndKnots.WeakVertexT35TraceClosedForm.weakVertexTraceR)."""
    return q**2 * (q**12 + q**8 - 1) / (q**2 + 1) ** 2


def occupancy(x: int) -> int:
    n = x - max(m for m in MAGIC if m <= x)
    return n if n > 0 else x - max(m for m in MAGIC if m < x)


def main() -> None:
    q = Q0
    lq = log(q)
    conv = (1 - 1 / q) * M_E_MEV / 3
    lw = log(weak_vertex(q)) / lq
    rows = []
    for a, z_p in NUCLEI:
        n = a - z_p
        r_bare = (log_abs_skein(z_p + 1, n - 1, q) - log_abs_skein(z_p, n, q)) / lq
        d_shell = sum(log(tau(occupancy(x1), q)) / lq - log(tau(occupancy(x0), q)) / lq
                      for x0, x1 in ((z_p, z_p + 1), (n, n - 1)))
        q_pred = abs(r_bare + d_shell + lw) * conv
        q_ame = mpf(AME_Q_MEV[a])
        rows.append({
            "A": a, "Z": z_p, "N": n,
            "occupancies_par_dau": [occupancy(z_p), occupancy(n), occupancy(z_p + 1), occupancy(n - 1)],
            "R_bare": mp.nstr(r_bare, 8), "Delta_shell": mp.nstr(d_shell, 8),
            "Q_pred_MeV": mp.nstr(q_pred, 6), "Q_AME2020_MeV": AME_Q_MEV[a],
            "rel_error_percent": mp.nstr((q_pred - q_ame) / q_ame * 100, 4),
        })
    taus = {n: [mp.nstr(tau(n, q), 6), mp.nstr(log(tau(n, q)) / lq, 5)] for n in (4, 5, 7, 8)}
    out = {
        "q0": mp.nstr(Q0, 40), "z": mp.nstr(q**3 / (q**2 + 1), 12), "log_q_W": mp.nstr(lw, 6),
        "hbar_q_me_over_3_MeV": mp.nstr(conv, 8), "tau_log_q": taus, "rows": rows,
    }
    path = Path(__file__).with_name("shell-algorithm-qvalue.witness.json")
    atomic_write_json(path, out, indent=2, ensure_ascii=True)
    print(json.dumps(out, indent=2))


if __name__ == "__main__":
    main()
