"""Impact of switching the selection constraint from the Gram cone to the block-wise cone.

Gram cone (production, universal-ilp.py): sum_j G_ij x_j >= 0 for every NF basis element b_i.
Block-wise cone (what waist pairing derives): chi_lambda(x) >= 0 for lambda = [3], [2,1], [1,1,1].
Characters from explicit H_3 reps: trivial (sigma -> q), sign (sigma -> -1/q) and the [2,1]
seminormal block (repo entry rules), checked against the Hecke and braid relations.
Re-runs the five selection levels of universal-ilp.py at q_0 under each rule and also reports
the Markov weights w_lambda (tr_M = sum w_lambda chi_lambda).
Run from the repository root: python3 computations/probes/icosahedral_volume/gram_vs_block_cone.py
"""
import importlib.util, itertools, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "computations"))
spec = importlib.util.spec_from_file_location("uilp", ROOT / "computations" / "universal-ilp.py")
U = importlib.util.module_from_spec(spec); spec.loader.exec_module(U)
mp = U.mp

def reps(q):
    h = q - 1 / q
    def a(d): return h / (1 - q ** (-2 * d))
    d = -2  # axial distance of k = 2 on T1 = (1 2 / 3)
    s0 = mp.matrix([[q, 0], [0, -1 / q]])
    s1 = mp.matrix([[a(d), 1], [1 + a(d) * a(-d), a(-d)]])
    s1 = s1.T  # column convention of genMat: entry (T', T)
    I = mp.eye(2)
    for s in (s0, s1):
        assert mp.mnorm((s - q * I) * (s + I / q), 1) < mp.mpf(10) ** -20
    assert mp.mnorm(s0 * s1 * s0 - s1 * s0 * s1, 1) < mp.mpf(10) ** -20
    return s0, s1

def chars_of_basis(q):
    s0, s1 = reps(q)
    one = mp.eye(2)
    out = []
    for word in U.NF_BASIS:
        triv = mp.mpf(1); sgn = mp.mpf(1); M = one
        for g in word:
            triv *= q; sgn *= -1 / q; M = M * (s0 if g == 0 else s1)
        out.append((triv, M[0, 0] + M[1, 1], sgn))
    return out  # per basis element: (chi_[3], chi_[2,1], chi_[1,1,1])

def main():
    with mp.workdps(40):
        q0 = U.q_at(40)
        tr_vec, gram, h, z = U.build_h3_gram_mp(q0)
        C = chars_of_basis(q0)
        # Markov weights: tr_M(b_i) = w3 chi3 + w21 chi21 + w111 chi111 (solve on 3 basis elements)
        A = mp.matrix([[C[i][0], C[i][1], C[i][2]] for i in (0, 1, 3)])
        w = mp.lu_solve(A, mp.matrix([tr_vec[i] for i in (0, 1, 3)]))
        resid = max(abs(sum(w[k] * C[i][k] for k in range(3)) - tr_vec[i]) for i in range(6))
        print("q0 =", mp.nstr(q0, 12), " Markov weights w_[3], w_[2,1], w_[1,1,1] =",
              [mp.nstr(x, 8) for x in w], " fit residual", mp.nstr(resid, 3))
        def block_ok(nf):
            chi = [sum(nf[i] * C[i][k] for i in range(6)) for k in range(3)]
            ks = range(3) if FULL else (0, 1)  # (0, 1): only blocks the Markov trace sees
            return all(chi[k] > -mp.mpf(10) ** -30 for k in ks), chi
        def gram_ok(nf):
            return U.check_frobenius_mp(nf, gram)[0]
        ops = U.make_ops(h); one, zero = mp.mpf(1), mp.mpf(0); half_h = -h / 2
        from _li_2_q_util import flavor_split_leading
        d_pn = -h * (one / 2 - flavor_split_leading(q0) / 4)
        def select(state, rule, max_len, builder=None):
            for n in range(1, max_len + 1):
                best = None
                for word in itertools.product(ops, repeat=n):
                    nf = list(state)
                    for _n, g, c, d in word: nf = U.hm_mp(nf, c, d, g, h)
                    if builder: nf = builder(nf)
                    ok = gram_ok(nf) if rule == "gram" else block_ok(nf)[0]
                    if ok:
                        tr = U.nf_tr_mp(nf, tr_vec)
                        if best is None or abs(tr) < abs(best[1]):
                            best = ("".join(o[0] for o in word), tr, nf, n)
                if best: return best
            return None
        nf_q = [one] + [zero] * 5
        nf_q = U.hm_mp(nf_q, one, zero, 0, h); nf_q = U.hm_mp(nf_q, one, half_h, 1, h); nf_q = U.hm_mp(nf_q, one, half_h, 0, h)
        for rule in ("gram", "block"):
            print(f"\n== rule: {rule}")
            s = nf_q; levels = [("confinement", 6, None), ("gluon", 4, None), ("electron", 3, None),
                                ("bond H-H", 4, lambda nf: U.apply_atom_nf_mp(nf, 1, 0, h, d_pn))]
            for name, L, b in levels:
                sel = select(s, rule, L, b)
                if sel is None:
                    print(f"  {name}: none feasible"); continue
                g_ok = gram_ok(sel[2]); b_ok, chi = block_ok(sel[2])
                print(f"  {name}: {sel[0]} ({sel[3]} crossings) tr_M={mp.nstr(sel[1], 8)} "
                      f"gram={'ok' if g_ok else 'FAIL'} block={'ok' if b_ok else 'FAIL'} chi={[mp.nstr(c, 5) for c in chi]}")
                if b is None: s = sel[2]
                else: break
        # how often the two rules disagree on all words of length <= 4 from the quark state
        agree = gb = bg = 0
        for n in range(1, 5):
            for word in itertools.product(ops, repeat=n):
                nf = list(nf_q)
                for _n, g, c, d in word: nf = U.hm_mp(nf, c, d, g, h)
                a1, a2 = gram_ok(nf), block_ok(nf)[0]
                if a1 == a2: agree += 1
                elif a1: gb += 1
                else: bg += 1
        print(f"\nwords of length 1-4 on the quark state: agree {agree}, gram-only {gb}, block-only {bg}")

for FULL in (True, False):
    print('\n######## block cone over', 'all three blocks' if FULL else 'the blocks with positive Markov weight ([3], [2,1])')
    main()
