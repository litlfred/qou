"""F10p: Habiro (Newton) coefficients omega_n(b) of the two-colour invariant, exact in GF(P).

With x_a = A^{2(a+1)} + A^{-2(a+1)} and X_a = x_a^2, H1 makes J_{a,b} / Delta_a (W b even) or
J_{a,b} / (Delta_a x_a) (W b odd) a polynomial in X_a of degree N = floor(W b / 2). Its Newton form at the
nodes a = 0, 1, 2, ... is  sum_n omega_n(b) prod_{i<n} (X_a - X_i);  X_a - X_i = {a+1+i'}{a+1-i'} in v = A^2
(i' = i + 1), Habiro's cyclotomic basis. omega is an exact change of basis of beta; nothing is fitted.
"""
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from f10p_beta_table import WRAP  # noqa: E402


def omega_table(T):
    P, A = T["P"], T["A"]
    Ai = pow(A, P - 2, P)
    hi = pow((A * A - Ai * Ai) % P, P - 2, P)
    cache = {}

    def qint(n):
        if n not in cache:
            cache[n] = (pow(A, 2 * n, P) - pow(Ai, 2 * n, P)) * hi % P
        return cache[n]

    def x(a):
        return (pow(A, 2 * (a + 1), P) + pow(Ai, 2 * (a + 1), P)) % P

    out = {}
    for nm, tab in T["beta"].items():
        W = WRAP[nm]
        om = {}
        for bs, beta in tab.items():
            b = int(bs)
            cs = list(range((W * b) % 2, W * b + 1, 2))
            if len(cs) != len(beta):
                continue
            N = (W * b) // 2
            vals = []
            for a in range(N + 1):
                J = sum(bc * qint((a + 1) * (c + 1)) * (-1) ** (a + c) for bc, c in zip(beta, cs)) % P
                den = qint(a + 1) * (-1) ** a
                if (W * b) % 2:
                    den = den * x(a)
                vals.append(J * pow(den % P, P - 2, P) % P)
            X = [x(a) * x(a) % P for a in range(N + 1)]
            d = vals[:]
            for n in range(1, N + 1):
                for a in range(N, n - 1, -1):
                    d[a] = (d[a] - d[a - 1]) * pow((X[a] - X[a - n]) % P, P - 2, P) % P
            om[bs] = d
        out[nm] = om
    return out


if __name__ == "__main__":
    p = Path(sys.argv[1])
    T = json.loads(p.read_text())
    T2 = {"P": T["P"], "A": T["A"], "omega": omega_table(T)}
    q = p.with_name(p.name.replace("beta", "omega"))
    q.write_text(json.dumps(T2))
    print("wrote", q.name)
