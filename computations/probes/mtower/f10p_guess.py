"""F10p step 3: guess recursions of beta_c(b) along lines, exact over GF(P) (F10n guesser, same acceptance rule).

Lines: "top j"  : b -> beta_{W b - 2 j}(b)      (fixed distance j below the top coefficient)
       "c"      : b -> beta_c(b)                (fixed c)
z = A^b.  Usage: python3 f10p_guess.py TABLE.json [words] [--rmax R] [--jmax J]
"""
import argparse
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from f10n_guess import guess  # noqa: E402
from f12f_guess import newton  # noqa: E402,F401
from f10p_beta_table import WRAP  # noqa: E402


def line_top(tab, W, j, bmax):
    seq = []
    for b in range(1, bmax + 1):
        cs = list(range((W * b) % 2, W * b + 1, 2))
        beta = tab[str(b)]
        i = len(cs) - 1 - j
        seq.append(beta[i] if i >= 0 else None)
    return seq


def report(label, seq, A, P, rmax):
    # drop the leading undefined entries, keep the index: z = A^b needs the true b, so shift by a power of A
    off = next(i for i, v in enumerate(seq) if v is not None)
    s = seq[off:]
    if off:
        # z -> A^off z is a linear change of the coefficients' z-variable; degree and order are unchanged
        pass
    res = guess(s, A, P, rmax=rmax)
    if res is None:
        K = len(s)
        print(f"{label}: no recursion of order <= {rmax} within K = {K} (lower bound: none with (r+1)(D+1) <= K - r - 10)")
        return None
    r, D, coeffs, nullity, spare = res
    print(f"{label}: order {r}, z-degree {D}, nullity {nullity}, held-out rows {spare}, K = {len(s)}")
    return r, D


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("table")
    ap.add_argument("names", nargs="*")
    ap.add_argument("--rmax", type=int, default=4)
    ap.add_argument("--jmax", type=int, default=4)
    args = ap.parse_args()
    T = json.loads(Path(args.table).read_text())
    P, A = T["P"], T["A"]
    for nm in args.names or sorted(T["beta"]):
        tab, W = T["beta"][nm], WRAP[nm]
        bmax = max(int(b) for b in tab)
        print(f"== word {nm}, W = {W}, b <= {bmax}, A = {A}")
        for j in range(args.jmax + 1):
            report(f"  top-{j}", line_top(tab, W, j, bmax), A, P, args.rmax)
