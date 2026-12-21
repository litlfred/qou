#!/usr/bin/env python3
"""Brute-force determinant check of the fourth-order 1/Z energy (small bases only).

Same model and orbitals as ../third_order_1overz/brute_third_order.py (whose
Slater-Condon routines are reused). Determinant space: all singles, doubles and
triples of the reference, at fixed M_L and M_S. With c_D the first-order
amplitudes,
    chi_K = sum_D <K|V|D> c_D - E1 c_K   (K != Phi0),
    E4 = sum_K chi_K^2/(E0 - E_K) - E2 sum_D c_D^2.
This is the reference that fourth_order.py is checked against on the same basis.
mpmath at 110 digits after the exact rational radial integrals; no float64.

Usage: python3 brute_fourth_order.py --electrons he|li2s|li2p --N 2 --L 1 --rates 1,1/2
"""
import itertools, os, sys, time
from fractions import Fraction as Fr

import mpmath as mpm

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "third_order_1overz"))
from brute_third_order import Orbitals, element  # noqa: E402

mpm.mp.dps = 110
LOG = lambda *a: print(*a, file=sys.stderr, flush=True)  # noqa: E731


def run(electrons, N, L, rates):
    orb = Orbitals(N, L, rates)
    t0 = time.time()

    def find(l, energy, m):
        for i, (ll, r, mm) in enumerate(orb.spatial):
            if ll == l and mm == m and abs(orb.e(i) - energy) < mpm.mpf(10) ** -60:
                return i
        raise SystemExit("exact orbital not in span")

    s1 = find(0, mpm.mpf(-1) / 2, 0)
    occ = [(s1, 0), (s1, 1)]
    if electrons == "li2s":
        occ.append((find(0, mpm.mpf(-1) / 8, 0), 0))
    elif electrons == "li2p":
        occ.append((find(1, mpm.mpf(-1) / 8, 0), 0))
    Phi0 = tuple(sorted(occ))
    so = [(p, s) for p in range(len(orb.spatial)) for s in (0, 1)]
    ML = sum(orb.spatial[p][2] for p, _ in Phi0)
    MS = sum(1 if s == 0 else -1 for _, s in Phi0)
    E = lambda D: sum(orb.e(p) for p, _ in D)  # noqa: E731
    E0 = E(Phi0)
    virt = [x for x in so if x not in Phi0]
    dets = []
    for nex in range(1, len(Phi0) + 1):
        for holes in itertools.combinations(Phi0, nex):
            for parts in itertools.combinations(virt, nex):
                D = tuple(sorted([x for x in Phi0 if x not in holes] + list(parts)))
                if sum(orb.spatial[p][2] for p, _ in D) != ML:
                    continue
                if sum(1 if s == 0 else -1 for _, s in D) != MS:
                    continue
                dets.append(D)
    LOG(f"{len(dets)} determinants ({time.time()-t0:.0f}s)")
    tiny = mpm.mpf(10) ** -50
    E1 = element(orb, Phi0, Phi0)
    c, E2 = {}, mpm.mpf(0)
    for D in dets:
        if len(set(D) - set(Phi0)) > 2:
            continue
        v = element(orb, D, Phi0)
        den = E0 - E(D)
        if abs(den) < tiny:
            assert abs(v) < mpm.mpf(10) ** -40
            continue
        if v != 0:
            c[D] = v / den
            E2 += v * c[D]
    norm = sum(x * x for x in c.values())
    E3 = mpm.mpf(0)
    E4 = -E2 * norm
    for K in dets:
        chi = -E1 * c.get(K, 0)
        for D, cD in c.items():
            if len(set(K) - set(D)) <= 2:
                v = element(orb, K, D)
                if v != 0:
                    chi += v * cD
        E3 += c.get(K, 0) * chi
        den = E0 - E(K)
        if abs(den) < tiny:
            assert abs(chi) < mpm.mpf(10) ** -40, ("degenerate chi", K, chi)
            continue
        E4 += chi * chi / den
    LOG(f"done ({time.time()-t0:.0f}s)")
    return E1, E2, E3, E4, norm


if __name__ == "__main__":
    a = sys.argv
    el = a[a.index("--electrons") + 1] if "--electrons" in a else "he"
    N = int(a[a.index("--N") + 1]) if "--N" in a else 2
    L = int(a[a.index("--L") + 1]) if "--L" in a else 1
    rates = tuple(Fr(x) for x in (a[a.index("--rates") + 1] if "--rates" in a else "1,1/2").split(","))
    E1, E2, E3, E4, n = run(el, N, L, rates)
    print(el, "N", N, "L", L, "rates", ",".join(map(str, rates)))
    for nm, x in (("E1", E1), ("E2", E2), ("E3", E3), ("E4", E4), ("norm", n)):
        print(nm, mpm.nstr(x, 30))
