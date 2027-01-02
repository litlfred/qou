"""Hecke mirror probe for conj:strong-charge-symmetric. See PREREGISTRATION.md (committed first).

Exact: every identity is between Laurent polynomials in q with integer coefficients of known degree
bound; it is checked over F_p at more distinct points than the degree allows a nonzero polynomial to
vanish at, for two primes. Weight m = #down - #up.
"""
import json, random, sys
import numpy as np  # float64-ok: exact finite-field int64 matrix multiplication mod p

PRIMES = [1048573, 1048571]
NPTS = 60          # > 2*Lmax + 3 for word length <= 12 (degree span <= 2*12 per factor q^{+-1}) with margin
LMAX = 12
random.seed(20261215)

def rho_g(A, i, q, qi, p):
    """rho(g_i), 1-based i, on (Z/p)^(2^A); basis index bit k (MSB first) = spin of factor k+1."""
    n = 1 << A
    M = np.zeros((n, n), dtype=np.int64)
    h = (q - qi) % p
    for b in range(n):
        s1 = (b >> (A - i)) & 1
        s2 = (b >> (A - i - 1)) & 1
        if s1 == s2:
            M[b, b] = q
        else:
            sw = b ^ (1 << (A - i)) ^ (1 << (A - i - 1))
            # R(01) = 10 ; R(10) = 01 + h 10   (basis (00,01,10,11), first factor = high bit)
            if (s1, s2) == (0, 1):
                M[sw, b] = (M[sw, b] + 1) % p
            else:
                M[sw, b] = (M[sw, b] + 1) % p
                M[b, b] = (M[b, b] + h) % p
    return M

def mm(X, Y, p):
    return (X @ Y) % p

def weight(A, b):
    d = bin(b).count("1")
    return d - (A - d)

def proj(A, m):
    n = 1 << A
    return np.diag([1 if weight(A, b) == m else 0 for b in range(n)]).astype(np.int64)

def phiW(A):
    n = 1 << A
    M = np.zeros((n, n), dtype=np.int64)
    for b in range(n):
        bits = [(b >> (A - 1 - k)) & 1 for k in range(A)]
        nb = [1 - x for x in reversed(bits)]
        c = 0
        for x in nb:
            c = (c << 1) | x
        M[c, b] = 1
    return M

def inv_g(G, q, qi, p):
    # g^{-1} = g - (q - q^{-1})
    n = G.shape[0]
    return (G - ((q - qi) % p) * np.eye(n, dtype=np.int64)) % p

def run():
    out = {"prereg": "PREREGISTRATION.md", "primes": PRIMES, "points_per_prime": NPTS, "rows": []}
    allok = True
    words_by_A = {}
    for A in range(2, 7):
        ws = []
        for _ in range(40):
            L = random.randint(1, LMAX)
            ws.append([(random.choice(["g", "gi", "e"]), random.randint(1, A - 1)) for _ in range(L)])
        coeffs = [[random.randint(-3, 3) for _ in range(4)] for _ in range(10)]
        words_by_A[A] = (ws, coeffs)
    for A in range(2, 7):
        ws, coeffs = words_by_A[A]
        ok = {"L0": True, "L1": True, "L2": True, "C": True, "N_fails_as_predicted": True}
        n = 1 << A
        weights = sorted({weight(A, b) for b in range(n)})
        for p in PRIMES:
            pts = random.sample(range(2, p - 1), NPTS)
            for q in pts:
                qi = pow(q, p - 2, p)
                G = {i: rho_g(A, i, q, qi, p) for i in range(1, A)}
                Gi = {i: inv_g(G[i], q, qi, p) for i in G}
                E = {i: (q * np.eye(n, dtype=np.int64) - G[i]) % p for i in G}
                P = {m: proj(A, m) for m in weights}
                F = phiW(A)
                # sanity: Hecke quadratic and braid relation
                for i in G:
                    assert np.array_equal(mm(G[i], Gi[i], p), np.eye(n, dtype=np.int64))
                    if i + 1 < A:
                        assert np.array_equal(mm(mm(G[i], G[i+1], p), G[i], p), mm(mm(G[i+1], G[i], p), G[i+1], p))
                # L0
                for i in G:
                    for m in weights:
                        if not np.array_equal(mm(P[m], G[i], p), mm(G[i], P[m], p)):
                            ok["L0"] = False
                # L1  (F is a permutation, F^{-1} = F^T)
                Ft = F.T
                for i in G:
                    if not np.array_equal(mm(mm(F, G[i], p), Ft, p), G[A - i]):
                        ok["L1"] = False
                for m in weights:
                    if not np.array_equal(mm(mm(F, P[m], p), Ft, p), P[-m]):
                        ok["L1"] = False
                # L2: Delta_A = Delta_{A-1} * (g_{A-1} ... g_1)
                D = np.eye(n, dtype=np.int64)
                for k in range(2, A + 1):
                    c = np.eye(n, dtype=np.int64)
                    for j in range(k - 1, 0, -1):
                        c = mm(c, G[j], p)
                    D = mm(D, c, p)
                for i in G:
                    if not np.array_equal(mm(D, G[i], p), mm(G[A - i], D, p)):
                        ok["L2"] = False
                for m in weights:
                    if not np.array_equal(mm(D, P[m], p), mm(P[m], D, p)):
                        ok["L2"] = False
                # C on generators, words, combinations
                elems = []
                for i in G:
                    elems += [G[i], Gi[i], E[i]]
                wmats = []
                for w in ws:
                    X = np.eye(n, dtype=np.int64)
                    for (t, i) in w:
                        X = mm(X, {"g": G, "gi": Gi, "e": E}[t][i], p)
                    wmats.append(X)
                elems += wmats
                for cs in coeffs:
                    X = np.zeros((n, n), dtype=np.int64)
                    for c, W_ in zip(cs, wmats[:4]):
                        X = (X + (c % p) * W_) % p
                    elems.append(X)
                for X in elems:
                    for m in weights:
                        a = int(np.trace(mm(P[m], X, p)) % p)
                        b = int(np.trace(mm(P[-m], X, p)) % p)
                        if a != b:
                            ok["C"] = False
                        # N: pivotal trace q^m chi_m vs q^{-m} chi_{-m}
                        if m != 0 and a != 0:
                            qm = pow(q, m % (p - 1), p)
                            qmm = pow(q, (-m) % (p - 1), p)
                            if (qm * a - qmm * b) % p == 0:
                                ok["N_fails_as_predicted"] = False
        out["rows"].append({"A": A, "dim": n, "words": len(ws), **ok})
        allok = allok and all(ok.values())
    out["all_expectations_met"] = allok
    return out

if __name__ == "__main__":
    from pathlib import Path
    from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-3f7a)
    res = q0_stamped(
        run(),
        "independent",
        reason="reads no value of q0: exact finite-field Hecke algebra mirror-trace verification",
    )
    from qou_substrate.witness import WitnessBuilder as _WB
    _WB.stamp_staleness_metadata(res, script_path=__file__, engine="python", q0_anchor="independent")
    with open(Path(__file__).resolve().parent / "hecke-mirror.witness.json", "w") as f:
        json.dump(res, f, indent=1)
    print(json.dumps(res, indent=1))
    sys.exit(0 if res["all_expectations_met"] else 1)
