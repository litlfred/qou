"""F9e report: sign pattern per colour, cumulative chart-free and chart ratios under the stretch ruling, S tail bound.

Reads f9e_port_colours.jsonl (from f9e_port_colours_probe.py). Run from the repository root:
    python3 computations/probes/mtower/f9e_port_colours_report.py
"""
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f2c_gg_bond_links_probe as F2C  # noqa: E402

mp = F2C.mp
f = F2C.M.tower_term_li2q
q = F2C.q
NUCS = {"2H": "pn", "3H": "pnn", "3He": "ppn", "4He": "pnpn"}
AME = {"3H": "3.8128", "3He": "3.4695", "4He": "12.720"}


def qi(m):
    return (q ** m - q ** -m) / (q - 1 / q)


def e(v, d=8):
    return mp.nstr(v, d)


def main():
    rows = [json.loads(x) for x in (HERE / "f9e_port_colours.jsonl").read_text().splitlines()]
    R = {(r["nucleus"], r["coupler"], r["k"]): [mp.mpf(x) for x in r["R"]] for r in rows}
    rad = max(r["rad"] for r in rows)
    ks = sorted({r["k"] for r in rows})
    ks = [k for k in ks if all((nm, "split", k) in R for nm in NUCS)]
    cps = {nm: sorted({c for (n2, c, _) in R if n2 == nm}) for nm in NUCS}
    print(f"q0 = {e(q, 25)};  colours k = {ks};  max arb radius {rad:.2e}")
    piece = {}
    for k in ks:
        piece[("p", k)] = R[("2H", "split", k)][0]
        piece[("n", k)] = R[("2H", "split", k)][1]
    print("\n== cluster control: split-union ports / pieces (must be 1), and CS R^ >= 1 ==")
    minR = min(min(v) for v in R.values())
    for k in ks:
        dev = max(abs(R[(nm, 'split', k)][i] / piece[(Y, k)] - 1) for nm, s in NUCS.items() for i, Y in enumerate(s))
        print(f"  k = {k}: R^_k(p) = {e(piece[('p', k)], 12)}  R^_k(n) = {e(piece[('n', k)], 12)}  max |split/piece - 1| = {e(dev, 3)}")
    print(f"  min port R^ over all rows = {e(minR, 10)} (>= 1 required for x = 1/R^ in (0, 1])")

    def Lk(nm, cp, k):
        return mp.fsum(mp.log(R[(nm, cp, k)][i] / piece[(Y, k)]) for i, Y in enumerate(NUCS[nm]))

    print("\n== sign pattern: L_k = Sum_i ln(R^_(i,k)/R^_k(piece)); stretch: > 0 binds ==")
    for nm in NUCS:
        for cp in cps[nm]:
            if cp == "split":
                continue
            print(f"  {nm:>3} {cp:>10}: " + "  ".join(f"k{k} {e(Lk(nm, cp, k), 7):>10}" for k in ks if (nm, cp, k) in R))
    w = {k: qi(k + 1) / qi(2) ** k for k in ks}
    tail_after = {K: qi(2) ** 2 - mp.fsum(w[k] for k in range(1, K + 1)) - 1 for K in ks}  # Sum_{k>=0} w_k = [2]^2, w_0 = 1
    f1 = f(mp.mpf(1))
    print("\n== cumulative ratios to 2H under stretch (L_K = Sum_{k<=K} w_k L_k; AME 3H 3.81, 3He 3.47, 4He 12.72) ==")
    for K in ks:
        for cp in ("T1", "T2", "T2+B", "R33c", "R33K"):
            need = [(nm, (cp if cp != "T2+B" else ("T2+B3-Bor" if len(NUCS[nm]) == 3 else "T2+B4-Com" if len(NUCS[nm]) == 4
                    else "T2")), k) for nm in NUCS for k in range(1, K + 1)]
            if not all(x in R for x in need):
                print(f"  K={K} {cp:>5}: incomplete (rows missing), skipped")
                continue
            def tot(nm, kind):
                c = cp if cp != "T2+B" else ("T2+B3-Bor" if len(NUCS[nm]) == 3 else "T2+B4-Com" if len(NUCS[nm]) == 4 else "T2")
                acc = mp.mpf(0)
                for k in range(1, K + 1):
                    vals = R[(nm, c, k)]
                    for i, Y in enumerate(NUCS[nm]):
                        rb, rp = vals[i], piece[(Y, k)]
                        if kind == "L":
                            acc += w[k] * mp.log(rb / rp)
                        elif kind == "S":
                            acc += w[k] * (f(1 / rp) - f(1 / rb))
                        else:
                            acc += w[k] * (f(rb) - f(rp))
                return acc
            for kind in ("L", "S", "R"):
                b2 = tot("2H", kind)
                line = f"  K={K} {cp:>5} {kind}: 2H = {e(b2, 7):>11}  " + "  ".join(
                    f"{nm}/2H {e(tot(nm, kind) / b2, 6):>9}" for nm in ("3H", "3He", "4He"))
                if kind == "S":
                    line += f"   tail per port <= f(1) Sum_(k>K) w_k = {e(f1 * tail_after[K], 5)}"
                print(line)
    print("  (T2+B: 3H/3He use T2+B3-Bor, 4He uses T2+B4-Com; 2H has no 3-body term)")


if __name__ == "__main__":
    main()
