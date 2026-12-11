"""See PREREGISTRATION.md. mpmath only."""
import sys, json
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
from pathlib import Path
from mpmath import mp
H = Path(__file__).resolve().parent
sys.path.insert(0, str(H.parent / "spin_orbit_ratio_window"))
import spin_orbit_ratio_window_probe as W
q = W.Q0
t = (q - 1) / (q + 1); s = (q - 1 / q) / 4
out = {}
for cn, C in (("t", t), ("s", s), ("2t", 2 * t), ("2s", 2 * s)):
    for dn, D in (("0", mp.mpf(0)), ("C/2", C / 2), ("C/4", C / 4), ("C/8", C / 8)):
        h, cl = W.score(W.levels(C, D))
        out[f"C={cn},D={dn}"] = dict(C=mp.nstr(C, 8), D=mp.nstr(D, 8), hits=h, closures=cl)
        print(f"C={cn},D={dn}", mp.nstr(C, 6), mp.nstr(D, 6), h, cl)
_awj(H / "result.json", out, indent=1)
