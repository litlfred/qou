"""Front F10e (epic qou-mfx2, PR #10489): does the paired colour word x^+ x force the orientation?

Owner card (relayed by the lead, 2026-11-30): "Probe the paired word x^+ x". Probe only.
Pre-registered (sent to the lead before computing):
  omega_k(y) := J~_k(y) = J_k(y)/[k+1] (link chart, F11b) is, at real q > 0 and z_D, a positive state, so
  Cauchy-Schwarz holds PER COLOUR: omega_k(x^+ x) >= omega_k(x)^2. This forces the orientation of the
  per-colour fidelity R~_k := omega_k(x^+ x)/omega_k(x)^2 >= 1 (1/R~_k = cos^2 theta_k in (0, 1], as F3c's
  1/R_k), but gives no inequality between colours, so the ladder ratio r~_k(x^+ x) =
  omega_k(x^+ x)/omega_(k-1)(x^+ x) is predicted NOT forced.
Tests on F11b's pieces (p, n, G, bond.*), K <= 4: (1) omega_k(x^+ x) > 0; (2) R~_k >= 1;
(3) the sign of ln r~_k(x^+ x); (4) r~_k(x) vs R~_k.
x^+ reverses the word and keeps each real letter c s + d (exact_atom_trace.dag).

Run from the repository root:
    python3 computations/probes/mtower/f10e_paired_word_probe.py
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f11b_derived_form_probe as B  # noqa: E402

mp, X = B.mp, B.X
q = B.q
KMAX = 4


def e(v, d=10):
    return mp.nstr(v, d)


def main():
    print(f"q0 = {e(q, 25)}  dps = {mp.mp.dps}  KMAX = {KMAX}  (link chart, J~_k = J_k/[k+1])")
    pieces = {"p": B.WP, "n": B.WN, "G": B.WG,
              "bond.p": B.bond(0) + B.shifted(B.WP, 1), "bond.n": B.bond(0) + B.shifted(B.WN, 1),
              "bond.G": B.bond(0) + B.shifted(B.WG, 1)}
    pos_ok = cs_ok = True
    signs_paired = set()
    for nm, w in pieces.items():
        pw = X.dag(w) + w
        n = X.strands(X.shift(w)[0])
        om = [B.ONE] + [B.Jw(w, k, n) / B.br(k + 1) for k in range(1, KMAX + 1)]
        omp = [B.ONE] + [B.Jw(pw, k, n) / B.br(k + 1) for k in range(1, KMAX + 1)]
        Rt = [omp[k] / om[k] ** 2 for k in range(1, KMAX + 1)]
        rp = [omp[k] / omp[k - 1] for k in range(1, KMAX + 1)]
        ru = [om[k] / om[k - 1] for k in range(1, KMAX + 1)]
        pos_ok &= all(v > 0 for v in omp[1:])
        cs_ok &= all(v >= 1 for v in Rt)
        signs_paired |= {mp.sign(mp.log(v)) for v in rp}
        print(f"\n  {nm} ({n} strands)")
        print("    omega_k(x)       = " + " ".join(e(v) for v in om[1:]))
        print("    omega_k(x^+ x)   = " + " ".join(e(v) for v in omp[1:]))
        print("    R~_k (CS ratio)  = " + " ".join(e(v) for v in Rt))
        print("    r~_k(x)          = " + " ".join(e(v) for v in ru))
        print("    r~_k(x^+ x)      = " + " ".join(e(v) for v in rp))
    print(f"\n== summary ==\n  (1) omega_k(x^+ x) > 0 on every piece and k: {pos_ok}")
    print(f"  (2) R~_k >= 1 (per-colour Cauchy-Schwarz) on every piece and k: {cs_ok}")
    print(f"  (3) signs of ln r~_k(x^+ x) seen: {sorted(int(s) for s in signs_paired)}  (+1 only = forced r~ >= 1)")
    print("  (4) see the rows: R~_k is a different quantity from r~_k (same colour vs adjacent colours).")


if __name__ == "__main__":
    main()
