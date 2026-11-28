"""Fusion landscape with the TRACE bond values as the height (follow-up to
fusion_bond_landscape_probe; owner chose this run 2026-11-28, PR #10162).

Same graph model (simple bond graph, T3 colour cap = confined, moves add or
remove one bond, unconfined interior costs a formal mu), but each bond now
carries the canonical trace bond energy of its type,
    b_XY = E0 * L_XY,   L_XY = -ln(z + d_XY) - (de_XY/2) ln(1-h)   (convention D)
taken from mass_binding_dashboard._bond_type_L / _constants (tower-summed E0).
So p and n are now distinct vertices and the mirror symmetry is broken by
L_pp != L_nn.  These are the same bond values whose linear chain is B_sym.

UNIT CAVEAT: E0 converts to MeV through CAL-1/CAL-2 only conditionally on the
open energy map (bean qou-91w7).  Every MeV figure below is therefore
"MeV under the dashboard's E0"; ratios are unit-free.  Measured values are
COMPARISON only.  Nuclei with A <= 6 are solved exactly by enumeration; 7Li
and 11B are out of reach of brute force and are not reported.
"""
from __future__ import annotations

import heapq
import json
import sys
import time
from itertools import combinations
from pathlib import Path

from mpmath import mp, mpf

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "computations"))
sys.path.insert(0, str(ROOT / "schemas" / "witness-schema" / "python"))
sys.path.insert(0, str(Path(__file__).resolve().parent))

import fusion_bond_landscape_probe as F  # noqa: E402

mp.dps = 50


def bond_values():
    import mass_binding_dashboard as D  # noqa: PLC0415
    _me, _q0, e0 = D._constants()
    L = D._bond_type_L()
    return mpf(e0), {k: mpf(e0) * mpf(v) for k, v in L.items()}


def btype(t, u, v):
    a, b = t[u], t[v]
    return "pn" if a != b else ("pp" if a == "p" else "nn")


def max_binding(types, B):
    """max over Tait-confined simple graphs of sum of bond values; brute force."""
    nv = len(types)
    pairs = list(combinations(range(nv), 2))
    best, arg = mpf(0), []
    for s in range(1 << len(pairs)):
        e = [pairs[i] for i in range(len(pairs)) if s >> i & 1]
        val = sum((B[btype(types, u, v)] for u, v in e), mpf(0))
        if val > best and F.tait(e, nv):
            best, arg = val, e
    return best, arg


NUCLEI = {"p": "p", "n": "n", "d": "pn", "t": "pnn", "3He": "ppn", "4He": "ppnn",
          "5He": "ppnnn", "5Li": "pppnn", "6He": "ppnnnn", "6Li": "pppnnn"}
AME_NAME = {"p": (1, 1), "n": (0, 1), "d": (1, 2), "t": (1, 3), "3He": (2, 3), "4He": (2, 4),
            "5He": (2, 5), "5Li": (3, 5), "6He": (2, 6), "6Li": (3, 6)}
REACTIONS = [("d+t -> 4He+n", ["d", "t"], ["4He", "n"]),
             ("d+d -> t+p", ["d", "d"], ["t", "p"]),
             ("d+d -> 3He+n", ["d", "d"], ["3He", "n"]),
             ("d+3He -> 4He+p", ["d", "3He"], ["4He", "p"]),
             ("t+t -> 4He+2n", ["t", "t"], ["4He", "n", "n"]),
             ("3He+3He -> 4He+2p", ["3He", "3He"], ["4He", "p", "p"]),
             ("p+6Li -> 3He+4He", ["p", "6Li"], ["3He", "4He"]),
             ("d+6Li -> 2 4He", ["d", "6Li"], ["4He", "4He"]),
             ("p+d -> 3He", ["p", "d"], ["3He"]),
             ("d+d -> 4He", ["d", "d"], ["4He"])]


def landscape(types, B, entrances, mus):
    nv = len(types)
    pairs = list(combinations(range(nv), 2))
    idx = {p: i for i, p in enumerate(pairs)}
    S = 1 << len(pairs)
    w = [B[btype(types, u, v)] for u, v in pairs]
    bind = [mpf(0)] * S
    conf = [False] * S
    for s in range(S):
        e = [pairs[i] for i in range(len(pairs)) if s >> i & 1]
        bind[s] = sum((w[i] for i in range(len(pairs)) if s >> i & 1), mpf(0))
        conf[s] = F.tait(e, nv)

    def nbrs(s):
        return [s ^ (1 << i) for i in range(len(pairs))]

    def ctype(s):
        e = [pairs[i] for i in range(len(pairs)) if s >> i & 1]
        par = list(range(nv))

        def f(x):
            while par[x] != x:
                x = par[x]
            return x
        for u, v in e:
            par[f(u)] = f(v)
        comp = {}
        for v in range(nv):
            c = comp.setdefault(f(v), [0, 0, 0])
            c[0 if types[v] == "p" else 1] += 1
        for u, v in e:
            comp[f(u)][2] += 1
        return tuple(sorted(tuple(c) for c in comp.values()))

    def enc(edges):
        return sum(1 << idx[tuple(sorted(x))] for x in edges)

    out = []
    for mu in mus:
        H = [(-bind[s] if conf[s] else (mpf(10) ** 9 if mu is None else -bind[s] + mu)) for s in range(S)]
        order = sorted(range(S), key=lambda s: H[s])
        par = list(range(S))
        low = [H[s] if conf[s] else mpf(10) ** 12 for s in range(S)]
        seen = [False] * S

        def find(x):
            while par[x] != x:
                par[x] = par[par[x]]
                x = par[x]
            return x
        meta = []
        i = 0
        while i < S:
            j = i
            while j < S and H[order[j]] == H[order[i]]:
                j += 1
            grp = order[i:j]
            for s in grp:
                seen[s] = True
                for t in nbrs(s):
                    if seen[t]:
                        a, b = find(s), find(t)
                        if a != b:
                            par[a] = b
                            low[b] = min(low[a], low[b])
            for s in grp:
                if conf[s] and low[find(s)] >= H[s]:
                    meta.append(s)
            i = j
        classes = {}
        for s in meta:
            classes.setdefault(ctype(s), []).append(s)
        row = {"mu_MeV": "inf" if mu is None else mp.nstr(mu, 6),
               "metastable": [{"components(Z,N,bonds)": list(map(list, t)), "binding": mp.nstr(-H[v[0]], 10),
                               "labelled": len(v)} for t, v in sorted(classes.items(), key=lambda kv: H[kv[1][0]])],
               "entrances": []}
        for name, edges in entrances:
            a = enc(edges)
            best = {a: H[a]}
            pq = [(H[a], a)]
            while pq:
                c, u = heapq.heappop(pq)
                if c > best[u]:
                    continue
                for v in nbrs(u):
                    nc = max(c, H[v])
                    if v not in best or nc < best[v]:
                        best[v] = nc
                        heapq.heappush(pq, (nc, v))
            ex = []
            for t, v in classes.items():
                g = min(best.get(b, mpf(10) ** 12) for b in v if b != a) if any(b != a for b in v) else None
                if g is not None:
                    ex.append({"components(Z,N,bonds)": list(map(list, t)), "binding": mp.nstr(-H[v[0]], 10),
                               "gap_MeV": mp.nstr(g - H[a], 10)})
            ex.sort(key=lambda x: mpf(x["gap_MeV"]))
            row["entrances"].append({"entrance": name, "binding": mp.nstr(bind[a], 10),
                                     "metastable": a in meta, "exits": ex})
        out.append(row)
    return out


def main() -> int:
    t0 = time.time()
    e0, B = bond_values()
    print("E0 (MeV, conditional on qou-91w7):", mp.nstr(e0, 15))
    print("bond values b_pp b_pn b_nn (MeV):", {k: mp.nstr(v, 12) for k, v in B.items()}, flush=True)
    dm = F.ame_mass_excess_kev()
    me_kev = mpf("510.99895069")
    nuc = {}
    for k, ty in NUCLEI.items():
        val, arg = max_binding(ty, B)
        z, a = AME_NAME[k]
        b_ame = (z * (dm[(1, 1)] - 0) + (a - z) * dm[(0, 1)] - dm[(z, a)]) / 1000
        nuc[k] = {"types": ty, "B_trace_tait_MeV": mp.nstr(val, 12), "bonds": len(arg),
                  "COMPARISON_B_AME_MeV": mp.nstr(b_ame, 10)}
        print(f"  {k:4s} {ty:7s} B_tait {mp.nstr(val, 8):>10s} MeV ({len(arg)} bonds)   AME {mp.nstr(b_ame, 8)}", flush=True)
    rows = []
    for lab, r, p in REACTIONS:
        qm = sum(dm[AME_NAME[x]] for x in r) - sum(dm[AME_NAME[x]] for x in p)
        qt = sum(mpf(nuc[x]["B_trace_tait_MeV"]) for x in p) - sum(mpf(nuc[x]["B_trace_tait_MeV"]) for x in r)
        rows.append({"reaction": lab, "Q_trace_tait_MeV": mp.nstr(qt, 10), "COMPARISON_Q_AME_MeV": mp.nstr(qm / 1000, 10),
                     "ratio_model_over_AME": mp.nstr(qt / (qm / 1000), 5)})
        print(f"  {lab:20s} Q_model {mp.nstr(qt, 7):>9s}  AME {mp.nstr(qm / 1000, 7):>9s}  ratio {mp.nstr(qt / (qm / 1000), 4)}", flush=True)
    sp = F.spearman([F.Fraction(str(mp.nstr(mpf(r['Q_trace_tait_MeV']), 15))) for r in rows],
                    [F.Fraction(str(mp.nstr(mpf(r['COMPARISON_Q_AME_MeV']), 15))) for r in rows])
    signs = sum(1 for r in rows if (mpf(r["Q_trace_tait_MeV"]) > 0) == (mpf(r["COMPARISON_Q_AME_MeV"]) > 0))
    print("spearman", mp.nstr(sp, 6), "signs", signs, "/", len(rows), flush=True)

    mus = [mpf(0), mpf(1), mpf(2), mpf(4), mpf(8), None]
    lands = {}
    specs = {"A=4 (2p2n)": ("pnpn", [("d+d", [(0, 1), (2, 3)])]),
             "A=5 (2p3n)": ("pnpnn", [("d+t", [(0, 1), (2, 3), (3, 4), (2, 4)])]),
             "A=5 (3p2n)": ("pnppn", [("d+3He", [(0, 1), (2, 3), (3, 4), (2, 4)])]),
             "A=6 (3p3n)": ("pnppnn", [("d+4He", [(0, 1), (2, 3), (2, 4), (2, 5), (3, 4), (3, 5), (4, 5)])]),
             "A=6 (2p4n)": ("pnnpnn", [("t+t", [(0, 1), (1, 2), (0, 2), (3, 4), (4, 5), (3, 5)])])}
    for lab, (ty, ent) in specs.items():
        L = landscape(ty, B, ent, mus)
        lands[lab] = {"types": ty, "by_mu": L}
        print(f"{lab}: wall {time.time() - t0:.0f} s", flush=True)
        for row in L:
            print(f"  mu {row['mu_MeV']}: metastable {[(c['components(Z,N,bonds)'], c['binding'], c['labelled']) for c in row['metastable']]}", flush=True)
            for e in row["entrances"]:
                print(f"    {e['entrance']} B {e['binding']} metastable {e['metastable']}", flush=True)
                for x in e["exits"]:
                    print(f"       -> {x['components(Z,N,bonds)']} B {x['binding']} gap {x['gap_MeV']}", flush=True)
    res = {"E0_MeV_conditional": mp.nstr(e0, 20), "bond_values_MeV": {k: mp.nstr(v, 20) for k, v in B.items()},
           "nuclei": nuc, "reactions": rows, "spearman_vs_AME": mp.nstr(sp, 6), "signs_correct": signs,
           "landscapes": lands, "wall_s": round(time.time() - t0)}
    try:
        from witness_base import WitnessBuilder  # noqa: PLC0415
        wb = WitnessBuilder("fusion-trace-bond-landscape-probe", engine="python", start_time=t0)
        wb.set_description("Fusion landscape with canonical trace bond values b_XY = E0*L_XY per bond type, "
                           "T3 colour cap as confinement, mu formal (MeV under the conditional E0). "
                           "Measured values comparison-only.")
        wb.add_parameter("dps", 50)
        wb.add_data("result", res)
        print(f"witness -> {wb.save()}")
    except Exception as exc:  # noqa: BLE001
        Path(__file__).with_name("fusion-trace-bond-landscape-probe.witness.json").write_text(json.dumps(res, indent=1))
        print(f"WitnessBuilder unavailable ({exc})")
    return 0


if __name__ == "__main__":
    sys.exit(main())
