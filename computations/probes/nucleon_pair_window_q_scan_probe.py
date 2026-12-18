"""q-scan of reading-3 confinement for vertex powers V^k (H_3) and bonded nucleon pairs (H_6).

Thread "Model JWST little red dots as aeon relics", owner 2026-11-28 ("Exclusion then helium
ratio"). The proved H_3 selection results carry 1 < q <= 23/20. This probe leaves that interval.

  A = 1: V^k = (sigma_0 sigma_1^{-1})^k in H_3, k = 0..12, convention D, (2,1) block.
         chi_(2,1)(V^k) = 2 T_k(-(1+h^2)/2), h = q - 1/q (checked against the Hoefsmit blocks).
  A = 2: two particles V^{k0}, V^{k1} joined by one bond word (P.bond(0))^m in H_6, plus each
         particle alone in H_3 (the rule of collision_lagrangian_height_probe).

Reports, for each q: the confined powers, and which bonded pairs (3,3,m) are confined; and
bisects two edges: q_N, where V^3 stops being confined (exact: h^2 = sqrt(3) - 1), and q_D, the
largest q at which some (3,3,m), m <= MMAX, is confined.

q is set by overriding the corpus pin before R._init(); every reported number is mpmath at the
probe's dps. Model units. Mathematics only: no measured value is read.
"""
from __future__ import annotations

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))

import mpmath as mp  # noqa: E402
import chain_reaction_cascade_probe as P  # noqa: E402
import chain_vs_ring_products_probe as R  # noqa: E402

KMAX1 = 12
MMAX = 40
QS = ["1.0001", "1.01", "1.05", "1.10998", "1.15", "1.16", "1.2", "1.3", "1.4", "1.47", "1.48",
      "1.49", "1.5", "1.51", "1.515", "1.516", "1.52", "1.6", "1.61803", "1.7", "2.5"]


def setq(qs):
    P.Q_50_DIGIT_STR = qs
    R._init()
    R._G["C6"] = P.Chars(6, mp.mpf(qs))


def chars1(k):
    h = R._G["h"]
    if k == 0:
        return [mp.mpf(1), mp.mpf(2)]
    return list(R._G["C3"].chi(P.V(0, h) * k, ("a", k)))


def pair_chars(k0, k1, m):
    h = R._G["h"]
    w = P.joint([k0, k1], [], h) + R.bond_word(0, m)
    ch = list(R._G["C6"].chi(w, ("w2", k0, k1, m)))
    for ki in (k0, k1):
        ch += chars1(ki)
    return ch


def confined(ch):
    return R.viol(ch) == 0


def scan_row(qs):
    setq(qs)
    q = mp.mpf(qs)
    h = q - 1 / q
    chi1 = {k: chars1(k) for k in range(KMAX1 + 1)}
    pred_ok = all(abs(chi1[k][1] - 2 * mp.chebyt(k, -(1 + h ** 2) / 2)) < mp.mpf(10) ** (-30)
                  for k in range(1, KMAX1 + 1))
    return {"q": qs, "h_sq": mp.nstr(h ** 2, 15),
            "confined_powers": [k for k in range(KMAX1 + 1) if confined(chi1[k])],
            "chebyshev_closed_form_matches": pred_ok,
            "pair_33_confined_m": [m for m in range(1, MMAX + 1) if confined(pair_chars(3, 3, m))]}


def bisect(pred, lo, hi, steps=40):
    lo, hi = mp.mpf(lo), mp.mpf(hi)
    for _ in range(steps):
        mid = (lo + hi) / 2
        if pred(mid):
            lo = mid
        else:
            hi = mid
    return lo, hi


def main() -> int:
    mp.mp.dps = 50
    rows = [scan_row(qs) for qs in QS]
    for r in rows:
        print(json.dumps(r, default=_mpf_strict_json_default), flush=True)

    def v3_ok(q):
        setq(mp.nstr(q, 40))
        return confined(chars1(3))

    def pair_ok(q):
        setq(mp.nstr(q, 40))
        return any(confined(pair_chars(3, 3, m)) for m in range(1, MMAX + 1))

    qn = bisect(v3_ok, "1.4", "1.6")
    hN = mp.sqrt(mp.sqrt(3) - 1)
    qn_exact = (hN + mp.sqrt(hN ** 2 + 4)) / 2
    qd = bisect(pair_ok, "1.45", "1.5")
    out = {"q_N_bisect": [mp.nstr(qn[0], 20), mp.nstr(qn[1], 20)],
           "q_N_exact_from_h2_eq_sqrt3_minus_1": mp.nstr(qn_exact, 20),
           "q_D_bisect_m_le_%d" % MMAX: [mp.nstr(qd[0], 20), mp.nstr(qd[1], 20)],
           "golden_ratio_edge_h_eq_1": mp.nstr((1 + mp.sqrt(5)) / 2, 20)}
    print(json.dumps(out, default=_mpf_strict_json_default), flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
