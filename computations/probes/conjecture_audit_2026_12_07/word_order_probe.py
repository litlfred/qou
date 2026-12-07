# Audit probe: does the production pair bond depend on word order, and on q-trace vs ordinary trace?
import sys, re, inspect
from fractions import Fraction
from pathlib import Path
ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "computations"))
sys.path.insert(0, str(ROOT / "tools/qou-substrate/python"))
import mpmath as mp
mp.mp.dps = 40
import tetrahedral_3d_simplicial_binding as T
from qou_substrate._constants_mp import q_at
src = inspect.getsource(T._k2_slot1_balls)
ret = src[src.index("    return {"):]
extra = '''    w_k2_abc = [(0, 1), (1, -1)] * 3 + [(2, 1), (3, -1)] * 3 + [(3, 1), (4, -1)] * 3
    b1_k2_markov_abc = two * m1_nuc_markov - eval_word_m1(6, w_k2_abc, markov_fn)
    m1_nuc_markovw = m1_nuc_markov
    b1_p2_markov_pn = two * m1_nuc_markov - eval_word_m1(6, w_p2_chain, markov_fn)
    b1_p2_markov_like = two * m1_nuc_markov - eval_word_m1(6, w_p2_chain, lambda j: qint(j + 1) if j >= 2 else zero)
    return {"b1_k2_markov": b1_k2_markov, "b1_k2_markov_abc": b1_k2_markov_abc,
            "b1_p2_weight_pn": b1_p2_weight_pn, "b1_p2_weight_like": b1_p2_weight_like,
            "w_like_over_pn": b1_p2_weight_like / b1_p2_weight_pn,
            "q_like_over_pn": b1_p2_markov_like / b1_p2_markov_pn,
            "b1_p2_markov_pn": b1_p2_markov_pn}
'''
src2 = src.replace(ret, extra).replace("def _k2_slot1_balls", "def probe")
ns = dict(T.__dict__)
exec(src2, ns)
q = q_at(40)
qf = Fraction(mp.nstr(q, 35))
print("q0 =", mp.nstr(q, 15))
r = ns["probe"](qf)
for k, v in r.items():
    print(f"{k:22s} {v.str(15)}")
