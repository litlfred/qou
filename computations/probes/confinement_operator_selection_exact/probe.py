#!/usr/bin/env python3
"""Exact port of the confinement-operator-selection candidate table (preregistered).

Preregistration: docs/audits/2026-12-19-confinement-selection-exact-prereg.md
(written before the first run).

`computations/confinement-operator-selection.py` builds, in float64, the
normal form of each candidate confinement operator times the three typed
quark crossings C(0,1; s0) C(0,2; s0) C(1,2; s1) in H_3(q). This probe repeats
the same construction with exact sympy arithmetic over Q(q), using the same
rewriting rules, then evaluates at the proton-pinned q0 read as an exact
rational from the 50-digit string. It compares every recorded witness value
(nf, net, crossing_energy, n_demand, demand_magnitude) and every displayed
table figure (characters and tr_M at convention D, 3 decimals).

No float64: witness values are read as exact rationals from their decimal
strings, and the readout is decimal strings.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

import sympy as sp

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "tools/qou-substrate/python"))
from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402

q = sp.symbols("q", positive=True)
HA = q - 1 / q
Q0 = sp.Rational(Q_50_DIGIT_STR)

NF_BASIS = [(), (0,), (1,), (0, 1), (1, 0), (0, 1, 0)]
NF_NAMES = ["1", "s0", "s1", "L+", "L-", "e-"]
DEGREES = [0, 1, 1, 2, 2, 3]


def mul(a, b):
    out = {}
    for w1, c1 in a.items():
        for w2, c2 in b.items():
            w = w1 + w2
            out[w] = out.get(w, 0) + c1 * c2
    return out


def reduce_nf(terms):
    """Same rules as the float64 producer: s_i^2 -> HA s_i + 1, and
    s_i s_j s_i -> s_j s_i s_j when the triple decreases lexicographically."""
    changed = True
    while changed:
        changed = False
        new = {}
        for word, coeff in terms.items():
            if coeff == 0:
                continue
            done = False
            for pos in range(len(word) - 1):
                if word[pos] == word[pos + 1]:
                    i = word[pos]
                    pre, suf = word[:pos], word[pos + 2:]
                    new[pre + (i,) + suf] = new.get(pre + (i,) + suf, 0) + coeff * HA
                    new[pre + suf] = new.get(pre + suf, 0) + coeff
                    done = changed = True
                    break
            if done:
                continue
            for pos in range(len(word) - 2):
                a, b, c = word[pos], word[pos + 1], word[pos + 2]
                if a == c and abs(a - b) == 1 and (b, a, b) < (a, b, a):
                    nw = word[:pos] + (b, a, b) + word[pos + 3:]
                    new[nw] = new.get(nw, 0) + coeff
                    done = changed = True
                    break
            if not done:
                new[word] = new.get(word, 0) + coeff
        terms = {w: sp.simplify(c) for w, c in new.items()}
        terms = {w: c for w, c in terms.items() if c != 0}
    return terms


def expand_inverse(word):
    terms = {(): sp.Integer(1)}
    for g in word:
        new = {}
        if g >= 0:
            for w, c in terms.items():
                new[w + (g,)] = new.get(w + (g,), 0) + c
        else:
            i = -g - 1
            for w, c in terms.items():
                new[w + (i,)] = new.get(w + (i,), 0) + c
                new[w] = new.get(w, 0) - c * HA
        terms = new
    return terms


def crossing(ti, tj, gen):
    if ti == tj == "u":
        return {(gen,): sp.Integer(1)}
    if ti == tj == "d":
        return {(gen,): sp.Integer(1), (): -HA}
    return {(gen,): sp.Integer(1), (): -HA / 2}


CANDIDATES = {
    "B₃ = (σ₀σ₁⁻¹)³": reduce_nf(expand_inverse((0, -2, 0, -2, 0, -2))),
    "L₊ = σ₀σ₁": {(0, 1): sp.Integer(1)},
    "(σ₀σ₁)² (double Hopf)": reduce_nf(mul({(0, 1): 1}, {(0, 1): 1})),
    "e⁻ = σ₀σ₁σ₀ (trefoil)": {(0, 1, 0): sp.Integer(1)},
    "𝟏 (identity, no binding)": {(): sp.Integer(1)},
    "σ₀σ₁⁻¹ (single unit)": reduce_nf(expand_inverse((0, -2))),
}
_unit = expand_inverse((0, -2))
CANDIDATES["(σ₀σ₁⁻¹)² (partial B)"] = reduce_nf(mul(CANDIDATES["σ₀σ₁⁻¹ (single unit)"], _unit))
CANDIDATES["L₋ = σ₁σ₀"] = {(1, 0): sp.Integer(1)}
CANDIDATES["σ₁⁻¹σ₀⁻¹ (inv Hopf)"] = reduce_nf(expand_inverse((-2, -1)))

# characters of H_3(q) on the NF basis (exact)
CHI3 = [1, q, q, q**2, q**2, q**3]
CHI111 = [1, -1 / q, -1 / q, q**-2, q**-2, -q**-3]
CHI21 = [2, HA, HA, -1, -1, 0]
Y3 = (q**4 + 1) / (q**2 + 1) ** 2
Y21 = q**2 / (q**2 + 1) ** 2


def dec(x, n=30):
    return sp.N(x, n)


def main():
    W = json.loads((ROOT / "computations/confinement-operator-selection.witness.json").read_text())
    e_cross = HA / 2  # E_CROSS = HA/2 in q_parameter
    rec_e = sp.Rational(W["parameters"]["E_cross"])
    out = {"preregistration": "docs/audits/2026-12-19-confinement-selection-exact-prereg.md",
           "q0": Q_50_DIGIT_STR, "candidates": {}}
    max_abs = sp.Integer(0)
    worst = None
    demand_changes = []
    for nuc, qt in (("proton", "uud"), ("neutron", "udd")):
        out["candidates"][nuc] = {}
        for name, op in CANDIDATES.items():
            elem = dict(op)
            for i in range(3):
                for j in range(i + 1, 3):
                    elem = reduce_nf(mul(elem, crossing(qt[i], qt[j], min(i, j, 1))))
            vec = [sp.simplify(elem.get(b, 0)) for b in NF_BASIS]
            assert set(elem) <= set(NF_BASIS), elem.keys()
            v0 = [v.subs(q, Q0) for v in vec]
            net = sum(v0)
            ex = sum(abs(v0[k]) * DEGREES[k] for k in range(6)) * e_cross.subs(q, Q0)
            dem = [v for v in v0 if v < sp.Rational(-1, 10**10)]
            chi = [sum(c * x for c, x in zip(vec, CH)).subs(q, Q0) for CH in (CHI3, CHI21, CHI111)]
            tr = (Y3 * sum(c * x for c, x in zip(vec, CHI3)) + Y21 * sum(c * x for c, x in zip(vec, CHI21))).subs(q, Q0)
            rec = W["candidates"][nuc][name]
            diffs = [abs(v0[k] - sp.Rational(rec["nf"][k])) for k in range(6)]
            diffs += [abs(net - sp.Rational(rec["net"])),
                      abs(ex - sp.Rational(rec["crossing_energy"])),
                      abs(sum(abs(v) for v in dem) - sp.Rational(rec["demand_magnitude"]))]
            d = max(diffs)
            if d > max_abs:
                max_abs, worst = d, (nuc, name)
            if len(dem) != rec["n_demand"]:
                demand_changes.append((nuc, name, rec["n_demand"], len(dem)))
            out["candidates"][nuc][name] = {
                "nf_exact": [str(sp.factor(v)) for v in vec],
                "nf_at_q0": [str(dec(v)) for v in v0],
                "net": str(dec(net)),
                "crossing_energy": str(dec(ex)),
                "n_demand": len(dem),
                "demand_magnitude": str(dec(sum(abs(v) for v in dem))),
                "chi3": str(dec(chi[0], 12)), "chi21": str(dec(chi[1], 12)),
                "chi111": str(dec(chi[2], 12)), "tr_M": str(dec(tr, 12)),
                "max_abs_diff_vs_float64_witness": str(dec(d, 4)),
                "min_abs_nonzero_coeff": str(dec(min((abs(v) for v in v0 if v != 0), default=0), 6)),
            }
    out["E_cross_recorded_minus_exact"] = str(dec(abs(rec_e - e_cross.subs(q, Q0)), 4))
    out["max_abs_diff"] = str(dec(max_abs, 4))
    out["worst"] = worst
    out["demand_count_changes"] = demand_changes
    out["P1_pass"] = bool(max_abs < sp.Rational(1, 10**12))
    out["P3_pass"] = not demand_changes
    (Path(__file__).parent / "probe.out.json").write_text(json.dumps(out, indent=1, ensure_ascii=False) + "\n")
    print(json.dumps({k: out[k] for k in ("max_abs_diff", "worst", "demand_count_changes", "P1_pass", "P3_pass",
                                          "E_cross_recorded_minus_exact")}, ensure_ascii=False))


if __name__ == "__main__":
    main()
