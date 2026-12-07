"""F9e addition: connected (Ursell / Moebius) cluster decomposition of the port binding, per colour k and per
polylog order n.

Lead relay of the owner's question (2026-12-01): "does mass tower now use polylog setup? have more that single and
pair terms? what about triples, qudruls... all up to order k rekated to q^k power?"
For a nucleus with nucleon set N and fat coupler C, the sub-nucleus on T subset N carries the restriction of C
(delete the other cables; Brunnian restrictions are trivial). B(T) is the port binding of that sub-nucleus, and
u(S) = Sum_(T subset S) (-1)^(|S|-|T|) B(T), with B(singleton) = 0. So B(2H) = u_2, B(3H) = Sum u_2 + u_3, and
B(4He) = Sum u_2 + Sum u_3 + u_4.
Port binding under the stretch ruling, per colour k: L_k = Sum_i ln(R^_i/R^_piece) (chart-free), and per polylog order n
of f(x) = Sum_n (-1)^(n+1) x^n/(n [n]) in form S: B_(k,n) = Sum_i (-1)^(n+1)(x_piece^n - x_bound^n)/(n [n]), x = 1/R^.
Diagnostic only: AME inversion gives u3 ~ 0.81 u2 (3H), u4 ~ 3.5 u2 (4He). Nothing is fitted or chosen.

Run from the repository root:
    QOU_F7_ENGINE_DIR=... python3 computations/probes/mtower/f9e_ursell.py [kmax] [nmax]
"""
import sys
from itertools import combinations
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f9e_port_colours_probe as P  # noqa: E402
import f9c_brunnian_probe as B  # noqa: E402

mp = P.mp
E = P.E


def e(v, d=7):
    return mp.nstr(v, d)


def restrict(fw, A, T):
    """Restriction of the fat word to the cables in T (delete the others, re-index)."""
    w = fw
    m = A
    for s in sorted(set(range(A)) - set(T), reverse=True):
        w = B.delete_strand(w, m, s)
        m -= 1
    return B.free_reduce(w)


def port_values(spec, fw, k, cyclic):
    if len(spec) == 1:
        return None
    r = P.ports_cyclic_w(spec, fw, k) if cyclic else P.ports_w(spec, fw, k)
    return [mp.mpf(x.mid().str(40, radius=False)) for x in r]


def main():
    kmax = int(sys.argv[1]) if len(sys.argv) > 1 else 3
    nmax = int(sys.argv[2]) if len(sys.argv) > 2 else 4
    q = mp.mpf(E.Q().mid().str(40, radius=False))

    def qi(m):
        return (q ** m - q ** -m) / (q - 1 / q)
    print(f"q0 = {e(q, 20)};  polylog coefficients 1/(n[n]): " + ", ".join(e(1 / (n * qi(n)), 6) for n in range(1, nmax + 1)))
    cases = [("3H", "T1"), ("3H", "T2"), ("3H", "B3-Bor"), ("3H", "T2+B3-Bor"), ("3H", "R33c"), ("3H", "R33K"),
             ("3He", "T1"), ("3He", "T2"), ("3He", "B3-Bor"),
             ("4He", "T1"), ("4He", "T2"), ("4He", "B4-Com"), ("4He", "T2+B4-Com"), ("4He", "B4-sub"),
             ("4He", "R33c"), ("4He", "R33K")]
    for k in range(1, kmax + 1):
        piece = {Y: port_values(Y + Y, [], k, False)[0] for Y in "pn"}
        print(f"\n===== colour k = {k}: R^_k(p) = {e(piece['p'], 10)}, R^_k(n) = {e(piece['n'], 10)} =====")
        for nm, cp in cases:
            spec = P.NUCS[nm]
            A = len(spec)
            cyclic = cp in P.CYC
            fw = P.CYC[cp](A) if cyclic else P.couplers(nm)[cp]
            Bv = {}
            for size in range(2, A + 1):
                for T in combinations(range(A), size):
                    sub = "".join(spec[i] for i in T)
                    w = restrict(fw, A, T)
                    cyc_sub = cyclic and P.perm(w, size) != list(range(size)) if w else False
                    vals = port_values(sub, w, k, cyc_sub)
                    Bv[T] = vals
            # binding measures: L and per polylog order n (form S)
            measures = {"L": lambda xb, xp: mp.log(xb / xp)}
            for n in range(1, nmax + 1):
                measures[f"S{n}"] = (lambda n: lambda xb, xp: (-1) ** (n + 1) * ((1 / xp) ** n - (1 / xb) ** n) / (n * qi(n)))(n)
            line = f"  {nm:>3} {cp:>10}:"
            for mname, g in measures.items():
                def Bm(T):
                    return mp.fsum(g(Bv[T][j], piece[spec[i]]) for j, i in enumerate(T))
                u = {}
                for size in range(2, A + 1):
                    for S in combinations(range(A), size):
                        u[S] = mp.fsum((-1) ** (size - len(T)) * Bm(T) for t in range(2, size + 1)
                                       for T in combinations(S, t))
                us = {size: mp.fsum(v for S, v in u.items() if len(S) == size) for size in range(2, A + 1)}
                parts = " ".join(f"u{sz}={e(us[sz], 5)}" for sz in us)
                ratio = ""
                if us[2] != 0:
                    ratio = " " + " ".join(f"u{sz}/u2={e(us[sz] / us[2], 4)}" for sz in us if sz > 2)
                line += f"\n      {mname:>3}: {parts}{ratio}"
            print(line, flush=True)
    print("\n  AME diagnostic (lead): u3 ~ 0.81 u2 (3H), u3 ~ 0.47 u2 (3He, with Coulomb), u4 ~ 3.5 u2 (4He).")
    print("  Here u_s is the SUM over all subsets of size s (B(3H) = u2 + u3), per-subset values are u_s / C(A, s).")


if __name__ == "__main__":
    main()
