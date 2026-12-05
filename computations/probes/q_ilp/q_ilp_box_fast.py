"""Fast exact feasibility for the reading-3 q-ILP box: evaluate at q0 first, multiply rationals after.

Same states, constraints and cost as q_ilp_ehrhart_extend.py, but every Laurent polynomial is evaluated at
q0 once (exact fmpq) and the block test sum_{ijl} a_i a_j a_l B_lam(ijl, m) is formed in Q, not in Z[q, 1/q].
Signs certified with arb balls (interval arithmetic); a ball containing 0 is reported as undecided, never guessed. Contracted one strand at a time (27 -> 9 -> 3 products per block). Validated against the k<=12, m<=4 witness (identical feasible set).
Usage: q_ilp_box_fast.py KMAX MMAX. Writes q_ilp_box_fast_k{K}_m{M}.witness.json with Z_box(q0) and the
horn-tail bound of q_ilp_horn_tail.py. Mathematics only; model units.
"""
from __future__ import annotations
import json, sys, time
from itertools import product
from pathlib import Path
from qou_substrate.precision import f64_repr_strings  # noqa: E402
from qou_substrate.witness import q0_stamped  # noqa: E402
_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE.parent)); sys.path.insert(0, str(_HERE))
import photon_pair_chain_hadic_probe as B  # noqa: E402
from flint import arb, arb_mat, ctx, fmpq, fmpz, fmpz_mat, fmpz_poly  # noqa: E402
ctx.prec = int(__import__('os').environ.get('QILP_PREC', '3000'))
from reading3_closed_form import passing_ks  # noqa: E402

KMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 12
MMAX = int(sys.argv[2]) if len(sys.argv) > 2 else 4


def letter_matrix(n: int, k: int, g: int, inv: bool, N: int, D: int):
    """N*D * rho(sigma_g^{+-1}) at q = N/D, an integer matrix: rho = q^{+-1} I - E_g on the link-pattern
    basis of the (n-k, k) TL block (same action as photon_pair_chain_hadic_probe.char), delta = q + 1/q."""
    P = B.patterns(n, k); idx = {p: i for i, p in enumerate(P)}; d = len(P)
    M = fmpz_mat(d, d)
    for p in P:
        c = idx[p]
        M[c, c] += D * D if inv else N * N
        r = B.E_act(g, p)
        if r is None:
            continue
        kind, pp = r
        M[idx[pp], c] -= (N * N + D * D) if kind == "d" else N * D
    return M


def word_matrix(n, k, word, N, D):
    d = len(B.patterns(n, k)); M = fmpz_mat(d, d)
    for i in range(d):
        M[i, i] = 1
    for g, inv in word:
        M = M * letter_matrix(n, k, g, inv, N, D)
    return M


def char_table_at_q0(q: fmpq, mmax: int) -> dict:
    """Bp[(li, a, b, c, m0, m1)] = (ND)^(len_max - 2(a+b+c)) * (ND)^len * chi_li(word) at q = N/D, an exact
    integer. word = Vw0^a Vw3^b Vw6^c bond0^m0 bond1^m1 has len = 2(a+b+c) + 4(m0+m1) letters; len_max uses
    a+b+c = 6. For fixed (li, m) all 27 entries share one positive scale (ND)^(12 + 4(m0+m1)), so every
    block sign is that of the true chi-sum. Computed as trace(L R), L = V0^a V3^b V6^c, R = Bd0^m0 Bd1^m1."""
    N, D = int(q.p), int(q.q)
    ND = N * D
    out = {}
    for li in range(5):
        V = [word_matrix(9, li, B.Vw(g), N, D) for g in (0, 3, 6)]
        Bd = [word_matrix(9, li, B.bondw(i), N, D) for i in (0, 1)]
        d = V[0].nrows()
        def powers(M, top):
            I = fmpz_mat(d, d)
            for i in range(d):
                I[i, i] = 1
            ps = [I]
            for _ in range(top):
                ps.append(ps[-1] * M)
            return ps
        P0, P3, P6 = powers(V[0], 2), powers(V[1], 2), powers(V[2], 2)
        B0, B1 = powers(Bd[0], mmax), powers(Bd[1], mmax)
        Ls = {(a, b, c): P0[a] * P3[b] * P6[c] for a, b, c in product(range(3), repeat=3)}
        for m0, m1 in product(range(1, mmax + 1), repeat=2):
            R = B0[m0] * B1[m1]
            for (a, b, c), Lm in Ls.items():
                LR = Lm * R
                tr = sum((LR[i, i] for i in range(d)), fmpz(0))
                out[(li, a, b, c, m0, m1)] = tr * fmpz(ND) ** (2 * (6 - a - b - c))
    return out


def char_table_arb(q: fmpq, mmax: int) -> dict:
    """Same table as char_table_at_q0 but in arb balls (rigorous interval arithmetic), unscaled:
    Bp[(li, a, b, c, m0, m1)] = chi_li(word) at q. Signs are decided only when the ball excludes 0."""
    N, D = int(q.p), int(q.q)
    qa = arb(N) / arb(D)
    out = {}
    for li in range(5):
        def wm(word):
            Mz = word_matrix(9, li, word, N, D)          # (ND)^len * rho(word), exact integers (short words)
            return arb_mat(Mz) / (arb(N) * arb(D)) ** len(word)
        V = [wm(B.Vw(g)) for g in (0, 3, 6)]
        Bd = [wm(B.bondw(i)) for i in (0, 1)]
        d = V[0].nrows()
        I = arb_mat(d, d)
        for i in range(d):
            I[i, i] = 1
        def powers(M, top):
            ps = [I]
            for _ in range(top):
                ps.append(ps[-1] * M)
            return ps
        P0, P3, P6 = powers(V[0], 2), powers(V[1], 2), powers(V[2], 2)
        B0, B1 = powers(Bd[0], mmax), powers(Bd[1], mmax)
        Ls = {(a, b, c): P0[a] * P3[b] * P6[c] for a, b, c in product(range(3), repeat=3)}
        for m0, m1 in product(range(1, mmax + 1), repeat=2):
            R = B0[m0] * B1[m1]
            for (a, b, c), Lm in Ls.items():
                LR = Lm * R
                out[(li, a, b, c, m0, m1)] = sum((LR[i, i] for i in range(d)), arb(0))
    return out


def main() -> int:
    t0 = time.time()
    Q0 = B.Q0
    ks = passing_ks(Q0, KMAX)
    X = arb(B.L(fmpz_poly([1, 0, -2, 0, 1]), 2).ev(Q0).p) / arb(B.L(fmpz_poly([1, 0, -2, 0, 1]), 2).ev(Q0).q)
    CO = {}
    A, Bc, C = arb(1), arb(0), arb(0)
    for k in range(KMAX + 1):
        CO[k] = (A, Bc, C)
        A, Bc, C = C, A + X * C, Bc - X * C
    Bp = char_table_arb(Q0, MMAX)
    t1 = time.time()
    feas, undecided = [], []
    trD = {}
    # P7 (probe B) ring weight: convention D, SU(2) hook-content y_lam with sum y_lam f^lam = 1
    from math import comb
    qa = arb(Q0.p) / arb(Q0.q)
    def qi(m):
        return (qa ** m - qa ** (-m)) / (qa - 1 / qa)
    def ylam(lam):
        v = arb(1)
        for i, row in enumerate(lam):
            for j in range(row):
                arm = row - j - 1
                leg = sum(1 for r in lam[i + 1:] if r > j)
                v *= qi(2 + j - i) / qi(arm + leg + 1)
        return v
    fl = [comb(9, lam[1] if len(lam) > 1 else 0) - (comb(9, lam[1] - 1) if len(lam) > 1 else 0) for lam in B.BLOCKS]
    raw = [ylam(lam) for lam in B.BLOCKS]
    nrm = sum((raw[i] * fl[i] for i in range(5)), arb(0))
    yw = [r / nrm for r in raw]
    ms = list(product(range(1, MMAX + 1), repeat=2))
    for m in ms:
        for k0 in ks:
            a0 = CO[k0]
            T1 = {(li, j, l): sum((a0[i] * Bp[(li, i, j, l) + m] for i in range(3)), arb(0))
                  for li in range(5) for j in range(3) for l in range(3)}
            for k1 in ks:
                a1 = CO[k1]
                T2 = {(li, l): sum((a1[j] * T1[(li, j, l)] for j in range(3)), arb(0))
                      for li in range(5) for l in range(3)}
                for k2 in ks:
                    a2 = CO[k2]
                    ok = True
                    Ps = []
                    for li in range(5):
                        P = sum((a2[l] * T2[(li, l)] for l in range(3)), arb(0))
                        Ps.append(P)
                        if P.contains(0):
                            undecided.append((k0, k1, k2) + m)
                            ok = False
                            break
                        if P < 0:
                            ok = False
                            break
                    if ok:
                        feas.append((k0, k1, k2) + m)
                        trD[(k0, k1, k2) + m] = sum((yw[li] * Ps[li] for li in range(5)), arb(0))
    Z = sum((Q0 ** (-(2 * sum(s[:3]) + 4 * sum(s[3:]))) for s in feas), fmpq(0))
    def zavg(weight):
        W = {st: weight(st) * qa ** (-(2 * sum(st[:3]) + 4 * sum(st[3:]))) for st in feas}
        tot = sum(W.values(), arb(0))
        res = {}
        for name, O in (("trD", lambda st: trD[st]), ("cost", lambda st: arb(2 * sum(st[:3]) + 4 * sum(st[3:])))):
            m1 = sum((W[st] * O(st) for st in feas), arb(0)) / tot
            m2 = sum((W[st] * O(st) ** 2 for st in feas), arb(0)) / tot
            res[name] = {"mean": m1.str(10, radius=False), "spread": (m2 - m1 ** 2).sqrt().str(10, radius=False)}
        return res
    P7 = {"weight1": zavg(lambda st: arb(1)), "traceweight": zavg(lambda st: trD[st]),
          "all_trD_positive": all(trD[st] > 0 for st in feas)}
    out = {"KMAX": KMAX, "MMAX": MMAX, "passing_k": ks, "n_feasible": len(feas), "undecided": [list(u) for u in undecided], "prec_bits": ctx.prec,
           "feasible": [list(s) for s in sorted(feas)] if len(feas) <= 2000 else "omitted (> 2000 states)",
           "Z_box_q0_20digits": str(Z.p * 10 ** 20 // Z.q),
           "P7_probeB": P7, "cost_min": min(2 * sum(s[:3]) + 4 * sum(s[3:]) for s in feas) if feas else None,
           "seconds_char_tables": round(t1 - t0, 1), "seconds_states": round(time.time() - t1, 1)}
    if KMAX == 12 and MMAX == 4:
        ref = json.loads((_HERE / "q_ilp_ehrhart_extend_k12_m4.witness.json").read_text())
        out["matches_ehrhart_extend_k12_m4"] = sorted(map(tuple, ref["feasible"])) == sorted(feas)
        assert out["matches_ehrhart_extend_k12_m4"]
    txt = json.dumps(q0_stamped(f64_repr_strings(out), "proton"), indent=1)
    (_HERE / f"q_ilp_box_fast_k{KMAX}_m{MMAX}.witness.json").write_text(txt + "\n")
    print(json.dumps({k: v for k, v in out.items() if k != "feasible"}, indent=1))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
