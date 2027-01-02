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

def factorial(n: int) -> int:
    r = 1
    for i in range(2, n + 1):
        r *= i
    return r
from fractions import Fraction as Fr

import mpmath as mpm

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "one_valence_second_order"))
sys.path.insert(0, str(HERE.parent / "one_valence_route_z"))
import one_valence_second_order as so  # noqa: E402
from one_valence_route_z import C_coeff, CORE_Ne, L_LETTER, LEVELS as LEVELDIR, CODATA, mul  # noqa: E402
from qou_substrate.witness import q0_stamped  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402

mpm.mp.dps = 80
WITNESS = HERE / "sodium-like-second-order.witness.json"
LOG = so.LOG

_SPACE_CACHE = {}
_RMAT_CACHE = {}
_RPSEUDO_CACHE = {}
_GRAM_CACHE = {}
_INNER_CACHE = {}
_FACT_MPF = {}


def _get_space(l, hyd, N, rates):
    key = (l, tuple(hyd), N, tuple(rates))
    if key not in _SPACE_CACHE:
        _SPACE_CACHE[key] = so.Space(l, hyd, N, rates)
    return _SPACE_CACHE[key]


def _fact_mpf(p):
    if p not in _FACT_MPF:
        with mpm.workdps(max(100, mpm.mp.dps + 20)):
            _FACT_MPF[p] = mpm.mpf(factorial(p))
    return _FACT_MPF[p]


def _inner_mpf(k, g_terms):
    """Exact inner Slater potential terms for g_terms, converted once at guard precision."""
    key = (k, g_terms)
    if key in _INNER_CACHE:
        return _INNER_CACHE[key]
    acc = {}
    for c, m, b in g_terms:
        M = m + k
        pref = c * Fr(factorial(M)) / b ** (M + 1)
        k0 = (-(k + 1), Fr(0))
        acc[k0] = acc.get(k0, Fr(0)) + pref
        bp = Fr(1)
        for j in range(M + 1):
            kj = (j - (k + 1), b)
            acc[kj] = acc.get(kj, Fr(0)) - pref * bp / factorial(j)
            bp *= b
        Mp = m - k - 1
        assert Mp >= 0
        pref = c * Fr(factorial(Mp)) / b ** (Mp + 1)
        bp = Fr(1)
        for j in range(Mp + 1):
            kj = (j + k, b)
            acc[kj] = acc.get(kj, Fr(0)) + pref * bp / factorial(j)
            bp *= b
    with mpm.workdps(max(100, mpm.mp.dps + 20)):
        out = [(mpm.mpf(v.numerator) / v.denominator, p, mpm.mpf(a.numerator) / a.denominator)
               for (p, a), v in acc.items() if v != 0]
    _INNER_CACHE[key] = out
    return out


def _fast_rmat(k, A_key, A, i, B_key, B, j):
    key = (k, A_key, i, B_key, j)
    if key in _RMAT_CACHE:
        return _RMAT_CACHE[key]
    ti, ni = so.hyd_terms(*i)
    tj, nj = so.hyd_terms(*j)
    with mpm.workdps(max(100, mpm.mp.dps + 20)):
        f_list = []
        for fp in A.funcs:
            m_fp = mul(fp, ti)
            f_list.append([(mpm.mpf(c.numerator) / c.denominator, p, mpm.mpf(a.numerator) / a.denominator)
                           for c, p, a in m_fp])
        g_list = [_inner_mpf(k, tuple(sorted(mul(fq, tj)))) for fq in B.funcs]
        pow_cache = {}
        M = mpm.matrix(len(A.funcs), len(B.funcs))
        ninj = ni * nj
        for p_idx, fp_t in enumerate(f_list):
            Dp_ninj = A.D[p_idx] * ninj
            for q_idx, gq_t in enumerate(g_list):
                tot = mpm.mpf(0)
                for c1, p1, a1 in fp_t:
                    for c2, p2, a2 in gq_t:
                        pp = p1 + p2
                        aa = a1 + a2
                        pk = (pp, aa)
                        val = pow_cache.get(pk)
                        if val is None:
                            val = _fact_mpf(pp) / (aa ** (pp + 1))
                            pow_cache[pk] = val
                        tot += c1 * c2 * val
                M[p_idx, q_idx] = tot * Dp_ninj * B.D[q_idx]
    M_out = mpm.matrix(len(A.funcs), len(B.funcs))
    for p_idx in range(len(A.funcs)):
        for q_idx in range(len(B.funcs)):
            M_out[p_idx, q_idx] = +M[p_idx, q_idx]
    _RMAT_CACHE[key] = M_out
    return M_out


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
        self.space_keys = {}
        for l in range(LMAX + 1):
            hyd = [n for (n, ll) in self.core if ll == l]
            if val and val[1] == l:
                hyd.append(val[0])
            self.space_keys[l] = (l, tuple(hyd), N, tuple(rates))
            self.spaces[l] = _get_space(l, hyd, N, rates)
        self.cache = {}

    def virtuals(self, l, m, s):
        has_val = (self.val is not None and self.val[1] == l and m == 0 and s == "a")
        key = ("v_canon", l, has_val)
        if key in self.cache:
            return self.cache[key]
        sp = self.spaces[l]
        cols = [sp.pseudo_C[:, c] for c in range(sp.pseudo_C.cols)]
        es = list(sp.pseudo_e)
        for n in sp.hyd:
            occupied = (n, l) in self.core or (self.val == (n, l) and has_val)
            if not occupied:
                cols.append(sp.hyd_vec(n))
                es.append(mpm.mpf(-1) / (2 * n * n))
        C = mpm.matrix(len(sp.funcs), len(cols))
        for c, col in enumerate(cols):
            for r in range(len(sp.funcs)):
                C[r, c] = col[r]
        self.cache[key] = (C, es)
        return C, es

    def Rmat(self, k, la, i, lb, j):
        return _fast_rmat(k, self.space_keys[la], self.spaces[la], i, self.space_keys[lb], self.spaces[lb], j)

    def _rpseudo_by_key(self, rkey, Ca, Cb):
        if rkey not in _RPSEUDO_CACHE:
            k, A_key, _ha, i, B_key, _hb, j = rkey
            _RPSEUDO_CACHE[rkey] = Ca.T * _fast_rmat(k, A_key, self.spaces[A_key[0]], i, B_key, self.spaces[B_key[0]], j) * Cb
        return _RPSEUDO_CACHE[rkey]

    def _gram(self, k1, k2, ei, Ca, ea, Cb, eb):
        gkey = (k1, k2, ei) if k1 <= k2 else (k2, k1, ei)
        if gkey in _GRAM_CACHE:
            return _GRAM_CACHE[gkey]
        M1 = self._rpseudo_by_key(k1, Ca, Cb)
        M2 = M1 if k1 == k2 else self._rpseudo_by_key(k2, Ca, Cb)
        rows, cols = M1.rows, M1.cols
        tot = mpm.mpf(0)
        if k1 == k2:
            for p in range(rows):
                eip = ei - ea[p]
                for q in range(cols):
                    v = M1[p, q]
                    if v != 0:
                        tot += v * v / (eip - eb[q])
        else:
            for p in range(rows):
                eip = ei - ea[p]
                for q in range(cols):
                    v1 = M1[p, q]
                    v2 = M2[p, q]
                    if v1 != 0 and v2 != 0:
                        tot += v1 * v2 / (eip - eb[q])
        _GRAM_CACHE[gkey] = tot
        return tot

    def _pair_block_sum(self, oi, oj, la, lb):
        (i, mi, si), (j, mj, sj) = oi, oj
        ei = self.eps[oi] + self.eps[oj]
        spin_pairs = ((si, sj),) if si == sj else ((si, sj), (sj, si))
        m_tot = mi + mj
        A_key = self.space_keys[la]
        B_key = self.space_keys[lb]
        ma_lo = max(-la, m_tot - lb)
        ma_hi = min(la, m_tot + lb)
        kmax_d = max(la, lb, i[1], j[1]) * 2 + 2
        tot = mpm.mpf(0)
        for ma in range(ma_lo, ma_hi + 1):
            mb = m_tot - ma
            for sa, sb in spin_pairs:
                ha = (self.val is not None and self.val[1] == la and ma == 0 and sa == "a")
                hb = (self.val is not None and self.val[1] == lb and mb == 0 and sb == "a")
                Ca, ea = self.virtuals(la, ma, sa)
                Cb, eb = self.virtuals(lb, mb, sb)
                terms = {}
                if sa == si and sb == sj:
                    for k in range(kmax_d):
                        g = so.ck(k, la, ma, i[1], mi) * so.ck(k, j[1], mj, lb, mb)
                        if g != 0:
                            rk = (k, A_key, ha, i, B_key, hb, j)
                            terms[rk] = terms.get(rk, mpm.mpf(0)) + g
                if sa == sj and sb == si:
                    for k in range(kmax_d):
                        g = so.ck(k, la, ma, j[1], mj) * so.ck(k, i[1], mi, lb, mb)
                        if g != 0:
                            rk = (k, A_key, ha, j, B_key, hb, i)
                            terms[rk] = terms.get(rk, mpm.mpf(0)) - g
                items = [(rk, w) for rk, w in terms.items() if w != 0]
                if not items:
                    continue
                s_val = mpm.mpf(0)
                n_it = len(items)
                for a_idx in range(n_it):
                    rk1, w1 = items[a_idx]
                    s_val += w1 * w1 * self._gram(rk1, rk1, ei, Ca, ea, Cb, eb)
                    for b_idx in range(a_idx + 1, n_it):
                        rk2, w2 = items[b_idx]
                        s_val += 2 * w1 * w2 * self._gram(rk1, rk2, ei, Ca, ea, Cb, eb)
                tot += s_val / 2
        return tot

    def _singles_only(self):
        singles = mpm.mpf(0)
        occ = self.occ
        for oi in occ:
            (i, mi, si) = oi
            for la in range(self.LMAX + 1):
                for ma in range(-la, la + 1):
                    Ca, ea = self.virtuals(la, ma, si)
                    Fv = mpm.matrix(Ca.cols, 1)
                    hit = False
                    for oj in occ:
                        if oj == oi:
                            continue
                        f = self._single(la, ma, si, oi, oj)
                        if f is not None:
                            Fv += f
                            hit = True
                    if not hit:
                        continue
                    for p in range(Ca.cols):
                        if abs(Fv[p]) > mpm.mpf(10) ** -50:
                            den = self.eps[oi] - ea[p]
                            assert abs(den) > mpm.mpf(10) ** -30, "degenerate single"
                            singles += Fv[p] ** 2 / den
        return singles

    def E2(self):
        occ = self.occ
        byL = {}
        doubles_by_pair = {}
        for x in range(len(occ)):
            for y in range(x + 1, len(occ)):
                oi, oj = occ[x], occ[y]
                tot = mpm.mpf(0)
                for la in range(self.LMAX + 1):
                    for lb in range(la, self.LMAX + 1):
                        val_blk = self._pair_block_sum(oi, oj, la, lb)
                        if lb > la:
                            val_blk *= 2
                        byL[lb] = byL.get(lb, 0) + val_blk
                        tot += val_blk
                doubles_by_pair[f"{x}{y}"] = tot
        return byL, self._singles_only(), doubles_by_pair


def run(core, val, N, rates, L):
    S = CoreSystem(core, val, N, rates, L)
    byL, singles, _ = S.E2()
    trunc = sum(byL.values()) + singles
    tail = so.schwartz(byL, L)
    LOG(f"  core={core} val={val} N={N} L={L}: {mpm.nstr(trunc + tail, 12)}")
    return {"truncated": trunc, "extrapolated": trunc + tail}


def delta_run(core, val, N, rates, L):
    """Exact delta_E2 = E2(core + val) - E2(core) cancelling identical core-core (la != lv, lb != lv) blocks."""
    lv = val[1]
    S_c = CoreSystem(core, None, N, rates, L)
    S_v = CoreSystem(core, val, N, rates, L)
    d_byL = {k: mpm.mpf(0) for k in range(L + 1)}
    core_occ = S_c.occ
    val_orb = (val, 0, "a")
    for x in range(len(core_occ)):
        for y in range(x + 1, len(core_occ)):
            oi, oj = core_occ[x], core_occ[y]
            for la in range(L + 1):
                for lb in range(la, L + 1):
                    if la != lv and lb != lv:
                        continue
                    diff = S_v._pair_block_sum(oi, oj, la, lb) - S_c._pair_block_sum(oi, oj, la, lb)
                    if lb > la:
                        diff *= 2
                    d_byL[lb] += diff
    for oi in core_occ:
        for la in range(L + 1):
            for lb in range(la, L + 1):
                val_blk = S_v._pair_block_sum(oi, val_orb, la, lb)
                if lb > la:
                    val_blk *= 2
                d_byL[lb] += val_blk
    d_singles = S_v._singles_only() - S_c._singles_only()
    d_trunc = sum(d_byL.values()) + d_singles
    d_tail = so.schwartz(d_byL, L)
    d_extrap = d_trunc + d_tail
    LOG(f"  delta core={core} val={val} N={N} L={L}: {mpm.nstr(d_extrap, 15)}")
    return d_extrap


LEVELS = [(3, 0), (3, 1), (3, 2), (4, 0), (4, 1), (4, 2), (4, 3)]
SEQUENCE = [("Na I", "Na_I", 11), ("Mg II", "Mg_II", 12), ("Al III", "Al_III", 13),
            ("Si IV", "Si_IV", 14), ("P V", "P_V", 15), ("S VI", "S_VI", 16),
            ("Cl VII", "Cl_VII", 17), ("Ar VIII", "Ar_VIII", 18), ("K IX", "K_IX", 19),
            ("Ca X", "Ca_X", 20)]


def rates_for(n):
    return sorted({Fr(2), Fr(1, 2), Fr(1, n)}, reverse=True)


CACHE = pathlib.Path("/tmp/sodium_like_second_order_cache")


def job(args):
    """One (valence, rate set, setting) delta_E2 run, checkpointed to CACHE so
    that a stopped run resumes; the cache holds only this script's own outputs."""
    val, n, N, L = args
    CACHE.mkdir(exist_ok=True)
    f = CACHE / f"delta_{val}_{n}_{N}_{L}.json".replace(" ", "")
    if f.exists():
        return args, mpm.mpf(json.load(open(f))["delta_extrapolated"])
    x = delta_run(CORE_Ne, val, N, rates_for(n), L)
    atomic_write_json(f, {"delta_extrapolated": mpm.nstr(x, 60, strip_zeros=False)}, indent=None, ensure_ascii=True)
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


def _run_group(group):
    N, L, n = group
    _RMAT_CACHE.clear()
    _RPSEUDO_CACHE.clear()
    _GRAM_CACHE.clear()
    gjobs = [(v, n, N, L) for v in LEVELS if v[0] == n]
    return [job(args) for args in gjobs]


def main():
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
    groups = sorted({(N, L, v[0]) for v in LEVELS for (N, L) in settings})
    res = {}
    for grp in groups:
        for k, val_x in _run_group(grp):
            res[k] = val_x
    tab = {}
    for (val, n, N, L), x in res.items():
        tab.setdefault(val, {})[(N, L)] = x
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
    print(json.dumps(w, indent=1, default=_mpf_strict_json_default))
    if "--write" in sys.argv:
        atomic_write_json(WITNESS, q0_stamped(w, "independent", "atomic problem at classical coupling; the producer never reads q0"), indent=1, ensure_ascii=True)


if __name__ == "__main__":
    main()
