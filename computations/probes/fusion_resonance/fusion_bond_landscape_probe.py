"""Fusion as a collision between confined bond graphs: Q-values, gaps, branching,
and the Coulomb (Gamow) layer.  Thread "Derive light-nucleus fusion resonances"
(owner 2026-11-28: "set up theoretical calculations ... derive what we can";
not for paper).  Mathematics only.  Measured values enter ONLY the comparison
block and never a model column.

Model (stated, from corpus rulings, nothing fitted)
--------------------------------------------------
* A nucleus of mass number A is a simple graph on A labelled nucleons; an edge
  is a bond.  Height in bond units: h(G) = -|E(G)| (attractive additive bond,
  QOU.MassTheory.NucleusBondValence, binding_le_of_card_le).
* Confined = the ruled T3 colour cap: G is properly 3-edge-colourable (Tait).
  This forces |E| <= 3*floor(A/2) (card_le_of_proper_colouring) and degree <= 3.
* Moves: add or remove one bond.  Interior states may be unconfined (tunnelling
  reading, QOU.Optimization.CollisionBarrier); an unconfined state costs
  h = -|E| + mu, mu >= 0 a FORMAL parameter (mu = inf: impassable).
* No isospin and no Coulomb in the graph layer: p and n are not distinguished
  (confinement is p/n symmetric, thread "Tie confinement to gamma-gamma
  production", PR #10153).  Coulomb enters only the Gamow layer below.

Outputs
-------
1. Bond-unit Q-values for a preregistered list of 12 fuel reactions under three
   bond counts: chain (A-1), valence cap min(C(A,2), floor(3A/2)) and the ruled
   Tait cap min(C(A,2), 3*floor(A/2)).  Scale-free: ratios of integers.
   Comparison: AME2020 Q-values (mass excesses).  Rank agreement is reported.
2. The collision landscape on A = 4, 5, 6 labelled nucleons: metastable Tait
   graphs, and from each entrance channel the gaps to every exit class.
3. Coulomb layer: Gamow energy E_G = 2 mu_red (pi alpha Z1 Z2)^2 in m_e units,
   from the DERIVED Form-B alpha (the cubic of nucleon_split_two_scale_probe) and
   the model nucleon mass m_p/m_e (CAL-2 proton pin); penetrability
   exp(-sqrt(E_G/E)) is a function of E/E_G only.  Comparison: CODATA alpha with
   AME2020 masses.
"""
from __future__ import annotations

import heapq
import json
import sys
import time
from fractions import Fraction
from itertools import combinations
from pathlib import Path

from mpmath import mp, mpf, pi, sqrt

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "tools" / "qou-substrate" / "python"))
sys.path.insert(0, str(ROOT / "schemas" / "witness-schema" / "python"))
sys.path.insert(0, str(ROOT / "computations" / "substrate"))
sys.path.insert(0, str(ROOT / "computations"))

WORK_DPS = 60
mp.dps = WORK_DPS
OUT = Path(__file__).with_name("fusion-bond-landscape-probe.witness.json")

# ---------------------------------------------------------------- bond counts
def choose2(a):
    return a * (a - 1) // 2


def n_chain(a):
    return max(a - 1, 0)


def n_valence(a):
    return min(choose2(a), (3 * a) // 2)


def n_tait(a):
    return min(choose2(a), 3 * (a // 2))


# Preregistered reaction list (written before any number was computed): the
# standard fusion fuels, each (label, reactant (Z,A) list, product (Z,A) list).
REACTIONS = [
    ("d+t -> 4He+n", [(1, 2), (1, 3)], [(2, 4), (0, 1)]),
    ("d+d -> t+p", [(1, 2), (1, 2)], [(1, 3), (1, 1)]),
    ("d+d -> 3He+n", [(1, 2), (1, 2)], [(2, 3), (0, 1)]),
    ("d+3He -> 4He+p", [(1, 2), (2, 3)], [(2, 4), (1, 1)]),
    ("t+t -> 4He+2n", [(1, 3), (1, 3)], [(2, 4), (0, 1), (0, 1)]),
    ("3He+3He -> 4He+2p", [(2, 3), (2, 3)], [(2, 4), (1, 1), (1, 1)]),
    ("p+6Li -> 3He+4He", [(1, 1), (3, 6)], [(2, 3), (2, 4)]),
    ("d+6Li -> 2 4He", [(1, 2), (3, 6)], [(2, 4), (2, 4)]),
    ("p+7Li -> 2 4He", [(1, 1), (3, 7)], [(2, 4), (2, 4)]),
    ("p+11B -> 3 4He", [(1, 1), (5, 11)], [(2, 4), (2, 4), (2, 4)]),
    ("p+d -> 3He (+gamma)", [(1, 1), (1, 2)], [(2, 3)]),
    ("d+d -> 4He (+gamma)", [(1, 2), (1, 2)], [(2, 4)]),
]


def q_bonds(count, reac, prod):
    return sum(count(a) for _, a in prod) - sum(count(a) for _, a in reac)


# ------------------------------------------------------- comparison only (AME)
def ame_mass_excess_kev():
    d = json.loads((ROOT / "computations" / "data" / "ame2020.json").read_text())
    return {(e["Z"], e["A"]): mpf(str(e["mass_excess_keV"])) for e in d["entries"]}


def ranks(xs):
    order = sorted(range(len(xs)), key=lambda i: xs[i])
    r = [Fraction(0)] * len(xs)
    i = 0
    while i < len(order):
        j = i
        while j + 1 < len(order) and xs[order[j + 1]] == xs[order[i]]:
            j += 1
        avg = Fraction(i + j + 2, 2)
        for k in range(i, j + 1):
            r[order[k]] = avg
        i = j + 1
    return r


def spearman(xs, ys):
    rx, ry = ranks(xs), ranks(ys)
    n = len(xs)
    mx, my = sum(rx) / n, sum(ry) / n
    num = sum((a - mx) * (b - my) for a, b in zip(rx, ry))
    den = (sum((a - mx) ** 2 for a in rx) * sum((b - my) ** 2 for b in ry))
    return mpf(num.numerator) / mpf(num.denominator) / sqrt(mpf(den.numerator) / mpf(den.denominator))


# ------------------------------------------------------------ graph landscape
def tait(edges, nv):
    """properly 3-edge-colourable?"""
    deg = [0] * nv
    for u, v in edges:
        deg[u] += 1
        deg[v] += 1
        if deg[u] > 3 or deg[v] > 3:
            return False
    col = {}
    el = list(edges)

    def bt(i):
        if i == len(el):
            return True
        u, v = el[i]
        used = {col[e] for e in el[:i] if (u in e or v in e)}
        for c in range(3):
            if c not in used:
                col[el[i]] = c
                if bt(i + 1):
                    return True
        return False

    return bt(0)


def landscape(nv):
    pairs = list(combinations(range(nv), 2))
    states = list(range(1 << len(pairs)))
    E = {s: [pairs[i] for i in range(len(pairs)) if s >> i & 1] for s in states}
    conf = {s: tait(E[s], nv) for s in states}
    nb = {s: [s ^ (1 << i) for i in range(len(pairs))] for s in states}
    return pairs, states, E, conf, nb


def component_type(edges, nv):
    """sorted multiset of (size, edges) of connected components."""
    par = list(range(nv))

    def f(x):
        while par[x] != x:
            par[x] = par[par[x]]
            x = par[x]
        return x

    for u, v in edges:
        par[f(u)] = f(v)
    comp = {}
    for v in range(nv):
        comp.setdefault(f(v), [0, 0])[0] += 1
    for u, v in edges:
        comp[f(u)][1] += 1
    return tuple(sorted(tuple(c) for c in comp.values()))


def ceilings(src, H, nb):
    best = {src: H[src]}
    pq = [(H[src], src)]
    while pq:
        c, u = heapq.heappop(pq)
        if c > best[u]:
            continue
        for v in nb[u]:
            nc = max(c, H[v])
            if v not in best or nc < best[v]:
                best[v] = nc
                heapq.heappush(pq, (nc, v))
    return best


INF = Fraction(10 ** 9)


def run_landscape(nv, entrances, mus):
    pairs, states, E, conf, nb = landscape(nv)
    idx = {p: i for i, p in enumerate(pairs)}

    def enc(edges):
        return sum(1 << idx[tuple(sorted(e))] for e in edges)

    ctype = {s: component_type(E[s], nv) for s in states}
    out = {"n_states": len(states), "n_confined": sum(conf.values()), "by_mu": []}
    for mu in mus:
        H = {s: Fraction(-len(E[s])) + (Fraction(0) if conf[s] else (INF if mu is None else Fraction(mu)))
             for s in states}
        cs = [s for s in states if conf[s]]
        # metastable via sublevel-set components: a is metastable iff no confined
        # state strictly lower than a lies in a's component of {H <= H[a]}.
        meta = []
        levels = sorted({H[a] for a in cs})
        for L in levels:
            par = {}

            def find(x):
                while par[x] != x:
                    par[x] = par[par[x]]
                    x = par[x]
                return x

            for s_ in states:
                if H[s_] <= L:
                    par[s_] = s_
            for s_ in par:
                for t_ in nb[s_]:
                    if t_ in par:
                        ra, rb = find(s_), find(t_)
                        if ra != rb:
                            par[ra] = rb
            low = {}
            for b in cs:
                if H[b] <= L:
                    r = find(b)
                    low[r] = min(low.get(r, INF), H[b])
            for a in cs:
                if H[a] == L and low[find(a)] == L:
                    meta.append(a)
        ceil_cache = {}
        for _n, edges in entrances:
            a0 = enc(edges)
            ceil_cache[a0] = ceilings(a0, H, nb)
        meta_types = {}
        for a in meta:
            meta_types.setdefault(ctype[a], 0)
            meta_types[ctype[a]] += 1
        row = {"mu": "inf" if mu is None else str(mu),
               "metastable_classes": [{"components(size,bonds)": list(map(list, t)), "h": -sum(c[1] for c in t),
                                       "labelled_count": n} for t, n in sorted(meta_types.items())],
               "entrances": []}
        for name, edges in entrances:
            a = enc(edges)
            ca = ceil_cache[a]
            exits = {}
            for b in meta:
                if b == a:
                    continue
                g = ca.get(b, INF) - H[a]
                t = ctype[b]
                if t not in exits or g < exits[t][0]:
                    exits[t] = [g, 0]
            for b in meta:
                t = ctype[b]
                if b != a and ca.get(b, INF) - H[a] == exits[t][0]:
                    exits[t][1] += 1
            row["entrances"].append({
                "entrance": name, "h": int(H[a]), "metastable": a in meta,
                "exits": [{"components(size,bonds)": list(map(list, t)), "h_exit": -sum(c[1] for c in t),
                           "gap": "inf" if g >= INF / 2 else str(g), "labelled_minima_at_gap": n}
                          for t, (g, n) in sorted(exits.items(), key=lambda kv: (kv[1][0], kv[0]))]})
        out["by_mu"].append(row)
    return out


# -------------------------------------------------------------- Gamow layer
def alpha_form_b():
    """Derived Form-B alpha at the proton pin (same cubic as
    computations/probes/nucleon_split_two_scale/nucleon_split_two_scale_probe.py)."""
    from qou_substrate.constants import q_at  # noqa: PLC0415
    q = q_at(WORK_DPS)
    h = q - 1 / q
    t0 = q * ((q**9 - q**-9) / h) * ((q**10 - q**-10) / h) + mpf(2) / (3 * pi)
    hab = ((q**2 - q**-2) / h) / (8 * pi)
    ai = mp.findroot(lambda a: a**3 - t0 * a**2 - hab * a + h**2 * hab, t0)
    return q, ai


def main() -> int:
    t0 = time.time()
    res = {}
    # 1. bond-unit Q-values
    dm = ame_mass_excess_kev()
    rows = []
    for lab, reac, prod in REACTIONS:
        qm = sum(dm[x] for x in reac) - sum(dm[x] for x in prod)
        rows.append({"reaction": lab,
                     "Q_chain_bonds": q_bonds(n_chain, reac, prod),
                     "Q_valence_bonds": q_bonds(n_valence, reac, prod),
                     "Q_tait_bonds": q_bonds(n_tait, reac, prod),
                     "COMPARISON_Q_AME2020_keV": mp.nstr(qm, 12)})
    qmeas = [mpf(r["COMPARISON_Q_AME2020_keV"]) for r in rows]
    res["bond_counts"] = {str(a): {"chain": n_chain(a), "valence": n_valence(a), "tait": n_tait(a)} for a in range(1, 13)}
    res["reactions"] = rows
    res["spearman_vs_AME"] = {k: mp.nstr(spearman([Fraction(r[k]) for r in rows], [Fraction(str(x)) for x in qmeas]), 6)
                             for k in ("Q_chain_bonds", "Q_valence_bonds", "Q_tait_bonds")}
    res["sign_agreement_vs_AME"] = {k: sum(1 for r, x in zip(rows, qmeas) if (r[k] > 0) == (x > 0))
                                   for k in ("Q_chain_bonds", "Q_valence_bonds", "Q_tait_bonds")}
    print("bond counts A=1..12 (chain/valence/tait):",
          [(a, n_chain(a), n_valence(a), n_tait(a)) for a in range(1, 13)], flush=True)
    for r in rows:
        print(f"  {r['reaction']:22s} chain {r['Q_chain_bonds']:+d} val {r['Q_valence_bonds']:+d} "
              f"tait {r['Q_tait_bonds']:+d}   AME {r['COMPARISON_Q_AME2020_keV']} keV", flush=True)
    print("spearman:", res["spearman_vs_AME"], "signs:", res["sign_agreement_vs_AME"], flush=True)

    # 2. landscapes
    mus = [Fraction(0), Fraction(1, 2), Fraction(1), Fraction(2), Fraction(3), None]
    ent4 = [("d+d", [(0, 1), (2, 3)])]
    ent5 = [("d+t", [(0, 1), (2, 3), (3, 4), (2, 4)])]
    ent6 = [("t+t", [(0, 1), (1, 2), (0, 2), (3, 4), (4, 5), (3, 5)]),
            ("d+4He", [(0, 1), (2, 3), (2, 4), (2, 5), (3, 4), (3, 5), (4, 5)]),
            ("d+d+d", [(0, 1), (2, 3), (4, 5)])]
    res["landscape"] = {}
    for nv, ent in ((4, ent4), (5, ent5), (6, ent6)):
        L = run_landscape(nv, ent, mus)
        res["landscape"][f"A={nv}"] = L
        print(f"A={nv}: {L['n_states']} graphs, {L['n_confined']} Tait-confined, wall {time.time() - t0:.0f} s", flush=True)
        for row in L["by_mu"]:
            print(f"  mu {row['mu']}: metastable classes "
                  f"{[(c['components(size,bonds)'], c['labelled_count']) for c in row['metastable_classes']]}", flush=True)
            for e in row["entrances"]:
                print(f"    {e['entrance']} (h {e['h']}, metastable {e['metastable']}):", flush=True)
                for x in e["exits"]:
                    print(f"       -> {x['components(size,bonds)']} h {x['h_exit']} gap {x['gap']} "
                          f"(#{x['labelled_minima_at_gap']})", flush=True)

    # 3. Gamow layer
    q, ai = alpha_form_b()
    a = 1 / ai
    MP = mpf("1836.152673426")  # model m_p/m_e: CAL-2 proton pin (input by construction)
    codata_ai = mpf("137.035999177")  # COMPARISON ONLY (CODATA 2022)
    me_kev = mpf("510.99895069")      # CAL-1 (m_e), used only to print keV
    u_kev = mpf("931494.10242")       # COMPARISON ONLY
    gam = []
    chans = [("d+t", (1, 2), (1, 3)), ("d+d", (1, 2), (1, 2)), ("d+3He", (1, 2), (2, 3)),
             ("p+d", (1, 1), (1, 2)), ("p+6Li", (1, 1), (3, 6)), ("p+7Li", (1, 1), (3, 7)),
             ("p+11B", (1, 1), (5, 11)), ("4He+4He", (2, 4), (2, 4)), ("t+t", (1, 3), (1, 3))]
    for lab, (z1, a1), (z2, a2) in chans:
        mu_model = MP * a1 * a2 / (a1 + a2)  # m_e units; binding and n-p split omitted
        eg = 2 * mu_model * (pi * a * z1 * z2) ** 2
        m1 = a1 * u_kev + dm[(z1, a1)] - z1 * me_kev
        m2 = a2 * u_kev + dm[(z2, a2)] - z2 * me_kev
        eg_cmp = 2 * (m1 * m2 / (m1 + m2)) * (pi * z1 * z2 / codata_ai) ** 2
        gam.append({"channel": lab, "E_G_over_me": mp.nstr(eg, 20), "E_G_keV_via_CAL1": mp.nstr(eg * me_kev, 10),
                    "COMPARISON_E_G_keV_CODATA_AME": mp.nstr(eg_cmp, 10),
                    "rel_diff": mp.nstr(eg * me_kev / eg_cmp - 1, 4)})
        print(f"  Gamow {lab:8s} E_G/m_e {mp.nstr(eg, 12)}  = {mp.nstr(eg * me_kev, 8)} keV  (cmp {mp.nstr(eg_cmp, 8)})", flush=True)
    res["gamow"] = {"alpha_inv_form_B": mp.nstr(ai, 30), "q0": mp.nstr(q, 30), "channels": gam,
                    "note": "penetrability P = exp(-sqrt(E_G/E)) depends on E/E_G only; model mu uses A*m_p (binding, n-p split omitted, rel. error <~1e-3)"}
    res["wall_s"] = round(time.time() - t0)

    try:
        from witness_base import WitnessBuilder  # noqa: PLC0415
        wb = WitnessBuilder("fusion-bond-landscape-probe", engine="python", start_time=t0)
        wb.set_description("Fusion as a collision between Tait-confined bond graphs: bond-unit Q-values for 12 "
                           "fuel reactions, the A=4,5,6 collision landscape with formal mu, and Gamow energies "
                           "from the derived Form-B alpha. Measured values are comparison-only.")
        wb.add_parameter("dps", WORK_DPS)
        wb.add_parameter("mu_grid", ["0", "1/2", "1", "2", "3", "inf"])
        wb.add_data("result", res)
        print(f"witness -> {wb.save()}")
    except Exception as exc:  # noqa: BLE001
        OUT.write_text(json.dumps(res, indent=1))
        print(f"WitnessBuilder unavailable ({exc}); wrote {OUT}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
