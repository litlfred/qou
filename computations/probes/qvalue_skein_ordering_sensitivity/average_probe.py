#!/usr/bin/env python3
"""Exact S_A average of ln P over all nucleon orderings (option 1 of the 2026-12-19 card,
computed ahead of the owner's answer; nothing wired, no ordering selected by residual).

All T(1,d) commute, so V_i depends only on (type_i, #p and #n after i). For a uniformly random
ordering, position i with L = A-1-i successors has type t with probability (count_t)/A and its
suffix is a uniformly random L-subset of the other A-1 nucleons (hypergeometric).  Hence
E[ln P] = sum_L sum_t P(t) sum_a Hyp(a; L, n_p', n_n') ln|V(t, a, L-a)|, exact.
Cross-check: exhaustive enumeration of distinct sequences for 3H and 14C.
"""
import itertools
import json
from pathlib import Path

import mpmath as mp

import probe as P  # same chain, same constants (70 dps, convention D, proton pin)
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

HA, Z_D = P.HA, P.Z_D


def tpow(d, k):
    T = mp.matrix([[HA + d, 1], [1, d]])
    return T**k if k else mp.eye(2)


def V(t, a, b, readout="second_row"):
    M = tpow(P.coeffs(t, "p"), a) * tpow(P.coeffs(t, "n"), b)
    return Z_D * M[1, 0] + M[1, 1] if readout == "second_row" else Z_D * M[0, 0] + M[1, 0]


def exp_ln_p(Z, N, readout="second_row"):
    A = Z + N
    tot = mp.mpf(0)
    for L in range(1, A):
        for t, ct in (("p", Z), ("n", N)):
            if ct == 0:
                continue
            pt = mp.mpf(ct) / A
            rp, rn = (Z - 1, N) if t == "p" else (Z, N - 1)
            for a in range(max(0, L - rn), min(L, rp) + 1):
                w = mp.binomial(rp, a) * mp.binomial(rn, L - a) / mp.binomial(A - 1, L)
                v = V(t, a, L - a, readout)
                if v != 0:
                    tot += pt * w * mp.log(abs(v))
    return tot


def exhaustive(Z, N, readout="second_row"):
    A = Z + N
    vals = []
    for pos in itertools.combinations(range(A), Z):
        s = ["n"] * A
        for k in pos:
            s[k] = "p"
        vals.append(P.ln_p(s, readout))
    return sum(vals) / len(vals)


def main():
    out = {"definition": "E over uniform nucleon orderings of ln P; Q_avg = |E_dau - E_par| (hbar_q/ln q) m_e/3",
           "rows": []}
    for Z, N in ((1, 2), (6, 8)):
        d = exp_ln_p(Z, N) - exhaustive(Z, N)
        print(f"check Z={Z} N={N}: exact - exhaustive = {mp.nstr(d, 5)}", flush=True)
        out.setdefault("exhaustive_check", []).append({"Z": Z, "N": N, "diff": mp.nstr(d, 5)})
    for Z, N, name, qexp in P.NUCLEI:
        row = {"nucleus": name, "Q_exp_MeV": qexp}
        for ro in ("second_row", "first_column_main"):
            dl = abs(exp_ln_p(Z + 1, N - 1, ro) - exp_ln_p(Z, N, ro))
            q = dl / P.LN_Q * P.HBAR_Q * P.M_E / 3
            row[ro] = {"Q_avg_MeV": mp.nstr(q, 12), "resid_pct": mp.nstr((q / mp.mpf(qexp) - 1) * 100, 6)}
        print(name, row, flush=True)
        out["rows"].append(row)
    Path(__file__).with_name("average-result.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")


if __name__ == "__main__":
    main()
