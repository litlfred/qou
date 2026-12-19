#!/usr/bin/env python3
"""Coulomb pair weights from the Hecke isospin trace (see PREREGISTRATION.md, committed 466438d80
before this file). Exact arithmetic (python-flint fmpq) for the structural checks at rational q;
arb balls at 192 bits for q0; mpmath for the lattice sum. AME2020 is the comparison boundary only.
"""
from __future__ import annotations

import itertools
import json
import sys
from math import comb
from pathlib import Path

import flint

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[2]
sys.path.insert(0, str(_ROOT / "computations" / "probes" / "coulomb_lattice_strand_sum"))
sys.path.insert(0, str(_ROOT / "computations" / "probes" / "coulomb_alpha_one_radius"))
sys.path.insert(0, str(_ROOT / "computations" / "probes" / "coulomb_site_sum_all_mirror"))
import lattice_strand_sum_probe as L  # noqa: E402
from site_sum_all_mirror_probe import measured  # noqa: E402
from codata_constants import _ame_binding_mev  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

P = L.P
mp = P.mp
PREC = 192  # residuals ~1e-54 at A = 11 (checked); 512 bits was too slow at A = 13


# ---------------------------------------------------------------- Hecke action on V_Z
def basis(A: int, nones: int):
    """Z-subsets as bitmasks (bit i set = site i in state |1>), sorted."""
    return [sum(1 << i for i in c) for c in itertools.combinations(range(A), nones)]


def rhat(A: int, m: int, B, idx, F):
    """Jimbo R-hat on sites (m, m+1): q on equal bits; |01> -> |10>, |10> -> |01> + h|10>.
    Here '01' means bit m = 0, bit m+1 = 1. Column convention M[new, old]."""
    q, h = F["q"], F["q"] - 1 / F["q"]
    n = len(B)
    M = F["mat"](n, n)
    for col, s in enumerate(B):
        a, b = (s >> m) & 1, (s >> (m + 1)) & 1
        if a == b:
            M[col, col] = q
        else:
            t = s ^ (1 << m) ^ (1 << (m + 1))
            row = idx[t]
            M[row, col] = 1
            if a == 1:  # |10> -> |01> + h|10>
                M[col, col] = h
    return M


def contents_sum(A: int, k: int, q):
    """sum over boxes of shape (A-k, k) of q^(2 content)."""
    return sum(q ** (2 * c) for c in range(A - k)) + sum(q ** (2 * c) for c in range(-1, k - 1))


def weights(A: int, nones: int, F):
    """Returns (W, R list, Pk): W[i][j] = tr(P n_i n_j)/tr(P) with n_i = |1><1| on site i."""
    B = basis(A, nones)
    idx = {s: i for i, s in enumerate(B)}
    n = len(B)
    R = [rhat(A, m, B, idx, F) for m in range(A - 1)]
    I = F["mat"](n, n)
    for i in range(n):
        I[i, i] = 1
    Lm, Zc = I, I
    for m in range(A - 1):
        Lm = R[m] * Lm * R[m]
        Zc = Zc + Lm
    kmax = min(nones, A - nones)
    q = F["q"]
    z = {kk: contents_sum(A, kk, q) for kk in range(kmax + 1)}
    if q == 1:  # JM sum degenerates; use the classical class sum of transpositions (eigenvalue: sum of contents)
        Zc = F["mat"](n, n)
        for col, s in enumerate(B):
            for i in range(A):
                for j in range(i + 1, A):
                    if ((s >> i) & 1) != ((s >> j) & 1):
                        Zc[idx[s ^ (1 << i) ^ (1 << j)], col] += 1
                    else:
                        Zc[col, col] += 1
        z = {kk: flint.fmpq(sum(range(A - kk)) + sum(range(-1, kk - 1))) for kk in range(kmax + 1)}
    Pk = I
    for kk in range(kmax):
        Pk = Pk * (Zc - z[kk] * I) * (1 / (z[kmax] - z[kk]))
    diag = [Pk[i, i] for i in range(n)]
    tr = sum(diag)
    W = [[0] * A for _ in range(A)]
    for i in range(A):
        for j in range(A):
            if i != j:
                W[i][j] = sum(diag[c] for c, s in enumerate(B) if (s >> i) & 1 and (s >> j) & 1) / tr
    return W, R, Pk, I


def F_exact(q):
    return {"q": flint.fmpq(q) if not isinstance(q, flint.fmpq) else q, "mat": flint.fmpq_mat}


def F_arb(q):
    return {"q": q, "mat": flint.arb_mat}


# ---------------------------------------------------------------- structural checks (exact)
def occupancy_pairs_exact(A, nones, q, label_one=True):
    """w_ij for 'proton' = |1> (label_one) or |0>; exact."""
    if label_one:
        W, _, _, _ = weights(A, nones, F_exact(q))
        return W
    # proton = |0>: Z protons means A - Z ones; <(1-n_i)(1-n_j)> = 1 - <n_i> - <n_j> + <n_i n_j>
    W, Rr, Pk, I = weights(A, A - nones, F_exact(q))
    B = basis(A, A - nones)
    diag = [Pk[i, i] for i in range(len(B))]
    tr = sum(diag)
    occ = [sum(diag[c] for c, s in enumerate(B) if (s >> i) & 1) / tr for i in range(A)]
    return [[(1 - occ[i] - occ[j] + W[i][j]) if i != j else 0 for j in range(A)] for i in range(A)]


def checks_exact():
    out = {}
    ok1 = ok2 = ok3 = ok4 = True
    for q in (flint.fmpq(11, 10), flint.fmpq(7, 5)):
        for A in (5, 7, 9):
            for Z in ((A - 1) // 2, (A + 1) // 2):
                W, R, Pk, I = weights(A, Z, F_exact(q))
                tot = sum(W[i][j] for i in range(A) for j in range(i + 1, A))
                ok1 &= tot == flint.fmpq(Z * (Z - 1), 2)
                ok4 &= Pk * Pk == Pk and all(Pk * r == r * Pk for r in R)
                Wm = occupancy_pairs_exact(A, Z, q, label_one=False)
                ok3 &= all(Wm[i][j] == W[A - 1 - i][A - 1 - j] for i in range(A) for j in range(A) if i != j)
    for A in (5, 7):
        Z = (A - 1) // 2
        W, *_ = weights(A, Z, F_exact(1))
        wbar = flint.fmpq(Z * (Z - 1), A * (A - 1))
        ok2 &= all(W[i][j] == wbar for i in range(A) for j in range(A) if i != j)
    out.update(C1_total_pair_weight=ok1, C2_q1_uniform=ok2, C3_label_swap_is_reversal=ok3,
               C4_central_idempotent=ok4)
    return out


# ---------------------------------------------------------------- q0 numbers
def to_mp(x):
    """Midpoint of an arb ball, for reporting only (the ball radius is the proved error)."""
    return mp.mpf(x.mid().str(60, radius=False))


def ab(x):
    """An mpf constant from the producer modules as an arb ball (60 digits)."""
    return flint.arb(mp.nstr(x, 60))


def V_arb(r, a, aq, hc):
    """The #12608 Yukawa-smeared Coulomb pair potential, in arb ball arithmetic."""
    return aq * hc / r * (1 - (-r / a).exp() * (1 + r / (2 * a)))


def main() -> int:
    flint.ctx.prec = PREC
    chk = checks_exact()
    print("exact checks:", chk)
    q0 = P.q_at(dps=P.WORK_DPS)
    qa = flint.arb(mp.nstr(q0, 120))
    hbar_c = (P.codata("Planck constant").value / (2 * mp.pi) * P.codata("speed of light in vacuum").value
              / (P.codata("elementary charge").value * mp.mpf("1e6"))) * mp.mpf("1e15")
    lam = hbar_c / P.ALPHA.M_PI_CHARGED_MEV
    aq = 1 / P.ALPHA.solve_form_b_alpha_inv(q0)
    d = mp.mpf(3) / 2 * lam
    a_half = lam / 2
    hc_a, aq_a, lam_a = ab(hbar_c), ab(aq), ab(lam)
    d_a, a_a = 3 * lam_a / 2, lam_a / 2
    rows = []
    c1_q0 = c4_q0 = True
    h1 = True
    for Z in range(2, 7):
        A = 2 * Z + 1
        if not (measured(Z, A) and measured(Z + 1, A)):
            continue
        pts = L.fcc_ball(A)
        Vij = [[None] * A for _ in range(A)]
        for i in range(A):
            for j in range(i + 1, A):
                s = sum((pts[i][k] - pts[j][k]) ** 2 for k in range(3))
                Vij[i][j] = V_arb(d_a * (flint.arb(s) / 2).sqrt(), a_a, aq_a, hc_a)
        S = sum(Vij[i][j] for i in range(A) for j in range(i + 1, A))
        E = {}
        dev = {}
        for zz in (Z, Z + 1):
            W, R, Pk, I = weights(A, zz, F_arb(qa))
            tot = sum(W[i][j] for i in range(A) for j in range(i + 1, A))
            c1_q0 &= abs(to_mp(tot) - mp.mpf(zz * (zz - 1)) / 2) < mp.mpf("1e-40")
            res = max(abs(to_mp(x)) for x in (Pk * R[0] - R[0] * Pk).entries())
            c4_q0 &= res < mp.mpf("1e-40")
            wbar = mp.mpf(zz * (zz - 1)) / (A * (A - 1))
            dev[zz] = max(abs(to_mp(W[i][j]) / wbar - 1) for i in range(A) for j in range(A) if i != j) if zz > 1 else mp.mpf(0)
            E[("H+", zz)] = to_mp(sum(W[i][j] * Vij[i][j] for i in range(A) for j in range(i + 1, A)))
            E[("U", zz)] = to_mp(flint.arb(zz * (zz - 1)) / (A * (A - 1)) * S)
            # H-: proton = |0>; by C3 (exact) this is H+ with the strand order reversed
            E[("H-", zz)] = to_mp(sum(W[A - 1 - i][A - 1 - j] * Vij[i][j] for i in range(A) for j in range(i + 1, A)))
        h1 &= dev[Z + 1] > mp.mpf("1e-3")
        split = mp.mpf(_ame_binding_mev(Z, A)) - mp.mpf(_ame_binding_mev(Z + 1, A))
        pred = {k: E[(k, Z + 1)] - E[(k, Z)] for k in ("U", "H+", "H-")}
        rows.append({"A": A, "Z": Z, "split": split, "pred": pred,
                     "err": {k: v / split - 1 for k, v in pred.items()},
                     "maxdev": {zz: dev[zz] for zz in (Z, Z + 1)}})
        print(f"A={A:>2} split={mp.nstr(split, 6)}  " + "  ".join(
            f"{k}: {mp.nstr(pred[k], 6)} ({mp.nstr(100 * (pred[k] / split - 1), 3)}%)" for k in pred)
            + f"  maxdev(Z+1)={mp.nstr(dev[Z + 1], 3)}", flush=True)

    def med(v):
        s = sorted(v)
        n = len(s)
        return s[n // 2] if n % 2 else (s[n // 2 - 1] + s[n // 2]) / 2
    main_rows = [r for r in rows if r["A"] >= 7]
    m = {k: med([abs(r["err"][k]) for r in main_rows]) for k in ("U", "H+", "H-")}
    by = {r["A"]: r for r in rows}
    h2 = m["H+"] < m["U"] and all(abs(by[a]["err"]["H+"]) < abs(by[a]["err"]["U"]) for a in (9, 11) if a in by)
    corr = [abs(r["pred"]["H+"] / r["pred"]["U"] - 1) for r in rows]
    h3 = all(corr[i + 1] < corr[i] for i in range(len(corr) - 1))
    checks = dict(chk, C1_q0=c1_q0, C4_q0=c4_q0, H1_nonuniform=h1, H2_Hplus_improves=h2,
                  H3_correction_decreases=h3)
    print("median |err| A>=7:", {k: mp.nstr(100 * v, 4) for k, v in m.items()})
    print("relative correction |H+/U - 1| by A:", [mp.nstr(c, 4) for c in corr])
    print(json.dumps({k: bool(v) for k, v in checks.items()}, indent=1, default=_mpf_strict_json_default))
    out = {"id": "coulomb-hecke-isospin-trace", "prereg": "PREREGISTRATION.md", "q0_anchor": "proton",
           "d_fm": mp.nstr(d, 30), "a_fm": mp.nstr(a_half, 30),
           "rows": [{"A": r["A"], "Z_light": r["Z"], "ame_split_mev": mp.nstr(r["split"], 15),
                     "pred_mev": {k: mp.nstr(v, 20) for k, v in r["pred"].items()},
                     "err": {k: mp.nstr(v, 10) for k, v in r["err"].items()},
                     "max_rel_dev_w": {str(k): mp.nstr(v, 10) for k, v in r["maxdev"].items()}} for r in rows],
           "median_abs_err_A7plus": {k: mp.nstr(v, 10) for k, v in m.items()},
           "checks": {k: bool(v) for k, v in checks.items()}}
    (_HERE / "witness.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
