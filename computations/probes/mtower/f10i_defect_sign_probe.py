"""Front F10i (epic qou-mfx2): the sign of the fidelity-chart tower, S vs the vacuum defect D (lead check).

R^_k >= 1 with equality for scalars, so the vacuum 1_n has fidelity 1, the maximum, and
    D(W) = Sum_k [f(1) - f(1/R^_k(W))] = -S(W) >= 0,  equality iff R^_k(W) = 1 for all k (vacuum-like).
Bindings flip with it: B_D = D(free) - D(bound) = -B_S. Also the unsubtracted F(W) = Sum_k f(1/R^_k) >= 0,
the form the corpus positivity theorem (mass_endomorphism_positive, under MassPositivityHyp) is about.
Input: the R^_k, S and B rows of f10h_fidelity_chart_probe.out.txt (R^ printed at 8 significant digits,
so the F column carries ~8 digits; D and B_D are exact negations of the 10-digit S and B rows).

Run from the repository root (after f10h_fidelity_chart_probe.py):
    python3 computations/probes/mtower/f10i_defect_sign_probe.py
"""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / "computations" / "substrate"))
sys.path.insert(0, str(ROOT / "computations"))
from _precision import set_compute_dps  # noqa: E402

set_compute_dps()
import mpmath as mp  # noqa: E402
import mass_at_3A_proper as M  # noqa: E402

f = M.tower_term_li2q


def main():
    txt = (HERE / "f10h_fidelity_chart_probe.out.txt").read_text()
    print("== per piece: S (F10h), D = -S >= 0, unsubtracted F = Sum f(1/R^) >= 0, K = 1..4 ==")
    for m in re.finditer(r"^\s+(\S+): R\^_k = ([^S]+)S = (.+)$", txt, re.M):
        nm = m.group(1)
        R = [mp.mpf(v) for v in m.group(2).split()]
        S = [mp.mpf(v) for v in m.group(3).split()]
        F, tot = [], mp.mpf(0)
        for r in R:
            tot += f(1 / r); F.append(tot)
        print(f"  {nm:>7}: D = " + " ".join(mp.nstr(-s, 8) for s in S)
              + "   F = " + " ".join(mp.nstr(v, 8) for v in F))
    print("\n== nuclei: B_S (F10h) and B_D = -B_S (MeV, Q_beta(n) multiplier; AME diagnostic only) ==")
    print("| nucleus | cell | B_S at K=4 | B_D at K=4 | AME B |")
    print("|---|---|---|---|---|")
    for m in re.finditer(r"^\| (\S+) \| ([PG]) \| ([^|]+)\| ([^|]+)\| ([^|]+)\| ([^|]+)\|", txt, re.M):
        Bk = [mp.mpf(v) for v in m.group(3).split()]
        print(f"| {m.group(1)} | {m.group(2)} | {mp.nstr(Bk[-1], 8)} | {mp.nstr(-Bk[-1], 8)} | {m.group(6).strip()} |")
    print("\n  Flipping S -> D flips EVERY binding: cell G 4He +0.696 -> -0.696 MeV; cell P 4He +0.0119 -> -0.0119.")
    print("  F = S + K f(1): the constant cancels in every per-bond binding, so F has S's bindings and is >= 0.")
    print("  Corpus positivity (mass_endomorphism_positive, conditional on MassPositivityHyp) is about the")
    print("  unsubtracted per-slot f >= 0: F satisfies it with the S-sign bindings. It does not force D.")


if __name__ == "__main__":
    main()
