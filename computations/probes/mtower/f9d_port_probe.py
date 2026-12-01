"""Front F9d: per-port conditional-expectation fidelity (extensive, cluster-decomposing, non-pairwise?).

Pre-registration: computations/probes/mtower/briefs/f9d_port_register.md (committed first).
Slot i = strands {3i, 3i+1, 3i+2}; A_i = TL_3 on the slot (basis 1, e_a, e_a+1, e_a e_a+1, e_a+1 e_a; e = q - s).
E_i(W') in A_i: tau(E_i(W') a) = tau(W' a) for a in A_i (Gram solve), W' = the def's per-letter unframing of W.
R^_i(W) = tau_3(X^+ X)/tau_3(X)^2, X = E_i(W'), ^+ = word reversal (the def's). k = 1 (TL route).
Stretch ruling (owner 2026-12-01): binding increases with excess resistance; L = Sum_i ln(R^_i(bound)/R^_i(piece)) > 0
binds. Orientation S: B_S = Sum_i f(1/R^_i(piece)) - f(1/R^_i(bound)); orientation R: B_R = Sum_i f(R^_i(bound)) - f(R^_i(piece)).
AME diagnostic only; nothing chosen by binding.

Run from the repository root:
    python3 computations/probes/mtower/f9d_port_probe.py
"""
import sys
from multiprocessing import Pool
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f9c_brunnian_probe as B  # noqa: E402

P, C, F2C, mp = B.P, B.C, B.F2C, B.mp
q, qi, Module = P.q, P.qi, C.Module
f = F2C.M.tower_term_li2q
SIG, SINV, shifted, ZERO, ONE = C.SIG, C.SINV, B.shifted, C.ZERO, C.ONE


def e(v, d=10):
    return mp.nstr(v, d)


def E_(g):
    return (-ONE, q, g)   # -s + q = e


def slot_basis(a):
    return [[], [E_(a)], [E_(a + 1)], [E_(a), E_(a + 1)], [E_(a + 1), E_(a)]]


def module_cols(word, n):
    """{j: (weight, [M_j(W) e_k as dict])}."""
    out = {}
    for j in range(n // 2 + 1):
        Mj = Module(n, j)
        cols = []
        for k in range(Mj.d):
            vec = {k: ONE}
            for (c, dd, g) in word:
                vec = Mj.apply_letter(vec, c, dd, g)
            cols.append(vec)
        out[j] = (qi(n - 2 * j + 1) / qi(2) ** n, Mj, cols)
    return out


def tau_with(mc, a_word):
    """tau(W a) = Sum_j w_j tr(M(a) M(W)) from the stored columns of M(W)."""
    tot = ZERO
    for j, (w, Mj, cols) in mc.items():
        s = ZERO
        for k, col in enumerate(cols):
            v = col
            for (c, dd, g) in a_word:
                v = Mj.apply_letter(v, c, dd, g)
            s += v.get(k, ZERO)
        tot += w * s
    return tot


def tau(word, n):
    return C.tau_tl(word, n)


GRAM3 = None


def gram3():
    """tau_3(u^+ v) and tau_3(u) on the unshifted slot basis."""
    global GRAM3
    if GRAM3 is None:
        bs = slot_basis(0)
        G = mp.matrix(5, 5)
        t = [tau(u, 3) for u in bs]
        for x, u in enumerate(bs):
            for y, v in enumerate(bs):
                G[x, y] = tau(list(reversed(u)) + v, 3)
        GRAM3 = (G, t)
    return GRAM3


GRAMN = {}


def gram_n(n, i):
    key = (n, i)
    if key not in GRAMN:
        bs = slot_basis(3 * i)
        G = mp.matrix(5, 5)
        for x, u in enumerate(bs):
            for y, v in enumerate(bs):
                G[x, y] = tau(u + v, n)
        GRAMN[key] = G
    return GRAMN[key]


def port_rhats(word, n):
    """[R^_i] for each slot i, plus the E_i coefficients and the whole-word tau(W')."""
    Wp = P.unframe(word)
    mc = module_cols(Wp, n)
    G3, t3 = gram3()
    out = []
    for i in range(n // 3):
        bs = slot_basis(3 * i)
        b = mp.matrix([tau_with(mc, a) for a in bs])
        c = mp.lu_solve(gram_n(n, i), b)
        tX = mp.fsum(c[u] * t3[u] for u in range(5))
        tXX = mp.fsum(c[u] * c[v] * G3[u, v] for u in range(5) for v in range(5))
        out.append({"R": tXX / tX ** 2, "c": [c[u] for u in range(5)], "tauX": tX})
    return out


# ------------------------------------------------------------------ words --------------------------
def t1(order):
    n = 3 * len(order)
    coup = C.full_twist(n)
    for i in range(len(order)):
        coup += [SINV(3 * i + 1), SINV(3 * i)] * 3
    return coup


NUCS = {"2H": "pn", "3H": "pnn", "3He": "ppn", "4He": "pnpn"}
BRUN = {"3H": ("B3-Bor",), "3He": ("B3-Bor",), "4He": ("B4-Com", "B4-sub")}


def jobs():
    J = {"piece p": (B.NUC["p"], 3), "piece n": (B.NUC["n"], 3)}
    for nm, s in NUCS.items():
        n = 3 * len(s)
        J[f"split {nm}"] = (B.base(s), n)
        J[f"T1 {nm}"] = (B.base(s) + t1(s), n)
        J[f"T2 {nm}"] = (B.base(s) + B.t2(s), n)
        for cp in BRUN.get(nm, ()):
            cw = B.cable(B.COUPLERS[cp][1])
            J[f"{cp} {nm}"] = (B.base(s) + cw, n)
            J[f"T2+{cp} {nm}"] = (B.base(s) + B.t2(s) + cw, n)
    # conjugation tests on T2 3H: by a letter in slot 0, in slot 1, and by a crossing letter between slots 0, 1
    w, n = J["T2 3H"]
    for lab, g in (("slot0 s0", 0), ("slot1 s3", 3), ("cross s2", 2)):
        J[f"conj {lab} T2 3H"] = ([SIG(g)] + w + [SINV(g)], n)
    return J


def run(label):
    w, n = jobs()[label]
    return label, port_rhats(w, n)


def main():
    print(f"q0 = {e(q, 25)}")
    G3, t3 = gram3()
    print("== (d) slot Gram on TL_3: det =", e(mp.det(G3), 15), " (nonzero: E_i is unique; that E_i has only [2]^-1"
          " denominators, via left/right Pimsner-Popa partial traces, is NOT checked here)")
    print("   two-sided Markov check: max |tau_n(shifted u v) - tau_3(u v)| over slots, n = 9:",
          e(max(abs(gram_n(9, i)[x, y] - tau(slot_basis(0)[x] + slot_basis(0)[y], 3))
                for i in range(3) for x in range(5) for y in range(5)), 5))
    J = jobs()
    labels = sorted(J, key=lambda lb: (-J[lb][1], -len(J[lb][0])))
    res = {}
    with Pool(4) as pool:
        for lb, r in pool.imap_unordered(run, labels):
            res[lb] = r
            print(f"  done {lb}: R^_i = " + ", ".join(e(x['R'], 12) for x in r), flush=True)
    piece = {Y: res[f"piece {Y}"][0]["R"] for Y in "pn"}
    print("\n== pieces: R^(p) =", e(piece["p"], 15), " R^(n) =", e(piece["n"], 15),
          " (whole-word def R^ = 1/x from F9c:", e(1 / mp.mpf("0.2475810723"), 10), e(1 / mp.mpf("0.1835177801"), 10), ")")
    print("\n== (a) cluster decomposition: split union, R^_i / R^(piece_i) (must be 1) ==")
    for nm, s in NUCS.items():
        r = res[f"split {nm}"]
        print(f"  {nm}: " + "  ".join(e(r[i]['R'] / piece[Y], 15) for i, Y in enumerate(s)))
    print("\n== (c) conjugation of T2 3H: R^_i(conj)/R^_i(T2 3H) ==")
    for lab in ("slot0 s0", "slot1 s3", "cross s2"):
        r = res[f"conj {lab} T2 3H"]
        print(f"  {lab}: " + "  ".join(e(r[i]['R'] / res['T2 3H'][i]['R'], 12) for i in range(3)))

    def L(lb, nm):
        return mp.fsum(mp.log(x["R"] / piece[Y]) for x, Y in zip(res[lb], NUCS[nm]))

    def BS(lb, nm):
        return mp.fsum(f(1 / piece[Y]) - f(1 / x["R"]) for x, Y in zip(res[lb], NUCS[nm]))

    def BR(lb, nm):
        return mp.fsum(f(x["R"]) - f(piece[Y]) for x, Y in zip(res[lb], NUCS[nm]))
    print("\n== per-port ln(R^_i(bound)/R^_i(piece)) (stretch: > 0 binds) ==")
    for lb in J:
        if lb.startswith(("piece", "conj")):
            continue
        nm = lb.split()[-1]
        print(f"  {lb:>16}: " + "  ".join(e(mp.log(x['R'] / piece[Y]), 8) for x, Y in zip(res[lb], NUCS[nm]))
              + f"   L = {e(L(lb, nm), 10)}")
    print("\n== (e) Brunnian alone: every pair restriction is the juxtaposition (L_pair = 0 exactly, (a)); L != 0 is >= 3-body ==")
    for nm, cps in BRUN.items():
        for cp in cps:
            print(f"  {nm} {cp}: L = {e(L(f'{cp} {nm}', nm), 12)}  B_S = {e(BS(f'{cp} {nm}', nm), 10)}  B_R = {e(BR(f'{cp} {nm}', nm), 10)}")
    print("\n== ratios to 2H (AME diagnostic: 3H 3.8128, 3He 3.4695, 4He 12.720) ==")
    for T in ("T1", "T2"):
        for nmf, fn in (("L (chart-free)", L), ("B_S", BS), ("B_R", BR)):
            b2 = fn(f"{T} 2H", "2H")
            line = f"  {T} {nmf:>15}: 2H = {e(b2, 8)}  " + "  ".join(
                f"{nm}/2H {e(fn(f'{T} {nm}', nm) / b2, 6)}" for nm in ("3H", "3He", "4He"))
            if T == "T2":
                line += "  | +Brunnian: " + "  ".join(
                    f"{nm}+{cp} {e(fn(f'T2+{cp} {nm}', nm) / b2, 6)}" for nm, cps in BRUN.items() for cp in cps)
            print(line)
    print("\n== (b) extensivity: per-port range of S is [f(1/R^_min), f(0) .. ]; cap per port f(1) =", e(f(ONE), 10),
          "so |B_S| <= A f(1); B_R unbounded per port ==")


if __name__ == "__main__":
    main()
