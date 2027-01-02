#!/usr/bin/env python3
"""Addendum-2 scan (bean qou-3q7t): sign of the Pauli-allowed (lambda_1 <= 4) part of the connected
channel at A = 5 for many positive braid words. Convention D, proton pin, mpmath 50 dps. No measured
value enters. Preregistration: pauli_column_cap_preregistration.md, Addendum 2."""
import json
import random
import sys
from pathlib import Path

import mpmath as mm
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import a3_connected_channel_forward as F  # noqa: E402
import a3_pauli_column_cap as P  # noqa: E402

A = 5
lams = list(P.partitions(A))
reps = {l: P.gens(l) for l in lams}
dims = {l: len(P.tableaux(l)) for l in lams}


def weights():
    Mat = mm.matrix(len(lams), len(lams)); rhs = mm.matrix(len(lams), 1)
    for a, mu in enumerate(lams):
        w, word = P.coxeter_rep(mu)
        rhs[a] = F.tr_T(w)
        for b, l in enumerate(lams):
            M = mm.eye(dims[l])
            for i in word:
                M = M * reps[l][i]
            Mat[a, b] = sum(M[k, k] for k in range(dims[l]))
    y = mm.lu_solve(Mat, rhs)
    return {l: y[b] for b, l in enumerate(lams)}


Y = weights()
rho_cache = {}


def chi(l, w):
    key = (l, w)
    if key not in rho_cache:
        M = P.rho(w, reps[l], dims[l])
        rho_cache[key] = sum(M[k, k] for k in range(dims[l]))
    return rho_cache[key]


def blocks(word):
    x = {tuple(range(A)): mm.mpf(1)}
    for i in word:
        x = F.mul_T(x, i)
    full = set(range(A - 1))
    X = {w: v for w, v in x.items() if F.support(w) == full}
    zA = F.z ** (A - 1)
    return {l: Y[l] * sum(v * chi(l, w) for w, v in X.items()) / zA for l in lams if abs(Y[l]) > mm.mpf(10) ** -40}


c = [0, 1, 2, 3]
words = {f"c^{k}": c * k for k in range(4, 8)}
words["Delta^2 s1"] = c * 5 + [0]
words["chain s_i^3"] = [0, 0, 0, 1, 1, 1, 2, 2, 2, 3, 3, 3]
rng = random.Random(11815)
while len(words) < 36:
    L = rng.randint(8, 20)
    w = [rng.randrange(4) for _ in range(L)]
    if set(w) == {0, 1, 2, 3}:
        words["rand" + "".join(map(str, w))] = w
out = {}
for name, w in words.items():
    b = blocks(w)
    allowed = mm.fsum(v for l, v in b.items() if l[0] <= 4)
    out[name] = {"blocks": {str(l): mm.nstr(v, 8) for l, v in b.items()}, "allowed": mm.nstr(allowed, 10)}
    print(name, out[name]["allowed"], out[name]["blocks"], flush=True)
neg = sum(1 for v in out.values() if mm.mpf(v["allowed"]) < 0)
print(f"allowed sum negative for {neg} of {len(out)} words")
from qou_substrate.witness import WitnessBuilder as _WB
_payload = {"schema": "witness/v1", "scriptFile": "computations/probes/a3_connected_channel/a3_pauli_allowed_sign_scan.py",
            "audit_only": True, "free_parameters": 0, "q0Anchor": "proton", "convention": "D", "A": A,
            "reads_measured_values": False, "negative_count": neg, "n_words": len(out), "result": out}
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
(HERE / "a3_pauli_allowed_sign_scan.witness.json").write_text(json.dumps(_payload, indent=1, default=_mpf_json_default) + "\n")
