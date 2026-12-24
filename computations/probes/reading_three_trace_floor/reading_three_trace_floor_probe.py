#!/usr/bin/env python3
"""reading_three_trace_floor_probe.py — a length-free ceiling on binding from reading 3 (bean qou-brng).

The Markov trace is tau = sum over two-row lambda of y(lambda) chi_lambda with y(lambda) = [l1-l2+1]/[2]^n >= 0.
Reading 3 at the top level says chi_lambda(xK) >= 0 for every lambda. On the one-dimensional block lambda = (n)
every sigma acts by q, so every bond letter V(s) = sigma_s sigma_{s+1}^{-1} acts by 1 and chi_(n)(xK) = 1 for every
bond word (Lean: QOU/Nuclear/ReadingThreeTraceFloor.lean, bond_word_scalar). Hence tau(xK) >= y((n)) = [n+1]/[2]^n
(weight_le_trace), and with tau(x) = tau_3(V^3)^A (the trace is multiplicative over disjoint nucleons, checked here)

    -ln r / ln 2  <=  A log2(tau_3(V^3) [2]^3) - log2 [3A+1]          for EVERY word length,

the q-analogue of the classical reading-3 merge cap n - log2(n+1) (PR 9590).
Checks: F1 chi_(n)(xK) = 1 on sample bond words; F2 tau(x) = tau_3(V^3)^A; F3 every known passer reads below the
ceiling (corpus witnesses at A = 2, 3, the core-extension passers at A = 4, 5, and the annealing hits).
Proton pin, mpmath 40 dps. Nothing fitted; AME not read.
"""
from __future__ import annotations
import json, os, re, sys
from pathlib import Path
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(40)  # raise precision before any mpf is built
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default

HERE = Path(__file__).resolve().parent
P = HERE.parent
sys.path.insert(0, str(P / "binding_ceiling_q0"))


def load(A):
    sys.argv = [sys.argv[0], "1", str(A)]
    sys.modules.pop("binding_ceiling_q0_probe", None)
    import binding_ceiling_q0_probe as b
    return b


b1 = load(1)
Q = b1.Q
qint = lambda k: (Q ** k - Q ** -k) / (Q - 1 / Q)  # noqa: E731
t3, _ = b1.corpus_trace_and_pass(b1.V(0) * 3)
out = {"tau3_V3": mp.nstr(t3, 30), "ceiling_bits": {}, "checks": {}}
for A in range(1, 7):
    out["ceiling_bits"][str(A)] = mp.nstr(A * mp.log(t3 * qint(2) ** 3, 2) - mp.log(qint(3 * A + 1), 2), 12)

# F1, F2 on A = 2, 3, 4 with sample words
f1, f2 = mp.mpf(0), mp.mpf(0)
samples = {2: [[1], [2, 1, 3], [1, 2, 3, 2, 1]], 3: [[2, 5], [1, 4, 2, 5, 3]], 4: [[9, 8, 1, 4, 2, 5, 7, 9, 5, 0]]}
for A, words in samples.items():
    b = load(A)
    N = 3 * A
    x = [(s + 3 * a, i) for a in range(A) for (s, i) in b.V(0) * 3]
    tx, _ = b.corpus_trace_and_pass(x)
    f2 = max(f2, abs(tx - t3 ** A))
    for w in words:
        d = b.base.diag_of(b.corpus_letters(x + [lt for s in w for lt in b.V(s)]), N)
        f1 = max(f1, abs(d[(N,)][0] - 1))
out["checks"]["F1_trivial_block_character_is_1_max_dev"] = mp.nstr(f1, 3)
out["checks"]["F2_tau_x_multiplicative_max_dev"] = mp.nstr(f2, 3)

# F3 known passers
known = []
for A, f in ((2, P / "binding_ceiling_q0" / "binding-ceiling-q0.witness.json"),
             (3, P / "binding_ceiling_q0" / "binding-ceiling-q0-A3.witness.json")):
    d = json.loads(f.read_text())
    d = d.get("data", d)
    known += [(A, mp.mpf(p["minus_ln_r"]) / mp.log(2), p["word"]) for p in d["passing"] if p.get("minus_ln_r")]
for f in (P / "binding_merge_cap").glob("core-extension-A*-binding.json"):
    A = int(re.search(r"A(\d)", f.name).group(1))
    known += [(A, mp.mpf(r["minus_ln_r_over_ln2"]), r["word"]) for r in json.loads(f.read_text())]
rv = P / "readout_vs_merges" / "readout-vs-merges.witness.json"
if rv.exists():
    known += [(r["A"], mp.mpf(r["bits"]), r["word"]) for r in json.loads(rv.read_text())["data"]]
worst = {}
for A, bits, w in known:
    gap = mp.mpf(out["ceiling_bits"][str(A)]) - bits
    if str(A) not in worst or gap < worst[str(A)][0]:
        worst[str(A)] = (gap, bits, w)
out["checks"]["F3_known_passers"] = len(known)
out["closest_to_ceiling"] = {A: {"bits": mp.nstr(v[1], 10), "gap": mp.nstr(v[0], 6), "word": v[2]}
                             for A, v in sorted(worst.items())}
assert mp.mpf(out["checks"]["F1_trivial_block_character_is_1_max_dev"]) < mp.mpf("1e-30")
assert mp.mpf(out["checks"]["F2_tau_x_multiplicative_max_dev"]) < mp.mpf("1e-30")
assert all(v[0] > 0 for v in worst.values())
from qou_substrate.witness import WitnessBuilder as _WB, atomic_write_json  # noqa: E402
wt = {"probe": "reading_three_trace_floor", "beans": ["qou-brng"], "scriptFile": os.path.basename(__file__), "data": out}
_WB.stamp_staleness_metadata(wt, script_path=__file__, q0_anchor="proton", q0_anchor_reason="corpus helpers at the proton pin")
atomic_write_json(str(HERE / "reading-three-trace-floor.witness.json"), wt)
print(json.dumps(out, indent=1, default=_mpf_json_default))
