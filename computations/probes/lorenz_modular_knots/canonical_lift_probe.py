#!/usr/bin/env python3
"""Canonical-lift volumes: Vol(T^1 S_mod minus K) = Vol(S^3 minus (K u T)), bean qou-lz8b.

Preregistration: PREREGISTRATION_canonical_lift.md (committed before this file).

Construction. The Lorenz template is drawn as in Brandts-Pinsky-Silberman,
arXiv 1705.04760, Fig. 1 (after Ghys 2007): two ears in the plane z = 0 around
the holes L = (-1, 0) and R = (1, 0); the branch line is the segment y = 0,
-0.8 <= x <= 0.8. A point u in [0, 1) of the branch line sits at X(u) = -0.8 + 1.6 u.
A left-half point (u < 1/2) runs clockwise round L at radius X + 1 and returns
over the top to X(2u); a right-half point runs anticlockwise round R at radius
1 - X and returns to X(2u - 1). Returning x-arcs are lifted (z > 0), returning
y-arcs lowered (z < 0), so x-strands cross over y-strands: the Lorenz braid.

The trefoil T passes upward through both holes; above the template the arc
from L goes north-west and round the outside, the arc from R goes north-east;
both come down beside the right ear, make three half-twists, and go back
below the template to the other hole. The twist handedness CHI is fixed by
gate V0 (T has the chirality of the Lorenz trefoil built by the same code).

The diagram is read off a generic projection to the xy-plane as a PD code
(KnotTheory convention) and handed to spherogram / SnapPy. Geometry is in
floats because only the combinatorics of the projection is used; volumes are
computed with SnapPy in high precision.

Usage: canonical_lift_probe.py NMAX [NMIN]
"""
from __future__ import annotations

import math
import sys
import time
from fractions import Fraction
from pathlib import Path

import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json

sys.path.insert(0, str(Path(__file__).resolve().parent))
from lorenz_modular_knots_probe import necklaces, psl2z_trace  # noqa: E402

set_compute_dps(30)
HERE = Path(__file__).resolve().parent
H_BUMP = 0.3   # height of returning K arcs
ZT = 1.0       # height of T above / below the template
XT = 4.0       # x of the twist region: outside every K loop (K stays within |x| <= 2.8)


# ---------------------------------------------------------------- geometry
def bx(u: Fraction) -> float:
    return -0.8 + 1.6 * float(u)


def orbit_points(w: str):
    """Branch-line coordinates u_k = 0.w_k w_{k+1} ... (binary, L = 0, R = 1)."""
    n = len(w)
    out = []
    for k in range(n):
        r = w[k:] + w[:k]
        m = int("".join("1" if c == "R" else "0" for c in r), 2)
        out.append(Fraction(m, 2 ** n - 1))
    return out


def k_polygon(w: str, ns: int = 49):
    """3D closed polygon of the Lorenz orbit of the word w."""
    us = orbit_points(w)
    n = len(w)
    pts = []
    for k in range(n):
        u, u2 = us[k], us[(k + 1) % n]
        X, X2 = bx(u), bx(u2)
        if w[k] == "L":
            d = X + 1.0
            for i in range(ns):  # clockwise round L from angle 0 to -3pi/2
                a = -1.5 * math.pi * i / ns
                pts.append((-1.0 + d * math.cos(a), d * math.sin(a), 0.0))
            for i in range(ns // 2):  # return over the top: (-1, d) -> (X2, 0)
                f = 0.5 * math.pi * i / (ns // 2)
                pts.append((-1.0 + (X2 + 1.0) * math.sin(f), d * math.cos(f),
                            H_BUMP * math.sin(2 * f)))
        else:
            d = 1.0 - X
            for i in range(ns):  # anticlockwise round R from angle pi to 5pi/2
                a = math.pi + 1.5 * math.pi * i / ns
                pts.append((1.0 + d * math.cos(a), d * math.sin(a), 0.0))
            for i in range(ns // 2):  # return: (1, d) -> (X2, 0)
                f = 0.5 * math.pi * i / (ns // 2)
                pts.append((1.0 - (1.0 - X2) * math.sin(f), d * math.cos(f),
                            -H_BUMP * math.sin(2 * f)))
    return pts


def t_polygon(chi: int, nt: int = 91):
    """3D closed polygon of the trefoil, BPS Fig. 1 layout."""
    w = 0.25
    pts = []
    # up through L (slightly tilted so the projection is not a point)
    pts += [(-1.02, 0.0, -ZT), (-0.98, 0.0, ZT)]
    # NW over the left ear, round the top, down the outside to the twist
    pts += [(-1.5, 2.0, ZT), (XT + w, 2.0, ZT), (XT + w, 0.6, ZT)]
    # twist: strand A starts outside (x = 3 + w) at the top
    twistA = []
    twistB = []
    for i in range(nt + 1):
        ph = 3.0 * math.pi * i / nt
        y = 0.6 - 1.2 * i / nt
        z0 = ZT * (1.0 - 2.0 * i / nt)
        s = chi * math.sin(ph) * 0.2
        twistA.append((XT + w * math.cos(ph), y, z0 + s))
        twistB.append((XT - w * math.cos(ph), y, z0 - s))
    pts += twistA[1:]
    # A ends inside (x = 3 - w) at the bottom -> under the template to R
    pts += [(XT - w, -1.2, -ZT), (1.0, -1.2, -ZT)]
    # up through R
    pts += [(1.02, 0.0, -ZT), (0.98, 0.0, ZT)]
    # NE over the right ear to the inside top of the twist
    pts += [(1.5, 1.2, ZT), (XT - w, 1.2, ZT), (XT - w, 0.6, ZT)]
    pts += twistB[1:]
    # B ends outside at the bottom -> big arc under the template back to L
    pts += [(XT + w, -2.0, -ZT), (-1.0, -2.0, -ZT)]
    return pts


# ---------------------------------------------------------------- PD code
def _seg_intersect(p, q, r, s):
    """Projected intersection of segments pq and rs; returns (t, u) or None."""
    d1x, d1y = q[0] - p[0], q[1] - p[1]
    d2x, d2y = s[0] - r[0], s[1] - r[1]
    den = d1x * d2y - d1y * d2x
    if abs(den) < 1e-14:
        return None
    ex, ey = r[0] - p[0], r[1] - p[1]
    t = (ex * d2y - ey * d2x) / den
    u = (ex * d1y - ey * d1x) / den
    if 0.0 < t < 1.0 and 0.0 < u < 1.0:
        return t, u
    return None


def pd_code(polys):
    """PD code (KnotTheory convention) of closed 3D polygons via xy projection."""
    segs = []  # (comp, idx, p, q)
    for c, P in enumerate(polys):
        m = len(P)
        for i in range(m):
            segs.append((c, i, P[i], P[(i + 1) % m]))
    passes = {c: [] for c in range(len(polys))}  # comp -> list of (idx, t, crossing, role)
    crossings = []
    # bounding boxes for speed
    boxes = [(min(p[0], q[0]), max(p[0], q[0]), min(p[1], q[1]), max(p[1], q[1]))
             for (_, _, p, q) in segs]
    N = len(segs)
    for a in range(N):
        ca, ia, p, q = segs[a]
        ba = boxes[a]
        for b in range(a + 1, N):
            bb = boxes[b]
            if bb[0] > ba[1] or bb[1] < ba[0] or bb[2] > ba[3] or bb[3] < ba[2]:
                continue
            cb, ib, r, s = segs[b]
            if ca == cb:
                m = len(polys[ca])
                if abs(ia - ib) <= 1 or abs(ia - ib) == m - 1:
                    continue
            hit = _seg_intersect(p, q, r, s)
            if hit is None:
                continue
            t, u = hit
            za = p[2] + t * (q[2] - p[2])
            zb = r[2] + u * (s[2] - r[2])
            if abs(za - zb) < 1e-9:
                raise RuntimeError("degenerate crossing (equal heights)")
            k = len(crossings)
            da = (q[0] - p[0], q[1] - p[1])
            db = (s[0] - r[0], s[1] - r[1])
            if za > zb:
                crossings.append({"over_dir": da, "under_dir": db})
                passes[ca].append((ia, t, k, "over"))
                passes[cb].append((ib, u, k, "under"))
            else:
                crossings.append({"over_dir": db, "under_dir": da})
                passes[ca].append((ia, t, k, "under"))
                passes[cb].append((ib, u, k, "over"))
    # label edges: one label per arc between consecutive passes, per component
    label = 1
    for c in passes:
        L = sorted(passes[c])
        if not L:
            continue
        first = label
        m = len(L)
        for j, (_, _, k, role) in enumerate(L):
            # edge j runs from pass j to pass j+1 and carries label first + j
            inc = first + (j - 1) % m
            out = first + j
            crossings[k][role] = (inc, out)
        label = first + m
    pd = []
    for X in crossings:
        a, c = X["under"]
        b_in, d_out = X["over"]
        ux, uy = X["under_dir"]
        ox, oy = X["over_dir"]
        # counterclockwise from the incoming under edge (at -u): next is -u turned +90 deg = (uy, -ux)
        if ox * uy + oy * (-ux) > 0:
            pd.append((a, d_out, c, b_in))
        else:
            pd.append((a, b_in, c, d_out))
    return pd


def build_link(polys):
    import spherogram  # noqa: PLC0415
    return spherogram.Link(pd_code(polys))


# ---------------------------------------------------------------- measurements
def hyperbolic_data(link):
    import snappy  # noqa: PLC0415
    M = link.exterior()
    st = None
    for _ in range(10):
        st = M.solution_type()
        if st == "all tetrahedra positively oriented":
            break
        M.randomize()
    out = {"solution_type": st}
    if st in ("all tetrahedra positively oriented", "contains negatively oriented tetrahedra"):
        MH = snappy.ManifoldHP(M)
        out["volume"] = mp.nstr(mp.mpf(str(MH.volume())), 15)
    else:
        out["volume"] = "0"
    try:
        out["identify"] = [str(x) for x in M.identify()]
    except Exception:  # noqa: BLE001
        out["identify"] = []
    return out


def knot_type_T(chi):
    L = build_link([t_polygon(chi)])
    L.simplify("global")
    return L


def writhe(link):
    return sum(c.sign for c in link.crossings)


def gate_v0():
    """Chirality: in a minimal (reduced alternating) diagram the writhe of a trefoil
    is +3 or -3 and is a chirality invariant. T must have the writhe sign of the
    Lorenz trefoil (word LLRLR) drawn by the same code."""
    K = build_link([k_polygon("LLRLR")])
    K.simplify("global")
    res = {}
    for chi in (+1, -1):
        T = knot_type_T(chi)
        res[chi] = {"T_crossings": len(T.crossings), "T_writhe": writhe(T),
                    "K_crossings": len(K.crossings), "K_writhe": writhe(K)}
    return res


def main():
    nmax = int(sys.argv[1]) if len(sys.argv) > 1 else 9
    nmin = int(sys.argv[2]) if len(sys.argv) > 2 else 2
    t0 = time.time()
    out = {"preregistration": "PREREGISTRATION_canonical_lift.md", "nmin": nmin, "nmax": nmax}

    # V0 chirality, as preregistered (T has the writhe sign of the Lorenz trefoil)
    v0 = gate_v0()
    out["V0"] = {str(k): v for k, v in v0.items()}
    kw = v0[1]["K_writhe"]
    v0_choice = [c for c in (1, -1)
                 if v0[c]["T_crossings"] == 3 and v0[1]["K_crossings"] == 3 and v0[c]["T_writhe"] == kw]
    out["V0_choice"] = v0_choice
    print("V0", v0, "->", v0_choice, flush=True)

    # V1 anchor: the LR lift complement is the Whitehead link complement
    # (Pinsky-Purcell-Rodriguez-Migueles, arXiv 2307.09409, Lemma 6.6 / Fig. 8).
    v1 = {}
    for c in (1, -1):
        v1[str(c)] = hyperbolic_data(build_link([k_polygon("LR"), t_polygon(c)]))
    out["V1"] = v1
    v1_choice = [c for c in (1, -1) if v1[str(c)]["volume"].startswith("3.66386237670")]
    out["V1_choice"] = v1_choice
    print("V1", v1, "->", v1_choice, flush=True)
    out["V0_V1_agree"] = v0_choice == v1_choice
    if len(v1_choice) != 1:
        atomic_write_json(HERE / "canonical-lift.result.json", out)
        print("V1 FAILED; stopping")
        return
    chi = v1_choice[0]
    out["chi"] = chi
    T = t_polygon(chi)

    # V1b (added after V0 failed, see audit): PPR Thm 5.3 links are built from
    # regular ideal octahedra, so LR u L2R2 u T has volume 2 v_oct and the two
    # four-component links 3 v_oct.
    v1b = {}
    for ws in (["LR", "LLRR"], ["LR", "LLRR", "LRLLRR"], ["LR", "LLRR", "LRRLLR"]):
        v1b["+".join(ws)] = hyperbolic_data(build_link([k_polygon(x) for x in ws] + [T]))
    out["V1b"] = v1b
    print("V1b", v1b, flush=True)

    # V3 boundary orbits x = 'L', y = 'R' (single-letter words)
    v3 = {}
    for wd in ("L", "R"):
        Lk = build_link([k_polygon(wd), T])
        hd = hyperbolic_data(Lk)
        v3[wd] = {"linking": Lk.linking_matrix()[0][1], **hd}
    out["V3"] = v3
    print("V3", v3, flush=True)

    rows = []
    for n in range(nmin, nmax + 1):
        for wd in necklaces(n):
            Lk = build_link([k_polygon(wd), T])
            lk = Lk.linking_matrix()[0][1]
            hd = hyperbolic_data(Lk)
            tr = psl2z_trace(wd)
            ell = 2 * mp.acosh(mp.mpf(tr) / 2)
            period = sum(1 for i in range(n) if wd[i] == "L" and wd[(i + 1) % n] == "R")
            rows.append({"word": wd, "n": n, "nL": wd.count("L"), "nR": wd.count("R"),
                         "linking": lk, "period": period, "psl2z_trace": tr,
                         "geodesic_length": mp.nstr(ell, 18),
                         "crossings_pd": len(Lk.crossings), **hd})
            print(wd, lk, hd["solution_type"][:20], hd["volume"], hd["identify"][:2], flush=True)
    out["rows"] = rows
    out["elapsed_s"] = round(time.time() - t0, 1)
    name = "canonical-lift.result.json" if nmin == 2 else f"canonical-lift-n{nmin}-{nmax}.result.json"
    atomic_write_json(HERE / name, out)
    print("wrote", name, out["elapsed_s"], "s")


if __name__ == "__main__":
    main()
