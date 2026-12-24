"""Alpha-multiple differences Delta_n = B(4n) - n B(4He) in the production path. See PREREGISTRATION.md.
Re-implements the three production lines of mass_table_comprehensive.main (B_pred = strong_contact_budget - E_C; + shell delta_b)."""
import sys as _sys, pathlib as _pl  # noqa: E402
_C = _pl.Path(__file__).resolve().parents[2]  # computations/
for _x in (_C, _C / "substrate"):
    _sys.path.insert(0, str(_x))
from codata_constants import AME_B_HE4_MEV_VALIDATION  # noqa: E402
import os, sys
from qou_substrate.precision import set_compute_dps  # noqa: E402
_R = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..")
sys.path[:0] = [os.path.join(_R, "computations"), os.path.join(_R, "tools", "qou-substrate", "python"), os.path.join(_R, "tools", "pyhecke", "python")]
import mpmath as mp
from qou_substrate.constants import q_at, M_E_MEV
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator
from nuclear_shell_term import ShellTerm
from coulomb_energy import coulomb_energy_mev
import mass_table_comprehensive as M
set_compute_dps(30)
q = q_at(30)
nuc = M.borromean_mass_prediction(q, 1, 0)
mpp = nuc["m_p_pred_MeV"]
ev = TetrahedralSimplicialEvaluator(q, mp.mpf(str(M_E_MEV)), mpp, max_a=430)
sh = ShellTerm(mpp, q)
def B(Z, N):
    A = Z + N
    ec = mp.mpf(coulomb_energy_mev(Z, A))
    strong = ev.strong_contact_budget_mev(Z, N)
    b0 = strong - ec
    d = sh.delta_b(Z, N, b0)
    return strong, ec, d, b0 + d
AME = {2: AME_B_HE4_MEV_VALIDATION, 4: mp.mpf("56.49950")}  # 4He, 8Be (ame_2020_binding_energies.py docstring)
rows = {}
for Z in (2, 4, 6, 8, 10):
    s, ec, d, b = B(Z, Z); rows[Z] = (s, ec, d, b)
    print(f"A={2*Z:2d} strong={mp.nstr(s,8)} E_C={mp.nstr(ec,6)} shell={mp.nstr(d,6)} B_pred={mp.nstr(b,8)}")
b4 = rows[2][3]
ame = {4: mp.mpf("56.4995"), 6: mp.mpf("92.162"), 8: mp.mpf("127.619"), 10: mp.mpf("160.645")}
print("AME Delta_2 =", mp.nstr(ame[4] - 2*AME[2], 6))
for Z, n in ((4, 2), (6, 3), (8, 4), (10, 5)):
    dm = rows[Z][3] - n*b4
    da = ame[Z] - n*AME[2]
    print(f"n={n} A={4*n:2d}: model Delta={mp.nstr(dm,6)}  AME Delta={mp.nstr(da,6)}  diff={mp.nstr(dm-da,6)}")
