#!/usr/bin/env python3
"""gg_four_strand_pure_threshold_probe.py — q-threshold of reading 3 on pure γγ words (amendment 3).

Bean qou-a1hh. Convention D, proton q₀. Independent Hoefsmit seminormal representation of H₄(q) at
variable q (mpmath, 40 dps, no float). Pre-registered in preregistration.md (amendment 3).
Nothing fitted or selected; the threshold is a readout. Scope (a).
-- Ref: [manuscript] bean qou-a1hh
"""
from __future__ import annotations

import itertools
import json
import random
import sys
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "h2_one_rule"))
import h2_one_rule_probe as base  # noqa: E402

from qou_substrate.witness import WitnessBuilder  # noqa: E402

Q0 = base.Q
TYPES = ["V0", "B0", "V1", "B1"]
SHAPES = {1: [(1,)], 2: [(2,), (1, 1)], 3: [(3,), (2, 1)], 4: [(4,), (3, 1), (2, 2)]}


def syts(shape):
    """Standard Young tableaux as lists: pos[e] = (row, col) of entry e = 1..n."""
    n = sum(shape)
    out = []

    def rec(filled, e, pos):
        if e > n:
            out.append(dict(pos))
            return
        for r in range(len(shape)):
            c = filled[r]
            if c < shape[r] and (r == 0 or filled[r - 1] > c):
                filled[r] += 1
                pos[e] = (r, c)
                rec(filled, e + 1, pos)
                filled[r] -= 1
                del pos[e]

    rec([0] * len(shape), 1, {})
    return out


TAB = {lam: syts(lam) for lam in SHAPES[4]}


def gens(lam, q):
    """Seminormal σ_i (i = 1..3), eigenvalues q, −1/q, in the GT basis of λ ⊢ 4."""
    T = TAB[lam]
    d = len(T)
    G = []
    for i in range(1, 4):
        M = mp.zeros(d, d)
        for a, t in enumerate(T):
            (r1, c1), (r2, c2) = t[i], t[i + 1]
            dist = (c2 - r2) - (c1 - r1)
            qa = q ** (2 * dist)
            M[a, a] = (q - 1 / q) * qa / (qa - 1)
            if r1 != r2 and c1 != c2:
                s = dict(t)
                s[i], s[i + 1] = t[i + 1], t[i]
                b = T.index(s)
                qb = q ** (-2 * dist)
                ab = (q - 1 / q) * qb / (qb - 1)
                # off-diagonal: b_{T→sT}·b_{sT→T} = a_T a_{sT} + 1 ; take 1 when T < sT
                M[b, a] = 1 if a < b else M[a, a] * ab + 1
        G.append(M)
    return G


def y(lam, q):
    lam = tuple(lam) + (0,) * (2 - len(lam))
    qi = lambda k: (q ** k - q ** (-k)) / (q - 1 / q)
    return qi(lam[0] - lam[1] + 1) / qi(2) ** (lam[0] + lam[1])


def restricted(t, m):
    r = [0, 0]
    for e in range(1, m + 1):
        r[t[e][0]] += 1
    return (r[0], r[1]) if r[1] else (r[0],)


def _gens_arb(lam, qa):
    import flint  # noqa: PLC0415

    T = TAB[lam]
    d = len(T)
    inv_q = flint.arb(1) / qa
    h = qa - inv_q
    G = []
    for i in range(1, 4):
        entries = [flint.arb(0)] * (d * d)
        for a, t in enumerate(T):
            (r1, c1), (r2, c2) = t[i], t[i + 1]
            dist = (c2 - r2) - (c1 - r1)
            q2d = qa ** (2 * dist)
            diag_a = h * q2d / (q2d - 1)
            entries[a * d + a] = diag_a
            if r1 != r2 and c1 != c2:
                s = dict(t)
                s[i], s[i + 1] = t[i + 1], t[i]
                b = T.index(s)
                q2b = qa ** (-2 * dist)
                ab = h * q2b / (q2b - 1)
                entries[b * d + a] = flint.arb(1) if a < b else diag_a * ab + 1
        G.append(flint.arb_mat(d, d, entries))
    return G


def _y_arb(lam, qa):
    import flint  # noqa: PLC0415

    lam = tuple(lam) + (0,) * (2 - len(lam))
    h = qa - flint.arb(1) / qa
    k = lam[0] - lam[1] + 1
    n = lam[0] + lam[1]
    qi_k = (qa ** k - qa ** (-k)) / h
    qi_2 = qa + flint.arb(1) / qa
    return qi_k / (qi_2 ** n)


class Rep:
    def __init__(self, q):
        import flint  # noqa: PLC0415

        self.q = q
        self._mp_built = False
        self._G = None
        self._Gi = None
        self._V = None
        self._arb60_built = False
        self._arb_dps = 60
        self._fast_dps = 18
        # Certified 18-dps 1-limb ball arithmetic for fast exact has_neg
        flint.ctx.dps = 18
        qa = flint.arb(mp.nstr(q, 25))
        h = qa - flint.arb(1) / qa
        eye3 = flint.arb_mat(3, 3, [1 if r == c else 0 for r in range(3) for c in range(3)])
        eye2 = flint.arb_mat(2, 2, [1 if r == c else 0 for r in range(2) for c in range(2)])
        g31 = _gens_arb((3, 1), qa)
        g22 = _gens_arb((2, 2), qa)
        gi31 = [g - h * eye3 for g in g31]
        gi22 = [g - h * eye2 for g in g22]
        self._v1_31 = {}
        self._v1_22 = {}
        for t in TYPES:
            o, s = t[0], int(t[1])
            self._v1_31[t] = g31[s] * gi31[s + 1] if o == "V" else gi31[s] * g31[s + 1]
            self._v1_22[t] = g22[s] * gi22[s + 1] if o == "V" else gi22[s] * g22[s + 1]
        self._v2_31 = {(a, b): self._v1_31[a] * self._v1_31[b] for a in TYPES for b in TYPES}
        self._v2_22 = {(a, b): self._v1_22[a] * self._v1_22[b] for a in TYPES for b in TYPES}
        self._v3_31 = None
        self._v3_22 = None
        self._v4_31 = None
        self._v4_22 = None
        # Flat sparse linear combinations over [1 (d4=1 exact), d31_0, d31_1, d31_2, d22_0, d22_1]
        lam_off = {(4,): 0, (3, 1): 1, (2, 2): 4}
        y4 = {lam: _y_arb(lam, qa) for lam in SHAPES[4]}
        self._fast_terms = []
        # Check (2,(1,1)) first since it is the primary failing character
        ordered_keys = [(2, (1, 1))] + [
            (m, mu) for m in range(1, 5) for mu in SHAPES[m] if (m, mu) != (2, (1, 1))
        ]
        for m, mu in ordered_keys:
            ymu = _y_arb(mu, qa)
            flat = []
            for lam in SHAPES[4]:
                idxs = [a for a, tb in enumerate(TAB[lam]) if restricted(tb, m) == mu]
                if idxs:
                    c18 = y4[lam] / ymu
                    off = lam_off[lam]
                    for a in idxs:
                        flat.append((off + a, c18))
            self._fast_terms.append(tuple(flat))

    def _ensure_v3(self):
        if self._v3_31 is None:
            import flint  # noqa: PLC0415

            flint.ctx.dps = self._fast_dps
            self._v3_31 = {
                (a, b, c): self._v2_31[(a, b)] * self._v1_31[c]
                for a in TYPES for b in TYPES for c in TYPES
            }
            self._v3_22 = {
                (a, b, c): self._v2_22[(a, b)] * self._v1_22[c]
                for a in TYPES for b in TYPES for c in TYPES
            }

    def _ensure_v4(self):
        if self._v4_31 is None:
            import flint  # noqa: PLC0415

            flint.ctx.dps = self._fast_dps
            self._v4_31 = {
                (a, b, c, d): self._v2_31[(a, b)] * self._v2_31[(c, d)]
                for a in TYPES for b in TYPES for c in TYPES for d in TYPES
            }
            self._v4_22 = {
                (a, b, c, d): self._v2_22[(a, b)] * self._v2_22[(c, d)]
                for a in TYPES for b in TYPES for c in TYPES for d in TYPES
            }

    def _ensure_arb60(self):
        if not self._arb60_built:
            import flint  # noqa: PLC0415

            flint.ctx.dps = self._arb_dps
            qa = flint.arb(mp.nstr(self.q, 55))
            h = qa - flint.arb(1) / qa
            self._eye_arb = {
                lam: flint.arb_mat(
                    len(TAB[lam]),
                    len(TAB[lam]),
                    [1 if r == c else 0 for r in range(len(TAB[lam])) for c in range(len(TAB[lam]))],
                )
                for lam in SHAPES[4]
            }
            g_arb = {lam: _gens_arb(lam, qa) for lam in SHAPES[4]}
            gi_arb = {lam: [g - h * self._eye_arb[lam] for g in gs] for lam, gs in g_arb.items()}
            self._v_arb = {}
            for lam in SHAPES[4]:
                gs, gis = g_arb[lam], gi_arb[lam]
                for t in TYPES:
                    o, s = t[0], int(t[1])
                    self._v_arb[(lam, t)] = gs[s] * gis[s + 1] if o == "V" else gis[s] * gs[s + 1]
            self._char_terms = {}
            y4 = {lam: _y_arb(lam, qa) for lam in SHAPES[4]}
            for m in range(1, 5):
                for mu in SHAPES[m]:
                    ymu = _y_arb(mu, qa)
                    terms = []
                    for lam in SHAPES[4]:
                        idxs = [a for a, tb in enumerate(TAB[lam]) if restricted(tb, m) == mu]
                        if idxs:
                            terms.append((lam, idxs, y4[lam] / ymu))
                    self._char_terms[(m, mu)] = terms
            self._arb60_built = True

    def _ensure_mp(self):
        if not self._mp_built:
            self._G = {lam: gens(lam, self.q) for lam in SHAPES[4]}
            h = self.q - 1 / self.q
            self._Gi = {lam: [g - h * mp.eye(len(TAB[lam])) for g in gs] for lam, gs in self._G.items()}
            self._V = {(lam, t): self._vert(lam, t) for lam in SHAPES[4] for t in TYPES}
            self._mp_built = True

    @property
    def G(self):
        self._ensure_mp()
        return self._G

    @property
    def Gi(self):
        self._ensure_mp()
        return self._Gi

    @property
    def V(self):
        self._ensure_mp()
        return self._V

    def vert(self, lam, t):
        self._ensure_mp()
        return self._V[(lam, t)]

    def _vert(self, lam, t):
        o, s = t[0], int(t[1])
        G, Gi = self._G[lam], self._Gi[lam]
        return G[s] * Gi[s + 1] if o == "V" else Gi[s] * G[s + 1]

    def chars(self, ts):
        import flint  # noqa: PLC0415

        self._ensure_arb60()
        flint.ctx.dps = self._arb_dps
        diag = {}
        for lam in SHAPES[4]:
            W = self._eye_arb[lam]
            for t in ts:
                W = W * self._v_arb[(lam, t)]
            d = len(TAB[lam])
            diag[lam] = [W[a, a] for a in range(d)]
        out = {}
        for key, terms in self._char_terms.items():
            acc = flint.arb(0)
            for lam, idxs, coef in terms:
                s = flint.arb(0)
                d_lam = diag[lam]
                for a in idxs:
                    s += d_lam[a]
                acc += coef * s
            out[key] = mp.mpf(acc.mid().str(50, radius=False))
        return out

    def _check_diag(self, ts, w31, w22) -> bool:
        import flint  # noqa: PLC0415

        # On trivial irrep (4,), every V/B letter is q*(1/q) = 1 identically
        d = (flint.arb(1), w31[0, 0], w31[1, 1], w31[2, 2], w22[0, 0], w22[1, 1])
        for flat in self._fast_terms:
            acc = flint.arb(0)
            for idx, coef in flat:
                acc += coef * d[idx]
            if acc < 0:
                return True
            if acc.contains(0):
                return min(self.chars(ts).values()) < 0
        return False

    def failing_words(self, words, blocks=None) -> list:
        import flint  # noqa: PLC0415

        flint.ctx.dps = self._fast_dps
        out = []
        if blocks is not None:
            bsize = len(blocks[0][0])
            if bsize == 3:
                self._ensure_v3()
                v31, v22 = self._v3_31, self._v3_22
            else:
                self._ensure_v4()
                v31, v22 = self._v4_31, self._v4_22
            for ts, bs in zip(words, blocks):
                w31 = v31[bs[0]]
                w22 = v22[bs[0]]
                for b in bs[1:]:
                    w31 = w31 * v31[b]
                    w22 = w22 * v22[b]
                if self._check_diag(ts, w31, w22):
                    out.append(ts)
            return out
        v2_31, v2_22 = self._v2_31, self._v2_22
        v1_31, v1_22 = self._v1_31, self._v1_22
        for ts in words:
            n = len(ts)
            pair0 = (ts[0], ts[1])
            w31 = v2_31[pair0]
            w22 = v2_22[pair0]
            i = 2
            while i + 1 < n:
                pair = (ts[i], ts[i + 1])
                w31 = w31 * v2_31[pair]
                w22 = w22 * v2_22[pair]
                i += 2
            if i < n:
                t = ts[i]
                w31 = w31 * v1_31[t]
                w22 = w22 * v1_22[t]
            if self._check_diag(ts, w31, w22):
                out.append(ts)
        return out


def check_relations(rep):
    err = mp.mpf(0)
    for lam, G in rep.G.items():
        I = mp.eye(len(TAB[lam]))
        for g in G:
            err = max(err, mp.mnorm((g - rep.q * I) * (g + I / rep.q), 1))
        err = max(err, mp.mnorm(G[0] * G[1] * G[0] - G[1] * G[0] * G[1], 1))
        err = max(err, mp.mnorm(G[1] * G[2] * G[1] - G[2] * G[1] * G[2], 1))
        err = max(err, mp.mnorm(G[0] * G[2] - G[2] * G[0], 1))
    return err


def perm(ts):
    p = list(range(4))
    for t in ts:
        s = int(t[1]) + 1
        for g in (s, s + 1):
            p[g - 1], p[g] = p[g], p[g - 1]
    return tuple(p)


def minchar(ts, q):
    c = Rep(q).chars(ts)
    k = min(c, key=c.get)
    return c[k], k


def threshold(ts, lo=None, hi=None, step=None):
    with mp.workdps(max(40, mp.mp.dps)):
        lo = mp.mpf(1) if lo is None else lo
        hi = mp.mpf(2) if hi is None else hi
        step = mp.mpf("0.001") if step is None else step
        q = lo + step
        while q <= hi:
            v, _ = minchar(ts, q)
            if v < 0:
                a, b = q - step, q
                for _ in range(40):
                    mid = (a + b) / 2
                    if minchar(ts, mid)[0] < 0:
                        b = mid
                    else:
                        a = mid
                return b, minchar(ts, b)[1]
            q += step
        return None, None


def main() -> int:
    with mp.workdps(max(40, mp.mp.dps)):
        return _main()


def _main() -> int:
    rep0 = Rep(Q0)
    rel = check_relations(rep0)
    print("relations err at q0:", mp.nstr(rel, 5))
    ref = json.loads((HERE / "gg-four-strand.witness.json").read_text())["results"]
    t2_mismatch = 0
    for m in range(1, 7):
        for ts in itertools.product(TYPES, repeat=m):
            c = rep0.chars(ts)
            r = ref[".".join(ts)]
            ok = all(v >= -mp.mpf(10) ** -30 for v in c.values())
            if ok != r["passes_alone"] or abs(min(c.values()) - mp.mpf(r["min_char"])) > mp.mpf(10) ** -6:
                t2_mismatch += 1
                print("T2 mismatch", ts, mp.nstr(min(c.values()), 10), r)
                break
        if t2_mismatch:
            break
    t2 = rel < mp.mpf(10) ** -30 and t2_mismatch == 0
    print(f"[{'PASS' if t2 else 'FAIL'}] T2 independent rep reproduces the witness")
    if not t2:
        return 1
    rows = {}
    rep_cache = {}
    rng = random.Random(0)
    for m in [int(x) for x in sys.argv[1:]] or (3, 4, 5, 6, 9, 12):
        if m <= 6:
            words = [ts for ts in itertools.product(TYPES, repeat=m) if perm(ts) == (0, 1, 2, 3)]
            mode = "exhaustive"
        else:
            words, seen = [], set()
            while len(words) < 2000:
                ts = tuple(rng.choice(TYPES) for _ in range(m))
                if perm(ts) == (0, 1, 2, 3) and ts not in seen:
                    seen.add(ts)
                    words.append(ts)
            mode = "sample-2000-seed0"
        blocks = None
        if words and m % 4 == 0 and m >= 8:
            blocks = [tuple(ts[i:i + 4] for i in range(0, m, 4)) for ts in words]
        elif words and m % 3 == 0 and m >= 6:
            blocks = [tuple(ts[i:i + 3] for i in range(0, m, 3)) for ts in words]
        best = None
        q = mp.mpf(1)
        step = mp.mpf("0.001")
        while words and best is None and q < 2:
            q += step
            rep = rep_cache.get(q)
            if rep is None:
                rep = Rep(q)
                rep_cache[q] = rep
            failing = rep.failing_words(words, blocks)
            if failing:
                cands = []
                for ts in failing:
                    a, b = q - step, q
                    for _ in range(40):
                        mid = (a + b) / 2
                        if minchar(ts, mid)[0] < 0:
                            b = mid
                        else:
                            a = mid
                    cands.append((b, minchar(ts, b)[1], ts))
                best = min(cands, key=lambda c: c[0])
        if best is None:
            rows[m] = {"mode": mode, "n_words": len(words), "q_star_min": None}
            print(m, mode, len(words), "no failure on [1,2]")
            continue
        rows[m] = {"mode": mode, "n_words": len(words), "q_star_min": mp.nstr(best[0], 15),
                   "m_times_excess": mp.nstr(m * (best[0] - 1), 10), "first_failing_char": str(best[1]),
                   "minimiser": ".".join(best[2])}
        print(m, rows[m], flush=True)
        print('progress: m done', m, flush=True)
    wb = WitnessBuilder("gg-four-strand-pure-threshold", engine="mpmath", output_dir=HERE)
    wb.add_assertion("T2_independent_rep_hecke_relations_at_q0", computed=mp.nstr(rel, 6), expected="0",
                     tolerance="1e-30", source="check_relations (max matrix 1-norm of the relation residuals)")
    wb.add_assertion("T2_independent_rep_reproduces_witness", computed=str(t2_mismatch), expected="0",
                     source="gg-four-strand.witness.json (count of words whose pass flag or min character disagrees)")
    wb.save({"q0Anchor": "proton", "q0AnchorReason": "via h2_one_rule (cf.Q, proton pin)",
             "description": "PROBE (bean qou-a1hh, amendment 3): q-threshold of reading 3 on pure gg words on "
                            "4 strands; independent seminormal rep at variable q. Scope (a); nothing wired.",
             "weight_family": "markov_y_lambda_convention_D", "relations_err_q0": mp.nstr(rel, 5),
             "results": {str(k): v for k, v in rows.items()}})
    return 0


if __name__ == "__main__":
    sys.exit(main())
