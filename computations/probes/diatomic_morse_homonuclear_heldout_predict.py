"""Frozen rule from 2026-12-14-morse-heavy-atom-preregistration.md: a*a0 = q^{-(p-1)/2} (homonuclear: heavy/geo/mean coincide);
w_e x_e = hbar^2 a^2/(2 mu h c). Predictions only; run BEFORE targets are scored."""
import sys, pathlib
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[2] / "tools/qou-substrate/python"))
import mpmath as mp
from qou_substrate.constants import Q_50_DIGIT_STR
from qou_substrate.codata import value_str
from qou_substrate.precision import set_compute_dps
set_compute_dps()
# constants from the corpus CODATA 2022 table (typed values were CODATA 2018, shift ~1e-9)
q=mp.mpf(Q_50_DIGIT_STR); a0=mp.mpf(value_str("Bohr radius")); h=mp.mpf(value_str("Planck constant")); hbar=h/(2*mp.pi); amu=mp.mpf(value_str("atomic mass constant")); hc=h*mp.mpf(value_str("speed of light in vacuum"))
M={k: mp.mpf(v) for k, v in dict(Si="27.9769265",P="30.97376200",S="31.9720707",Se="79.9165218",Te="129.9062244").items()}
per=dict(Si=3,P=3,S=3,Se=4,Te=5)
for X in ("Si","P","S","Se","Te"):
    mu=M[X]/2*amu; g=q**(-mp.mpf(per[X]-1)/2)
    print(X+"2", mp.nstr(hbar**2*(g/a0)**2/(2*mu)/hc,6))
