#!/usr/bin/env python3
"""Arm W (addendum 2): facet energies sigma(100), sigma(110), sigma(111) of the ordered cell count, and a_surf from
the Wulff shape: a_surf = 3 V_W^(1/3) v0^(2/3), v0 = 2 u^3 per site (u = d/sqrt2). mpmath; no AME, no fit.
Reuses derive.py's producer prelude and cells() (the source up to its output section is executed here).
Usage: wulff.py
"""
import itertools
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
_src = (HERE / "derive.py").read_text(encoding="utf-8")
_cut = '\nout = {"weights_MeV"'
assert _src.count(_cut) == 1
ns = {"__file__": str(HERE / "derive.py"), "__name__": "derive_prelude"}
exec(compile(_src.split(_cut)[0], str(HERE / "derive.py"), "exec"), ns)
mp, cells, W, NEFF1 = ns["mp"], ns["cells"], ns["W"], ns["NEFF1"]
D = json.loads((HERE / "derive.json").read_text())

FACETS = {  # integer normal, two in-plane lattice vectors
    "100": ((0, 0, 1), (1, 1, 0), (1, -1, 0)),
    "110": ((1, 1, 0), (1, -1, 0), (0, 0, 2)),
    "111": ((1, 1, 1), (1, -1, 0), (0, 1, -1)),
}


def slab(fac, T, L):
    n, a, b = (mp.matrix(v) for v in FACETS[fac])
    Minv = mp.matrix([[a[i], b[i], n[i]] for i in range(3)]) ** -1
    R = int(3 * (L + T)) + 4
    pts, frac = [], []
    for x in range(-R, R + 1):
        for y in range(-R, R + 1):
            for z in range(-R, R + 1):
                if (x + y + z) % 2:
                    continue
                h = x * FACETS[fac][0][0] + y * FACETS[fac][0][1] + z * FACETS[fac][0][2]
                if not 0 <= h <= T:
                    continue
                f = Minv * mp.matrix([x, y, z])
                if -L <= f[0] < L and -L <= f[1] < L:
                    pts.append((x, y, z))
                    frac.append((f[0], f[1], h))
    return pts, frac, mp.norm(mp.matrix([a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]]))


def sigma(fac, T, L, c, a_inf, w_oct):
    pts, frac, cell_area = slab(fac, T, L)
    comp, rho = cells(len(pts), pts, w_oct)
    col = [i for i, (fa, fb, _h) in enumerate(frac) if -c <= fa < c and -c <= fb < c]
    mid = [rho[i] for i in col if frac[i][2] == T // 2]
    deficit = mp.fsum(a_inf - rho[i] for i in col)
    return deficit / (2 * (2 * c) ** 2 * cell_area), max(abs(m - a_inf) for m in mid)


def det3(M):
    """Explicit 3x3 determinant (mpmath's LU det fails on exactly singular matrices)."""
    return (M[0, 0] * (M[1, 1] * M[2, 2] - M[1, 2] * M[2, 1]) - M[0, 1] * (M[1, 0] * M[2, 2] - M[1, 2] * M[2, 0])
            + M[0, 2] * (M[1, 0] * M[2, 1] - M[1, 1] * M[2, 0]))


def wulff_volume(sig):
    planes = []
    for fac, s in sig.items():
        base = FACETS[fac][0]
        for perm in set(itertools.permutations(base)):
            for sgn in itertools.product((1, -1), repeat=3):
                v = tuple(p * q for p, q in zip(perm, sgn))
                planes.append(v)
    planes = sorted(set(planes))
    nh = [(mp.matrix(p) / mp.norm(mp.matrix(p)), sig[{1: "100", 2: "110", 3: "111"}[sum(1 for t in p if t)]]) for p in planes]
    eps = mp.mpf("1e-40")
    verts = []
    for i, j, k in itertools.combinations(range(len(nh)), 3):
        M = mp.matrix([[nh[t][0][r] for r in range(3)] for t in (i, j, k)])
        dt = det3(M)
        if abs(dt) < eps:
            continue
        rhs = [nh[i][1], nh[j][1], nh[k][1]]
        x = mp.matrix(3, 1)
        for col in range(3):  # Cramer's rule (lu_solve's pivoting fails on these exact zeros)
            Mc = mp.matrix([[rhs[r] if cc == col else M[r, cc] for cc in range(3)] for r in range(3)])
            x[col] = det3(Mc) / dt
        if all((n_[0] * x[0] + n_[1] * x[1] + n_[2] * x[2]) <= h + mp.mpf("1e-30") for n_, h in nh):
            if not any(mp.norm(x - v) < mp.mpf("1e-25") for v in verts):
                verts.append(x)
    vol = mp.mpf(0)
    areas = {}
    for n_, h in nh:
        on = [v for v in verts if abs(n_[0] * v[0] + n_[1] * v[1] + n_[2] * v[2] - h) < mp.mpf("1e-25")]
        if len(on) < 3:
            continue
        cen = sum(on, mp.matrix(3, 1)) / len(on)
        e1 = on[0] - cen
        e1 = e1 / mp.norm(e1)
        e2 = mp.matrix([n_[1] * e1[2] - n_[2] * e1[1], n_[2] * e1[0] - n_[0] * e1[2], n_[0] * e1[1] - n_[1] * e1[0]])
        ang = sorted(on, key=lambda v: mp.atan2(((v - cen).T * e2)[0], ((v - cen).T * e1)[0]))
        A = mp.mpf(0)
        for p, q in zip(ang, ang[1:] + ang[:1]):
            cr = mp.matrix([p[1] * q[2] - p[2] * q[1], p[2] * q[0] - p[0] * q[2], p[0] * q[1] - p[1] * q[0]])
            A += (cr.T * n_)[0] / 2
        A = abs(A)
        vol += h * A / 3
        key = tuple(int(mp.nint(t * 1000)) for t in n_)  # normal to 3 decimals, as integers
        areas[key] = A
    return vol, len(verts), areas


out = {}
for label, w_oct in (("production", W["w_oct"]), ("O1", NEFF1 * W["w_tet"])):
    a_inf = mp.mpf(D[label]["a_vol_inf"])
    sig, chk = {}, {}
    for fac in FACETS:
        s1, mid1 = sigma(fac, 8, 7, 2, a_inf, w_oct)
        s2, mid2 = sigma(fac, 8, 7, 3, a_inf, w_oct)
        sig[fac] = s2
        chk[fac] = {"sigma_c2": s1, "sigma_c3": s2, "mid_plane_dev": max(mid1, mid2)}
        print(label, fac, mp.nstr(s1, 12), mp.nstr(s2, 12), mp.nstr(max(mid1, mid2), 3), flush=True)
    VW, nv, areas = wulff_volume(sig)
    a_surf = 3 * mp.cbrt(VW) * mp.mpf(2) ** (mp.mpf(2) / 3)
    facet_share = {}
    for fac in FACETS:
        tot = mp.fsum(A for k, A in areas.items() if sum(1 for t in k if abs(t) > 1e-9) == {"100": 1, "110": 2, "111": 3}[fac])
        facet_share[fac] = tot * sig[fac]
    tot_e = mp.fsum(facet_share.values())
    out[label] = {"sigma_MeV_per_u2": sig, "checks": chk, "wulff_volume": VW, "n_vertices": nv,
                  "identity_sum_sigma_A_over_3V": tot_e / (3 * VW),
                  "facet_energy_share": {k: v / tot_e for k, v in facet_share.items()}, "a_surf_W": a_surf}
    print(label, "a_surf_W", mp.nstr(a_surf, 10), "verts", nv, "identity", mp.nstr(tot_e / (3 * VW), 12),
          {k: mp.nstr(v / tot_e, 4) for k, v in facet_share.items()}, flush=True)
(HERE / "wulff.json").write_text(json.dumps(out, indent=1, default=lambda x: mp.nstr(x, 12) if not isinstance(x, dict) else x) + "\n")
