#!/usr/bin/env python3
"""normal_form_reduction_probe.py — Hecke normal-form expansion of bond words: h-degree vs merge shift (bean qou-brng).

For a bond word K on the A-nucleon gamma-gamma nucleus (prefix x = V(0)^3 per nucleon), expand K in
the Hecke normal form sum_w c_w(h) T_w (T_w T_s = T_ws if the length goes up, else h T_w + T_ws;
sigma^-1 = sigma - h), and evaluate the Markov trace ratio r = tau(x K) / tau(x) term by term,
rho(w) = tau(x T_w) / tau(x), with the Ocneanu recursion tau(a T_{n-1} b) = z tau(a b).

Checks:
 R1  the Ocneanu recursion reproduces the independent Schur-Weyl trace (binding_ceiling_q0.sw_trace);
 R2  every term's lowest h-degree k and merge shift d satisfy k >= |d| and k = d (mod 2)
     (Lean: QOU/Nuclear/StrandRoutingReductionBound.lean);
 R3  the lowest h-degree equals |d| exactly in every merge-shift group of the tested words;
 R4  sum of the term contributions equals the trace ratio of the bond word.
Reports the share of r carried by each merge shift d (the reductions do not truncate at q0: the
shares alternate in sign and exceed 1), and the range of rho(w) by merge count.
Words: the 8 A = 4 passers above the pair bound (binding_merge_cap/core-extension-A4-x4-m8.jsonl)
and the A = 3 word V2V3V4V2. Proton pin q0, mpmath 40 dps. Nothing fitted; AME not read.
"""
from __future__ import annotations
import collections, functools, json, os, re, sys
from pathlib import Path
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default

HERE = Path(__file__).resolve().parent
PROBES = HERE.parent
sys.path.insert(0, str(PROBES / "binding_ceiling_q0"))
import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(40)  # raise precision before any mpf is built


def load(A):
    sys.argv = [sys.argv[0], "1", str(A)]
    for m in ("binding_ceiling_q0_probe",):
        sys.modules.pop(m, None)
    import binding_ceiling_q0_probe as b
    return b


def merges(w):
    seen, c = set(), 0
    for i in range(len(w)):
        if i not in seen:
            c += 1
            j = i
            while j not in seen:
                seen.add(j); j = w[j]
    return len(w) - c


def mul_s(elem, s, shift, H):
    out = {}
    for w, c in elem.items():
        ws = list(w); ws[s], ws[s + 1] = ws[s + 1], ws[s]; ws = tuple(ws)
        out[ws] = out.get(ws, 0) + c
        if w[s] > w[s + 1]:
            out[w] = out.get(w, 0) + H * c
        if shift:
            out[w] = out.get(w, 0) + shift * c
    return {k: v for k, v in out.items() if v != 0}


def mul_s_poly(elem, s, inv):
    """elem * sigma_s (or sigma_s^-1) with coefficients as {h-degree: integer}."""
    out = {}
    for w, poly in elem.items():
        ws = list(w); ws[s], ws[s + 1] = ws[s + 1], ws[s]; ws = tuple(ws)
        for d, c in poly.items():
            out.setdefault(ws, {}); out[ws][d] = out[ws].get(d, 0) + c
            if w[s] > w[s + 1]:
                out.setdefault(w, {}); out[w][d + 1] = out[w].get(d + 1, 0) + c
            if inv:
                out.setdefault(w, {}); out[w][d + 1] = out[w].get(d + 1, 0) - c
    return {w: {d: c for d, c in p.items() if c} for w, p in out.items() if any(p.values())}


def run(A, words, out):
    b = load(A)
    N, H = 3 * A, b.H
    Z = b.sw_trace([(0, False)])

    @functools.lru_cache(maxsize=None)
    def tau(w):
        n = len(w)
        if n <= 1:
            return mp.mpf(1)
        if w[-1] == n - 1:
            return tau(w[:-1])
        p = w.index(n - 1)
        wp = list(w)
        for k in range(p, n - 1):
            wp[k], wp[k + 1] = wp[k + 1], wp[k]
        e = {tuple(wp[:-1]): mp.mpf(1)}
        for k in range(n - 3, p - 1, -1):
            e = mul_s(e, k, 0, H)
        return Z * mp.fsum(c * tau(u) for u, c in e.items())

    def expand_num(word):
        e = {tuple(range(N)): mp.mpf(1)}
        for (s, inv) in word:
            e = mul_s(e, s, -H if inv else 0, H)
        return e

    x = [(s + 3 * a, i) for a in range(A) for (s, i) in b.V(0) * 3]
    EX = expand_num(x)
    trx = mp.fsum(c * tau(w) for w, c in EX.items())
    out["R1_dev"] = max(out.get("R1_dev", mp.mpf(0)), abs(trx - b.sw_trace(x)))

    def reduced(w):
        w, r = list(w), []
        while True:
            for s in range(len(w) - 1):
                if w[s] > w[s + 1]:
                    w[s], w[s + 1] = w[s + 1], w[s]; r.append(s); break
            else:
                return r[::-1]

    @functools.lru_cache(maxsize=None)
    def rho(w):
        e = dict(EX)
        for s in reduced(w):
            e = mul_s(e, s, 0, H)
        return mp.fsum(c * tau(u) for u, c in e.items()) / trx

    for wd in words:
        gens = [int(t) for t in re.findall(r"V(\d+)", wd)]
        K = [lt for s in gens for lt in b.V(s)]
        e = {tuple(range(N)): {0: 1}}
        for (s, inv) in K:
            e = mul_s_poly(e, s, inv)
        m0 = merges(b.perm(K))
        parts, lo, by_m = collections.defaultdict(lambda: mp.mpf(0)), {}, collections.defaultdict(list)
        for w, poly in e.items():
            d, k = merges(w) - m0, min(poly)
            out["R2_ok"] = out.get("R2_ok", True) and all(kk >= abs(d) and (kk - d) % 2 == 0 for kk in poly)
            lo[d] = min(lo.get(d, 10 ** 9), k)
            parts[d] += mp.fsum(c * H ** kk for kk, c in poly.items()) * rho(w)
            by_m[merges(w)].append(rho(w))
        r = mp.fsum(parts.values())
        tr_full = b.sw_trace(x + K) / b.sw_trace(x)
        out["R3_ok"] = out.get("R3_ok", True) and all(lo[d] == abs(d) for d in lo)
        out["R4_dev"] = max(out.get("R4_dev", mp.mpf(0)), abs(r - tr_full))
        out["words"].append({
            "A": A, "word": wd, "merges": m0, "normal_form_terms": len(e),
            "minus_ln_r_over_ln2": mp.nstr(-mp.log(r) / mp.log(2), 12),
            "share_by_merge_shift": {str(d): mp.nstr(parts[d] / r, 6) for d in sorted(parts)},
            "rho_range_by_merges": {str(m): [mp.nstr(min(v), 5), mp.nstr(max(v), 5)] for m, v in sorted(by_m.items())}})
        print(json.dumps(out["words"][-1], default=_mpf_json_default), flush=True)


def main():
    out = {"words": []}
    run(3, ["V2V3V4V2"], out)
    ck = PROBES / "binding_merge_cap" / "core-extension-A4-x4-m8.jsonl"
    run(4, [json.loads(l)["word"] for l in ck.read_text().splitlines() if json.loads(l)["pass_q0"]], out)
    out["R1_dev"], out["R4_dev"] = mp.nstr(out["R1_dev"], 3), mp.nstr(out["R4_dev"], 3)
    assert out["R2_ok"] and out["R3_ok"]
    assert mp.mpf(out["R1_dev"]) < mp.mpf("1e-30") and mp.mpf(out["R4_dev"]) < mp.mpf("1e-30")
    from qou_substrate.witness import WitnessBuilder as _WB, atomic_write_json
    w = {"probe": "normal_form_reduction", "beans": ["qou-brng"], "scriptFile": os.path.basename(__file__),
         "data": out}
    _WB.stamp_staleness_metadata(w, script_path=__file__, q0_anchor="proton",
                                 q0_anchor_reason="q0 enters through the corpus helpers (proton pin)")
    atomic_write_json(str(HERE / "normal-form-reduction.witness.json"), w)
    print(json.dumps({k: v for k, v in out.items() if k != "words"}, default=_mpf_json_default))


if __name__ == "__main__":
    main()
