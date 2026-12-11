"""F10n amendment 1: exact q-degrees δ_max(k), δ_min(k) of J_k(q) by NTT interpolation mod P2 = 998244353.

J_k is evaluated (f10n_jk_engine, multi-q mode, compiled with -DPRIME=998244353) at q = g ω^j, j < N (ω a primitive
N-th root of unity), for g = G and g = 2G. The inverse DFT gives b_d = c_{d'} g^{d'} for the unique exponent d' ≡ d
(mod N) of the Laurent polynomial J_k (the span is < N, checked by a zero window). d' comes from b'_d / b_d = 2^{d'}.
Exact modular arithmetic only. Register: briefs/f10n_recursions_register.md, amendment 1.

Usage: python3 f10n_degrees.py ENGINE WORDFILE NAMES KMAX N [--lift]
"""
import subprocess
import sys
import tempfile
from pathlib import Path

P = 998244353
G = 5
BOUND = 1 << 22  # |exponent| search range for d'


def ntt_inverse(vals, w):
    """b_d = (1/N) sum_j vals[j] w^{-jd}, iterative Cooley–Tukey in GF(P)."""
    N = len(vals)
    a = list(vals)
    j = 0
    for i in range(1, N):
        bit = N >> 1
        while j & bit:
            j ^= bit
            bit >>= 1
        j |= bit
        if i < j:
            a[i], a[j] = a[j], a[i]
    winv = pow(w, P - 2, P)
    length = 2
    while length <= N:
        wl = pow(winv, N // length, P)
        for i in range(0, N, length):
            wk = 1
            half = length // 2
            for t in range(i, i + half):
                u, v = a[t], a[t + half] * wk % P
                a[t], a[t + half] = (u + v) % P, (u - v) % P
                wk = wk * wl % P
        length <<= 1
    ninv = pow(N, P - 2, P)
    return [x * ninv % P for x in a]


def evaluate(engine, wordfile, qs, kmax, nproc=4):
    """{(idx, k): [J per word]} at the given q list, using nproc engine processes."""
    chunks = [qs[i::nproc] for i in range(nproc)]
    procs, files = [], []
    for c in chunks:
        f = tempfile.NamedTemporaryFile("w", suffix=".q", delete=False)
        f.write("\n".join(str(x) for x in c) + "\n")
        f.close()
        files.append(f.name)
        procs.append(subprocess.Popen([engine, "@" + f.name, str(P), "1", str(kmax), wordfile],
                                      stdout=subprocess.PIPE, text=True))
    out = {}
    for ci, (c, pr) in enumerate(zip(chunks, procs)):
        so, _ = pr.communicate()
        assert pr.returncode == 0, "engine failed"
        for line in so.splitlines():
            a = line.split()
            out[(ci + nproc * int(a[0]), int(a[1]))] = [int(x) for x in a[2:]]
    for fn in files:
        Path(fn).unlink()
    return out


def degrees(b1, b2, N):
    """Exponents and span from the two transforms; None if no zero window (span >= N)."""
    nz = [d for d in range(N) if b1[d]]
    if not nz:
        return None
    exps = []
    for d in nz:
        r = b2[d] * pow(b1[d], P - 2, P) % P
        # find d' ≡ d (mod N), |d'| < BOUND, with 2^{d'} = r
        found = None
        for t in range(-(BOUND // N) - 1, BOUND // N + 2):
            dp = d + t * N
            if (pow(2, dp, P) if dp >= 0 else pow(pow(2, P - 2, P), -dp, P)) == r:
                found = dp
                break
        if found is None:
            return None
        exps.append(found)
    if max(exps) - min(exps) >= N:
        return None
    return min(exps), max(exps), len(exps)


def main():
    engine, wordfile, names, kmax, N = sys.argv[1], sys.argv[2], sys.argv[3].split(","), int(sys.argv[4]), int(sys.argv[5])
    lift = "--lift" in sys.argv
    assert (P - 1) % N == 0
    w = pow(3, (P - 1) // N, P)
    res = {}
    for g in (G, 2 * G):
        qs = [g * pow(w, j, P) % P for j in range(N)]
        res[g] = evaluate(engine, wordfile, qs, kmax)
    inv4 = pow(4, P - 2, P)
    cols = list(names) + (["p", "n"] if lift else [])
    print(f"# P = {P}, N = {N}, g = {G} and {2 * G}; columns: k, then (min, max, #terms) per sequence")
    for k in range(1, kmax + 1):
        row = [str(k)]
        for ci, nm in enumerate(cols):
            tr = []
            for g in (G, 2 * G):
                if nm in ("p", "n"):
                    idx = [names.index(c) for c in ("abcd" if nm == "p" else "bdef")]
                    vals = [sum(res[g][(j, k)][i] for i in idx) * inv4 % P for j in range(N)]
                else:
                    vals = [res[g][(j, k)][ci] for j in range(N)]
                tr.append(ntt_inverse(vals, w))
            dg = degrees(tr[0], tr[1], N)
            row.append(f"{nm}:{dg[0]},{dg[1]},{dg[2]}" if dg else f"{nm}:NA")
        print(" ".join(row), flush=True)


if __name__ == "__main__":
    main()
