#!/usr/bin/env python3
"""connected_channel_a_ge_3_probe.py — connected channel of the Markov trace beyond the deuteron.

Bean qou-3q7t (re-scoped 2026-12-05). Audit: docs/audits/2026-12-05-connected-channel-a-ge-3.md.
AUDIT ONLY, zero fit, nothing wired, reads no measured value.

For x ∈ H_A(q) write x = Σ_w c_w T_w (T_s² = h T_s + 1). The connected part keeps the w whose
reduced words use every generator (closure of T_w connected); the rest lie in proper parabolic
subalgebras (split channels). Reading:  R_A(x) = tr(conn x) / tr(σ_1⋯σ_{A−1}),  tr = convention-D
Ocneanu trace. At A = 2, x = σ³: R_2 = ∇₃(h) = 1 + h² (the wired deuteron row, #11448).
Three generalisations of σ³ are reported side by side; none is chosen here.
"""
import json
import sys
from pathlib import Path

_PROBE = Path(__file__).resolve().parents[1] / "deuteron_descent_split" / "deuteron_descent_split_probe.py"
exec(_PROBE.read_text().replace('if __name__ == "__main__":', 'if False:'))
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
set_compute_dps(30)
# Hecke algebra H_n on permutations (tuples), T_s^2 = h T_s + 1
def smul(p,s):  # p * s_s (swap positions s,s+1)
    l=list(p); l[s],l[s+1]=l[s+1],l[s]; return tuple(l)
def length(p): return sum(1 for i in range(len(p)) for j in range(i+1,len(p)) if p[i]>p[j])
def mul_gen(x,s):
    out={}
    for w,c in x.items():
        ws=smul(w,s)
        if length(ws)>length(w): out[ws]=out.get(ws,0)+c
        else:
            out[w]=out.get(w,0)+h*c; out[ws]=out.get(ws,0)+c
    return out
def word_elem(n,word):
    x={tuple(range(n)):mm.mpf(1)}
    for s in word: x=mul_gen(x,s)
    return x
def reduced_word(p):
    p=list(p); w=[]
    # bubble sort: find descent
    while True:
        for i in range(len(p)-1):
            if p[i]>p[i+1]:
                p[i],p[i+1]=p[i+1],p[i]; w.append(i); break
        else: break
    return w[::-1]
def support(p):
    return set(reduced_word(p))
def tr_word(n,word):
    P=list(parts(n)); Z=sum(schur(l)*f(l) for l in P)
    return sum(schur(l)/Z*chi(l,[(g,'sigma') for g in word]) for l in P if len(l)<=2)
def tr_elem(n,x):
    return sum(c*tr_word(n,reduced_word(w)) for w,c in x.items())
def conn(n,x):
    return {w:c for w,c in x.items() if support(w)==set(range(n-1))}
def delta(n):  # half twist reduced word
    return [i for k in range(n-1,0,-1) for i in range(k)]


def main():
    x = word_elem(2, [0, 0, 0])
    assert abs(tr_elem(2, conn(2, x)) / tr_word(2, [0]) - (1 + h ** 2)) < mm.mpf(10) ** -25
    words = {"half_twist_cubed": lambda n: delta(n) * 3,
             "coxeter_cubed": lambda n: list(range(n - 1)) * 3,
             "full_twist_times_coxeter": lambda n: delta(n) * 2 + list(range(n - 1))}
    res = {}
    for name, wf in words.items():
        row = {}
        for n in (2, 3, 4):
            c = conn(n, word_elem(n, wf(n)))
            row[str(n)] = tr_elem(n, c) / tr_word(n, list(range(n - 1)))
        res[name] = {"R_A": {k: mm.nstr(v, 15) for k, v in row.items()},
                     "R3_over_R2": mm.nstr(row["3"] / row["2"], 10),
                     "R4_over_R2": mm.nstr(row["4"] / row["2"], 10)}
    print(json.dumps(res, indent=1))
    w = {"schema": "witness/v1",
         "scriptFile": "computations/probes/connected_channel_a_ge_3/connected_channel_a_ge_3_probe.py",
         "computation": "connected-channel-a-ge-3", "audit_only": True, "free_parameters": 0,
         "reads_measured_values": False, "q0Anchor": "proton", "convention": "D", "result": res}
    from qou_substrate.witness import WitnessBuilder as _WB
    _WB.stamp_staleness_metadata(w, script_path=__file__, engine="mpmath", q0_anchor="proton")
    Path(__file__).with_name("connected_channel_a_ge_3_probe.witness.json").write_text(
        json.dumps(w, indent=1, ensure_ascii=False) + "\n")


if __name__ == "__main__":
    main()
