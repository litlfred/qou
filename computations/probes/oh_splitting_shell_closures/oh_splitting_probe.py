#!/usr/bin/env python3
"""Dossier 2B: O_h splitting of the 28, 82, 126 closures on finite FCC clusters.

Preregistered in PREREGISTRATION.md (pushed as 6f6b24cab before this file existed). Diagnostic
only: nothing fitted, nothing wired. Spin-free Dirichlet hopping H = 12 I - Adj on finite FCC
clusters; O_h irreps of every eigenspace; l-labels by projection on r^(2k) h_lm; cubic spread
of each orbital multiplet; conversion to hbar*omega; comparison with the gaps of the production
well of PR 14440 (G2a), whose solver is imported unchanged.
"""
from __future__ import annotations
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401

import itertools
import json
import sys
from math import comb, pi, sin, cos
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
for _rel in ("tools/qou-substrate/python", "computations/substrate", "computations"):
    _p = str(COMP.parent / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)
from _precision import set_compute_dps  # noqa: E402
set_compute_dps(85)
MAGIC = [2, 8, 20, 28, 50, 82, 126]
NN = [v for v in itertools.product((-1, 0, 1), repeat=3) if sum(abs(c) for c in v) == 2]
assert len(NN) == 12
LMAX_LABEL = 8
TOL = 1e-9


# ---------------------------------------------------------------- clusters

def shells(parity: int, L: int = 12):
    pts = [p for p in itertools.product(range(-L, L + 1), repeat=3) if sum(p) % 2 == parity]
    pts.sort(key=lambda p: (sum(c * c for c in p), p))
    return pts


def closed_cluster(parity: int, size: int):
    pts = shells(parity)
    out = pts[:size]
    r_last = sum(c * c for c in out[-1])
    assert sum(c * c for c in pts[size]) > r_last, "not a complete distance shell"
    return out


def corpus_cluster(A: int):
    """`fcc_ball(A)` of computations/probes/coulomb_lattice_strand_sum, copied verbatim (that
    module imports the substrate package at load time): sort by (|p|^2, p), take the first A."""
    L = 8
    pts = [p for p in itertools.product(range(-L, L + 1), repeat=3) if sum(p) % 2 == 0]
    pts.sort(key=lambda p: (p[0] ** 2 + p[1] ** 2 + p[2] ** 2, p))
    return pts[:A]


def hamiltonian(pts, dirichlet=True):
    idx = {p: i for i, p in enumerate(pts)}
    n = len(pts)
    H = np.zeros((n, n))
    for i, p in enumerate(pts):
        deg = 0
        for v in NN:
            j = idx.get((p[0] + v[0], p[1] + v[1], p[2] + v[2]))
            if j is not None:
                H[i, j] = -1.0
                deg += 1
        H[i, i] = 12.0 if dirichlet else float(deg)
    return H


def eigenspaces(H):
    w, V = np.linalg.eigh(H)
    groups, start = [], 0
    for k in range(1, len(w) + 1):
        if k == len(w) or w[k] - w[k - 1] > TOL:
            groups.append((float(w[start:k].mean()), V[:, start:k]))
            start = k
    return groups


# ---------------------------------------------------------------- O_h

def oh_elements():
    els = []
    for perm in itertools.permutations(range(3)):
        for signs in itertools.product((1, -1), repeat=3):
            M = np.zeros((3, 3), dtype=int)
            for r in range(3):
                M[r, perm[r]] = signs[r]
            els.append(M)
    return els


def oh_class(M):
    """(class of the proper part in O, parity flag) for a signed permutation."""
    det = round(np.linalg.det(M))
    R = M * det
    tr = int(np.trace(R))
    if tr == 3:
        c = "E"
    elif tr == 0:
        c = "C3"
    elif tr == 1:
        c = "C4"
    else:
        c = "C2" if np.count_nonzero(R - np.diag(np.diag(R))) == 0 else "C2p"
    return c, det


O_TABLE = {  # characters of O on E, C3, C2, C4, C2'
    "A1": dict(E=1, C3=1, C2=1, C4=1, C2p=1),
    "A2": dict(E=1, C3=1, C2=1, C4=-1, C2p=-1),
    "E": dict(E=2, C3=-1, C2=2, C4=0, C2p=0),
    "T1": dict(E=3, C3=0, C2=-1, C4=1, C2p=-1),
    "T2": dict(E=3, C3=0, C2=-1, C4=-1, C2p=1),
}
ANGLE = dict(E=0.0, C3=2 * pi / 3, C2=pi, C4=pi / 2, C2p=pi)
ELS = oh_elements()
CLS = [oh_class(M) for M in ELS]


def irrep_char(name):
    base, par = name[:-1], name[-1]
    s = 1 if par == "g" else -1
    return np.array([O_TABLE[base][c] * (1 if d == 1 else s) for c, d in CLS], dtype=float)


IRREPS = [b + p for p in "gu" for b in ("A1", "A2", "E", "T1", "T2")]
CHI = {r: irrep_char(r) for r in IRREPS}


def reduce_char(chi):
    out = {}
    for r in IRREPS:
        m = float(np.dot(CHI[r], chi)) / 48.0
        if abs(m - round(m)) > 1e-6:
            raise AssertionError(f"non-integer multiplicity {m} for {r}")
        if round(m):
            out[r] = round(m)
    return out


def so3_subduction(l):
    chi = []
    for c, d in CLS:
        th = ANGLE[c]
        x = 2 * l + 1 if th == 0 else sin((l + 0.5) * th) / sin(th / 2)
        chi.append(x * (1 if d == 1 else (-1) ** l))
    return reduce_char(np.array(chi))


SUBD = {l: so3_subduction(l) for l in range(LMAX_LABEL + 1)}


def perm_action(pts):
    idx = {p: i for i, p in enumerate(pts)}
    P = np.array(pts, dtype=int)
    out = []
    for M in ELS:
        Q = P @ M.T
        out.append(np.array([idx[tuple(q)] for q in Q]))
    return out


def eigenspace_irreps(V, perms):
    chi = np.array([float(np.sum(V * V[perm, :])) for perm in perms])
    return reduce_char(chi)


# ---------------------------------------------------------------- harmonic projection

def harmonic_basis(l):
    mons = [(a, b, l - a - b) for a in range(l + 1) for b in range(l + 1 - a)]
    if l < 2:
        return mons, np.eye(len(mons))
    low = [(a, b, l - 2 - a - b) for a in range(l - 1) for b in range(l - 1 - a)]
    li = {m: i for i, m in enumerate(low)}
    Lap = np.zeros((len(low), len(mons)))
    for j, (a, b, c) in enumerate(mons):
        for k, e in enumerate((a, b, c)):
            if e >= 2:
                t = [a, b, c]
                t[k] -= 2
                Lap[li[tuple(t)], j] += e * (e - 1)
    _, s, Vt = np.linalg.svd(Lap)
    null = Vt[len(low):].T  # rank of Laplacian map is len(low)
    assert null.shape[1] == 2 * l + 1
    return mons, null


HB = {l: harmonic_basis(l) for l in range(LMAX_LABEL + 1)}


def projectors(pts):
    X = np.array(pts, dtype=float)
    r2 = (X ** 2).sum(1)
    out = {}
    for l in range(LMAX_LABEL + 1):
        mons, C = HB[l]
        Mon = np.stack([X[:, 0] ** a * X[:, 1] ** b * X[:, 2] ** c for a, b, c in mons], 1)
        H = Mon @ C
        B = np.concatenate([H * (r2 ** k)[:, None] for k in range(3)], 1)
        U, s, _ = np.linalg.svd(B, full_matrices=False)
        out[l] = U[:, s > 1e-8 * s[0]] if s.size and s[0] > 0 else U[:, :0]
    return out


# ---------------------------------------------------------------- analysis

def spin_free_closures(levels, cmax):
    """levels: list of (E, dim). 2 per spatial state; 7 largest gaps, cumulative <= cmax."""
    cum, gaps = 0, []
    for i, (e, d) in enumerate(levels[:-1]):
        cum += 2 * d
        if cum > cmax:
            break
        gaps.append((levels[i + 1][0] - e, cum))
    return sorted(c for _, c in sorted(gaps, key=lambda g: -g[0])[:7])


def analyse_symmetric(pts, dirichlet=True, mode="frozen"):
    """mode "frozen": label = largest projected weight (as preregistered).
    mode "excess": DEVIATION, chosen after the frozen labels were seen to put high l on small
    clusters, where V_l nearly fills the cluster: label = largest weight in excess of the weight
    rank(V_l)/|C| of a random vector."""
    H = hamiltonian(pts, dirichlet)
    groups = eigenspaces(H)
    perms = perm_action(pts)
    proj = projectors(pts)
    rows = []
    for E, V in groups:
        irr = eigenspace_irreps(V, perms)
        allowed = [l for l in range(LMAX_LABEL + 1) if all(r in SUBD[l] for r in irr)]
        wts = {l: float(np.sum((proj[l].T @ V) ** 2)) / V.shape[1] for l in range(LMAX_LABEL + 1)}
        base = {l: (proj[l].shape[1] / len(pts) if mode == "excess" else 0.0) for l in wts}
        cand = sorted(allowed, key=lambda l: -(wts[l] - base[l]))
        lab = cand[0] if cand else None
        rows.append(dict(E=E, dim=V.shape[1], irreps=irr, l=lab,
                         w=wts[lab] if lab is not None else 0.0,
                         runner=(cand[1], wts[cand[1]]) if len(cand) > 1 else None))
    # (n, l) multiplets: an eigenspace of label l joins the open multiplet of that l until it
    # holds 2l+1 states, then the next n opens.
    open_, mult = {}, []
    count = {}
    for k, r in enumerate(rows):
        l = r["l"]
        if l is None:
            continue
        if l not in open_:
            count[l] = count.get(l, 0) + 1
            open_[l] = dict(n=count[l], l=l, members=[], dim=0)
            mult.append(open_[l])
        m = open_[l]
        m["members"].append(k)
        m["dim"] += r["dim"]
        if m["dim"] >= 2 * l + 1:
            del open_[l]
    for m in mult:
        Es = [rows[k]["E"] for k in m["members"]]
        lo, hi = min(Es), max(Es)
        m["complete"] = m["dim"] == 2 * m["l"] + 1
        m["E_lo"], m["E_hi"], m["W"] = lo, hi, hi - lo
        m["interleaved_by"] = [k for k, r in enumerate(rows)
                               if k not in m["members"] and lo + TOL < r["E"] < hi - TOL]
        m["min_w"] = min(rows[k]["w"] for k in m["members"])
    levels = [(r["E"], r["dim"]) for r in rows]
    return rows, mult, levels


SPEC = "spdfghijk"


def name(n, l):
    return f"{n}{SPEC[l]}"


def well_comparator():
    """Production well of PR 14440 G2a with (n, l, j) labels kept; its own score() as check."""
    sys.path.insert(0, str(COMP / "probes" / "shell_well_depth_gap2"))
    import shell_well_depth_probe as W  # noqa: E402
    mp = W.mp
    m_p = mp.mpf(json.loads((COMP / "mass-table-comprehensive.witness.json").read_text())
                 ["data"]["summary"]["m_p_pred_MeV"])
    unit = W.ce.HBAR_C_MEV_FM ** 2 / (m_p * W.ce.LAMBDA_BAR_PI_FM ** 2)
    EF = W.HALF * (9 * mp.pi / 8) ** (mp.mpf(2) / 3)
    rows = json.loads((COMP / "mass-table-comprehensive.witness.json").read_text())["data"]["rows"]
    out = {}
    for A in (100, 208):
        Z, N = W.REF[A]
        r = next(x for x in rows if x["Z"] == Z and x["N"] == N)
        V0 = EF + (mp.mpf(r["B_pred_MeV"]) - mp.mpf(r["B_shell_MeV"])) / A / unit
        h, mu = mp.mpf(1) / 10, mp.mpf(2)
        hw = mp.mpf(5) / 4 * mp.cbrt(mp.mpf(3) / 2) / mp.cbrt(mp.mpf(A))
        lv = []
        for l in range(W.LMAX + 1):
            ev = W.radial_levels(A, l, V0, h, mu)
            if not ev:
                break
            for n, e in enumerate(ev, 1):
                for j2, d in ([(1, 2)] if l == 0 else [(2 * l + 1, 2 * l + 2), (2 * l - 1, 2 * l)]):
                    j = mp.mpf(j2) / 2
                    ls = (j * (j + 1) - l * (l + 1) - mp.mpf(3) / 4) / 2
                    lv.append((float(e / hw + W.C_CORPUS * ls), d, n, l, j2))
        lv.sort(key=lambda t: t[0])
        check = W.score([(mp.mpf(e), d) for e, d, *_ in lv])
        gaps, cum = {}, 0
        for i, (e, d, n, l, j2) in enumerate(lv[:-1]):
            cum += d
            if cum in (28, 50, 82, 126):
                nx = lv[i + 1]
                gaps[cum] = dict(g_hw=lv[i + 1][0] - e, below=(n, l, j2), above=(nx[2], nx[3], nx[4]))
        out[A] = dict(score_check=check, gaps=gaps, levels=[(round(e, 6), d, name(n, l), f"{j2}/2")
                                                         for e, d, n, l, j2 in lv])
    return out


def pack(A, size, rows, mult, levels):
    return dict(target_A=A, size=size, closures=spin_free_closures(levels, min(2 * size, 184)),
                eigenspaces=[dict(E=round(r["E"], 9), dim=r["dim"], irreps=r["irreps"], l=r["l"],
                                  w=round(r["w"], 4),
                                  runner=r["runner"] and [r["runner"][0], round(r["runner"][1], 4)])
                             for r in rows],
                multiplets=[dict(nl=name(m["n"], m["l"]), complete=m["complete"], dim=m["dim"],
                                 W_t=round(m["W"], 6), E_lo=round(m["E_lo"], 6), E_hi=round(m["E_hi"], 6),
                                 min_w=round(m["min_w"], 4), interleaved=len(m["interleaved_by"]),
                                 W_hw={k: round(m["W"] * hw_per_t(size, d), 5) for k, d in D_READ.items()})
                            for m in mult])


D_READ = {"c_fcc": 1.5, "c_1": (4 * pi * 2 ** 0.5 / 3) ** (1 / 3)}


def hw_per_t(A, d):
    """t_hop / hbar omega(A) in the model units hbar^2/(m lam^2) = 1, t_hop = 1/(4 d^2)."""
    hw = 5 / 4 * (3 / 2) ** (1 / 3) / A ** (1 / 3)
    return (1 / (4 * d * d)) / hw


def main():
    BRACKETS = {40: [(0, 19), (0, 43), (1, 38), (1, 68)],
                100: [(0, 87), (0, 135), (1, 92), (1, 116)],
                208: [(0, 201), (0, 225), (1, 188), (1, 236)]}
    res = dict(subduction={l: SUBD[l] for l in SUBD}, d_lambda=D_READ, S={}, S_excess={}, N={}, L={})
    print("subduction", {l: SUBD[l] for l in range(7)})
    for A, brs in BRACKETS.items():
        for par, size in brs:
            pts = closed_cluster(par, size)
            key = f"{'site' if par == 0 else 'octa'}{size}"
            for mode, slot in (("excess", "S_excess"), ("frozen", "S")):
                rows, mult, levels = analyse_symmetric(pts, mode=mode)
                res[slot][key] = pack(A, size, rows, mult, levels)
                print(key, mode, "closures", res[slot][key]["closures"], "ambiguous", sum(1 for r in rows if r["w"] < 0.5))
                for m in mult[:16]:
                    print("   ", name(m["n"], m["l"]), "complete" if m["complete"] else f"INCOMPLETE dim={m['dim']}",
                          f"W={m['W']:.4f}t", f"minw={m['min_w']:.2f}", f"interleaved={len(m['interleaved_by'])}")
            _, _, lv_n = analyse_symmetric(pts, dirichlet=False)
            res["N"][key] = dict(closures=spin_free_closures(lv_n, min(2 * size, 184)))
            print(key, "free boundary closures", res["N"][key]["closures"], flush=True)
    for A in (40, 100, 208):
        pts = corpus_cluster(A)
        H = hamiltonian(pts)
        groups = eigenspaces(H)
        levels = [(E, V.shape[1]) for E, V in groups]
        degs = [d for _, d in levels if d > 1]
        w = np.linalg.eigvalsh(H)
        near = int(np.sum(np.diff(w) < 1e-3))
        res["L"][A] = dict(closures=spin_free_closures(levels, min(2 * A, 184)), n_levels=len(levels),
                           degenerate_spaces=len(degs), near_pairs_1e3=near)
        print("L", A, res["L"][A], flush=True)
    comp = well_comparator()
    res["well"] = {A: dict(score_check=v["score_check"],
                           gaps={N: dict(g_hw=round(g["g_hw"], 6), below=f"{name(*g['below'][:2])}{g['below'][2]}/2",
                                         above=f"{name(*g['above'][:2])}{g['above'][2]}/2")
                                 for N, g in v["gaps"].items()})
                   for A, v in comp.items()}
    print("well", json.dumps(res["well"], indent=1, default=str), flush=True)
    # verdicts
    for slot in ("S", "S_excess"):
        res["verdict" + slot[1:]] = verdicts(res[slot], comp, BRACKETS)
    (HERE / "result.json").write_text(json.dumps(res, indent=1, default=str))


def verdicts(S, comp, BRACKETS):
    verdict = {}
    for A, Ns in ((100, (28, 50)), (208, (28, 82, 126))):
        for N in Ns:
            g = comp[A]["gaps"][N]
            for dk, d in D_READ.items():
                Ws = {}
                for side in ("below", "above"):
                    n, l, _ = g[side]
                    vals = []
                    for par, size in BRACKETS[A]:
                        key = f"{'site' if par == 0 else 'octa'}{size}"
                        m = next((m for m in S[key]["multiplets"] if m["nl"] == name(n, l)), None)
                        if m and m["complete"]:
                            vals.append(m["W_t"] * hw_per_t(size, d))
                    Ws[side] = max(vals) if vals else None
                if None in Ws.values():
                    v = "no complete multiplet in brackets"
                elif Ws["below"] + Ws["above"] < g["g_hw"]:
                    v = "survives"
                elif max(Ws.values()) >= g["g_hw"]:
                    v = "fragmentation likely"
                else:
                    v = "unresolved"
                verdict[f"A{A}_N{N}_{dk}"] = dict(g_hw=round(g["g_hw"], 5),
                                                  W_below=Ws["below"] and round(Ws["below"], 5),
                                                  W_above=Ws["above"] and round(Ws["above"], 5), verdict=v)
                print("verdict", A, N, dk, verdict[f"A{A}_N{N}_{dk}"], flush=True)
    return verdict


if __name__ == "__main__":
    main()
