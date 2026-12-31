"""N26 step A: Borromean word against the 12-crossing zero-linking word, colour by colour.

Pre-registered in PREREGISTRATION.md (this folder), commit 0fd438ab2c. Bean qou-p9vd.
Arithmetic: python-flint arb balls (360 bits) through computations/mtower_fusion_engine.py; no float64.

Run from the repository root:
    python3 computations/probes/n26_commutator_cost/colour_comparison_probe.py
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parent.parent
for p in (str(COMP),):
    if p not in sys.path:
        sys.path.insert(0, p)

import mpmath as mp  # noqa: E402
from flint import arb  # noqa: E402

import mtower_fusion_engine as E  # noqa: E402
from _li_2_q_util import load_q_50dps  # noqa: E402

K_MAX = 12
N = 3
# (generator, sign) letters, exactly as registered
BORROMEAN = [(0, 1), (1, -1)] * 3
W12 = [(0, 1), (0, 1), (1, -1), (0, 1), (1, -1), (0, 1), (1, -1), (1, -1), (0, 1), (1, -1), (0, 1), (1, -1)]
assert len(W12) == 12 and len(BORROMEAN) == 6


def hecke_word(letters, h):
    """sigma_g -> (1, 0, g); sigma_g^-1 = sigma_g - h -> (1, -h, g)."""
    return [(1, arb(0) if s == 1 else -h, g) for g, s in letters]


def s(a: arb) -> str:
    return a.str(40, radius=True)


def run(q_str: str, label: str) -> dict:
    E.set_q(q_str)
    h = E.Q() - 1 / E.Q()
    rows = []
    for k in range(1, K_MAX + 1):
        out = {}
        for name, letters in (("B", BORROMEAN), ("W12", W12)):
            j, num = E.centre_fidelity(hecke_word(letters, h), k, N, h)
            x = j * j / (E.qint(k + 1) ** N * num)
            out[name] = x
        d = out["W12"] - out["B"]
        if d > 0:
            verdict = "W12 nearer the vacuum"
        elif d < 0:
            verdict = "B nearer the vacuum"
        else:
            verdict = "undecided (balls overlap)"
        rows.append({"k": k, "x_B": s(out["B"]), "x_W12": s(out["W12"]), "x_W12_minus_x_B": s(d), "verdict": verdict})
        print(f"{label} k={k:2d}  x_B={out['B'].str(20)}  x_W12={out['W12'].str(20)}  diff={d.str(12)}  {verdict}")
    # colour-1 check against the block: trace on the two-dimensional block (J = 1 in doubled spins), minus 2
    chk = {}
    for name, letters in (("B", BORROMEAN), ("W12", W12)):
        ch = E.channel_traces_hecke(hecke_word(letters, h), 1, N, h)
        chk[name] = {str(J): {"d": d, "t": s(t), "t_minus_d": s(t - d)} for J, (d, t) in ch.items()}
    print(label, "colour-1 channel traces:", json.dumps(chk))
    return {"q": q_str, "rows": rows, "colour1_channels": chk}


def main() -> int:
    mp.mp.dps = 90
    q0 = load_q_50dps()[0]
    res = {
        "registration": "computations/probes/n26_commutator_cost/PREREGISTRATION.md",
        "bean": "qou-p9vd",
        "arithmetic": "python-flint arb, 360 bits; no float64",
        "words": {"B": "(s0 s1^-1)^3", "W12": "s0^2 s1^-1 s0 s1^-1 s0 s1^-2 s0 s1^-1 s0 s1^-1"},
        "k_max": K_MAX,
        "q0Anchor": "proton",
        "q0Value": mp.nstr(q0, 50),
        "q0AnchorNote": "one run is at the proton pin; the other is at the fixed value q = 1.11 quoted in rem:constituent-rule-details",
        "runs": {
            "q=1.11": run("1.11", "q=1.11"),
            "q=q0(proton pin)": run(mp.nstr(q0, 60), "q0"),
        },
    }
    (HERE / "colour-comparison.witness.json").write_text(json.dumps(res, indent=1) + "\n")
    return 0


if __name__ == "__main__":
    sys.exit(main())
