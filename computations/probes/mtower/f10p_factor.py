"""F10p: factor the guessed first-order recursions a0(z) y_b + a1(z) y_{b+1} = 0 (z = A^{step*b}) over GF(P):
roots of a0, a1 that are powers of A (with multiplicity), and the monomial ratio. Exact."""
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from f10n_guess import guess  # noqa: E402


def roots_in_powers(poly, A, P, shift, erange=400):
    """poly in z' (low->high); true z = z' * A^shift. Returns {e: multiplicity} for roots z = A^e, and leftover degree."""
    Ai = pow(A, P - 2, P)
    p = [c % P for c in poly]
    while p and p[-1] == 0:
        p.pop()
    low = 0
    while p and p[0] == 0:
        p.pop(0); low += 1
    out = {}
    for e in range(-erange, erange + 1):
        ee = e - shift
        r = pow(A, ee, P) if ee >= 0 else pow(Ai, -ee, P)
        while len(p) > 1:
            # synthetic division by (z' - r)
            q = [0] * (len(p) - 1)
            rem = 0
            for i in range(len(p) - 1, -1, -1):
                rem = (rem * r + p[i]) % P
                if i > 0:
                    q[i - 1] = rem
            if rem:
                break
            p = q
            out[e] = out.get(e, 0) + 1
    return out, len(p) - 1, low


def analyse(seq, b0, step, A, P, label, rmax=1):
    q = pow(A, step, P)
    res = guess(seq, q, P, rmax=rmax)
    if res is None:
        print(label, "none"); return None
    r, D, co, nullity, spare = res
    # z' = q^{i+1}, b = b0 + step*i  =>  z = A^{b} = z' * A^{b0 - step}; in units of A-exponent
    shift = b0 - step
    print(f"{label}: order {r}, z-degree {D}, nullity {nullity}, held-out {spare}")
    for j in range(r + 1):
        ro, left, low = roots_in_powers(co[j], q if False else A, P, 0)
        # roots are in z' = A^{step*(i+1)}; convert exponent e' (of A) to true: z'=A^{e'} <=> A^{step*b} = A^{e' + step*(b0/step... )}
        conv = {e + step * 0 + (b0 - step): m for e, m in ro.items()}
        print(f"    a{j}: z^{low} * prod (z - A^e), z = A^b; roots e:mult = {dict(sorted(conv.items()))}; unfactored degree {left}")
    return res


if __name__ == "__main__":
    T = json.loads(Path(sys.argv[1]).read_text())
    nm = sys.argv[2]
    P, A = T["P"], T["A"]
    tab = T["omega"][nm]
    bmax = max(map(int, tab))
    step = int(sys.argv[3]) if len(sys.argv) > 3 else 1
    for n in range(0, int(sys.argv[4]) if len(sys.argv) > 4 else 3):
        for b0 in range(max(n, 1) + 1, max(n, 1) + 1 + step):
            seq = [tab[str(b)][n] for b in range(b0, bmax + 1, step)]
            analyse(seq, b0, step, A, P, f"word {nm}, omega_{n}(b), b = {b0}, {b0 + step}, ...")
