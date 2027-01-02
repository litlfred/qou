"""F10p step 2: beta_c(b) tables from the C engine. Exact in GF(P).

J_{a,b} = sum_c beta_c(b) (-1)^{a+c} [(a+1)(c+1)],  c = W b, W b - 2, ... >= 0   (H1, wrapping number W).
Every solve is over-determined by EXTRA rows, and H1 is thereby re-tested for every b.
Usage: python3 f10p_beta_table.py ENGINE P A BMAX [words]  -> f10p_beta_A{A}_P{P}.json
"""
import json
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f10p_two_colour_engine as E2  # noqa: E402
from f10p_h1_beta import solve  # noqa: E402

WRAP = {"a": 2, "b": 4, "c": 3, "d": 3, "e": 3, "f": 4}  # found by the fixed-annihilator test (register, amendment 1)
EXTRA = 6

if __name__ == "__main__":
    ENG, P, A, BMAX = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
    names = sys.argv[5:] or ["a", "b", "c", "d", "f"]
    outp = HERE / f"f10p_beta_A{A}_P{P}.json"
    out = json.loads(outp.read_text()) if outp.exists() else {"P": P, "A": A, "wrap": WRAP, "beta": {}}
    Ai = pow(A, P - 2, P)
    hi = pow((A * A - Ai * Ai) % P, P - 2, P)

    def qint(n):
        return (pow(A, 2 * n, P) - pow(Ai, 2 * n, P)) * hi % P

    for nm in names:
        W = WRAP[nm]
        ws = " ".join(f"{g}:{s}" for g, s in E2.WORDS[nm])
        tab = out["beta"].setdefault(nm, {})
        b0 = len(tab)
        proc = subprocess.Popen([ENG, str(P), str(A), ws, str(b0), str(BMAX), str(W), str(EXTRA)],
                                stdout=subprocess.PIPE, text=True)
        cur, seq = None, []

        def flush(b, seq):
            cs = list(range((W * b) % 2, W * b + 1, 2))
            rows = [[(qint((a + 1) * (c + 1)) * (-1) ** (a + c)) % P for c in cs] for a in range(len(seq))]
            beta, cons = solve(rows, seq, P)
            if beta is None or not cons:
                raise SystemExit(f"H1 FAILS for word {nm} at b = {b}")
            tab[str(b)] = beta

        for line in proc.stdout:
            b, a, v = map(int, line.split())
            if cur is not None and b != cur:
                flush(cur, seq)
                seq = []
                if cur % 5 == 0:
                    outp.write_text(json.dumps(out))
                    print(f"word {nm}: b = {cur} done (H1 holds, {EXTRA}+ spare rows)", flush=True)
            cur = b
            seq.append(v)
        if cur is not None:
            flush(cur, seq)
        outp.write_text(json.dumps(out))
        print(f"word {nm}: b <= {cur} done", flush=True)
