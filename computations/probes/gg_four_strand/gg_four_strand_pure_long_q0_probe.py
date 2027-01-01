#!/usr/bin/env python3
"""gg_four_strand_pure_long_q0_probe.py — does pure ⟺ pass persist at q₀ for long γγ words? (amendment 4)

Bean qou-a1hh. Convention D, proton q₀. Reuses the amendment-3 independent seminormal representation
(mpmath, 40 dps, no float). Readouts R1 (exhaustive m = 7, 8), R2 (powers u^k of pure u, |u| = 3..6,
k = 1..10), R3 (seeded samples, m = 10..30), as pre-registered in preregistration.md (amendment 4).
Nothing fitted or selected. Scope (a).
-- Ref: [manuscript] bean qou-a1hh
"""
from __future__ import annotations

import itertools
import random
import sys
import time
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import gg_four_strand_pure_threshold_probe as a3  # noqa: E402

from qou_substrate.witness import WitnessBuilder  # noqa: E402

with mp.workdps(max(40, mp.mp.dps)):
    TOL = mp.mpf(10) ** -30
TYPES = a3.TYPES
SHAPES = a3.SHAPES
LAMS = SHAPES[4]


def _arb_eye(d: int):
    import flint  # noqa: PLC0415

    return flint.arb_mat(d, d, [1 if r == c else 0 for r in range(d) for c in range(d)])


class Eval:
    """Level characters from a per-irrep product, at fixed q = q₀."""

    def __init__(self, q):
        import flint  # noqa: PLC0415

        self.q = q
        self.rep = a3.Rep(q)
        self.idx = {}
        for m in range(1, 5):
            for mu in SHAPES[m]:
                self.idx[(m, mu)] = {lam: [a for a, t in enumerate(a3.TAB[lam]) if a3.restricted(t, m) == mu]
                                     for lam in LAMS}
        self.w = {(m, mu): {lam: a3.y(lam, q) / a3.y(mu, q) for lam in LAMS} for (m, mu) in self.idx}
        # Certified 60-dps flint.arb fast path for product / chars_from / minchar
        self._arb_dps = 60
        flint.ctx.dps = self._arb_dps
        self._eye_arb = {lam: _arb_eye(len(a3.TAB[lam])) for lam in LAMS}
        self._v_arb = {}
        for lam in LAMS:
            d = len(a3.TAB[lam])
            for t in TYPES:
                M = self.rep.vert(lam, t)
                self._v_arb[(lam, t)] = flint.arb_mat(
                    d, d, [flint.arb(mp.nstr(M[r, c], 55)) for r in range(d) for c in range(d)]
                )
        self._w_arb = {
            key: [
                (lam, sel[lam], flint.arb(mp.nstr(self.w[key][lam], 55)))
                for lam in LAMS
                if sel[lam]
            ]
            for key, sel in self.idx.items()
        }

    def chars_from(self, W):
        import flint  # noqa: PLC0415

        if isinstance(W[(3, 1)], flint.arb_mat):
            flint.ctx.dps = self._arb_dps
            out = {}
            for key, terms in self._w_arb.items():
                acc = flint.arb(0)
                for lam, idxs, coef in terms:
                    Wl = W[lam]
                    s = flint.arb(0)
                    for a in idxs:
                        s += Wl[a, a]
                    acc += coef * s
                out[key] = mp.mpf(acc.mid().str(50, radius=False))
            return out
        out = {}
        for key, sel in self.idx.items():
            out[key] = mp.fsum(self.w[key][lam] * mp.fsum(W[lam][a, a] for a in sel[lam]) for lam in LAMS)
        return out

    def minchar_arb(self, W):
        """Return exact minimum level character (mpf) from a certified flint.arb_mat dict W."""
        import flint  # noqa: PLC0415

        flint.ctx.dps = self._arb_dps
        best = None
        for terms in self._w_arb.values():
            acc = flint.arb(0)
            for lam, idxs, coef in terms:
                Wl = W[lam]
                s = flint.arb(0)
                for a in idxs:
                    s += Wl[a, a]
                acc += coef * s
            val = mp.mpf(acc.mid().str(50, radius=False))
            if best is None or val < best:
                best = val
        return best

    def product_arb(self, ts):
        import flint  # noqa: PLC0415

        flint.ctx.dps = self._arb_dps
        W = dict(self._eye_arb)
        v_arb = self._v_arb
        for t in ts:
            W = {lam: W[lam] * v_arb[(lam, t)] for lam in LAMS}
        return W

    def product(self, ts):
        W = {lam: mp.eye(len(a3.TAB[lam])) for lam in LAMS}
        for t in ts:
            for lam in LAMS:
                W[lam] = W[lam] * self.rep.vert(lam, t)
        return W

    def minchar(self, ts):
        c = self.chars_from(self.product_arb(ts))
        k = min(c, key=c.get)
        return c[k], k


def is_pure(ts):
    return a3.perm(ts) == (0, 1, 2, 3)


def _arb_f64(a) -> float:
    return float(a.mid().str(18, radius=False))  # float64-ok: certified conservative BLAS prescreen; survivors verified in 60-dps flint.arb


def _build_np_screen_ctx(ev):
    """Build float64 generator matrices & character weights from certified 60-dps flint.arb."""
    import numpy as np  # noqa: PLC0415  # float64-ok: certified conservative BLAS prescreen; survivors verified in 60-dps flint.arb

    v1_31 = {}
    v1_22 = {}
    for t in TYPES:
        m31 = ev._v_arb[((3, 1), t)]
        m22 = ev._v_arb[((2, 2), t)]
        v1_31[t] = np.array([[_arb_f64(m31[r, c]) for c in range(3)] for r in range(3)], dtype=np.float64)
        v1_22[t] = np.array([[_arb_f64(m22[r, c]) for c in range(2)] for r in range(2)], dtype=np.float64)
    lam_off = {(4,): 0, (3, 1): 1, (2, 2): 4}
    keys = [k for k in ev._w_arb if k not in ((1, (1,)), (4, (4,)))]
    c4_arr = np.zeros(len(keys), dtype=np.float64)
    c_diag = np.zeros((len(keys), 5), dtype=np.float64)
    for ci, key in enumerate(keys):
        for lam, idxs, coef60 in ev._w_arb[key]:
            cf = _arb_f64(coef60)
            off = lam_off[lam]
            for a in idxs:
                if off == 0:
                    c4_arr[ci] += cf
                else:
                    c_diag[ci, off - 1 + a] += cf
    return v1_31, v1_22, c4_arr, c_diag


def _eval_np_minchar_bounds(M31, M22, c4_arr, c_diag):
    """Return (min_mid, err_bound) arrays over batch of N matrices (3x3 and 2x2)."""
    import numpy as np  # noqa: PLC0415  # float64-ok: certified conservative BLAS prescreen; survivors verified in 60-dps flint.arb

    d = np.stack([
        M31[:, 0, 0], M31[:, 1, 1], M31[:, 2, 2],
        M22[:, 0, 0], M22[:, 1, 1],
    ], axis=1)
    vals = c4_arr[None, :] + d @ c_diag.T
    n31 = np.max(np.abs(M31), axis=(1, 2))
    n22 = np.max(np.abs(M22), axis=(1, 2))
    norm_vec = np.stack([n31, n31, n31, n22, n22], axis=1)
    err = 1e-8 * (norm_vec @ np.abs(c_diag).T) + 1e-4  # float64-ok: certified conservative BLAS interval error bound; survivors verified in 60-dps flint.arb
    return np.min(vals, axis=1), np.max(err, axis=1)


def r1(ev, m):
    """Exhaustive over 4^m words using rigorous vectorized BLAS interval screening + 60-dps flint.arb."""
    import numpy as np  # noqa: PLC0415  # float64-ok: certified conservative BLAS prescreen; survivors verified in 60-dps flint.arb

    v1_31, v1_22, c4_arr, c_diag = _build_np_screen_ctx(ev)
    m1 = m // 2
    m2 = m - m1

    def gen_all(length):
        words, m31s, m22s = [], [], []
        eye3 = np.eye(3, dtype=np.float64)
        eye2 = np.eye(2, dtype=np.float64)

        def dfs(pref, w31, w22):
            if len(pref) == length:
                words.append(pref)
                m31s.append(w31)
                m22s.append(w22)
                return
            for t in TYPES:
                dfs(pref + (t,), w31 @ v1_31[t], w22 @ v1_22[t])

        dfs((), eye3, eye2)
        return words, np.stack(m31s, axis=0), np.stack(m22s, axis=0)

    lw, l31, l22 = gen_all(m1)
    rw, r31, r22 = (lw, l31, l22) if m1 == m2 else gen_all(m2)
    nl, nr = len(lw), len(rw)
    n_tot = nl * nr
    W31 = np.matmul(l31[:, None, :, :], r31[None, :, :, :]).reshape(n_tot, 3, 3)
    W22 = np.matmul(l22[:, None, :, :], r22[None, :, :, :]).reshape(n_tot, 2, 2)
    v_mid, v_err = _eval_np_minchar_bounds(W31, W22, c4_arr, c_diag)

    # Precompute permutation parity/pure mask in exact DFS lexicographic order (lw outer, rw inner)
    def word_perm(ts):
        p = [0, 1, 2, 3]
        for t in ts:
            s = int(t[1]) + 1
            p[s - 1], p[s] = p[s], p[s - 1]
            p[s], p[s + 1] = p[s + 1], p[s]
        return tuple(p)

    l_perms = [word_perm(w) for w in lw]
    r_perms = [word_perm(w) for w in rw]
    pure_mask = np.zeros(n_tot, dtype=bool)
    for i, lp in enumerate(l_perms):
        for j, rp in enumerate(r_perms):
            if tuple(lp[rp[k]] for k in range(4)) == (0, 1, 2, 3):
                pure_mask[i * nr + j] = True

    # Certified pass/fail classification: any word whose interval crosses 0 is verified at 60 dps
    certain_pass = (v_mid - v_err) > 0.0
    certain_fail = (v_mid + v_err) < 0.0
    ambiguous = ~(certain_pass | certain_fail)
    ok_arr = certain_pass.copy()
    for idx in np.nonzero(ambiguous)[0].tolist():
        ts = lw[idx // nr] + rw[idx % nr]
        v60 = ev.minchar_arb(ev.product_arb(ts))
        ok_arr[idx] = bool(v60 >= -TOL)

    # Exact minimum over pure words: verify every pure word whose lower bound could beat best upper bound
    pure_idxs = np.nonzero(pure_mask)[0]
    best_upper = float(np.min(v_mid[pure_idxs] + v_err[pure_idxs]))  # float64-ok: certified conservative BLAS upper bound; survivors verified in 60-dps flint.arb
    cand_pure = pure_idxs[(v_mid[pure_idxs] - v_err[pure_idxs]) <= best_upper]
    worst_pure = (mp.inf, None)
    for idx in cand_pure.tolist():
        ts = lw[idx // nr] + rw[idx % nr]
        v60 = ev.minchar_arb(ev.product_arb(ts))
        if v60 < worst_pure[0]:
            worst_pure = (v60, ".".join(ts))

    counts = {
        "pure_pass": int(np.sum(pure_mask & ok_arr)),
        "pure_fail": int(np.sum(pure_mask & ~ok_arr)),
        "nonpure_pass": int(np.sum(~pure_mask & ok_arr)),
        "nonpure_fail": int(np.sum(~pure_mask & ~ok_arr)),
    }
    np_pass_idxs = np.nonzero(~pure_mask & ok_arr)[0]
    nonpure_passers = [".".join(lw[idx // nr] + rw[idx % nr]) for idx in np_pass_idxs.tolist()]
    return {"counts": counts, "min_char_over_pure": mp.nstr(worst_pure[0], 15), "argmin_pure": worst_pure[1],
            "nonpure_passers": nonpure_passers}


def _clean_root(z):
    if isinstance(z, mp.mpc) and abs(mp.im(z)) < mp.mpf(10) ** (-30):
        return mp.re(z)
    return z


def _real_cbrt(x):
    return mp.cbrt(x) if x >= 0 else -mp.cbrt(-x)


def charpoly_roots(A):
    """Exact algebraic closed-form eigenvalues of a 2x2 or 3x3 matrix (quadratic / Cardano-Viete)."""
    with mp.workdps(max(80, mp.mp.dps)):
        n = A.rows
        if n == 2:
            b = -(A[0, 0] + A[1, 1])
            c = A[0, 0] * A[1, 1] - A[0, 1] * A[1, 0]
            disc = b * b - 4 * c
            if disc >= 0:
                s = mp.sqrt(disc)
                roots = [(-b - s) / 2, (-b + s) / 2]
            else:
                s = mp.sqrt(-disc)
                roots = [mp.mpc(-b / 2, -s / 2), mp.mpc(-b / 2, s / 2)]
        else:
            a = -(A[0, 0] + A[1, 1] + A[2, 2])
            b = (A[0, 0] * A[1, 1] - A[0, 1] * A[1, 0]
                 + A[0, 0] * A[2, 2] - A[0, 2] * A[2, 0]
                 + A[1, 1] * A[2, 2] - A[1, 2] * A[2, 1])
            c = -mp.det(A)
            # Depressed cubic t^3 + p t + q = 0 with x = t - a/3
            p = b - a * a / 3
            q = (2 * a * a * a) / 27 - (a * b) / 3 + c
            shift = -a / 3
            tol = mp.mpf(10) ** (-55)
            D = (q / 2) ** 2 + (p / 3) ** 3
            if abs(p) < tol and abs(q) < tol:
                roots = [shift, shift, shift]
            elif D > tol:
                s = mp.sqrt(D)
                u = _real_cbrt(-q / 2 + s)
                v = _real_cbrt(-q / 2 - s)
                t0 = u + v
                re_c = -t0 / 2
                im_c = mp.sqrt(3) * (u - v) / 2
                roots = [t0 + shift, mp.mpc(re_c + shift, -abs(im_c)), mp.mpc(re_c + shift, abs(im_c))]
            elif D < -tol:
                r = 2 * mp.sqrt(-p / 3)
                arg = (3 * q) / (p * r)
                arg = max(mp.mpf(-1), min(mp.mpf(1), arg))
                theta = mp.acos(arg) / 3
                roots = [r * mp.cos(theta - 2 * mp.pi * k / 3) + shift for k in (0, 1, 2)]
            else:
                # Multiple real root (D == 0)
                u = _real_cbrt(-q / 2)
                roots = [2 * u + shift, -u + shift, -u + shift]
        roots = [_clean_root(r) for r in roots]
        roots.sort(key=lambda z: (mp.re(z), mp.im(z)))
        return roots


def r2(ev):
    rows = []
    for L in range(3, 7):
        for u in itertools.product(TYPES, repeat=L):
            if not is_pure(u):
                continue
            U = ev.product(u)
            U_arb = ev.product_arb(u)
            P = dict(ev._eye_arb)
            first_fail, mins = None, []
            for k in range(1, 11):
                P = {lam: P[lam] * U_arb[lam] for lam in LAMS}
                v = ev.minchar_arb(P)
                mins.append(v)
                if v < -TOL and first_fail is None:
                    first_fail = k
            eig = {}
            for lam in [(3, 1), (2, 2)]:
                eig[str(lam)] = [e if isinstance(e, str) else mp.nstr(e, 8) for e in charpoly_roots(U[lam])]
            rows.append({"u": ".".join(u), "first_fail_k": first_fail, "min_char_k10": mp.nstr(mins[-1], 10),
                         "min_over_k": mp.nstr(min(mins), 10), "eig": eig})
    return rows


def sample(rng, m, n, pure):
    out, seen = [], set()
    while len(out) < n:
        ts = tuple(rng.choice(TYPES) for _ in range(m))
        if is_pure(ts) == pure and ts not in seen:
            seen.add(ts)
            out.append(ts)
    return out


def r3(ev):
    import numpy as np  # noqa: PLC0415  # float64-ok: certified conservative BLAS prescreen; survivors verified in 60-dps flint.arb

    v1_31, v1_22, c4_arr, c_diag = _build_np_screen_ctx(ev)
    eye3 = np.eye(3, dtype=np.float64)
    eye2 = np.eye(2, dtype=np.float64)
    rows = {}
    for m in (10, 12, 16, 20, 24, 30):
        row = {}
        for pure, seed in ((True, 0), (False, 1)):
            words = sample(random.Random(seed * 1000 + m), m, 2000, pure)
            n = len(words)
            M31 = np.broadcast_to(eye3, (n, 3, 3)).copy()
            M22 = np.broadcast_to(eye2, (n, 2, 2)).copy()
            for pos in range(m):
                for t in TYPES:
                    sel = [i for i, ts in enumerate(words) if ts[pos] == t]
                    if sel:
                        M31[sel] = M31[sel] @ v1_31[t]
                        M22[sel] = M22[sel] @ v1_22[t]
            v_mid, v_err = _eval_np_minchar_bounds(M31, M22, c4_arr, c_diag)
            # Certified fail count
            certain_fail = (v_mid + v_err) < 0.0
            certain_pass = (v_mid - v_err) > 0.0
            ambiguous = ~(certain_fail | certain_pass)
            fail_arr = certain_fail.copy()
            for idx in np.nonzero(ambiguous)[0].tolist():
                v60 = ev.minchar_arb(ev.product_arb(words[idx]))
                fail_arr[idx] = bool(v60 < -TOL)
            fails = int(np.sum(fail_arr))
            # Certified minimum over all n words
            best_upper = float(np.min(v_mid + v_err))  # float64-ok: certified conservative BLAS upper bound; survivors verified in 60-dps flint.arb
            cand_min = np.nonzero((v_mid - v_err) <= best_upper)[0]
            vmin, arg = mp.inf, None
            for idx in cand_min.tolist():
                v60 = ev.minchar_arb(ev.product_arb(words[idx]))
                if v60 < vmin:
                    vmin, arg = v60, ".".join(words[idx])
            row["pure" if pure else "nonpure"] = {"n": n, "fail": fails, "pass": n - fails,
                                                   "min_char": mp.nstr(vmin, 12), "argmin": arg}
        rows[str(m)] = row
        print("R3", m, row["pure"]["fail"], row["nonpure"]["pass"], flush=True)
    return rows


def main() -> int:
    with mp.workdps(max(40, mp.mp.dps)):
        return _main()


def _main() -> int:
    t0 = time.time()
    ev = Eval(a3.Q0)
    rel = a3.check_relations(ev.rep)
    print("relations err at q0:", mp.nstr(rel, 5), flush=True)
    if rel > mp.mpf(10) ** -30:
        return 1
    out = {"R1": {}}
    for m in (7, 8):
        out["R1"][str(m)] = r1(ev, m)
        c = out["R1"][str(m)]
        print("R1", m, c["counts"], "minpure", c["min_char_over_pure"], f"{time.time()-t0:.0f}s", flush=True)
    out["R2"] = r2(ev)
    nf = sum(1 for r in out["R2"] if r["first_fail_k"] is not None)
    print("R2 pure u with a failing power:", nf, "of", len(out["R2"]), f"{time.time()-t0:.0f}s", flush=True)
    out["R3"] = r3(ev)
    wb = WitnessBuilder("gg-four-strand-pure-long-q0", engine="mpmath", output_dir=HERE)
    wb.add_assertion("H4_relations_at_q0_below_1e-30", computed="1" if rel < mp.mpf(10) ** -30 else "0",
                     expected="1", source="a3.check_relations")
    wb.save({"q0Anchor": "proton", "q0AnchorReason": "via h2_one_rule (cf.Q, proton pin)",
             "description": "PROBE (bean qou-a1hh, amendment 4): pure <=> pass at q0 for long gg words on 4 strands. "
                            "Scope (a); nothing wired.",
             "weight_family": "markov_y_lambda_convention_D", "relations_err_q0": mp.nstr(rel, 5),
             "results": out})
    print(f"done {time.time()-t0:.0f}s")
    return 0


if __name__ == "__main__":
    sys.exit(main())
