"""Bean qou-n93b, option B (light part): the loop residual tr_M(x) - prod_i V_i inside one nucleon.

The nucleon block of atom_braid_word_3A lives on strands 0..2 (slots 0, 1) of H_3(q). Its exact
convention-D trace is computed in the H_3 normal form (universal-ilp.py), and compared with the
product of its two slot volumes V_i = tr_M(W_i), where W_i collects the factors at slot i in order.
Bridge slots use each strand once in increasing order, so they factor exactly (Markov rule;
OneLoopDefect.lean); every deviation of tr_M(x_A) from prod V_i sits inside the nucleons.
Run from the repository root: python3 computations/probes/local_hamiltonian/nucleon_loop_residual.py
"""
import importlib.util, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "computations"))
spec = importlib.util.spec_from_file_location("uilp", ROOT / "computations" / "universal-ilp.py")
U = importlib.util.module_from_spec(spec); spec.loader.exec_module(U)
import mass_at_3A_proper as M  # noqa: E402
mp = U.mp
with mp.workdps(max(40, mp.mp.dps)):
    q = mp.mpf(M.Q0_PROTON)
    tr_vec, gram, h, z = U.build_h3_gram_mp(q)

    def block(Z, N):
        word = M.atom_braid_word_3A(Z, N, allow_float64=True)
        return [(mp.mpf(c), mp.mpf(d), g) for c, d, g in word if g in (0, 1)]

    for name, (Z, N) in (("proton", (1, 0)), ("neutron", (0, 1))):
        w = block(Z, N)
        nf = [mp.mpf(1)] + [mp.mpf(0)] * 5
        for c, d, g in w:
            nf = U.hm_mp(nf, c, d, g, h)
        exact = U.nf_tr_mp(nf, tr_vec)
        prod = mp.mpf(1)
        for g in (0, 1):
            a, b = mp.mpf(0), mp.mpf(1)
            for c, d, gg in w:
                if gg == g:
                    a, b = a * c * h + a * d + b * c, a * c + b * d
            prod *= a * z + b
        print(f"{name:8s} letters {len(w):2d}  tr_M(x) = {mp.nstr(exact, 12):>16}  prod V_i = {mp.nstr(prod, 12):>16}"
              f"  ratio = {mp.nstr(exact / prod, 10)}  residual = {mp.nstr(exact - prod, 10)}")
