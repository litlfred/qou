"""F12f: tabulate framed J_k mod P (q = 2 and q = 3) for the 6 distinct nucleon lift words.

Writes f12f_jk_table_q{q}_P{P}.json.  Pre-registration: f12f_stokes_preregistration.md (H7).
Usage: python3 f12f_jk_table.py Q P KMAX
"""
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f12f_jones_modp as J  # noqa: E402

# lift words of p and n (f6b_colored_trace_probe.lift of mass_at_3A_proper.atom_braid_word_3A),
# each weight 1/4; copied from f6b_link_id_probe output and checked against the f6b engine.
HEAD = [(0, 1), (1, -1)] * 3
WORDS = {
    "a": HEAD + [(0, 1), (0, 1), (1, 1), (0, 1), (0, 1)],     # wr 5
    "b": HEAD + [(0, 1), (0, 1), (1, -1), (0, 1), (0, 1)],    # wr 3
    "c": HEAD + [(0, 1), (0, -1), (1, 1), (0, 1), (0, 1)],    # wr 3
    "d": HEAD + [(0, 1), (0, -1), (1, -1), (0, 1), (0, 1)],   # wr 1
    "e": HEAD + [(0, -1), (0, 1), (1, -1), (0, 1), (0, 1)],   # wr 1 (= d after reduction)
    "f": HEAD + [(0, -1), (0, -1), (1, -1), (0, 1), (0, 1)],  # wr -1
}
NUCLEON = {"p": "abcd", "n": "bdef"}

if __name__ == "__main__":
    Q, P, KMAX = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
    eng = J.Engine(P, Q, KMAX)
    names = sorted(WORDS)
    table = {nm: [] for nm in names}
    out = HERE / f"f12f_jk_table_q{Q}_P{P}.json"
    for k in range(1, KMAX + 1):
        vals = eng.jones_many([WORDS[nm] for nm in names], k)
        for nm, v in zip(names, vals):
            table[nm].append(v)
        if k % 10 == 0 or k == KMAX:
            out.write_text(json.dumps({"q": Q, "P": P, "kmin": 1, "words": {nm: [str(w) for w in WORDS[nm]] for nm in names},
                                       "J": table}))
            print(f"k = {k} done", flush=True)
