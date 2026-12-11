#!/usr/bin/env python3
"""Exploratory probe (owner card, standing pick): the pair-spin split of one bond at the
unitary shadow of the pin, q_u = exp(i log q0). q0 itself is unchanged; nothing here is
wired or adopted.

Same construction as trace_bond_spin_channels.py, in complex ball arithmetic (acb, 200
bits): the two-row seminormal representation of H_6 at q_u, the spin-1/2 projector from
each nucleon's full twist, pair spin j = 1 on (4,2) and j = 0 on (3,3). The orthogonal
form is used, as in the corpus engine; at |q| = 1 its entries are real-analytic in q and
the representation is unitary. Readings: ratio = tr(Pi x e)/tr(Pi x), bonds = -log|ratio|/log[2]
with [2] = q + 1/q = 2 cos(log q0).
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE.parent / "probes" / "bond_word_cupcap"))
import flint  # noqa: E402
from flint import acb, acb_mat  # noqa: E402
import bond_word_cupcap_probe as B  # noqa: E402

flint.ctx.prec = 200


class TwoRowC:
    def __init__(self, n, q):
        h = q - 1 / q
        two = q + 1 / q
        self.blocks = []
        for r in range(n // 2 + 1):
            syts = []

            def rec(pos, c0, c1, cur):
                if pos == n:
                    syts.append(tuple(cur)); return
                if c0 < n - r:
                    rec(pos + 1, c0 + 1, c1, cur + [0])
                if c1 < r and c1 < c0:
                    rec(pos + 1, c0, c1 + 1, cur + [1])
            rec(0, 0, 0, [])
            idx = {s: i for i, s in enumerate(syts)}
            cts = []
            for s in syts:
                c0 = c1 = 0; ct = []
                for row in s:
                    if row == 0:
                        ct.append(c0); c0 += 1
                    else:
                        ct.append(c1 - 1); c1 += 1
                cts.append(ct)
            dim = len(syts)
            gens = []
            for g in range(n - 1):
                m = acb_mat(dim, dim)
                for i in range(dim):
                    d = cts[i][g + 1] - cts[i][g]
                    if d == 1:
                        m[i, i] = q
                    elif d == -1:
                        m[i, i] = -1 / q
                    else:
                        m[i, i] = h / (1 - q ** (-2 * d))
                        sw = list(syts[i]); sw[g], sw[g + 1] = sw[g + 1], sw[g]
                        j = idx[tuple(sw)]
                        qd = (q ** abs(d) - q ** (-abs(d))) / h
                        m[i, j] = (1 - 1 / (qd * qd)).sqrt()
                gens.append(m)
            mq = n - 2 * r + 1
            weight = ((q ** mq - q ** (-mq)) / h) / two ** n
            self.blocks.append((dim, gens, weight))


def main() -> int:
    q0 = B.q
    q = acb(0, q0.log()).exp()
    h = q - 1 / q
    two = q + 1 / q
    rep = TwoRowC(6, q)

    def mat(gens, one, word):
        acc = one
        for kind, g in word:
            s = gens[g]
            acc = acc * {"S": s, "I": s - h * one, "A": s - (h / 2) * one, "E": q * one - s}[kind]
        return acc

    def tr(M, d):
        return sum((M[i, i] for i in range(d)), acb(0))

    nuc = {"p": B.proton, "n": B.neutron, "1": lambda k: []}
    out = {"q_u": [float(q.real.mid()), float(q.imag.mid())], "two": float(two.real.mid())}
    L = [f"Unitary shadow q_u = exp(i log q0) = {float(q.real.mid()):.6f} + {float(q.imag.mid()):.6f} i; "
         f"[2] = {float(two.real.mid()):.6f}. Exploratory; q0 unchanged; nothing wired.", ""]
    for order in ("11", "pn", "np", "pp", "nn"):
        x = [l for k, ch in enumerate(order) for l in nuc[ch](3 * k)]
        rec, t0s, t1s = {}, acb(0), acb(0)
        for r, (dim, gens, w) in enumerate(rep.blocks):
            j = (6 - 2 * r) // 2
            if j > 1:
                continue
            one = acb_mat(dim, dim)
            for i in range(dim):
                one[i, i] = 1
            Pi = one
            for k in (0, 1):
                D = mat(gens, one, [("S", 3 * k), ("S", 3 * k + 1)] * 3) - q ** 6 * one
                Pi = Pi * (D * (1 / (tr(D * D, dim) / tr(D, dim))))
            t0 = w * tr(Pi * mat(gens, one, x), dim)
            t1 = w * tr(Pi * mat(gens, one, x + [("E", 2)]), dim)
            ratio = t1 / t0
            rec[f"j{j}"] = {"share_re": float(t0.real.mid()), "share_im": float(t0.imag.mid()),
                            "ratio_re": float(ratio.real.mid()), "ratio_im": float(ratio.imag.mid()),
                            "bonds_abs": float((-abs(ratio).log() / two.real.log()).mid())}
            t0s += t0; t1s += t1
        tot = t1s / t0s
        rec["total_ratio"] = [float(tot.real.mid()), float(tot.imag.mid())]
        rec["total_bonds_abs"] = float((-abs(tot).log() / two.real.log()).mid())
        out[order] = rec
        f = lambda v: (f"ratio {v['ratio_re']:+.5f}{v['ratio_im']:+.5f}i, |.| {v['bonds_abs']:.4f} bonds, "
                       f"share {v['share_re']:+.2e}{v['share_im']:+.2e}i")
        L.append(f"- {order}: total {rec['total_bonds_abs']:.6f} bonds; j=1 {f(rec['j1'])}; j=0 {f(rec['j0'])}")
    (_HERE / "trace_bond_spin_channels_unitary.out.md").write_text("\n".join(L) + "\n")
    (_HERE / "trace_bond_spin_channels_unitary.out.json").write_text(json.dumps(out, indent=1) + "\n")
    print("\n".join(L))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
