#!/usr/bin/env python3
"""Exact certificate for the Hylleraas bounds of hylleraas.py.

For each omega, at the zeta recorded in helium-hylleraas.witness.json, the exact rational
matrices H, S are rebuilt and Sylvester's law of inertia is applied to H - E S through an
exact LDL^T (Fractions): the number of negative pivots equals the number of generalised
eigenvalues below E. A rational interval [lo, hi] of width 10^-12 is certified to contain the
lowest eigenvalue E_omega when count(lo) = 0 and count(hi) >= 1. No floating point is used;
the decimal in the witness only proposes the interval.
"""
import json
import sys
from fractions import Fraction as F
from pathlib import Path

_HERE = Path(__file__).resolve().parent
if str(_HERE) not in sys.path:
    sys.path.insert(0, str(_HERE))

import hylleraas as h

WIDTH = F(1, 10 ** 12)


def negcount(S, H, E):
    n = len(S)
    A = [[H[i][j] - E * S[i][j] for j in range(n)] for i in range(n)]
    neg = 0
    for k in range(n):
        p = A[k][k]
        if p == 0:
            raise ValueError("zero pivot; move E")
        if p < 0:
            neg += 1
        rowk = A[k]
        for i in range(k + 1, n):
            f = A[i][k] / p
            if f:
                Ai = A[i]
                for j in range(k + 1, n):
                    Ai[j] -= f * rowk[j]
    return neg


def main():
    wit = json.loads((_HERE / "helium-hylleraas.witness.json").read_text(encoding="utf-8"))
    certs = []
    for rec in wit["results"]:
        omega, zeta = rec["omega"], F(rec["zeta"])
        mid = F(rec["E"])
        lo, hi = mid - WIDTH / 2, mid + WIDTH / 2
        _, S, H = h.matrices(omega, zeta)
        c_lo, c_hi = negcount(S, H, lo), negcount(S, H, hi)
        ok = c_lo == 0 and c_hi >= 1
        cert = {"omega": omega, "zeta": str(zeta), "lo": str(lo), "hi": str(hi),
                "neg_below_lo": c_lo, "neg_below_hi": c_hi, "certified": ok}
        print(json.dumps({k: cert[k] for k in ("omega", "neg_below_lo", "neg_below_hi", "certified")}),
              flush=True)
        certs.append(cert)
    wit["exact_certificates"] = {"method": "Sylvester inertia of H - E S by exact LDL^T",
                                 "width": str(WIDTH), "intervals": certs}
    # The certificate is exact rational arithmetic on the helium Hylleraas matrices and reads no q0;
    # it rewrites the witness in place, so keep the producer's stamp (bean qou-po7i).
    if wit.get("q0Anchor") != "independent":
        raise SystemExit("helium-hylleraas.witness.json lost its q0Anchor 'independent' stamp; re-run hylleraas.py first")
    with (_HERE / "helium-hylleraas.witness.json").open("w", encoding="utf-8") as _wf:
        json.dump(wit, _wf, indent=1)


if __name__ == "__main__":
    main()
