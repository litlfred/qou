"""F10p step 1-2: H1 test (fixed annihilator in a) and exact read-off of beta_c(b). GF(P), no floats.

Usage: python3 f10p_h1_beta.py P A BMAX [words]   -> prints H1 verdicts, writes f10p_beta_A{A}_P{P}.json
Pre-registration: briefs/f10p_two_colour_register.md.
"""
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f10p_two_colour_engine as E2  # noqa: E402


def solve(rows, rhs, P):
    """Exact solve of an over-determined system; returns (solution, consistent)."""
    n = len(rows[0])
    M = [r[:] + [v] for r, v in zip(rows, rhs)]
    r = 0
    piv = []
    for c in range(n):
        p = next((i for i in range(r, len(M)) if M[i][c]), None)
        if p is None:
            return None, False
        M[r], M[p] = M[p], M[r]
        iv = pow(M[r][c], P - 2, P)
        M[r] = [x * iv % P for x in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c]:
                f = M[i][c]
                M[i] = [(x - f * y) % P for x, y in zip(M[i], M[r])]
        piv.append(c)
        r += 1
    return [M[i][n] for i in range(n)], all(M[i][n] == 0 for i in range(n, len(M)))


def main():
    P, A, BMAX = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
    names = sys.argv[4:] or sorted(E2.WORDS)
    EXTRA = 20
    eng = E2.Engine(P, A, (2 * BMAX + 3) * (4 * BMAX + EXTRA + 8))
    out = {"P": P, "A": A, "beta": {nm: {} for nm in names}}
    for b in range(0, BMAX + 1):
        cs = list(range(0, 2 * b + 1, 2))
        order = 2 * len(cs)
        na = order + EXTRA
        for nm in names:
            seq = [E2.jones2(eng, E2.WORDS[nm], (a, b)) for a in range(na)]
            # (-1)^a J_{a,b}; annihilator prod_c (E - A^{2(c+1)})(E - A^{-2(c+1)})
            s = [(-v if a & 1 else v) % P for a, v in enumerate(seq)]
            for c in cs:
                for e in (2 * (c + 1), -2 * (c + 1)):
                    r = eng.apow(e)
                    s = [(s[i + 1] - r * s[i]) % P for i in range(len(s) - 1)]
            h1 = all(v == 0 for v in s)
            # beta: J_{a,b} = sum_c beta_c (-1)^{a+c} [(a+1)(c+1)]
            rows = [[(eng.qint[(a + 1) * (c + 1)] * (-1) ** (a + c)) % P for c in cs] for a in range(len(cs) + 5)]
            beta, cons = solve(rows, seq[:len(cs) + 5], P)
            print(f"b={b} word={nm}: H1 {'HOLDS' if h1 else 'FAILS'} on {len(s)} values beyond order {order}; "
                  f"beta solve consistent={cons}; nonzero beta at c={[c for c, v in zip(cs, beta or []) if v]}",
                  flush=True)
            if beta is not None and cons:
                out["beta"][nm][str(b)] = beta
        (HERE / f"f10p_beta_A{A}_P{P}.json").write_text(json.dumps(out))


if __name__ == "__main__":
    main()
