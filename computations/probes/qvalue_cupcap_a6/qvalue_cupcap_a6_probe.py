#!/usr/bin/env python3
"""6He -> 6Li Q readout on the corpus cup-cap nucleus (PREREGISTRATION.md here).

Reuses the spin-1/2 network, Tait routes and route-averaged cells of
strong_deficit_cluster_cycles/route_average.py; adds the under transport, the two graphs (prism,
K33), and the Q assembly with both corpus Coulomb bases. mpmath; no float64 in reported numbers.
"""
from __future__ import annotations
import itertools, json, sys, time
from pathlib import Path
HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
for rel in ("computations", "computations/substrate", "computations/probes/strong_deficit_cluster_cycles",
            "computations/probes/bond_word_cupcap", "computations/probes/coulomb_lattice_strand_sum"):
    sys.path.insert(0, str(REPO / rel))
import mpmath as mp  # noqa: E402
import route_average as RA  # noqa: E402
import canonical_mass  # noqa: E402
import coulomb_energy as ce  # noqa: E402
import lattice_strand_sum_probe as LS  # noqa: E402
from qou_substrate import constants as C  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402

G, NET, Q = RA.G, RA.NET, RA.Q
E0 = mp.mpf(RA.B.E0T.mid().str(60, radius=False))
LN2 = RA.LN2


_PATHS: dict = {}
_CUR: dict = {}
WORKERS = 4
import multiprocessing  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
mp_ctx = multiprocessing.get_context("fork")


def _ratio(order):
    set_compute_dps(60)
    return trace(_CUR["edges"], order, _CUR["cells"], _CUR["var"]) / trace(_CUR["edges"], order, _CUR["cells"], _CUR["var"], False)


def trace(edges, order, cells, var, bonded=True):
    A = len(order); port = G.strands(edges, A); n = 3 * A
    cnt = itertools.count(); first = [next(cnt) for _ in range(n)]; cur = list(first)
    args = []; after = [[] for _ in range(A)]
    if bonded:
        for blk in range(A):
            bs = sorted(((port[(u, v)], port[(v, u)]) for u, v in edges if max(u, v) == blk and u < v), reverse=True)
            for a, b in bs:
                after[blk] += G.tbond(a, b, var)
    for k, ch in enumerate(order):
        if ch != "1":
            ins = cur[3 * k:3 * k + 3]; outs = [next(cnt) for _ in range(3)]
            args += [cells[ch], ins + outs]; cur[3 * k:3 * k + 3] = outs
        for kind, g in after[k]:
            a, b = cur[g], cur[g + 1]; na, nb = next(cnt), next(cnt)
            if kind == "E":
                args += [NET.cap, [a, b], NET.cup, [na, nb]]
            else:
                args += [RA.letter_tensors(kind), [a, b, na, nb]]
            cur[g], cur[g + 1] = na, nb
    for i in range(n):
        args += [NET.mu, [cur[i], first[i]]]
    key = (tuple(edges), var, bonded, tuple(ch != "1" for ch in order))
    if key not in _PATHS:  # the network shape depends only on graph, transport and which slots hold cells
        ops = args[0::2]; subs = args[1::2]
        dummy = []
        for o, sb in zip(ops, subs):
            dummy += [RA.np.ones(RA.np.asarray(o).shape), sb]
        _PATHS[key] = RA.oe.contract_path(*dummy, [], optimize=RA.oe.RandomGreedy(max_repeats=1024))[0]
    val = RA.oe.contract(*args, [], optimize=_PATHS[key])
    return mp.mpf(RA.np.asarray(val).item()) / NET.two ** n


def averaged(graph, ref, lift, var, cells_cache):
    edges = G.GRAPHS[graph]
    if lift not in cells_cache:
        cells_cache[lift] = {ch: RA.cell_avg(ch, lift) for ch in "pn"}
    cells = cells_cache[lift]
    orders = sorted(set(itertools.permutations(ref)))
    _CUR.update(edges=edges, cells=cells, var=var)
    trace(edges, orders[0], cells, var); trace(edges, orders[0], cells, var, False)  # warm the path cache before forking
    with mp_ctx.Pool(WORKERS) as pool:  # orders are independent; fork shares the cached path and the cells
        vals = dict(zip(orders, pool.map(_ratio, orders)))
    Bper = [-E0 * mp.log(v) for v in vals.values() if v > 0]
    res = {"n_orders": len(vals), "n_negative_ratio": sum(1 for v in vals.values() if v <= 0),
           "B_per_order_range": [mp.nstr(min(Bper), 10), mp.nstr(max(Bper), 10)] if Bper else None}
    for arm in ("uniform", "primary"):
        num = den = mp.mpf(0)
        for p in itertools.permutations(range(len(ref))):
            w = Q ** (2 * RA.inv(p)) if arm == "primary" else mp.mpf(1)
            num += w * vals[tuple(ref[i] for i in p)]; den += w
        r = num / den
        res[arm] = -E0 * mp.log(r) if r > 0 else None
    return res


def main():
    set_compute_dps(60)
    m_p, m_n = canonical_mass.proton_neutron_mass_mev()
    dm = mp.mpf(str(m_n)) - mp.mpf(str(m_p)) - mp.mpf(str(C.M_E_MEV))
    lam = ce.LAMBDA_BAR_PI_FM
    S6 = LS.S_sum(LS.pair_distances(6), mp.mpf(3) / 2 * lam, lam / 2, ce.alpha_em_hbar_c_mev_fm(), mp.mpf(1))
    EC = {"site_sum": {Z: Z * (Z - 1) * S6 / 30 for Z in (2, 3)},
          "production_q0sq": {Z: mp.mpf(ce.coulomb_energy_mev(Z, 6)) for Z in (2, 3)}}
    dEC = {k: v[3] - v[2] for k, v in EC.items()}
    print("dm =", mp.nstr(dm, 12), " dE_C:", {k: mp.nstr(v, 10) for k, v in dEC.items()}, flush=True)
    graphs = [a for a in sys.argv[1:] if not a.startswith("--")] or ["prism", "K33"]
    lifts = ["positive", "negative"] if "--skip-none" in sys.argv else ["none", "positive", "negative"]
    out_path = HERE / "qvalue_cupcap_a6.out.json"
    prev = json.loads(out_path.read_text()) if out_path.exists() else {}
    out = {"dm_MeV": mp.nstr(dm, 20), "E_C": {k: {str(Z): mp.nstr(x, 15) for Z, x in v.items()} for k, v in EC.items()},
           "Q_measured_MeV_comparison_only": "3.5051", "rows": prev.get("rows", {})}
    out.update({k: v for k, v in prev.items() if k.startswith("bare_")})
    # R1 bare
    for g in graphs:
        for var in ("over", "under"):
            o = "1" * 6
            r = trace(G.GRAPHS[g], o, {}, var) / trace(G.GRAPHS[g], o, {}, var, False)
            out[f"bare_{g}_{var}_L_over_ln2"] = mp.nstr(-mp.log(r) / LN2, 15)
            print("bare", g, var, out[f"bare_{g}_{var}_L_over_ln2"], flush=True)
    cache = {}
    for g in graphs:
        for lift in lifts:
            for var in ("over", "under"):
                t = time.time()
                He = averaged(g, "ppnnnn", lift, var, cache); Li = averaged(g, "pppnnn", lift, var, cache)
                row = {"6He": {k: (mp.nstr(v, 12) if isinstance(v, mp.mpf) else v) for k, v in He.items()},
                       "6Li": {k: (mp.nstr(v, 12) if isinstance(v, mp.mpf) else v) for k, v in Li.items()}}
                for arm in ("uniform", "primary"):
                    if He[arm] is None or Li[arm] is None:
                        continue
                    dB = Li[arm] - He[arm]
                    row[f"dB_s_{arm}"] = mp.nstr(dB, 12)
                    for k in dEC:
                        row[f"Q_{k}_{arm}"] = mp.nstr(dm + dB - dEC[k], 12)
                out["rows"][f"{g}_{lift}_{var}"] = row
                print(g, lift, var, json.dumps({k: v for k, v in row.items() if k.startswith(("dB", "Q_"))}, default=_mpf_strict_json_default),
                      "neg:", He["n_negative_ratio"], Li["n_negative_ratio"], f"({time.time()-t:.0f}s)", flush=True)
                atomic_write_json(HERE / "qvalue_cupcap_a6.out.json", out)


if __name__ == "__main__":
    main()
