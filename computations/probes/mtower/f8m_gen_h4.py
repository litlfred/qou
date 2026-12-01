"""Generate the H4 normal-form model (Lean) from S4 combinatorics. Exact (sympy), no float64.

Basis: T_w, w in S4, indexed in BFS order with the shortlex-first reduced word.
Right action of sigma_i on coefficient vectors: (v s_i)_u = v_{u s_i} + [l(u s_i) < l(u)] h v_u.
"""
from __future__ import annotations
import itertools
import sys

N = 4
GENS = range(N - 1)


def rmul(w, i):
    w = list(w)
    w[i], w[i + 1] = w[i + 1], w[i]
    return tuple(w)


def length(w):
    return sum(1 for a, b in itertools.combinations(range(N), 2) if w[a] > w[b])


def elements():
    e = tuple(range(N))
    order, word = [e], {e: []}
    k = 0
    while k < len(order):
        u = order[k]
        for i in GENS:
            v = rmul(u, i)
            if v not in word and length(v) == length(u) + 1:
                word[v] = word[u] + [i]
                order.append(v)
        k += 1
    order.sort(key=lambda w: (length(w), word[w]))
    return order, word


ORDER, WORD = elements()
IDX = {w: k for k, w in enumerate(ORDER)}
LEN = [length(w) for w in ORDER]
assert len(ORDER) == 24


def action_rows(i):
    """For each u: (index of u s_i, descent?)."""
    rows = []
    for u in ORDER:
        us = rmul(u, i)
        rows.append((IDX[us], length(us) < length(u)))
    return rows


if __name__ == "__main__" and len(sys.argv) == 1:
    for k, w in enumerate(ORDER):
        print(k, w, WORD[w], LEN[k])
    for i in GENS:
        print(i, action_rows(i))


def vec(entries):
    return "![" + ", ".join(entries) + "]"


def emit_model() -> str:
    out = []
    for i in GENS:
        ents = []
        for k, (j, desc) in enumerate(action_rows(i)):
            ents.append(f"v {j} + h * v {k}" if desc else f"v {j}")
        out.append(f"/-- Right action of `σ{i}`: `(v σ)_u = v_(u s) + [u s < u] h v_u`. -/\n"
                   f"def ms{i} (h : R) (v : Fin 24 → R) : Fin 24 → R :=\n  " + vec(ents))
    words = ", ".join("[" + ", ".join(str(c) for c in WORD[w]) + "]" for w in ORDER)
    lens = ", ".join(str(x) for x in LEN)
    out.append(f"/-- The shortlex reduced word of each basis element. -/\n"
               f"def word : Fin 24 → List (Fin 3) := ![{words}]")
    out.append(f"/-- Coxeter length. -/\ndef len : Fin 24 → ℕ := ![{lens}]")
    return "\n\n".join(out)


if len(sys.argv) > 1 and sys.argv[1] == "model":
    print(emit_model())


def lmul(w, i):
    """Left multiplication s_i * w: swap the values i, i+1 in the one-line notation."""
    return tuple(i + 1 if x == i else i if x == i + 1 else x for x in w)


def left_rows(i):
    rows = []
    for u in ORDER:
        su = lmul(u, i)
        rows.append((IDX[su], length(su) < length(u)))
    return rows


def emit_left() -> str:
    out = []
    for i in GENS:
        ents = []
        for k, (j, desc) in enumerate(left_rows(i)):
            ents.append(f"v {j} + h * v {k}" if desc else f"v {j}")
        out.append(f"/-- Left action of `σ{i}`: `(σ v)_u = v_(s u) + [s u < u] h v_u`. -/\n"
                   f"def ml{i} (h : R) (v : Fin 24 → R) : Fin 24 → R :=\n  " + vec(ents))
    # unit vectors e_j = T_{w_j}
    return "\n\n".join(out)


if len(sys.argv) > 1 and sys.argv[1] == "left":
    print(emit_left())
