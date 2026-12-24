"""Preregistered probe (see PREREGISTRATION.md): q-analogue structure for the Q_beta per-state factor. Flag-only."""
import sys
from pathlib import Path
import sympy as sp
ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "computations"))
import _path_bridge  # noqa: F401,E402
from mpmath import mp, mpf  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(30)
x = sp.symbols('x')
C = 4*x**3 - 3*x**2 + 3*x - 1
print('factor C:', sp.factor(C), '| irreducible over Q:', len(sp.factor_list(C)[1]) == 1)
from qou_substrate.constants import q_at
q = q_at()  # proton pin, full precision (was a truncated literal)
X = q*q
qi = lambda n: (q**n - q**-n)/(q - q**-1)
cands = {'[3]_q': qi(3), '[3]_{q^2}': (q**6-q**-6)/(q**2-q**-2), '3q^{1/2}': 3*q**(mpf(1)/2),
         '3q^{2/3}': 3*q**(mpf(2)/3), '3q^{1/3}': 3*q**(mpf(1)/3), '3q': 3*q}
for k, v in cands.items():
    print(k, mp.nstr(v, 8), 'rel to needed dimW 3.349:', mp.nstr(v/mpf('3.349')-1, 5), 'PASS' if abs(v/mpf('3.349')-1) < 7.3e-5 else 'fail')
print('q^-1 vs needed 0.8957:', mp.nstr(1/q, 8), mp.nstr(1/q/mpf('0.8957')-1, 5))
