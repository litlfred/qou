"""Slot-1 like/pn ratio in the four (trace, word) variants of PREREGISTRATION.md (F1, F2).

Re-runs production's `_k2_slot1_balls` body (Arb balls, exact q) with extra return values;
the production function itself is not changed."""
import inspect, sys
from fractions import Fraction
from pathlib import Path
COMP = Path(__file__).resolve().parents[2]
sys.path[:0] = [str(COMP), str(COMP / "substrate")]
import tetrahedral_3d_simplicial_binding as T  # noqa: E402

_EXTRA = '''    weight_ge2_markov = lambda j: qint(j + 1) if j >= 2 else zero
    def ratio(word, nuc, w_pn, w_like):
        return (two * nuc - eval_word_m1(6, word, w_like)) / (two * nuc - eval_word_m1(6, word, w_pn))
    return {
        "b1_k2_markov": b1_k2_markov,
        "b1_chain_markov": two * m1_nuc_markov - eval_word_m1(6, w_p2_chain, markov_fn),
        "R_prod_indicator_chain": ratio(w_p2_chain, m1_nuc_weight, weight_w0, weight_w2),
        "R_F1_markov_chain": ratio(w_p2_chain, m1_nuc_markov, markov_fn, weight_ge2_markov),
        "R_F2_indicator_appended": ratio(w_k2_appended, m1_nuc_weight, weight_w0, weight_w2),
        "R_F12_markov_appended": ratio(w_k2_appended, m1_nuc_markov, markov_fn, weight_ge2_markov),
        "w_like_over_pn_production": b1_p2_weight_like / b1_p2_weight_pn,
    }
'''

def variants(qf: Fraction, prec: int):
    from flint import ctx
    src = inspect.getsource(T._k2_slot1_balls)
    src = src[: src.index("    return {")] + _EXTRA
    src = src.replace("def _k2_slot1_balls", "def _variants")
    ns = dict(T.__dict__); exec(src, ns)
    with ctx.workprec(prec):
        return ns["_variants"](qf)
