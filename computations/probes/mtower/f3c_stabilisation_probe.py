"""F3c: Markov stabilisation of the working-assumption slot term Sum g(1/R_k), g = f - f(1).

Claim (piece locality, F1/F3b): for x in H_n, the stabilised x sigma_{n-1}^{+-1} in H_{n+1} has
sigma_{n-1}^{+-1} as its own piece, so the R-list gains exactly R(sigma^{+-1}) and
Sum g(1/R) shifts by the universal constant c_+- = g(1/R(sigma^{+-1})), independent of x
(a writhe-type normalisation, as tau(x sigma) = z tau(x)). Checked directly in H_{n+1}.

Run from the repository root:
    python3 computations/probes/mtower/f3c_stabilisation_probe.py
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import f3b_slot_sum_variants_probe as G  # noqa: E402

mp, X, M, f = G.mp, G.X, G.M, G.f
q, h, z = X.q, X.h, X.z
g = lambda x: f(x) - f(mp.mpf(1))
v = h * z + 1 - z * z
S = lambda R: mp.fsum(g(1 / r) for r in R)

cp = g(1 / (1 + v / z ** 2))                      # sigma = 0 + 1 sigma
cm = g(1 / (1 + v / (z - h) ** 2))                # sigma^-1 = -h + 1 sigma
print(f"dps = {mp.mp.dps}  c_+ = g(1/R(sigma)) = {mp.nstr(cp, 25)}  R(sigma) = {mp.nstr(1 + v / z**2, 20)}")
print(f"           c_- = g(1/R(sigma^-1)) = {mp.nstr(cm, 25)}  R(sigma^-1) = {mp.nstr(1 + v / (z - h)**2, 20)}")
s, si = (1, 0), (1, -h)
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))  # computations/ for named_braid_words
import named_braid_words as NBW  # noqa: E402
bor = NBW.borromean_core("triple", h=h)
tests = {"p": M.atom_braid_word_3A(1, 0, q=q), "n": M.atom_braid_word_3A(0, 1, q=q), "beta_Bor": bor,
         "s0 s1 s0 (e)": [(1, 0, 0), (1, 0, 1), (1, 0, 0)]}
worst = mp.mpf(0)
for lab, w in tests.items():
    n = 3
    base = S(G.R_direct(X.word_elem(w, n), n, w))
    for tag, L, c in (("x s_2", s, cp), ("x s_2^-1", si, cm)):
        w2 = w + [(L[0], L[1], 2)]
        R2 = G.R_direct(X.word_elem(w2, 4), 4, w2)
        d = S(R2) - base
        worst = max(worst, abs(d - c))
        print(f"  {lab:>13} -> {tag:<9}: shift of Sum g(1/R) = {mp.nstr(d, 20)}   minus c = {mp.nstr(d - c, 3)}")
print(f"max |shift - c_+-| = {mp.nstr(worst, 3)}  (universal: Sum g(1/R) - e_+ c_+ - e_- c_- is Markov-invariant,"
      f" e_+- = number of stabilisations)")
print("note: R(sigma) and R(sigma^-1) coincide with the pp and nn bond values 3.0051383, 5.6202037 (bond letters).")
