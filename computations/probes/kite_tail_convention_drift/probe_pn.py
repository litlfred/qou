"""qou-bb0i addendum 1 (P4): is the deuteron's remaining drift the p-n letter?
Convention C, colour-blind p-n letter. Exact sympy, no float. See PREREGISTRATION.md."""
import sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[2]
sys.path[:0] = [str(ROOT), str(ROOT / "markov"), str(ROOT / "hecke"), str(ROOT / "substrate")]
import _path_bridge  # noqa: F401,E402
import functools  # noqa: E402
import sympy as sp  # noqa: E402
import mass_at_3A_proper as m3  # noqa: E402
from hecke_laurent_fast import tr_M_atomic_fast  # noqa: E402
from term6_residues_at_roots import lift_q_to_u  # noqa: E402
import markov_trace_canonical as mtc  # noqa: E402
from hecke_symbolic import q as qs  # noqa: E402

u = sp.Symbol("u", positive=True)
Z_C = sp.sqrt(qs) / (qs + 1)
OLD = ("32*u**40*(u**2 + 1)**5", "32*u**40*(u**2 + 1)**3")
orig_tr, orig_w = mtc.tr_M_element, m3.atom_braid_word_3A
mtc.tr_M_element = lambda e, n, z=None, h=mtc.H_SYMB, **kw: orig_tr(e, n, z=Z_C, h=h, **kw)
res = {}
for conv in ("strict_averaged", "bring_color_weighted"):
    m3.atom_braid_word_3A = functools.partial(orig_w, pn_convention=conv)
    tu = lift_q_to_u(tr_M_atomic_fast(1, 1), qs, u)
    d = [sp.factor(sp.fraction(f)[1]) for f in (sp.together(tu), sp.cancel(tu))]
    match = [sp.simplify(d[i] - sp.sympify(OLD[i], locals={"u": u})) == 0 for i in (0, 1)]
    res[conv] = all(match)
    print(f"deuteron, conv C, pn_convention={conv}: den = {d[0]} | {d[1]}  matches 2026-05-09: {match}")
m3.atom_braid_word_3A, mtc.tr_M_element = orig_w, orig_tr
print("RESULT P4 (colour-blind reproduces old):", res["strict_averaged"])
