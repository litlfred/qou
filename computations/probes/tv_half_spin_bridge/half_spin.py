"""Spin-1/2 Turaev-Viro bridge with a third strand (PREREGISTRATION.md): every edge label summed over {0, 2}.

Exact local symbols (sympy, tv_hinge.py's Kauffman-Lins functions) evaluated at q0 in mpmath. No float64.
"""
import itertools
import json
import sys
from functools import lru_cache
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
BCD = HERE.parent / "bulk_coefficients_derived"
sys.path.insert(0, str(BCD))
import tv_hinge as tv  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402

LABELS = (0, 2)
Q0 = None


def adm(a, b, c):
    return (a + b + c) % 2 == 0 and a <= b + c and b <= a + c and c <= a + b


@lru_cache(None)
def D(n):
    return tv._ev(tv.delta(n), Q0)


@lru_cache(None)
def TH(a, b, c):
    return tv._ev(tv.theta(a, b, c), Q0)


@lru_cache(None)
def TET(A, B, E, C, D_, F):
    return tv._ev(tv.tet(A, B, E, C, D_, F), Q0)


def Z(edges, faces, tets):
    """edges: list of vertex pairs; faces: vertex triples; tets: vertex quadruples."""
    idx = {e: i for i, e in enumerate(edges)}
    ed = lambda a, b: idx[(min(a, b), max(a, b))]  # noqa: E731
    total = mp.mpf(0)
    for lab in itertools.product(LABELS, repeat=len(edges)):
        ok = True
        w = mp.mpf(1)
        for f in faces:
            a, b, c = lab[ed(f[0], f[1])], lab[ed(f[0], f[2])], lab[ed(f[1], f[2])]
            if not adm(a, b, c):
                ok = False
                break
            w /= TH(*sorted((a, b, c)))
        if not ok:
            continue
        for e in range(len(edges)):
            w *= D(lab[e])
        for v0, v1, v2, v3 in tets:
            L = lambda a, b: lab[ed(a, b)]  # noqa: E731
            w *= TET(L(v0, v2), L(v0, v3), L(v0, v1), L(v1, v3), L(v1, v2), L(v2, v3))
        total += w
    return total


def edges_of(tets, faces):
    s = set()
    for t in list(tets) + list(faces):
        for a, b in itertools.combinations(sorted(t), 2):
            s.add((a, b))
    return sorted(s)


def faces_of(tets):
    return sorted({tuple(sorted(f)) for t in tets for f in itertools.combinations(t, 3)})


def main():
    global Q0
    set_compute_dps(85)
    Q0 = q_at(85)
    Dw = json.loads((BCD / "derive.json").read_text(), parse_float=str)["weights_MeV"]
    b = mp.mpf(Dw["b_pair"])
    tgt = {"face": mp.mpf(Dw["w_face"]) / b, "tet": mp.mpf(Dw["w_tet"]) / b,
           "hinge_over_tet": mp.mpf(Dw["w_hinge"]) / mp.mpf(Dw["w_tet"])}
    ze = Z([(0, 1)], [], [])
    zf = Z([(0, 1), (0, 2), (1, 2)], [(0, 1, 2)], [])
    T = [(0, 1, 2, 3)]
    zt = Z(edges_of(T, []), faces_of(T), T)
    H = [(0, 1, 2, 3), (0, 1, 4, 5)]
    fh = faces_of(H)
    zh = Z(edges_of(H, []), fh, H)
    ce = mp.log(abs(ze))
    cf = mp.log(abs(zf)) - 3 * ce
    ct = mp.log(abs(zt)) - 4 * cf - 6 * ce
    ch = mp.log(abs(zh)) - 2 * ct - len(fh) * cf - len(edges_of(H, [])) * ce
    L = {"face": cf / ce, "tet": ct / ce, "hinge": ch / ce}
    L["hinge_over_tet"] = L["hinge"] / L["tet"]
    r = lambda c: (mp.exp(c) - 1) / (ze - 1)  # noqa: E731
    R = {"face": r(cf), "tet": r(ct), "hinge": r(ch)}
    R["hinge_over_tet"] = R["hinge"] / R["tet"]
    w10 = lambda x, t: abs(x / t - 1) <= mp.mpf("0.1")  # noqa: E731
    f2 = lambda x, t: x > 0 and t / 2 <= x <= 2 * t  # noqa: E731
    P = {"P1": not w10(L["face"], tgt["face"]), "P2": not w10(L["tet"], tgt["tet"]),
         "P3": not w10(R["face"], tgt["face"]) and not w10(R["tet"], tgt["tet"]),
         "P4": not f2(L["hinge_over_tet"], tgt["hinge_over_tet"]) and not f2(R["hinge_over_tet"], tgt["hinge_over_tet"])}
    lead = {k: bool(w10(B["face"], tgt["face"]) and w10(B["tet"], tgt["tet"])
                    and f2(B["hinge_over_tet"], tgt["hinge_over_tet"])) for k, B in (("L", L), ("R", R))}
    out = {"q0": Q0, "Z_edge": ze, "Z_face": zf, "Z_tet": zt, "Z_hinge": zh, "n_hinge_faces": len(fh),
           "cumulants": {"edge": ce, "face": cf, "tet": ct, "hinge": ch}, "targets": tgt,
           "log_bridge_over_b_pair": L, "ratio_bridge_over_b_pair": R, "predictions": P, "lead": lead}
    print(json.dumps(out, indent=1, default=lambda x: mp.nstr(x, 8)))
    (HERE / "half-spin.json").write_text(json.dumps(out, indent=1, default=lambda x: mp.nstr(x, 20)) + "\n")


if __name__ == "__main__":
    main()
