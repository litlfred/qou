#!/usr/bin/env python3
"""He-4 pairing double count (issue #18788). Preregistration: PREREGISTRATION.md (pushed before first run).

Runs the production producer computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py in-process,
three times, from its own source with small in-memory substitutions (the file on disk is not changed and its
witness is not written):
  baseline  -- as is;
  nopair    -- the two `kramers_scale / two` terms in b_k4_singlet_* set to zero (P3);
  like0     -- b_like set to zero in the A = 4 tetrahedron only, to read the like-edge energy inside b_k4_tfcg (P2).
Measured values (AME2020) enter only the scored medians that the producer itself prints.
Run from repo root: python3 computations/probes/he4_pairing_double_count/he4_pairing_double_count_probe.py
"""
from __future__ import annotations

import json
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
PROD = REPO / "computations" / "nuclear" / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
SRC = PROD.read_text()


def sub(src, old, new, count=1):
    assert src.count(old) == count, (old, src.count(old))
    return src.replace(old, new)


def patched(variant):
    s = SRC
    s = sub(s, "    out_path = wb.save()\n", "    out_path = '<not written by he4 probe>'\n    _PROBE['data'] = wb\n")
    s = sub(s, "    kramers_scale = (three * w_tet) / two\n",
            "    kramers_scale = (three * w_tet) / two\n"
            "    _PROBE.update(w_tet=w_tet, b_like=b_like, b_pair=b_pair, kramers=kramers_scale, w_face=w_face)\n")
    s = sub(s, "            qd = eval_q_alpha_neutral(zi, ni)\n",
            "            qd = eval_q_alpha_neutral(zi, ni)\n"
            "            _PROBE.setdefault('qa', {}).setdefault(arm_name, []).append((zi, ni, qd, qe))\n")
    s = sub(s, "        qa_1051_pct: list[mp.mpf] = []\n",
            "        qa_1051_pct: list[mp.mpf] = []\n"
            "        _PROBE.setdefault('B', {})[arm_name] = {'he4': bmap[(2, 2)], 'be8': bmap.get((4, 4))}\n")
    s = sub(s, "        if ac == 4:\n            b_k4_tfcg = eval_poly_continuous(p_tfcg, two)\n",
            "        if ac == 4:\n            b_k4_tfcg = eval_poly_continuous(p_tfcg, two)\n            _PROBE['b_k4_tfcg'] = b_k4_tfcg\n")
    if variant == "nopair":
        s = sub(s, "b_k4_tfcg + (kramers_scale / two)", "b_k4_tfcg + (zero * kramers_scale)", count=2)
    if variant == "like0":
        s = sub(s, "            comp, stars_td, sh_tfcg, b_pair, b_like, w_face, w_tet, w_hinge\n        )\n        if ac == 4:",
                "            comp, stars_td, sh_tfcg, b_pair, (zero if ac == 4 else b_like), w_face, w_tet, w_hinge\n        )\n        if ac == 4:")
    s = sub(s, 'if __name__ == "__main__":\n    raise SystemExit(main())', "")
    return s


def run(variant):
    probe = {}
    g = {"__file__": str(PROD), "__name__": f"he4probe_{variant}", "_PROBE": probe}
    t = time.time()
    exec(compile(patched(variant), str(PROD), "exec"), g)
    g["main"]()
    probe["seconds"] = time.time() - t
    return probe, g


def main():
    variants = sys.argv[1:] or ["baseline", "nopair", "like0"]
    out = {}
    for v in variants:
        p, g = run(v)
        mp = g["mp"]
        arm = "arm_4_combined_ln_shared_hf_pauli_y1"
        rec = {"seconds": p["seconds"]}
        for k in ("w_tet", "b_like", "b_pair", "kramers", "w_face", "b_k4_tfcg"):
            rec[k] = mp.nstr(p[k], 20)
        rec["B_he4_arm4"] = mp.nstr(p["B"][arm]["he4"], 20)
        rec["B_be8_arm4"] = mp.nstr(p["B"][arm]["be8"], 20) if p["B"][arm]["be8"] is not None else None
        qa = p["qa"][arm]
        rel = sorted(abs(qd - qe) / qe * 100 for _, _, qd, qe in qa)
        rec["qalpha_n"] = len(qa)
        rec["qalpha_median_pct"] = mp.nstr(rel[len(rel) // 2] if len(rel) % 2 else (rel[len(rel) // 2 - 1] + rel[len(rel) // 2]) / 2, 12)
        pb = sorted(qd - qe for z, n, qd, qe in qa if z == 82 and 108 <= n <= 122)
        rec["pb_signed_median_MeV"] = mp.nstr(pb[len(pb) // 2] if len(pb) % 2 else (pb[len(pb) // 2 - 1] + pb[len(pb) // 2]) / 2, 12) if pb else None
        rec["_qa"] = [(z, n, mp.nstr(qd, 30)) for z, n, qd, qe in qa]
        wdata = p["data"]
        try:
            d = wdata.data if hasattr(wdata, "data") else None
            rec["witness_arm4"] = {k: str(v)[:24] for k, v in d["ablation_arms"][arm].items() if not k.startswith("_")} if d else None
        except Exception as e:  # noqa: BLE001
            rec["witness_arm4"] = repr(e)
        out[v] = rec
        print(v, {k: rec[k] for k in rec if not k.startswith("_") and k != "witness_arm4"}, flush=True)
    (HERE / "he4-pairing-double-count.raw.json").write_text(json.dumps(out, indent=1, ensure_ascii=False) + "\n")


if __name__ == "__main__":
    main()
