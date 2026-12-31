"""N26 step B: all-colour slot cost of the Borromean word and the 12-crossing zero-linking word.

Pre-registered in PREREGISTRATION-B.md (this folder), commit 215b4cc300. Bean qou-p9vd.
x_k: python-flint arb balls (360 bits) through computations/mtower_fusion_engine.py. f: mpmath, 90 digits.
No float64.

Run from the repository root:
    python3 computations/probes/n26_commutator_cost/all_colour_cost_probe.py
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parent.parent
if str(COMP) not in sys.path:
    sys.path.insert(0, str(COMP))
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

import mpmath as mp  # noqa: E402

import mtower_fusion_engine as E  # noqa: E402
from _li_2_q_util import load_q_50dps  # noqa: E402
from colour_comparison_probe import BORROMEAN, W12, N, hecke_word  # noqa: E402

K = 20
mp.mp.dps = 90


def to_mp(a):
    return mp.mpf(a.mid().str(80, radius=False)), mp.mpf(a.rad().str(10, radius=False))


def slot_f(x, q):
    """f(x) = h sum_{m>=0} ln(1 + x q^-(2m+1)); stop when the geometric tail is below 1e-80."""
    h = q - 1 / q
    tot = mp.mpf(0)
    m = 0
    while True:
        t = q ** (-(2 * m + 1))
        tot += mp.log1p(x * t)
        # remaining terms are below x * t * q^-2 / (1 - q^-2)
        if x * t / (q * q - 1) < mp.mpf(10) ** -80:
            break
        m += 1
    return h * tot


def slot_f_series(x, q, terms=4000):
    """Independent form from the definition block: f'(x) = sum_{n>=0} (-x)^n / [n+1]_q, so
    f(x) = sum_{n>=0} (-1)^n x^(n+1) / ((n+1) [n+1]_q). Used only as a cross-check of slot_f."""
    h = q - 1 / q
    tot = mp.mpf(0)
    for n in range(terms):
        br = (q ** (n + 1) - q ** -(n + 1)) / h
        tot += (-1) ** n * x ** (n + 1) / ((n + 1) * br)
    return tot


def fm(v, d=30):
    return mp.nstr(v, d)


def run(q_str: str, label: str) -> dict:
    q = mp.mpf(q_str)
    E.set_q(q_str)
    h_arb = E.Q() - 1 / E.Q()
    f1 = slot_f(mp.mpf(1), q)
    f_check = max(abs(slot_f(x, q) - slot_f_series(x, q)) for x in (mp.mpf("0.1"), mp.mpf("0.5"), mp.mpf(1)))
    assert f_check < mp.mpf(10) ** -60, f_check
    rho = q * q / (q * q + 1)
    tail = f1 * ((q * q + 1) / (q * q - 1)) * q * q * rho ** (K + 1)
    cost = {"B": mp.mpf(0), "W12": mp.mpf(0)}
    max_rad = mp.mpf(0)
    rows = []
    for k in range(1, K + 1):
        w = (q ** (k + 1) - q ** -(k + 1)) / (q - 1 / q) / (q + 1 / q) ** k
        row = {"k": k, "w_k": fm(w)}
        for name, letters in (("B", BORROMEAN), ("W12", W12)):
            j, num = E.centre_fidelity(hecke_word(letters, h_arb), k, N, h_arb)
            x_arb = j * j / (E.qint(k + 1) ** N * num)
            x, rad = to_mp(x_arb)
            max_rad = max(max_rad, rad)
            term = w * (f1 - slot_f(x, q))
            cost[name] += term
            row[f"x_{name}"] = fm(x)
            row[f"term_{name}"] = fm(term)
        rows.append(row)
    diff = cost["B"] - cost["W12"]
    if diff > tail:
        verdict = "the 12-crossing word costs less than the Borromean word in the full sum"
    elif -diff > tail:
        verdict = "the Borromean word costs less than the 12-crossing word in the full sum"
    else:
        verdict = "undecided at K = 20"
    print(f"{label}: C(B)={fm(cost['B'], 20)}  C(W12)={fm(cost['W12'], 20)}  C(B)-C(W12)={fm(diff, 20)}  "
          f"tail bound f(1)T(K)={fm(tail, 6)}  f(1)={fm(f1, 12)}  max x radius={fm(max_rad, 3)}  -> {verdict}")
    return {"q": q_str, "K": K, "f_of_1": fm(f1), "tail_bound_f1_T_K": fm(tail, 12),
            "cost_B_truncated": fm(cost["B"]), "cost_W12_truncated": fm(cost["W12"]),
            "cost_B_minus_cost_W12": fm(diff), "max_x_radius": fm(max_rad, 6), "slot_f_two_forms_max_abs_diff": fm(f_check, 6), "verdict": verdict, "rows": rows}


def main() -> int:
    q0 = load_q_50dps()[0]
    res = {
        "registration": "computations/probes/n26_commutator_cost/PREREGISTRATION-B.md",
        "bean": "qou-p9vd",
        "arithmetic": "x_k: python-flint arb, 360 bits; f and sums: mpmath, 90 digits; no float64",
        "words": {"B": "(s0 s1^-1)^3", "W12": "s0^2 s1^-1 s0 s1^-1 s0 s1^-2 s0 s1^-1 s0 s1^-1"},
        "q0Anchor": "proton",
        "q0Value": mp.nstr(q0, 50),
        "q0AnchorNote": "one run is at the proton pin; the other is at the fixed value q = 1.11 quoted in rem:constituent-rule-details",
        "runs": {"q=1.11": run("1.11", "q=1.11"), "q=q0(proton pin)": run(mp.nstr(q0, 60), "q0")},
    }
    (HERE / "all-colour-cost.witness.json").write_text(json.dumps(res, indent=1) + "\n")
    return 0


if __name__ == "__main__":
    sys.exit(main())
