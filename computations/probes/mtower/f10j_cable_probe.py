"""Front F10j(b) (epic qou-mfx2, bean qou-splp B): the 3-cable exchange coupler.

Pre-registration: computations/probes/mtower/briefs/f10j_cable_register.md (committed before this file).
Owner card "Run cable probe" (2026-11-30, relayed). Probe only; AME diagnostic only; nothing chosen by binding.

Method. Convention D factors through Temperley-Lieb (checked below), so tau_n = Sum_j w_j chi_j over the TL
link-state (standard) modules V_(n,j) (j cups, n - 2j through-lines), w_j = [n-2j+1]/[2]^n per character.
Hecke letters act as c s + d = (c q + d) - c e with e = q - s (corpus convention, loop value [2]).
Mass functional: the framing-corrected form (1+q^2)^n q^(-n-2w) tau; free and coupled share n, so the
coupled/free ratio carries q^(-2 w(C)) for the coupler's writhe w(C).

Run from the repository root:
    python3 computations/probes/mtower/f10j_cable_probe.py
"""
import sys
from functools import lru_cache
from math import comb
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(Path(__file__).resolve().parents[3] / "computations" / "substrate"))  # registry
from codata_constants import (AME_B_DEUTERON_MEV_VALIDATION, AME_B_TRITIUM_MEV_VALIDATION,  # noqa: E402
                              AME_B_HE3_MEV_VALIDATION, AME_B_HE4_MEV_VALIDATION)
import f2c_gg_bond_links_probe as F2C  # noqa: E402  (q0, nucleon words, H_n engine X)

import sympy as sp  # noqa: E402
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[3] / "tools" / "qou-substrate" / "python"))
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)

mp, X, M = F2C.mp, F2C.X, F2C.M
q, h = F2C.q, F2C.h
ONE, ZERO = mp.mpf(1), mp.mpf(0)
AME = {"2H": AME_B_DEUTERON_MEV_VALIDATION, "3H": AME_B_TRITIUM_MEV_VALIDATION, "3He": AME_B_HE3_MEV_VALIDATION, "4He": AME_B_HE4_MEV_VALIDATION}  # registry, AME2020


def e(v, d=12):
    return mp.nstr(v, d)


def qi(n):
    return (q ** n - q ** -n) / (q - 1 / q)


SIG = lambda g: (ONE, ZERO, g)
SINV = lambda g: (ONE, -h, g)


def shifted(word, m):
    return [(c, d, g + m) for c, d, g in word]


# ------------------------------------------------------------------ TL link-state modules --------
@lru_cache(maxsize=None)
def link_states(n, j):
    """Link states on n points with j arcs (non-crossing, no arc enclosing a defect): tuples p with
    p[i] = partner index or -1 (defect)."""
    out = []

    def rec(i, state, open_stack, arcs):
        if i == n:
            if not open_stack and arcs == j:
                out.append(tuple(state))
            return
        # option 1: defect at i (allowed only if no open arc, so no arc encloses a defect)
        if not open_stack:
            rec(i + 1, state + [-1], open_stack, arcs)
        # option 2: open an arc
        if arcs + len(open_stack) < j:
            rec(i + 1, state + [None], open_stack + [i], arcs)
        # option 3: close the innermost open arc
        if open_stack:
            a = open_stack[-1]
            st = state + [a]
            st[a] = i
            rec(i + 1, st, open_stack[:-1], arcs + 1)
    rec(0, [], [], 0)
    return out


def e_act(state, i):
    """e_i on a link state: returns (coefficient, new_state) or None (zero)."""
    p = list(state)
    a, b = p[i], p[i + 1]
    if a == i + 1:                                 # i, i+1 joined by an arc: loop
        return ("loop", tuple(p))
    if a == -1 and b == -1:                        # two defects joined: zero in the standard module
        return None
    if a == -1:                                    # i defect, i+1 in arc (i+1, bb)
        p[b] = -1
    elif b == -1:                                  # i in arc (i, aa), i+1 defect
        p[a] = -1
    else:                                          # both in arcs: (i,a), (i+1,b) -> (i,i+1), (a,b)
        p[a], p[b] = b, a
    p[i], p[i + 1] = i + 1, i
    return ("one", tuple(p))


class Module:
    def __init__(self, n, j):
        self.n, self.j = n, j
        self.basis = link_states(n, j)
        self.index = {s: k for k, s in enumerate(self.basis)}
        self.d = len(self.basis)
        self.delta = qi(2)

    def apply_letter(self, vec, c, dd, g):
        """(c s_g + d) vec with s = q - e: (c q + d) vec - c e_g vec. vec: dict index -> coeff."""
        out = {}
        a0 = c * q + dd
        for k, v in vec.items():
            out[k] = out.get(k, 0) + a0 * v
            r = e_act(self.basis[k], g)
            if r is None:
                continue
            kind, s2 = r
            k2 = self.index[s2]
            coef = self.delta if kind == "loop" else ONE
            out[k2] = out.get(k2, 0) - c * coef * v
        return out

    def char(self, word):
        tot = ZERO
        for k in range(self.d):
            vec = {k: ONE}
            for (c, dd, g) in word:
                vec = self.apply_letter(vec, c, dd, g)
            tot += vec.get(k, ZERO)
        return tot


def tau_tl(word, n):
    tot = ZERO
    for j in range(n // 2 + 1):
        Mj = Module(n, j)
        tot += qi(n - 2 * j + 1) / qi(2) ** n * Mj.char(word)
    return tot


def tau_tl_channels(word, n):
    return {(n - 2 * j): qi(n - 2 * j + 1) / qi(2) ** n * Module(n, j).char(word) for j in range(n // 2 + 1)}


# ------------------------------------------------------------------ couplers ----------------------
def R33(a=0):
    """Cable A = {a,a+1,a+2} passes cable B = {a+3,a+4,a+5}: (s_{a+2} s_{a+1} s_a)(s_{a+3}...)(s_{a+4}...)."""
    w = []
    for t in range(3):
        w += [SIG(a + 2 + t), SIG(a + 1 + t), SIG(a + t)]
    return w


def full_twist(n):
    w = []
    for _ in range(n):
        w += [SIG(g) for g in range(n - 1)]
    return w  # (s_0 ... s_{n-2})^n = Delta^2


def Delta2_inv_3(a):
    return [SINV(a), SINV(a + 1)] * 3   # ((s_a s_{a+1})^3)^-1 = (s_{a+1}^-1 s_a^-1)^3 ~ conjugate; check below


def perm_of(word, n):
    p = list(range(n))
    for _, _, g in word:
        p[g], p[g + 1] = p[g + 1], p[g]
    return p


def content(lam):
    return sum(c - r for r, row in enumerate(lam) for c in range(row))


def main():
    print(f"q0 = {e(q, 25)}  h = {e(h, 20)}  dps = {mp.mp.dps}")
    W = {"p": F2C.WP, "n": F2C.WN, "G": F2C.WG}

    print("\n== check 1: the trace factors through TL (two rows) ==")
    alt = None
    # tau of the H_3 q-antisymmetriser via the engine: Sum_w (-q^-1)^l(w) T_w
    import itertools
    tot = ZERO
    for w in itertools.permutations(range(3)):
        x = {tuple(range(3)): ONE}
        from f3_presentation_invariance_probe import reduced_word  # noqa: E402
        for gg in reduced_word(w):
            x = X.rmul_gen(x, gg)
        tot += (-1 / q) ** X.inv(w) * X.tau(x)
    print(f"  tau(q-antisymmetriser of H_3) = {e(tot, 3)}  (0 => 3-row blocks carry weight 0)")
    qs = sp.symbols("q", positive=True)
    Q = lambda k: (qs ** k - qs ** -k) / (qs - 1 / qs)
    ok = True
    for n in range(2, 13):
        for j in range((n - 1) // 2 + 1):
            k = n - 1 - 2 * j + 1                       # mu = [n-1-j, j]: weight [k]/[2]^(n-1)
            lhs = Q(k) / Q(2) ** (n - 1)
            rhs = Q(k + 1) / Q(2) ** n + (Q(k - 1) / Q(2) ** n if k - 1 >= 1 else 0)
            if sp.simplify(lhs - rhs) != 0:
                ok = False
    print(f"  Markov restriction w_mu(n-1) = Sum_(lam = mu + box) w_lam(n), n <= 12, 2-row: {ok}")
    print(f"  [6,6] weight [1]/[2]^12 - [2]^-12 = {sp.simplify(Q(1) / Q(2) ** 12 - Q(2) ** -12)}")
    for n in (6, 12):
        dims = [len(link_states(n, j)) for j in range(n // 2 + 1)]
        print(f"  TL_{n} link-state dims j = 0..{n // 2}: {dims}  (C(n,j) - C(n,j-1): "
              f"{[comb(n, j) - (comb(n, j - 1) if j else 0) for j in range(n // 2 + 1)]})")
    # module trace vs engine on n = 6 test words
    tw = W["p"] + shifted(W["n"], 3) + R33()
    print(f"  TL-module tau_6 vs H_6 engine on (p (x) n) R33: {e(tau_tl(tw, 6))} vs {e(X.tr_word(tw, 6))}"
          f"  diff {e(tau_tl(tw, 6) - X.tr_word(tw, 6), 3)}")

    print("\n== R33 permutation and writhe ==")
    print(f"  perm(R33) = {perm_of(R33(), 6)}  (registered [3,4,5,0,1,2]);  writhe 9;  R33^2 writhe 18")

    print("\n== check 3: the trap -- tau_6((x (x) y) R33) vs z^3 tau_3(x y Delta_3^2) ==")
    z = q ** 3 / (q ** 2 + 1)
    D3 = full_twist(3)
    for a, b in (("p", "n"), ("p", "p"), ("n", "G"), ("G", "G")):
        lhs = X.tr_word(W[a] + shifted(W[b], 3) + R33(), 6)
        rhs = z ** 3 * X.tr_word(W[a] + W[b] + D3, 3)
        print(f"  {a}{b}: tau_6 = {e(lhs)}   z^3 tau_3(x y Delta^2) = {e(rhs)}   diff {e(lhs - rhs, 3)}")
    print("  -> if the diffs vanish, (b1) is a PRODUCT WORD (one component through both cables, plus a framing")
    print("     full twist): the closure of x . y . Delta_3^2, not a new coupling between two nucleons.")

    print("\n== (b2) R33^2 and the ratio test ==")
    nuclei = {_lab: _nuclide(_lab).zn for _lab in ("2H", "3H", "3He", "4He")}
    rho = {}
    for T in ("T1", "T2"):
        rho[T] = {}
        for nm, (Z, N) in nuclei.items():
            order = F2C.flavours(Z, N)
            k = len(order)
            n = 3 * k
            word = []
            for i, Y in enumerate(order):
                word += shifted(W[Y], 3 * i)
            free = mp.fprod(X.tr_word(W[Y], 3) for Y in order)
            if T == "T2":
                coup = []
                for i in range(k - 1):
                    coup += R33(3 * i) + R33(3 * i)
                wr = 18 * (k - 1)
            else:
                coup = full_twist(n)
                for i in range(k):
                    coup += [SINV(3 * i + 1), SINV(3 * i)] * 3       # (s1 s0)^-3 pieces of Delta_3^-2
                wr = 9 * k * (k - 1)
            t = tau_tl(word + coup, n)
            rho[T][nm] = q ** (-2 * wr) * t / free
            print(f"  {T} {nm} [{''.join(order)}], {n} strands, coupler writhe {wr}: "
                  f"rho = {e(rho[T][nm])}  (raw tau ratio {e(t / free)})")
    print("  ratios B ~ -ln rho, relative to 2H (chart-free: any c in M = c ln Z cancels):")
    for T in ("T1", "T2"):
        if all(v > 0 for v in rho[T].values()):
            b2 = -mp.log(rho[T]["2H"])
            print(f"    {T}: " + "  ".join(f"{nm}/2H = {e(-mp.log(rho[T][nm]) / b2, 6)} (AME {e(AME[nm] / AME['2H'], 5)})"
                                         for nm in ("3H", "3He", "4He")))
        else:
            print(f"    {T}: some rho <= 0; ln undefined: " + ", ".join(f"{nm} {e(v, 6)}" for nm, v in rho[T].items()))

    print("\n== conjecture-level: per-channel rho_S for pn under R33^2 ([4,2] = S = 1 vs [3,3] = S = 0) ==")
    word = W["p"] + shifted(W["n"], 3)
    cf = tau_tl_channels(word, 6)
    cc = tau_tl_channels(word + R33() + R33(), 6)
    for S2 in sorted(cf, reverse=True):
        r = q ** -36 * cc[S2] / cf[S2] if cf[S2] != 0 else None
        print(f"  S = {S2 // 2}: free {e(cf[S2], 10)}  coupled {e(cc[S2], 10)}  rho_S = {e(r, 10) if r is not None else 'n/a'}")
    print("  ([4,2] <-> J = 1 deuteron and [3,3] <-> J = 0 is an identification, not a derivation.)")


if __name__ == "__main__":
    main()
