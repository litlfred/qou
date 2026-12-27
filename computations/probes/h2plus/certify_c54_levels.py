#!/usr/bin/env python3
"""C5.4c of the certified H2+ chain (issue 14736): proved bounds on the CORRECTED rovibrational levels.

The model (the effective Hamiltonian of the exploratory probes, preregistered there):
  H_w = -(d/dR) c(R) (d/dR) + U(R) + dU(R) + N(N+1) c_perp(R) / R^2,
  c = 1/(2mu) - W_par/mu^2,  c_perp = 1/(2mu) - W_perp/(mu^2 R^2),  dU = E_ad + E_MV + E_D,
with the corrections switched on over the C3 window [3/5, 61/10] (outside it H_w is the BO operator;
the vibrational states v <= 2 have negligible weight there, but that statement is not certified).
Until 2026-12-20 the window started at R = 1: below it the one-shot cell gap certificate of C5.4b did
not close. The cause was the radial weight e^{-b t} with b tied to p0, which is too slow at small R;
with b up to 2 the certificate closes on [3/5, 1] too.
Inputs, all proved: the C2 envelope U_lo <= U <= U_hi, and per C2 grid cell the C5.4b enclosures of dU,
W_par and W_perp/R^2 (c54/cell-*.jsonl, certify_c54_cell.py).

Upper bounds: min-max with the form of H_w bounded above on each cell (c <= 1/(2mu) - W_par,lo/mu^2,
dU <= dU_hi, U <= U_hi, rotational coefficient <= its upper bound): the C3 Ritz space and exact
Sylvester inertia, with the cell-wise coefficients integrated exactly.
Lower bounds: H_w >= H' = -(c~ chi')' + U_lo + dU_lo + N(N+1) c_perp,lo / R^2 with c~ a polynomial
minorant of c on the window (so H' chi is in L^2 for the C1 trial and Kato-Temple applies), and
H' >= c_min (-d^2) + M' with the C3 Morse potential re-scaled to mass 1/(2 c_min) (D' = L^2 a^2 c_min
<= D, so M' <= M <= U~ off the window; on the window M' <= U_lo + dU_lo is checked cell by cell).
"""
from __future__ import annotations

import bisect
import json
import sys
import time
from fractions import Fraction as F
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import certify_c3_levels as C3  # noqa: E402
import certify_c3_lower as C3L  # noqa: E402
import certify_c2_envelope as ENV  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

MU = C3.MU
OUT = HERE / "c54"
SHIFT = {0: ["-0.5971", "-0.5872", "-0.5778"], 1: ["-0.5969", "-0.5869", "-0.5775"], 2: ["-0.5963", "-0.5864", "-0.5770"]}


# ---------------------------------------------------------------- correction data per C2 grid cell
def load_corr():
    rows = []
    for f in sorted(OUT.glob("cell-*.jsonl")):
        for line in f.read_text().splitlines():
            if line.strip():
                d = json.loads(line)
                rows.append((F(d["R0"]), F(d["R1"]), tuple(F(x) for x in d["dU"]), tuple(F(x) for x in d["W_par"]),
                             tuple(F(x) for x in d["W_perp_R2"])))
    rows.sort()
    return rows


CORR_LO = F(3, 5)                   # corrections switched on over [CORR_LO, 61/10], the whole C3 window


def lookup(rows, keys, R0, R1):
    if R1 <= CORR_LO:
        z = (F(0), F(0))
        return (R0, R1, z, z, z)
    i = bisect.bisect_right(keys, R0) - 1
    r = rows[i]
    assert r[0] <= R0 and R1 <= r[1], ("no correction data for", R0, R1)
    return r


def moments(t0, t1, deg):
    return [(t1 ** (k + 1) - t0 ** (k + 1)) / (k + 1) for k in range(deg + 1)]


# ---------------------------------------------------------------- upper bounds
def assemble_corr(cells, N, rows, which):
    keys = [r[0] for r in rows]
    loc = C3.local_basis()
    nel = int((C3.B_ - C3.A_) / C3.HE)
    nb = len(loc)
    idx, k = {}, 0
    for e in range(nel + 1):
        idx[("v", e)], idx[("s", e)] = k, k + 1
        k += 2
        if e < nel:
            for j in range(nb - 4):
                idx[("b", e, j)] = k
                k += 1
    fixed = {idx[("v", 0)], idx[("s", 0)], idx[("v", nel)], idx[("s", nel)]}
    keep = [i for i in range(k) if i not in fixed]
    ren = {g: n for n, g in enumerate(keep)}
    H = [dict() for _ in keep]
    S = [dict() for _ in keep]
    emap = []
    ci = 0
    NN = F(N * (N + 1))
    for e in range(nel):
        e0, h = C3.A_ + e * C3.HE, C3.HE
        funcs = [C3.pscale(loc[0], 1), C3.pscale(loc[1], h), C3.pscale(loc[2], 1), C3.pscale(loc[3], h)] + loc[4:]
        gids = [idx[("v", e)], idx[("s", e)], idx[("v", e + 1)], idx[("s", e + 1)]] + [idx[("b", e, j)] for j in range(nb - 4)]
        Rt = [e0, h]
        R2 = C3.pmul(Rt, Rt)
        chi = [C3.pmul(R2, f) for f in funcs]
        dchi = [C3.pscale(C3.pder(c), 1 / h) for c in chi]
        deg = 2 * (len(funcs[-1]) - 1) + 8
        Wm, Km, Rm = [F(0)] * (deg + 1), [F(0)] * (deg + 1), [F(0)] * (deg + 1)
        while ci < len(cells) and cells[ci][1] <= e0 + h:
            R0, R1, Ac, Bc = cells[ci]
            _, _, dU, Wp, Wq = lookup(rows, keys, R0, R1)
            if which == "hi":
                d, c, rc = dU[1], 1 / (2 * MU) - Wp[0] / MU ** 2, NN * (1 / (2 * MU) - Wq[0] / MU ** 2)
            else:
                d, c, rc = dU[0], 1 / (2 * MU) - Wp[1] / MU ** 2, NN * (1 / (2 * MU) - Wq[1] / MU ** 2)
            t0, t1 = (R0 - e0) / h, (R1 - e0) / h
            lin = C3.padd(C3.padd([Ac], C3.pscale(Rt, Bc + 1)), C3.pscale(R2, d))    # A + (B+1) R + dU R^2
            mo = moments(t0, t1, deg + 2)
            for kk in range(deg + 1):
                Wm[kk] += h * sum(cc * mo[kk + i] for i, cc in enumerate(lin))
                Km[kk] += h * c * mo[kk]
                Rm[kk] += h * rc * mo[kk]
            ci += 1
        emap.append((e0, funcs, [None if g in fixed else ren[g] for g in gids]))
        for a in range(len(funcs)):
            for b in range(a, len(funcs)):
                ga, gb = gids[a], gids[b]
                if ga in fixed or gb in fixed:
                    continue
                ff = C3.pmul(funcs[a], funcs[b])
                s = h * C3.pint01(C3.pmul(C3.pmul(R2, R2), ff))
                t = sum(cc * Km[i] for i, cc in enumerate(C3.pmul(dchi[a], dchi[b])) if cc)
                r2ff = C3.pmul(R2, ff)
                v = sum(cc * Wm[i] for i, cc in enumerate(r2ff) if cc)
                r = sum(cc * Rm[i] for i, cc in enumerate(r2ff) if cc)
                i, j = sorted((ren[ga], ren[gb]))
                H[i][j] = H[i].get(j, 0) + t + v + r
                S[i][j] = S[i].get(j, 0) + s
    return H, S, len(keep), emap


def qform(M, x):
    s = F(0)
    for i, row in enumerate(M):
        for j, v in row.items():
            s += v * x[i] * x[j] * (1 if i == j else 2)
    return s


def upper(N, rows):
    cells = C3.envelope("hi")
    H, S, n, _ = assemble_corr(cells, N, rows, "hi")
    ups = []
    for k, sh in enumerate(SHIFT[N]):
        x = C3L.inverse_iteration(H, S, n, F(sh))
        rq = qform(H, x) / qform(S, x)
        for marg in (F(1, 10 ** 13), F(1, 10 ** 11), F(1, 10 ** 9)):
            E = C3L.rup(rq + marg)
            c = C3.negatives(H, S, n, E)
            if c is not None and c >= k + 1:
                ups.append(E)
                break
        else:
            raise AssertionError(("no upper certificate", N, k))
    return ups


# ---------------------------------------------------------------- lower bounds
def mass_minorant(rows):
    """Polynomial w~(R) >= W_par,hi on every window cell, and w~ >= 0 on the window: c~ = 1/(2mu) - w~/mu^2."""
    pts = [((r[0] + r[1]) / 2, r[3][1]) for r in rows]
    nodes = [CORR_LO + (C3.B_ - CORR_LO) * F(k, 6) for k in range(7)]
    vals = []
    for x in nodes:
        near = [w for (m, w) in pts if abs(m - x) <= F(1, 10)]
        vals.append(max(near))
    # interpolating polynomial in R (exact), then lift by the largest violation over the cells
    coef = [F(0)] * len(nodes)
    for i, xi in enumerate(nodes):
        basis, den = [F(1)], F(1)
        for j, xj in enumerate(nodes):
            if j != i:
                basis = C3.padd([F(0)] + basis, C3.pscale(basis, -xj))
                den *= xi - xj
        coef = C3.padd(coef, C3.pscale(basis, vals[i] / den))
    viol = F(0)
    for r in rows:
        lo_w = poly_range(coef, r[0], r[1])[0]
        viol = max(viol, r[3][1] - lo_w)
    coef[0] += viol
    rng = poly_range(coef, C3.A_, C3.B_, pieces=200)
    if rng[0] < 0:                                   # c~ <= 1/(2mu) also where the corrections are off
        coef[0] -= rng[0]
        rng = poly_range(coef, C3.A_, C3.B_, pieces=200)
    assert rng[0] >= 0
    return coef, rng[1]


def poly_range(c, x0, x1, pieces=1):
    lo = hi = None
    for p in range(pieces):
        a = x0 + (x1 - x0) * F(p, pieces)
        b = x0 + (x1 - x0) * F(p + 1, pieces)
        m, r = (a + b) / 2, (b - a) / 2
        # Taylor coefficients at m
        n = len(c)
        d = [sum(c[k] * F(C3L_binom(k, j)) * m ** (k - j) for k in range(j, n)) for j in range(n)]
        rad = sum(abs(d[j]) * r ** j for j in range(1, n))
        lo = d[0] - rad if lo is None else min(lo, d[0] - rad)
        hi = d[0] + rad if hi is None else max(hi, d[0] + rad)
    return lo, hi


def C3L_binom(n, k):
    out = 1
    for i in range(k):
        out = out * (n - i) // (i + 1)
    return out


def compose(coef, e0, h):
    """coef(e0 + h t) as a polynomial in t."""
    out, powt = [F(0)], [F(1)]
    for c in coef:
        out = C3.padd(out, C3.pscale(powt, c))
        powt = C3.pmul(powt, [e0, h])
    return out


def temple_corr(cells, emap, vec, N, rows, wcoef):
    keys = [r[0] for r in rows]
    NN = F(N * (N + 1))
    nrm = num = sq = F(0)
    ci = 0
    for e0, funcs, red in emap:
        h = C3.HE
        phi = [F(0)]
        for f, r in zip(funcs, red):
            if r is not None and vec[r]:
                phi = C3.padd(phi, C3.pscale(f, vec[r]))
        Rt = [e0, h]
        R2 = C3.pmul(Rt, Rt)
        chi = C3.pmul(R2, phi)
        d1 = C3.pscale(C3.pder(chi), 1 / h)
        d2 = C3.pscale(C3.pder(C3.pder(chi)), 1 / (h * h))
        ct = C3.padd([1 / (2 * MU)], C3.pscale(compose(wcoef, e0, h), -1 / MU ** 2))      # c~ in t
        dct = C3.pscale(C3.pder(ct), 1 / h)
        g = C3.padd(C3.padd(C3.pscale(C3.pmul(ct, d2), -1), C3.pscale(C3.pmul(dct, d1), -1)), C3.pmul(Rt, phi))
        Rphi = C3.pmul(Rt, phi)
        fs = {"g": g, "p": phi, "r": Rphi, "c": chi}
        names = list(fs)
        anti = {}
        for i, x in enumerate(names):
            for y in names[i:]:
                anti[x + y] = C3L.antider(C3.pmul(fs[x], fs[y]))
        while ci < len(cells) and cells[ci][1] <= e0 + h:
            R0, R1, A, B = cells[ci]
            _, _, dU, _, Wq = lookup(rows, keys, R0, R1)
            d = dU[0]
            ap = A + NN * (1 / (2 * MU) - Wq[1] / MU ** 2)
            t0, t1 = (R0 - e0) / h, (R1 - e0) / h
            I = {kk: h * (C3L.peval(v, t1) - C3L.peval(v, t0)) for kk, v in anti.items()}
            co = {"g": F(1), "p": ap, "r": B, "c": d}                      # H' chi = g + a' phi + B R phi + d chi
            nrm += I["cc"]
            num += sum(co[x] * I[("c" + x) if ("c" + x) in I else (x + "c")] for x in names)
            for i, x in enumerate(names):
                for y in names[i:]:
                    sq += co[x] * co[y] * I[x + y] * (1 if x == y else 2)
            ci += 1
    return nrm, num, sq


def check_morse_corr(rows, c_min):
    """M' <= U_lo + dU_lo on the window cells (M' <= M <= U~ elsewhere, by the C3 check)."""
    ok0, _, _, _ = C3L.check_morse()
    Dp = C3L.M_L ** 2 * C3L.M_A ** 2 * c_min
    assert Dp <= C3L.M_D
    keys = [r[0] for r in rows]
    worst = None

    def mh(R):
        zl, zh = C3L.exp_bounds(-C3L.M_A * (R - C3L.M_RE))
        return C3L.M_C + Dp * max((1 - zl) ** 2, (1 - zh) ** 2)
    for R0, R1, (A, B), _ in ENV.cells(ENV.load()):
        if R0 < C3.A_ or R1 > C3.B_:
            continue
        dU = lookup(rows, keys, R0, R1)[2]
        g = C3L.qmin(A, B + 1, 1 / R1, 1 / R0) + dU[0] - max(mh(R0), mh(R1))
        worst = g if worst is None else min(worst, g)
    levels = [C3L.M_C + C3L.M_A ** 2 * c_min * (2 * C3L.M_L * (k + F(1, 2)) - (k + F(1, 2)) ** 2) for k in range(5)]
    return ok0 and worst > 0, worst, levels


def lower(N, rows, ups, wcoef, levels):
    cells = C3.envelope("lo")
    H, S, n, emap = assemble_corr(cells, N, rows, "lo")
    out = []
    for k, sh in enumerate(SHIFT[N]):
        x = C3L.inverse_iteration(H, S, n, F(sh))
        nrm, num, sq = temple_corr(cells, emap, x, N, rows, wcoef)
        eta = num / nrm
        var = sq / nrm - eta * eta
        assert var >= 0
        beta = levels[k + 1]
        s = C3L.sqrt_up(var)
        assert eta + s < beta, (N, k, "beta")
        if k:
            assert ups[k - 1] < eta - s, (N, k, "alpha")
        out.append({"lo": C3L.rdown(eta - var / (beta - eta)), "var": var})
    return out


def certify_N(N):
    rows = load_corr()
    wcoef, wmax = mass_minorant(rows)
    c_min = 1 / (2 * MU) - wmax / MU ** 2
    ok, worst, levels = check_morse_corr(rows, c_min)
    assert ok, ("morse", worst)
    ups = upper(N, rows)
    lows = lower(N, rows, ups, wcoef, levels)
    for lo, up in zip(lows, ups):
        assert lo["lo"] <= up
    return {"up": [f"{u.numerator}/{u.denominator}" for u in ups],
            "lo": [f"{x['lo'].numerator}/{x['lo'].denominator}" for x in lows],
            "var": [mp.nstr(mp.mpf(x["var"].numerator) / x["var"].denominator, 5) for x in lows],
            "morse_margin": mp.nstr(mp.mpf(worst.numerator) / worst.denominator, 4)}


if __name__ == "__main__":
    sys.set_int_max_str_digits(0)
    t0 = time.time()
    N = int(sys.argv[1])
    row = certify_N(N)
    row["seconds"] = int(time.time() - t0)
    print(json.dumps(row, default=_mpf_strict_json_default))
