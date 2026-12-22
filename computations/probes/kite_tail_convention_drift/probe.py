"""qou-bb0i: does the C -> D Markov-parameter switch explain the kite-tail drift?
See PREREGISTRATION.md. Exact sympy arithmetic, no float."""
import sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[2]
sys.path[:0] = [str(ROOT), str(ROOT / "markov"), str(ROOT / "hecke"), str(ROOT / "substrate")]
import _path_bridge  # noqa: F401,E402
import sympy as sp  # noqa: E402
from mass_at_3A_proper import atom_braid_word_3A  # noqa: E402
from hecke_laurent_fast import tr_M_atomic_fast  # noqa: E402
from term6_residues_at_roots import lift_q_to_u  # noqa: E402
import markov_trace_canonical as mtc  # noqa: E402
from hecke_symbolic import q as qs  # noqa: E402

u = sp.Symbol("u", positive=True)
Z_C = sp.sqrt(qs) / (qs + 1)
OLD = {  # committed witness, 2026-05-09
    "proton": ("4*u**19*(u**2 + 1)**2", "4*u**19*(u**2 + 1)"),
    "neutron": ("4*u**19*(u**2 + 1)**2", "4*u**19*(u**2 + 1)"),
    "deuteron": ("32*u**40*(u**2 + 1)**5", "32*u**40*(u**2 + 1)**3"),
}
ATOMS = {"proton": (1, 0), "neutron": (0, 1), "deuteron": (1, 1)}

def dens(tr_q):
    tu = lift_q_to_u(tr_q, qs, u)
    return [sp.factor(sp.fraction(f)[1]) for f in (sp.together(tu), sp.cancel(tu))]

orig = mtc.tr_M_element
ok = {"P1": True, "P2": True, "P3": True}
for name, (Z, N) in ATOMS.items():
    A = Z + N
    dD = dens(tr_M_atomic_fast(Z, N))
    mtc.tr_M_element = lambda e, n, z=None, h=mtc.H_SYMB, **kw: orig(e, n, z=Z_C, h=h, **kw)
    try:
        dC = dens(tr_M_atomic_fast(Z, N))
    finally:
        mtc.tr_M_element = orig
    p1 = [sp.simplify(dC[i] - sp.sympify(OLD[name][i], locals={"u": u})) == 0 for i in (0, 1)]
    kiteD = sp.factor(dD[0]).as_powers_dict().get(u**4 + 1, 0)
    shiftD = sp.factor(dD[0]).as_powers_dict().get(u, 0)
    coeffD = sp.factor(dD[0]).as_coeff_Mul()[0]
    p2 = kiteD == 3 * A - 1
    p3 = not (coeffD == 2 ** (2 * A + 1))
    ok["P1"] &= all(p1); ok["P2"] &= p2; ok["P3"] &= p3
    print(f"{name}: conv C den (together, cancel) = {dC[0]} | {dC[1]}  matches 2026-05-09 witness: {p1}")
    print(f"{name}: conv D den (together, cancel) = {dD[0]} | {dD[1]}")
    print(f"   D: (u^4+1)-power {kiteD} (3A-1 = {3*A-1}) -> P2 {p2};  2-prefactor {coeffD}, u-shift {shiftD} vs PR545 2^{2*A+1} -> P3 {p3}")
print("RESULT", ok)
