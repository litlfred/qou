"""F9e validation (V1): the fat-braid outer evaluator against F7's dense engine, whole-word J_k of cabled pure fat
braids with trivial nucleon words (Borromean, commutator, fat full twist; m-strand cables).

Run from the repository root (engines from PRs #10545, #10560):
    QOU_F7_ENGINE_DIR=... python3 computations/probes/mtower/f9e_fat_braid_validation.py
"""
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f9e_fat_braid as FB  # noqa: E402
import f2c_gg_bond_links_probe as F2C  # noqa: E402
from flint import arb  # noqa: E402

E, BE = FB.E, FB.BE
E.set_q(F2C.mp.nstr(F2C.q, 90))
h = E.Q() - 1 / E.Q()
WORDS = {"bor": [(0, 1), (1, -1)] * 3,
         "com": [(0, 1), (0, 1), (1, 1), (1, 1), (0, -1), (0, -1), (1, -1), (1, -1)],
         "twist": [(0, 1), (1, 1)] * 3}


def block_J(fw, k, m):
    A_, _ = E.framing(k)
    n = 3 * m
    blkt = BE.block_traces([], k, h) if m == 3 else {c: arb(1) for c in range(0, 2 * k + 1, 2)}
    tot = arb(0)
    for c0, t0 in blkt.items():
        for c1, t1 in blkt.items():
            for c2, t2 in blkt.items():
                tot += t0 * t1 * t2 * FB.outer_trace((c0, c1, c2), fw)
    return A_ ** n * tot * BE.kappa(k) ** (sum(s for _, s in fw) * m * m)


def main():
    cases = [(k, m, nm) for k in (1, 2) for m in (2,) for nm in WORDS] + [(3, 2, "bor"), (2, 3, "bor")]
    for k, m, nm in cases:
        t0 = time.time()
        b = block_J(WORDS[nm], k, m)
        d = E.J_hecke(FB.cable_letters(WORDS[nm], m), k, 3 * m, h)
        print(f"k = {k}, {m}-strand cables, {nm:>5}: block {b.mid().str(20, radius=False)}  dense {d.mid().str(20, radius=False)}"
              f"  ratio {(d / b).mid().str(15, radius=False)}  ({time.time() - t0:.1f} s)", flush=True)


if __name__ == "__main__":
    main()
