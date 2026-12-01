"""F10o-2 numeric CHECK of the named premise P_first_order (f10o2_first_order.lean, committed first).

Prediction: R^_k(W) = (k+1)^2 (1 - hbar k(k+2) (E - N)) + O(hbar^2), hbar = ln q, with E - N = 0 (p), -1 (n), +1 (e).
Check: s_k(W; q) = (R^_k/(k+1)^2 - 1)/hbar  ->  -k(k+2)(E - N) as q -> 1. Engine: F7 (f10o_probe.rhat).
Run from the repository root with F7's engine on PYTHONPATH:
    python3 computations/probes/mtower/f10o2_check.py
"""
import sys
from pathlib import Path

sys.argv = sys.argv[:1]
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f10o_probe as P  # noqa: E402

mp = P.mp
EN = {"p": 0, "n": -1, "e": 1}


def main():
    for qs in ("1.001", "1.0001", "1.00001"):
        q = mp.mpf(qs)
        hb = mp.log(q)
        print(f"q = {qs}  hbar = {mp.nstr(hb, 8)}")
        for k in range(1, 7):
            row = []
            for w in ("p", "n", "e"):
                r = P.rhat(P.PAT[w], k, q)[0]
                s = (r / (k + 1) ** 2 - 1) / hb
                row.append(f"{w}: {mp.nstr(s, 8)} (pred {-k * (k + 2) * EN[w]})")
            print(f"  k = {k}: " + "   ".join(row))
    q = P.Q0
    hb = mp.log(q)
    print(f"\nq0: first-order prediction of R^_k(n) - R^_k(p) = hbar (k+1)^2 k(k+2) vs engine")
    for k in range(1, 7):
        d = P.rhat(P.PAT["n"], k, q)[0] - P.rhat(P.PAT["p"], k, q)[0]
        print(f"  k = {k}: engine {mp.nstr(d, 8)}   first order {mp.nstr(hb * (k + 1) ** 2 * k * (k + 2), 8)}")


if __name__ == "__main__":
    main()
