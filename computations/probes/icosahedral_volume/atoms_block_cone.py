"""Switch test, part 2: atoms Z = 1..20 and the nucleons under the Gram cone and the block cone.

For each state x (an H_3(q) normal form) it reports four verdicts:
  gram       : G x >= 0 (production rule, universal-ilp.py check_frobenius_mp)
  block2     : chi_[3](x), chi_[2,1](x) >= 0 (blocks with positive Markov weight)
  block3     : also chi_[1,1,1](x) >= 0
  paired     : the same three tests on the paired closure x^dagger x, where the star reverses
               each word (swaps L+ and L-) and keeps each generator. The block tests on a paired
               state always pass (seminormal_word_pos, trace_mul_dag_nonneg); only its Gram
               test carries information.
Atoms use the most abundant isotope (N listed below) and apply_atom_nf_mp from the identity.
The proton and neutron normal forms are read from gg-hadron-datum-table.witness.json.
Run from the repository root: python3 computations/probes/icosahedral_volume/atoms_block_cone.py
"""
import importlib.util, json, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "computations"))
sys.path.insert(0, str(Path(__file__).resolve().parent))
spec = importlib.util.spec_from_file_location("uilp", ROOT / "computations" / "universal-ilp.py")
U = importlib.util.module_from_spec(spec); spec.loader.exec_module(U)
spec2 = importlib.util.spec_from_file_location("gvb", Path(__file__).resolve().parent / "gram_vs_block_cone.py")
mp = U.mp

N_ABUNDANT = {1: 0, 2: 2, 3: 4, 4: 5, 5: 6, 6: 6, 7: 7, 8: 8, 9: 10, 10: 10,
              11: 12, 12: 12, 13: 14, 14: 14, 15: 16, 16: 16, 17: 18, 18: 22, 19: 20, 20: 20}

def reps(q):
    h = q - 1 / q
    def a(d): return h / (1 - q ** (-2 * d))
    s0 = mp.matrix([[q, 0], [0, -1 / q]])
    s1 = mp.matrix([[a(-2), 1], [1 + a(-2) * a(2), a(2)]]).T
    return s0, s1

def chars(nf, q):
    s0, s1 = reps(q)
    out = [mp.mpf(0)] * 3
    for c, word in zip(nf, U.NF_BASIS):
        M = mp.eye(2); t = mp.mpf(1); s = mp.mpf(1)
        for g in word:
            M = M * (s0 if g == 0 else s1); t *= q; s *= -1 / q
        out[0] += c * t; out[1] += c * (M[0, 0] + M[1, 1]); out[2] += c * s
    return out

def mul(x, y, h):
    one, zero = mp.mpf(1), mp.mpf(0)
    r = [zero] * 6
    for yj, word in zip(y, U.NF_BASIS):
        if yj == 0: continue
        v = list(x)
        for g in word: v = U.hm_mp(v, one, zero, g, h)
        r = [a + yj * b for a, b in zip(r, v)]
    return r

def star(x): return [x[0], x[1], x[2], x[4], x[3], x[5]]

# hm_mp applies a generator on the side opposite to the word order of NF_BASIS (it builds
# (0, 1) as index 4 when started from 1), so mul(x, y) = star(y) * x. Hence mul(x, x) is the
# paired state x^dagger x. paired() returns it and checks its characters against
# tr(rho(x) rho(x^dagger)) computed from the matrices, which is >= 0 by trace_mul_dag_nonneg.
def rho(x, q):
    s0, s1 = reps(q)
    M = mp.zeros(2)
    for c, word in zip(x, U.NF_BASIS):
        W = mp.eye(2)
        for g in word: W = W * (s0 if g == 0 else s1)
        M += c * W
    return M

def paired(x, q, h):
    p = mul(x, x, h)
    X, Xs = rho(x, q), rho(star(x), q)
    direct = (Xs * X)[0, 0] + (Xs * X)[1, 1]
    assert abs(chars(p, q)[1] - direct) <= mp.mpf(10) ** -25 * (1 + abs(direct)), (chars(p, q)[1], direct)
    return p

def verdicts(nf, q, gram):
    tol = -mp.mpf(10) ** -30
    ch = chars(nf, q)
    return (U.check_frobenius_mp(nf, gram)[0], ch[0] > tol and ch[1] > tol,
            ch[0] > tol and ch[1] > tol and ch[2] > tol, ch)

def row(name, nf, q, h, gram):
    g, b2, b3, ch = verdicts(nf, q, gram)
    pg, pb2, pb3, _ = verdicts(paired(nf, q, h), q, gram)
    f = lambda b: "ok" if b else "FAIL"
    print(f"{name:10s} gram {f(g):4s} block2 {f(b2):4s} block3 {f(b3):4s} | paired: gram {f(pg):4s} "
          f"block2 {f(pb2):4s} block3 {f(pb3):4s} | chi = {[mp.nstr(c, 5) for c in ch]}")
    return g, b2, b3, pg, pb2, pb3

def main():
    with mp.workdps(60):
        wit = json.load(open(ROOT / "computations" / "gg-hadron-datum-table.witness.json"))["data"]
        qp = mp.mpf(wit["q0_summary"]["q0"]); q0 = U.q_at(60)
        assert abs(qp - q0) < mp.mpf(10) ** -50  # the hadron table's proton anchor is q_0
        for label, q in (("q_0", q0),):
            tr_vec, gram, h, _ = U.build_h3_gram_mp(q)
            from _li_2_q_util import flavor_split_leading
            d_pn = -h * (mp.mpf(1) / 2 - flavor_split_leading(q) / 4)
            print(f"\n######## {label}: q = {mp.nstr(q, 14)}")
            for r in wit["h3_rows"]:
                if r["id"] in ("nucleon_proton_uud", "nucleon_neutron_udd", "meson_pion_charged", "nucleon_bare_v3"):
                    row(r["id"][:10], [mp.mpf(c) for c in r["nf_coeffs"]], q, h, gram)
            for Z, N, nm in ((1, 1, "2H"), (1, 2, "3H"), (2, 1, "3He")):
                row(nm, U.build_atom_nf_mp(Z, N, h, d_pn), q, h, gram)
            tally = [0] * 6
            for Z in range(1, 21):
                nf = U.build_atom_nf_mp(Z, N_ABUNDANT[Z], h, d_pn)
                v = row(f"Z={Z} A={Z + N_ABUNDANT[Z]}", nf, q, h, gram)
                tally = [t + int(b) for t, b in zip(tally, v)]
            print("stable counts over Z = 1..20 (gram, block2, block3, paired gram, paired block2, paired block3):", tally)

main()
