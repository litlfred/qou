#!/usr/bin/env python3
"""gg_entangled_pair_stage4_probe.py — stage 4: one prior γγ pair across the proton|electron boundary.

Pre-registered in preregistration.md §Stage 4 (commit 3f6f5a66d4b) before this file. Owner card 2026-11-16:
the bound electron's q^{±2} shift comes from one γγ pair created before binding (no virtual photons).
Atom = nucleon V^m (m in {3,6}) + pair P at window b in {1,2} + free electron V^3; H2 recipe of stage 2.
mpmath 40 dps, convention D, proton pin. Nothing fitted or selected.
-- Ref: [leitner2026] gamma-gamma-generates-particles; beans qou-a1hh, qou-99qc
"""
from __future__ import annotations

import sys
import time
from pathlib import Path

import flint
import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "h2_gg_atom"))
import h2_gg_atom_probe as ga  # noqa: E402

base, kct, log = ga.base, ga.kct, ga.log
from qou_substrate.witness import WitnessBuilder  # noqa: E402

ONE, ZERO, H = base.ONE, base.ZERO, base.H
S = lambda g: (ONE, ZERO, g)
SI = lambda g: (ONE, -H, g)
PAIR = {  # each is a product of two photon letters: one L term and one V^-1
    "none": lambda b: [],
    "Lp.Vi": lambda b: [S(b), S(b + 1), S(b + 1), SI(b)],
    "Vi.Lp": lambda b: [S(b + 1), SI(b), S(b), S(b + 1)],
    "Lm.Vi": lambda b: [SI(b), SI(b + 1), S(b + 1), SI(b)],
    "Vi.Lm": lambda b: [S(b + 1), SI(b), SI(b), SI(b + 1)],
}
CFG = {}
_ARB_DPS = 60


def _mp_to_arb(x) -> flint.arb:
    return flint.arb(mp.nstr(x, _ARB_DPS))


def _arb_to_mp(a: flint.arb) -> mp.mpf:
    return mp.mpf(a.mid().str(50, radius=False))


def _sp_mul(A, B):
    """Exact sparse row-dict matrix product over flint.arb."""
    out = []
    for row_a in A:
        row_c = {}
        for m, am in row_a.items():
            for j, bmj in B[m].items():
                prod = am * bmj
                prev = row_c.get(j)
                row_c[j] = prod if prev is None else prev + prod
        out.append({j: v for j, v in row_c.items() if v != 0})
    return out


class _H12Arb:
    """Precomputed certified sparse flint.arb generators and bonds on two-row H_12."""

    def __init__(self):
        flint.ctx.dps = _ARB_DPS
        self.n = ga.N
        self.lams = ga.two_row(self.n)
        h_arb = _mp_to_arb(H)
        self.eye = {}
        self.g_pos = {}
        self.g_neg = {}
        self.bond_cols = {}
        self._wcache = {}
        for lam in self.lams:
            cg_all, dim = kct.cols(list(lam))
            self.eye[lam] = [{i: flint.arb(1)} for i in range(dim)]
            gp, gn = [], []
            for g in range(self.n - 1):
                rows_p = [{} for _ in range(dim)]
                for j in range(dim):
                    for k, v in cg_all[g][j]:
                        av = _mp_to_arb(v)
                        if av != 0:
                            rows_p[k][j] = av
                rows_n = [dict(r) for r in rows_p]
                for i in range(dim):
                    prev = rows_n[i].get(i)
                    nv = -h_arb if prev is None else prev - h_arb
                    if nv != 0:
                        rows_n[i][i] = nv
                    elif i in rows_n[i]:
                        del rows_n[i][i]
                gp.append(rows_p)
                gn.append(rows_n)
            self.g_pos[lam] = gp
            self.g_neg[lam] = gn
            for s in (4, 5):
                vs = _sp_mul(gp[s], gn[s + 1])
                cur = vs
                for k in (1, 2, 3):
                    cols_k = [[] for _ in range(dim)]
                    for j, row_j in enumerate(cur):
                        for i, val in row_j.items():
                            cols_k[i].append((j, val))
                    self.bond_cols[(lam, s, k)] = cols_k
                    if k < 3:
                        cur = _sp_mul(cur, vs)
        self._level_terms = {}
        tab_rows = {lam: base.tableau_rows(lam) for lam in self.lams}
        y_top = {lam: ga.y(lam) for lam in self.lams}
        for m in range(1, self.n + 1):
            for mu in ga.two_row(m):
                ymu = ga.y(mu)
                terms = []
                for lam in self.lams:
                    idxs = [a for a, r in enumerate(tab_rows[lam]) if base.restricted(r, m) == mu]
                    if idxs:
                        terms.append((lam, idxs, _mp_to_arb(y_top[lam] / ymu)))
                self._level_terms[(m, mu)] = terms

    def _level_chars_arb(self, d_arb, lo):
        flint.ctx.dps = _ARB_DPS
        out = {}
        for m in range(lo, self.n + 1):
            for mu in ga.two_row(m):
                acc = flint.arb(0)
                for lam, idxs, coef in self._level_terms[(m, mu)]:
                    s = flint.arb(0)
                    dl = d_arb[lam]
                    for a in idxs:
                        s += dl[a]
                    acc += coef * s
                out[(m, mu)] = _arb_to_mp(acc)
        return out

    def _word_key(self, word):
        return tuple((g, 0 if d == ZERO else 1) for _, d, g in word)

    def _eval_key(self, lam, key):
        hit = self._wcache.get((lam, key))
        if hit is not None:
            return hit
        if not key:
            return self.eye[lam]
        gp, gn = self.g_pos[lam], self.g_neg[lam]
        g, is_neg = key[-1]
        M = _sp_mul(self._eval_key(lam, key[:-1]), gn[g] if is_neg else gp[g])
        self._wcache[(lam, key)] = M
        return M

    def eval_word(self, lam, word):
        flint.ctx.dps = _ARB_DPS
        return self._eval_key(lam, self._word_key(word))

    def h2_rows(self, block_fn, lo):
        kct.proton_block = block_fn
        results = {}
        for ename in kct.ELECTRONS:
            kct.ELECTRON = ename
            for atom2 in ("pe", "ep"):
                tag = f"electron={ename},atom2={atom2}"
                w1, _ = kct.atom("pe", False)
                w2, _ = kct.atom(atom2, False)
                w2s = kct.shift(w2, 6)
                flint.ctx.dps = _ARB_DPS
                prefix = {lam: _sp_mul(self.eval_word(lam, w1), self.eval_word(lam, w2s)) for lam in self.lams}
                dx_arb = {
                    lam: [row.get(i, flint.arb(0)) for i, row in enumerate(prefix[lam])]
                    for lam in self.lams
                }
                trx = mp.fsum(ga.y(l) * _arb_to_mp(sum(dx_arb[l], flint.arb(0))) for l in self.lams)
                rows = []
                for k in (0, 1, 2, 3):
                    for s in ((None,) if k == 0 else (4, 5)):
                        if k == 0:
                            d_arb = dx_arb
                        else:
                            flint.ctx.dps = _ARB_DPS
                            d_arb = {}
                            for lam in self.lams:
                                X = prefix[lam]
                                cols_k = self.bond_cols[(lam, s, k)]
                                d_lam = []
                                for i, col_i in enumerate(cols_k):
                                    Xi = X[i]
                                    acc = flint.arb(0)
                                    for j, kv in col_i:
                                        xv = Xi.get(j)
                                        if xv is not None:
                                            acc += xv * kv
                                    d_lam.append(acc)
                                d_arb[lam] = d_lam
                        lc = self._level_chars_arb(d_arb, lo)
                        tr = mp.fsum(ga.y(l) * lc[(self.n, l)] for l in self.lams)
                        fails = sorted({m for (m, mu), v in lc.items() if v < -ga.TOL})
                        rows.append({
                            "K": "none" if k == 0 else f"V^{k}", "site": s, "ratio": mp.nstr(tr / trx, 20),
                            "trace_decreases": bool(tr < trx - ga.TOL),
                            "reading3_every_level": not fails, "failing_levels": fails,
                            "negative": [f"{m}:{mu}={mp.nstr(v, 8)}" for (m, mu), v in sorted(lc.items()) if v < -ga.TOL],
                            "chars": {f"{m}:{mu}": mp.nstr(v, 20) for (m, mu), v in sorted(lc.items())},
                        })
                        r = rows[-1]
                        log(f"  {tag} K={r['K']}@{s}: ratio {r['ratio'][:10]} every-level={r['reading3_every_level']} "
                            f"fails {fails} {r['negative'][:4]}")
                results[tag] = {"tr_x": mp.nstr(trx, 30), "rows": rows}
        kct.proton_block = ga.PRODUCTION_BLOCK
        return results


def vpow(m, s):
    return base.V(s) * m


def atom(order, pe_letter):
    m, pair, b = CFG["m"], PAIR[CFG["pair"]], CFG["b"]
    if order == "pe":
        return vpow(m, 0) + pair(b) + vpow(3, 3), ["p", "p", "p", "e", "e", "e"]
    return vpow(3, 0) + pair(b) + vpow(m, 3), ["e", "e", "e", "p", "p", "p"]


def main() -> int:
    with mp.workdps(max(40, mp.mp.dps)):
        return _main()


def _main() -> int:
    t0 = time.time()
    h12 = _H12Arb()
    kct.atom = atom
    kct.ELECTRONS.clear()
    kct.ELECTRONS["V3"] = lambda s: vpow(3, s)
    atoms, h2 = {}, {}
    cfgs = [(m, "none", 0) for m in (3, 6)] + [(m, p, b) for m in (3, 6) for p in PAIR if p != "none" for b in (1, 2)]
    for m, p, b in cfgs:
        CFG.update(m=m, pair=p, b=b)
        tag = f"nucleon=V^{m},pair={p},b={b}"
        a = {}
        for order in ("pe", "ep"):
            w, _ = atom(order, False)
            lc = ga.level_chars(base.diag_of(w, 6), 6, 1)
            fails = sorted({k for (k, mu), v in lc.items() if v < -ga.TOL})
            a[order] = {"reading3_every_level": not fails, "failing_levels": fails,
                        "chi_6": mp.nstr(lc[(6, (6,))], 20),
                        "writhe": sum(1 if d == ZERO else -1 for _, d, _ in w)}
        atoms[tag] = a
        log(f"[{time.time()-t0:6.0f}s] {tag}: atom pe {a['pe']['reading3_every_level']} ep {a['ep']['reading3_every_level']} "
            f"chi6 {a['pe']['chi_6'][:10]}")
        h2[tag] = h12.h2_rows(None, 1)
    summary = {}
    for tag, res in h2.items():
        cell = {}
        for t2, r in res.items():
            cell[t2] = {"bare_passes": r["rows"][0]["reading3_every_level"],
                        "passing_bonds": [f"{x['K']}@{x['site']}" for x in r["rows"][1:] if x["reading3_every_level"]]}
        summary[tag] = cell
        log(f"{tag}: {cell}")
    wb = WitnessBuilder("gg-entangled-pair-stage4", engine="mpmath", output_dir=HERE)
    wb.add_assertion("ran_all_configs", computed=str(len(summary)), expected=str(len(cfgs)), source="2 nucleons x (control + 4 pairs x 2 windows)")
    out = wb.save({"q0Anchor": "proton", "q0AnchorReason": "q0 via cf.Q (proton pin)",
                   "description": "PROBE stage 4 (beans qou-a1hh, qou-99qc): atom = V^m nucleon + one γγ pair (L term x V^-1) "
                                  "across the p|e boundary + free V^3 electron; atom alone and H2 under reading 3. Pre-registered.",
                   "weight_family": "markov_y_lambda_convention_D", "atoms": atoms, "summary": summary, "h2": h2})
    log(f"witness {out} {time.time()-t0:.0f}s")
    return 0


if __name__ == "__main__":
    sys.exit(main())
