#!/usr/bin/env python3
"""Preregistered (PREREGISTRATION.md): -d_hbar log J_k(4_1) vs the Casimir expectation over channels."""
import sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent.parent))
import mtower_colour_fidelity as T  # noqa: E402  (paths, engine, WORK_DPS)
import mpmath as mp  # noqa: E402
from flint import arb  # noqa: E402

E = T.E
n = 3


def word(h):
    hs = arb(mp.nstr(h, T.WORK_DPS))
    return [(1, arb(0), 0), (1, -hs, 1)] * 2          # sigma0 sigma1^-1 sigma0 sigma1^-1


def channels(q, k):
    E.set_q(mp.nstr(q, T.WORK_DPS))
    H = E.Q() - 1 / E.Q()
    h = q - 1 / q
    ch = E.channel_traces_hecke(word(h), k, n, H)
    qi = lambda m: (q**m - q**-m) / h  # noqa: E731
    return {J: qi(J + 1) * T.to_mp(t) for J, (d, t) in ch.items()}


def Jk(q, k):
    return mp.fsum(channels(q, k).values())


with mp.workdps(60):
    rows = []
    for k in range(1, 6):
        for qs in ("1.05", "1.11", "1.3"):
            q = mp.mpf(qs)
            w = channels(q, k)
            J = mp.fsum(w.values())
            C = mp.fsum(mp.mpf(Jj * (Jj + 2)) / 4 * v for Jj, v in w.items()) / J
            # hbar = log q:   d/dhbar = q d/dq ;  hbar_q = 1 - 1/q:  d/dhbar_q = q^2 d/dq
            dlog = mp.diff(lambda x: mp.log(abs(Jk(x, k))), q)
            r1, r2 = -q * dlog / C, -q**2 * dlog / C
            rows.append((k, qs, J, C, r1, r2, min(w.values())))
            print(f"k={k} q={qs}  J_k={mp.nstr(J, 12):>16s}  <C>={mp.nstr(C, 10):>14s}  rho(log q)={mp.nstr(r1, 10):>14s}"
                  f"  rho(hbar_q)={mp.nstr(r2, 10):>14s}  min channel weight={mp.nstr(rows[-1][6], 5)}", flush=True)
    for idx, nm in ((4, "log q"), (5, "hbar_q")):
        vals = [r[idx] for r in rows]
        print(f"relative spread of rho ({nm}): {mp.nstr((max(vals) - min(vals)) / abs(mp.fsum(vals) / len(vals)), 6)}")
