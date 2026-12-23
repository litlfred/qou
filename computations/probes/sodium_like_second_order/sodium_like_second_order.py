#!/usr/bin/env python3
"""Second-order 1/Z term for one valence electron over the closed 1s2 2s2 2p6 core.

Preregistration: PREREGISTRATION.md beside this file (committed before this script).

Same method as ../one_valence_second_order (validated there against the
published Li 2s term): Rayleigh-Schrodinger second order on the reference
determinant |core, nl0 alpha> with the Z = 1 hydrogenic H0, singles and
doubles, exact rational integrals, mpmath 80 dps, Schwartz tail. This file
only generalises the occupied set to a ten-electron core.

Usage: python3 sodium_like_second_order.py [--write] [--quick] [--regress]
"""
import csv, json, pathlib, re, sys
from fractions import Fraction as Fr

import mpmath as mpm

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "one_valence_second_order"))
sys.path.insert(0, str(HERE.parent / "one_valence_route_z"))
import one_valence_second_order as so  # noqa: E402
from one_valence_route_z import C_coeff, CORE_Ne, L_LETTER, LEVELS as LEVELDIR, CODATA  # noqa: E402
from qou_substrate.witness import q0_stamped  # noqa: E402

mpm.mp.dps = 80
WITNESS = HERE / "sodium-like-second-order.witness.json"
LOG = so.LOG


class CoreSystem(so.System):
    """so.System with an arbitrary closed core of (n, l) shells."""

    def __init__(self, core, val, N, rates, LMAX):
        self.core, self.val, self.LMAX = list(core), val, LMAX
        occ = []
        for (n, l) in self.core:
            for m in range(-l, l + 1):
                occ += [((n, l), m, "a"), ((n, l), m, "b")]
        if val:
            occ.append((val, 0, "a"))
        self.occ = occ
        self.eps = {o: mpm.mpf(-1) / (2 * o[0][0] ** 2) for o in occ}
        self.spaces = {}
        for l in range(LMAX + 1):
            hyd = [n for (n, ll) in self.core if ll == l]
            if val and val[1] == l:
                hyd.append(val[0])
            self.spaces[l] = so.Space(l, hyd, N, rates)
        self.cache = {}

    def virtuals(self, l, m, s):
        key = ("v", l, m, s)
        if key in self.cache:
            return self.cache[key]
        sp = self.spaces[l]
        cols = [sp.pseudo_C[:, c] for c in range(sp.pseudo_C.cols)]
        es = list(sp.pseudo_e)
        for n in sp.hyd:
            occupied = (n, l) in self.core or (self.val == (n, l) and m == 0 and s == "a")
            if not occupied:
                cols.append(sp.hyd_vec(n))
                es.append(mpm.mpf(-1) / (2 * n * n))
        C = mpm.matrix(len(sp.funcs), len(cols))
        for c, col in enumerate(cols):
            for r in range(len(sp.funcs)):
                C[r, c] = col[r]
        self.cache[key] = (C, es)
        return C, es


def run(core, val, N, rates, L):
    S = CoreSystem(core, val, N, rates, L)
    byL, singles, _ = S.E2()
    trunc = sum(byL.values()) + singles
    tail = so.schwartz(byL, L)
    LOG(f"  core={core} val={val} N={N} L={L}: {mpm.nstr(trunc + tail, 12)}")
    return {"truncated": trunc, "extrapolated": trunc + tail}


LEVELS = [(3, 0), (3, 1), (3, 2), (4, 0), (4, 1), (4, 2), (4, 3)]
SEQUENCE = [("Na I", "Na_I", 11), ("Mg II", "Mg_II", 12), ("Al III", "Al_III", 13),
            ("Si IV", "Si_IV", 14), ("P V", "P_V", 15), ("S VI", "S_VI", 16),
            ("Cl VII", "Cl_VII", 17), ("Ar VIII", "Ar_VIII", 18), ("K IX", "K_IX", 19),
            ("Ca X", "Ca_X", 20)]


def rates_for(n):
    return sorted({Fr(2), Fr(1, 2), Fr(1, n)}, reverse=True)


CACHE = pathlib.Path("/tmp/sodium_like_second_order_cache")


def job(args):
    """One (valence or bare core, rate set, setting) run, checkpointed to CACHE so
    that a stopped run resumes; the cache holds only this script's own outputs."""
    val, n, N, L = args
    CACHE.mkdir(exist_ok=True)
    f = CACHE / f"{val}_{n}_{N}_{L}.json".replace(" ", "")
    if f.exists():
        return args, mpm.mpf(json.load(open(f))["extrapolated"])
    x = run(CORE_Ne, val, N, rates_for(n), L)["extrapolated"]
    json.dump({"extrapolated": mpm.nstr(x, 60, strip_zeros=False)}, open(f, "w"))
    return args, x


def observed(stem, tag="2p6"):
    """(limit, {(n,l): (2J+1)-weighted centroid}) in cm^-1, comparison only."""
    rows = list(csv.reader(open(LEVELDIR / f"{stem}.csv")))[1:]
    clean = lambda x: x.replace('"', "").replace("=", "").strip()  # noqa: E731
    limit, acc = None, {}
    pat = re.compile(re.escape(tag) + r"\.(\d+)([spdfghi])$")
    for r in rows:
        if len(r) < 5:
            continue
        conf, term, J, lev = clean(r[0]), clean(r[1]), clean(r[2]), clean(r[4])
        num = re.sub(r"[^0-9.]", "", lev)
        if term == "Limit":
            if limit is None:
                limit = mpm.mpf(num)
            continue
        m = pat.match(conf)
        if not m or not num or not re.fullmatch(r"\d+(/2)?", J):
            continue
        nl = (int(m.group(1)), L_LETTER.index(m.group(2)))
        w = 2 * Fr(J) + 1
        s, ws = acc.get(nl, (mpm.mpf(0), 0))
        acc[nl] = (s + so.to_mpf(w) * mpm.mpf(num), ws + w)
    return limit, {k: s / so.to_mpf(w) for k, (s, w) in acc.items()}


def main():
    from multiprocessing import Pool
    s = so.s
    if "--regress" in sys.argv:  # the generalised class must reproduce the Li 2s term
        c = run([(1, 0)], None, 10, so.rates_for(2), 4)
        v = run([(1, 0)], (2, 0), 10, so.rates_for(2), 4)
        ref_c = so.run(None, 10, so.rates_for(2), 4)
        ref_v = so.run((2, 0), 10, so.rates_for(2), 4)
        print("regress", mpm.nstr(v["extrapolated"] - c["extrapolated"], 20),
              mpm.nstr(ref_v["extrapolated"] - ref_c["extrapolated"], 20))
        return
    settings = [(8, 4), (10, 5)] if "--quick" in sys.argv else [(10, 5), (12, 6)]
    # the bare core depends only on the rate set (fixed by n) and the setting
    jobs = sorted({(None, v[0], N, L) for v in LEVELS for (N, L) in settings}, key=str)
    jobs += [(v, v[0], N, L) for v in LEVELS for (N, L) in settings]
    with Pool(4) as pool:
        res = dict(pool.imap_unordered(job, jobs))
    tab = {}
    for (val, n, N, L), x in res.items():
        if val is not None:
            tab.setdefault(val, {})[(N, L)] = x - res[(None, n, N, L)]
    w = {
        "preregistration": "computations/probes/sodium_like_second_order/PREREGISTRATION.md",
        "measured_inputs_in_model": "none",
        "method": "as computations/probes/one_valence_second_order, core 1s2 2s2 2p6",
        "settings": [{"N_per_rate": N, "LMAX": L} for N, L in settings],
        "delta_E2": {},
        "comparison": [],
    }
    for val in LEVELS:
        a, b = (tab[val][st] for st in settings)
        w["delta_E2"][f"{val[0]}{L_LETTER[val[1]]}"] = {"value": s(b), "other_setting": s(a),
                                                       "spread": s(abs(b - a), 3)}
    hartree_cm = mpm.mpf(json.load(open(CODATA))["hartree-inverse-meter-relationship"]["value"]) / 100
    for name, stem, Z in SEQUENCE:
        limit, obs = observed(stem)
        rows = []
        for val in LEVELS:
            if val not in obs:
                continue
            n, l = val
            ip1 = -so.to_mpf(Fr(-Z * Z, 2 * n * n) + Z * C_coeff(CORE_Ne, val))
            ip2 = ip1 - mpm.mpf(w["delta_E2"][f"{n}{L_LETTER[l]}"]["value"])
            ipo = (limit - obs[val]) / hartree_cm
            zion = Z - 10
            row = {"level": f"{n}{L_LETTER[l]}", "IP_obs": s(ipo, 10),
                   "IP_first_order": s(ip1, 10), "IP_second_order": s(ip2, 10),
                   "rel_error_first_pct": s(100 * (ip1 - ipo) / ipo, 5),
                   "rel_error_second_pct": s(100 * (ip2 - ipo) / ipo, 5),
                   "Z_times_residual": s(Z * (ipo - ip2), 6),
                   "delta_obs": s(n - zion / mpm.sqrt(2 * ipo), 5)}
            row["delta_second_order"] = s(n - zion / mpm.sqrt(2 * ip2), 5) if ip2 > 0 else "unbound"
            rows.append(row)
        w["comparison"].append({"spectrum": name, "Z": Z, "levels": rows})
    print(json.dumps(w, indent=1))
    if "--write" in sys.argv:
        WITNESS.write_text(json.dumps(q0_stamped(w, "independent", "atomic problem at classical coupling; the producer never reads q0"), indent=1) + "\n")


if __name__ == "__main__":
    main()
