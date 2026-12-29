"""F10e post-processing: Cauchy-Schwarz with the correct state normalisation.

F11b's unknot-normalised J~_k = J_k/[k+1] is multiplicative over connected-sum pieces but is NOT a
normalised state on n strands: on the identity braid it gives J~_k(1_n) = [k+1]^(n-1). Cauchy-Schwarz
for a positive (unnormalised) functional phi reads phi(x)^2 <= phi(1) phi(x^+ x), so the per-colour
fidelity is
    R^_k = J~_k(1_n) J~_k(x^+ x) / J~_k(x)^2 = [k+1]^(n-1) R~_k      (>= 1 iff CS holds),
equivalently with the Markov-normalised state omega^_k = J_k/[k+1]^n. This script reads the rows of
f10e_paired_word_probe.out.txt (no recomputation) and reports R^_k and the ladder ratios of omega^_k.

Run from the repository root (after f10e_paired_word_probe.py):
    python3 computations/probes/mtower/f10e_normalised_cs.py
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
from _precision import set_compute_dps  # noqa: E402

set_compute_dps()
import mpmath as mp  # noqa: E402

sys.path.insert(0, str(ROOT / "computations"))
from q_parameter import Q_MP  # noqa: E402

q = Q_MP


def br(k):
    return (q ** k - q ** -k) / (q - 1 / q)


def main():
    txt = (HERE / "f10e_paired_word_probe.out.txt").read_text()
    blocks = re.findall(r"\n  (\S+) \((\d+) strands\)\n(.*?)(?=\n\n|\Z)", txt, re.S)
    print(f"q0 = {mp.nstr(q, 25)}  (rows read from f10e_paired_word_probe.out.txt at 10 digits)")
    cs_all, signs = True, set()
    for nm, n, body in blocks:
        n = int(n)
        row = {}
        for line in body.splitlines():
            key, _, vals = line.partition("=")
            row[key.strip()] = [mp.mpf(v) for v in vals.split()]
        om, omp = row["omega_k(x)"], row["omega_k(x^+ x)"]
        K = len(om)
        Rh = [br(k + 1) ** (n - 1) * omp[k - 1] / om[k - 1] ** 2 for k in range(1, K + 1)]
        # Markov-normalised state omega^_k = J_k/[k+1]^n = J~_k/[k+1]^(n-1); ladder ratios of x^+ x
        hat = lambda v, k: v / br(k + 1) ** (n - 1)
        omph = [mp.mpf(1)] + [hat(omp[k - 1], k) for k in range(1, K + 1)]
        rph = [omph[k] / omph[k - 1] for k in range(1, K + 1)]
        cs_all &= all(v >= 1 for v in Rh)
        signs |= {int(mp.sign(mp.log(v))) for v in rph}
        print(f"  {nm:>7} (n = {n}): R^_k = " + " ".join(mp.nstr(v, 8) for v in Rh)
              + "   ladder r^_k(x^+ x) [Markov state] = " + " ".join(mp.nstr(v, 8) for v in rph))
    print(f"\n  per-colour CS, R^_k >= 1 on every piece and k: {cs_all}")
    print(f"  signs of ln r^_k(x^+ x) in the Markov-normalised state: {sorted(signs)}")


if __name__ == "__main__":
    main()
