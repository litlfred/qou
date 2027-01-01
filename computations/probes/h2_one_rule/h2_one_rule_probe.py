#!/usr/bin/env python3
"""h2_one_rule_probe.py — H2 under the one rule: γγ bonds, reading 3 at every level.

Bean `qou-a1hh`, PR #7741. Recipe: `preregistration.md` in this directory (committed 4ff6d8d594d before this file).

Cell: no p–e letter, no junction letter (neither is a γγ word). Bond K ∈ {none, V, V², V³}, V = σ_sσ_{s+1}⁻¹, s = 4, 5;
knot requirement dropped. Reading 3 is checked at every level m = 3..12 by closing strands from the top with the
convention-D Markov trace:

    χ_μ(E_{n→m} W) = Σ_λ (y_λ / y_μ) Σ_{T : T|₁..ₘ has shape μ} W_TT,     y_λ = [λ₁−λ₂+1]_q / [2]_qⁿ.

Trace drop tr(xK) < tr(x) is reported as a column, not used to select (owner decision B pending).
mpmath 40 dps throughout; no float. Nothing fitted, selected against data, or wired.

-- Ref: [manuscript] prop:ilp-covalent-bond; bean qou-a1hh; bean qou-ales; computations/probes/gg_ntower
"""
from __future__ import annotations

import sys
import time
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
sys.path.insert(0, str(HERE.parent.parent))
import knot_convoluted_tensor_h2_probe as kct  # noqa: E402
cf, mjw = kct.cf, kct.mjw
from qou_substrate.witness import WitnessBuilder  # noqa: E402

with mp.workdps(max(70, mp.mp.dps)):
    Q, H, ZD = cf.Q, cf.H, cf.Z_D
    ONE, ZERO = mp.mpf(1), mp.mpf(0)
    TOL = mp.mpf("1e-25")

try:
    import flint as _flint
    _HAS_FLINT = hasattr(_flint, "arb") and hasattr(_flint, "arb_mat")
except Exception:
    _flint = None
    _HAS_FLINT = False

N = 12
T0 = time.time()


def log(msg):
    print(f"[{time.time() - T0:7.1f}s] {msg}", flush=True)


def qint(m):
    return (Q ** m - Q ** (-m)) / (Q - 1 / Q)


def y(lam):
    lam = tuple(lam) + (0,) * (2 - len(lam))
    return qint(lam[0] - lam[1] + 1) / qint(2) ** (lam[0] + lam[1])


def two_row(n):
    return [tuple(l) for l in mjw.two_row(n)]


_ROWS: dict = {}


def tableau_rows(shape):
    """For each SYT (same order as cf.sigmas), the row (0/1) of entries 1..n."""
    key = tuple(shape)
    if key not in _ROWS:
        syts, _ = cf.standard_young_tableaux(list(shape))
        cells = cf.young_cells(list(shape))
        n = sum(shape)
        _ROWS[key] = [[cells[t[e]][0] for e in range(1, n + 1)] for t in syts]
    return _ROWS[key]


def restricted(rows, m):
    r1 = sum(rows[:m])
    return (m - r1, r1) if r1 else (m,)


def level_chars(diag, n):
    """diag[λ] = list of W_TT over SYT of λ (λ two-row ⊢ n). Returns {(m, μ): χ_μ(E_{n→m} W)}."""
    out = {}
    for m in range(3, n + 1):
        for mu in two_row(m):
            acc = ZERO
            for lam, d in diag.items():
                rows = tableau_rows(lam)
                s = mp.fsum(v for v, r in zip(d, rows) if restricted(r, m) == mu)
                acc += y(lam) / y(mu) * s
            out[(m, mu)] = acc
    return out


_FLINT_GENS: dict = {}
_FLINT_COLS_CACHE: dict = {}
_FLINT_SPARSE: dict = {}


def _mpf_to_arb(val: mp.mpf, dps: int):
    return _flint.arb(mp.nstr(val, dps + 15))


def _arb_to_mpf_checked(val, dps: int):
    if not val.is_finite():
        return None
    rad = val.rad()
    if rad > 0:
        tol = _flint.arb(10) ** (-(dps + 6))
        if rad > tol * max(_flint.arb(1), abs(val.mid())):
            return None
    return mp.mpf(val.mid().str(dps + 15, radius=False))


def _get_flint_gens(shape, dps: int):
    key = (tuple(shape), dps)
    res = _FLINT_GENS.get(key)
    if res is not None:
        return res
    _flint.ctx.prec = max(256, (dps * 333) // 100 + 80)
    cg_all, dim = kct.cols(list(shape))
    arb = _flint.arb
    f_cols = []
    # Also pre-extract 2-sparse action plan per generator: singletons [(j, a_jj)] and swap pairs [(i, j, a_ii, a_jj, b_ij, b_ji)]
    f_plans = []
    for cg in cg_all:
        fc = [[(k, _mpf_to_arb(v, dps)) for k, v in col] for col in cg]
        f_cols.append(fc)
        seen = [False] * dim
        singles = []
        pairs = []
        for j in range(dim):
            if seen[j]:
                continue
            col_j = fc[j]
            if len(col_j) == 1 and col_j[0][0] == j:
                singles.append((j, col_j[0][1]))
                seen[j] = True
            elif len(col_j) == 2:
                # Pair (j, k) with symmetric/seminormal 2x2 block
                d_jj = arb(0)
                k_other = -1
                b_kj = arb(0)
                for row_idx, val in col_j:
                    if row_idx == j:
                        d_jj = val
                    else:
                        k_other = row_idx
                        b_kj = val
                col_k = fc[k_other]
                d_kk = arb(0)
                b_jk = arb(0)
                for row_idx, val in col_k:
                    if row_idx == k_other:
                        d_kk = val
                    elif row_idx == j:
                        b_jk = val
                pairs.append((j, k_other, d_jj, d_kk, b_kj, b_jk))
                seen[j] = True
                seen[k_other] = True
            else:
                # General fallback entry (should not happen for Hoefsmit seminormal)
                f_plans.append(None)
                break
        else:
            f_plans.append((singles, pairs))
    res = (f_cols, f_plans, dim)
    _FLINT_GENS[key] = res
    return res


def _step_cols_flint(cols, plan, f_col_g, c_a, d_a, dim: int):
    """In-place O(dim^2) right-multiply M <- M * (c*S_g + d*I) on list of arb_mat(dim, 1) columns."""
    if plan is not None:
        singles, pairs = plan
        has_d = not d_a.contains(0) or d_a.rad() > 0
        for j, a_jj in singles:
            sc = c_a * a_jj + d_a if has_d else c_a * a_jj
            cols[j] = cols[j] * sc
        for j, k, a_jj, a_kk, b_kj, b_jk in pairs:
            cj = cols[j]
            ck = cols[k]
            s_jj = c_a * a_jj + d_a if has_d else c_a * a_jj
            s_kk = c_a * a_kk + d_a if has_d else c_a * a_kk
            s_kj = c_a * b_kj
            s_jk = c_a * b_jk
            cols[j] = cj * s_jj + ck * s_kj
            cols[k] = cj * s_jk + ck * s_kk
        return
    new_cols = []
    has_d = not d_a.contains(0) or d_a.rad() > 0
    for j in range(dim):
        acc = cols[j] * d_a if has_d else _flint.arb_mat(dim, 1)
        for k, v in f_col_g[j]:
            acc = acc + cols[k] * (c_a * v)
        new_cols.append(acc)
    cols[:] = new_cols


def _word_key(word):
    return tuple((str(c), str(d), int(g)) for c, d, g in word)


def _word_cols_flint(word, shape, dps: int):
    """Build list of dim arb_mat(dim, 1) columns for `word` via O(dim^2) sparse stepping + prefix cache."""
    f_cols, f_plans, dim = _get_flint_gens(shape, dps)
    _flint.ctx.prec = max(256, (dps * 333) // 100 + 80)
    w_key = _word_key(word)
    # Reuse longest cached prefix of w_key
    start_idx = 0
    cols = None
    for plen in range(len(w_key), 0, -1):
        hit = _FLINT_COLS_CACHE.get((tuple(shape), dps, w_key[:plen]))
        if hit is not None:
            cols = list(hit)
            start_idx = plen
            break
    if cols is None:
        cols = []
        for j in range(dim):
            col = _flint.arb_mat(dim, 1)
            col[j, 0] = 1
            cols.append(col)
    for idx in range(start_idx, len(word)):
        c, d, g = word[idx]
        _step_cols_flint(cols, f_plans[g], f_cols[g], _mpf_to_arb(c, dps), _mpf_to_arb(d, dps), dim)
        # Cache intermediate nucleon / atom-1 block boundaries so shared prefixes across atom2/bond loops are reused
        if idx + 1 == len(word) or (
            idx + 1 < len(word)
            and (
                (word[idx][2] < 3 <= word[idx + 1][2])
                or (word[idx][2] < 6 <= word[idx + 1][2])
            )
        ):
            if len(_FLINT_COLS_CACHE) < 2000:
                _FLINT_COLS_CACHE[(tuple(shape), dps, w_key[:idx + 1])] = list(cols)
    return cols


def _sparse_word_flint(word, shape, dps: int):
    wkey = (_word_key(word), tuple(shape), dps)
    cached = _FLINT_SPARSE.get(wkey)
    if cached is not None:
        return cached
    f_cols, _, dim = _get_flint_gens(shape, dps)
    _flint.ctx.prec = max(256, (dps * 333) // 100 + 80)
    arb = _flint.arb
    one_a = arb(1)
    zero_a = arb(0)
    K = [{j: one_a} for j in range(dim)]
    for c, d, g in word:
        fc = _mpf_to_arb(c, dps)
        fd = _mpf_to_arb(d, dps) if d != 0 else None
        cg = f_cols[g]
        new = []
        for j in range(dim):
            col = {}
            for k, v in cg[j]:
                cv = fc * v
                for i, w in K[k].items():
                    col[i] = col.get(i, zero_a) + cv * w
            if fd is not None:
                for i, w in K[j].items():
                    col[i] = col.get(i, zero_a) + fd * w
            new.append(col)
        K = new
    out = [list(col.items()) for col in K]
    _FLINT_SPARSE[wkey] = out
    return out


def build_prefix(word, n=N):
    """Build prefix matrices {lam: cols_flint} for all two-row blocks of H_n (flint O(d^2) with mpmath fallback)."""
    dps = mp.mp.dps
    prefix = {}
    for lam in two_row(n):
        if _HAS_FLINT:
            cols_f = _word_cols_flint(word, lam, dps)
            dim = len(cols_f)
            ok_f = True
            for i in range(dim):
                if _arb_to_mpf_checked(cols_f[i][i, 0], dps) is None:
                    ok_f = False
                    break
            if ok_f:
                prefix[lam] = ("flint_cols", cols_f)
                continue
        dim = kct.cols(list(lam))[1]
        I = [[ONE if i == j else ZERO for j in range(dim)] for i in range(dim)]
        prefix[lam] = kct.right_apply(I, word, list(lam))
    return prefix


def prefix_diag(prefix):
    """Extract {lam: [M_ii]} as mpmath mpf from either flint column-list or mpmath list-of-lists prefix."""
    dps = mp.mp.dps
    out = {}
    for lam, M in prefix.items():
        if isinstance(M, tuple) and M[0] == "flint_cols":
            cols_f = M[1]
            vals = [_arb_to_mpf_checked(cols_f[i][i, 0], dps) for i in range(len(cols_f))]
            assert all(v is not None for v in vals), f"uncertified arb diagonal on {lam}"
            out[lam] = vals
        else:
            out[lam] = [M[i][i] for i in range(len(M))]
    return out


def diag_of(word, n, prefix=None):
    dps = mp.mp.dps
    out = {}
    for lam in two_row(n):
        if prefix is None:
            if _HAS_FLINT:
                cols_f = _word_cols_flint(word, lam, dps)
                vals = [_arb_to_mpf_checked(cols_f[i][i, 0], dps) for i in range(len(cols_f))]
                if all(v is not None for v in vals):
                    out[lam] = vals
                    continue
            dim = kct.cols(list(lam))[1]
            I = [[ONE if i == j else ZERO for j in range(dim)] for i in range(dim)]
            M = kct.right_apply(I, word, list(lam))
            out[lam] = [M[i][i] for i in range(dim)]
        else:
            P = prefix[lam]
            if isinstance(P, tuple) and P[0] == "flint_cols":
                cols_f = P[1]
                _flint.ctx.prec = max(256, (dps * 333) // 100 + 80)
                Kf = _sparse_word_flint(word, lam, dps)
                dim = len(cols_f)
                vals = []
                ok_f = True
                for T in range(dim):
                    acc = _flint.arb(0)
                    for j, w in Kf[T]:
                        acc += cols_f[j][T, 0] * w
                    v = _arb_to_mpf_checked(acc, dps)
                    if v is None:
                        ok_f = False
                        break
                    vals.append(v)
                if ok_f:
                    out[lam] = vals
                    continue
                P_mp = [[mp.mpf(cols_f[j][i, 0].mid().str(dps + 15, radius=False)) for j in range(dim)] for i in range(dim)]
                Kc = kct.sparse_word(word, list(lam))
                out[lam] = [mp.fsum(P_mp[T][j] * w for j, w in Kc[T].items()) for T in range(dim)]
            else:
                dim = kct.cols(list(lam))[1]
                Kc = kct.sparse_word(word, list(lam))
                out[lam] = [mp.fsum(P[T][j] * w for j, w in Kc[T].items()) for T in range(dim)]
    return out


def V(s):
    return [(ONE, ZERO, s), (ONE, -H, s + 1)]


def main() -> int:
    with mp.workdps(max(70, mp.mp.dps)):
        return _main()


def _main() -> int:
    checks = []

    def check(name, ok, src):
        checks.append((name, bool(ok), src))
        log(f"[{'PASS' if ok else 'FAIL'}] {name}")

    # K1 y formula vs committed witness
    ok = True
    for n in (3, 12):
        yw = cf.load_y(n)
        for lam in two_row(n):
            if abs(y(lam) - yw[lam]) > TOL:
                ok = False
    check("K1_y_formula_matches_witness_n3_n12", ok, "y-lambda-at-q0.witness.json")

    # K2/K3/K4 on an n=6 test word
    w6 = kct.electron(0)[:2] + [(ONE, -H, 2), (ONE, ZERO, 3), (ONE, ZERO, 4), (ONE, -H, 1), (ONE, ZERO, 0)]
    d6 = diag_of(w6, 6)
    lc6 = level_chars(d6, 6)
    check("K2_top_level_is_chi", all(abs(lc6[(6, l)] - mjw.chi(list(l), w6)) < TOL for l in two_row(6)), "mjw.chi")
    tr6 = mp.fsum(y(l) * lc6[(6, l)] for l in two_row(6))
    check("K3_closing_preserves_trace", all(abs(mp.fsum(y(mu) * lc6[(m, mu)] for mu in two_row(m)) - tr6) < TOL
                                             for m in range(3, 7)), "sum_mu y_mu chi_mu")
    a = [(ONE, ZERO, 0), (ONE, -H, 2), (ONE, ZERO, 3)]
    b = [(ONE, ZERO, 1), (ONE, ZERO, 3), (ONE, -H, 0)]
    lc = level_chars(diag_of(a + [(ONE, ZERO, 4)] + b, 6), 6)
    check("K4_E_of_a_sigma_b_is_z_ab", all(abs(lc[(5, mu)] - ZD * mjw.chi(list(mu), a + b)) < TOL for mu in two_row(5)),
          "Markov property, top closing")

    results = {}
    for ename in kct.ELECTRONS:
        kct.ELECTRON = ename
        for atom2 in ("pe", "ep"):
            tag = f"electron={ename},atom2={atom2}"
            w1, lab1 = kct.atom("pe", False)
            w2, lab2 = kct.atom(atom2, False)
            x = w1 + kct.shift(w2, 6)
            prefix = build_prefix(x, N)
            dx = prefix_diag(prefix)
            trx = mp.fsum(y(l) * mp.fsum(dx[l]) for l in two_row(N))
            log(f"{tag}: prefix built, junction {(lab1[-1], lab2[0])}")
            rows = []
            for k in (0, 1, 2, 3):
                for s in ((None,) if k == 0 else (4, 5)):
                    word = V(s) * k if k else []
                    d = dx if k == 0 else diag_of(word, N, prefix)
                    lc = level_chars(d, N)
                    tr = mp.fsum(y(l) * lc[(N, l)] for l in two_row(N))
                    fails = sorted({m for (m, mu), v in lc.items() if v < -TOL})
                    neg = [f"{m}:{mu}={mp.nstr(v, 8)}" for (m, mu), v in sorted(lc.items()) if v < -TOL]
                    row = {"K": "none" if k == 0 else f"V^{k}", "site": s, "ratio": mp.nstr(tr / trx, 20),
                           "trace_decreases": bool(tr < trx - TOL), "reading3_top_only": all(lc[(N, l)] >= -TOL for l in two_row(N)),
                           "reading3_every_level": not fails, "failing_levels": fails, "negative": neg,
                           "chars": {f"{m}:{mu}": mp.nstr(v, 20) for (m, mu), v in sorted(lc.items())}}
                    rows.append(row)
                    log(f"{tag} K={row['K']}@{s}: ratio {row['ratio'][:10]} top-only={row['reading3_top_only']} "
                        f"every-level={row['reading3_every_level']} failing levels {fails} {neg[:6]}")
            results[tag] = {"junction_pair": [lab1[-1], lab2[0]], "tr_x": mp.nstr(trx, 30), "rows": rows}

    ok_all = all(ok for _, ok, _ in checks)
    wb = WitnessBuilder("h2-one-rule", engine="mpmath", output_dir=HERE)
    for name, ok, src in checks:
        wb.add_assertion(name, computed="1" if ok else "0", expected="1", source=src)
    out = wb.save({
        "q0Anchor": "proton",
        "q0AnchorReason": "q0 enters through the committed y-lambda-at-q0 witness (proton pin) via cf.Q",
        "description": "PROBE (bean qou-a1hh): H2 under the one rule (owner 2026-11-15). No p-e letter, no junction "
                       "letter; bond K in {none, V, V^2, V^3}, V = sigma_s sigma_{s+1}^-1, s = 4, 5; reading 3 at "
                       "every level m = 3..12 by convention-D top closing. Pre-registered. Nothing fitted or wired.",
        "weight_family": "markov_y_lambda_convention_D",
        "constants": {"q0": mp.nstr(Q, 40), "h": mp.nstr(H, 40), "z_D": mp.nstr(ZD, 40)},
        "results": results,
    })
    log(f"witness: {out}")
    log(f"{sum(1 for _, ok, _ in checks if ok)}/{len(checks)} checks pass")
    return 0 if ok_all else 1


if __name__ == "__main__":
    sys.exit(main())
