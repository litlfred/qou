"""Bulk and surface energy of H_n = -sum e_i (Temperley-Lieb) at q0.

Preregistration: PREREGISTRATION.md beside this file (committed first).
Exact mpmath arithmetic throughout; no float enters any computed value.
"""
import pathlib
import time

import mpmath as mp
from qou_substrate.constants import Q_50_DIGIT_STR
from qou_substrate.witness import WitnessBuilder

mp.mp.dps = 40
Q = mp.mpf(Q_50_DIGIT_STR)
QI = 1 / Q
DELTA2 = Q + QI  # loop weight [2]_q
LAM = mp.log(Q)
HERE = pathlib.Path(__file__).parent


def f_bulk_closed_form(lam):
    s = mp.nsum(lambda m: 1 / (1 + mp.exp(2 * m * lam)), [1, mp.inf])
    return -2 * mp.sinh(lam) * (mp.mpf(1) / 2 + 2 * s)


def link_states(n, d):
    out = []

    def rec(prefix, depth, defects):
        k = len(prefix)
        if k == n:
            if depth == 0 and defects == d:
                out.append(prefix)
            return
        rem = n - k
        if depth + (d - defects) > rem:
            return
        rec(prefix + "(", depth + 1, defects)
        if depth > 0:
            rec(prefix + ")", depth - 1, defects)
        if depth == 0 and defects < d:
            rec(prefix + "|", depth, defects + 1)

    rec("", 0, 0)
    states = []
    for s in out:
        p, stack = [-1] * n, []
        for i, c in enumerate(s):
            if c == "(":
                stack.append(i)
            elif c == ")":
                j = stack.pop()
                p[i], p[j] = j, i
        states.append(tuple(p))
    return states


def act_e(j, p):
    """e_j (on positions j, j+1) applied to link state p: (coeff, state) or None."""
    a, b = p[j], p[j + 1]
    if a == j + 1:
        return DELTA2, p
    if a == -1 and b == -1:
        return None
    new = list(p)
    new[j], new[j + 1] = j + 1, j
    if a != -1 and b != -1:
        new[a], new[b] = b, a
    elif a == -1:
        new[b] = -1
    else:
        new[a] = -1
    return mp.mpf(1), tuple(new)


def ground_energy_link(n):
    d = n % 2
    basis = link_states(n, d)
    idx = {s: k for k, s in enumerate(basis)}
    N = len(basis)
    H = mp.zeros(N, N)
    for col, s in enumerate(basis):
        for j in range(n - 1):
            r = act_e(j, s)
            if r is not None:
                c, t = r
                H[idx[t], col] -= c
    ev = mp.eig(H, left=False, right=False)
    if N == 1:  # mpmath 1.3 returns [[x]] for a 1x1 matrix, 1.4 returns [x]
        ev = [H[0, 0]]
    return min(mp.re(x) for x in ev), N, max(abs(mp.im(x)) for x in ev)


def ground_energy_full(n):
    e2 = mp.matrix([[0, 0, 0, 0], [0, QI, -1, 0], [0, -1, Q, 0], [0, 0, 0, 0]])
    dim = 2 ** n
    H = mp.zeros(dim, dim)
    for j in range(n - 1):
        lo, hi = 2 ** (n - j - 2), 2 ** j  # site j is the more significant bit
        for x in range(dim):
            bj = (x // (2 * lo)) % 2
            bk = (x // lo) % 2
            r = 2 * bj + bk
            base = x - (2 * bj + bk) * lo
            for c in range(4):
                v = e2[c, r]
                if v != 0:
                    y = base + c * lo
                    H[y, x] -= v
    ev = mp.eigsy(H, eigvals_only=True)
    return min(ev)


def main():
    t0 = time.time()
    fb = f_bulk_closed_form(LAM)
    fb1 = -2 * mp.log(2)
    print(f"q0 = {mp.nstr(Q, 20)}, lambda = {mp.nstr(LAM, 20)}")
    print(f"f_bulk closed form = {mp.nstr(fb, 25)}  (q->1 limit -2ln2 = {mp.nstr(fb1, 20)})")
    rows = {}
    for n in range(2, 13):
        E, N, im = ground_energy_link(n)
        rows[n] = E
        print(f"n={n:2d} dim={N:4d} E0={mp.nstr(E, 25)} max|Im|={mp.nstr(im, 3)}  [{time.time()-t0:.0f}s]", flush=True)
    full = {}
    for n in range(2, 9):
        Ef = ground_energy_full(n)
        full[n] = Ef
        print(f"full-space n={n}: E0={mp.nstr(Ef, 25)} diff vs module={mp.nstr(Ef - rows[n], 3)}  [{time.time()-t0:.0f}s]", flush=True)
    print("\nbulk step (E(n)-E(n-2))/2 vs closed form:")
    steps = {}
    for n in range(4, 13):
        st = (rows[n] - rows[n - 2]) / 2
        steps[n] = st
        print(f"n={n:2d} step={mp.nstr(st, 20)} rel.dev={mp.nstr((st - fb) / fb, 4)}")
    print("\nsurface estimate E(n) - n f_bulk:")
    surf = {n: rows[n] - n * fb for n in rows}
    for n in sorted(surf):
        print(f"n={n:2d} {mp.nstr(surf[n], 20)}")
    # 1/n extrapolation of surface (fit s + a/n on the two largest n of each parity)
    ext = {}
    for par in (0, 1):
        ns = [n for n in sorted(surf) if n % 2 == par][-2:]
        n1, n2 = ns
        a = (surf[n1] - surf[n2]) / (mp.mpf(1) / n1 - mp.mpf(1) / n2)
        ext[par] = surf[n2] - a / n2
        print(f"parity {par}: 1/n-extrapolated f_surf from n={n1},{n2}: {mp.nstr(ext[par], 15)}")
    print("\nbinding B(A) = A E0(3) - E0(3A):")
    B = {A: A * rows[3] - rows[3 * A] for A in (1, 2, 3, 4)}
    for A in (2, 3, 4):
        print(f"A={A} B={mp.nstr(B[A], 20)} B/B(2)={mp.nstr(B[A] / B[2], 10)} B/A={mp.nstr(B[A] / A, 10)}")
    ame_ratio = {3: "3.8176", 4: "12.744"}  # comparison only: AME2020 B(3H)/B(2H), B(4He)/B(2H)
    print(f"comparison (AME2020): B(3H)/B(2H) ~ {ame_ratio[3]}, B(4He)/B(2H) ~ {ame_ratio[4]}")
    w = WitnessBuilder("xxz-open-chain-bulk-surface", engine="mpmath", output_dir=HERE)
    w.set_description("Ground energy of -sum e_i (TL, U_q(sl2) open XXZ) at q0; bulk/surface split; binding test. Probe, preregistered.")
    w.set_audit_only("computations/probes/xxz_open_chain_bulk_surface/RESULTS.md")
    w.add_parameter("q0", mp.nstr(Q, 40))
    w.add_parameter("dps", 40)
    w.add_data("f_bulk_closed_form", mp.nstr(fb, 40))
    w.add_data("E0", {str(n): mp.nstr(rows[n], 40) for n in rows})
    w.add_data("E0_full_space_check", {str(n): mp.nstr(full[n], 40) for n in full})
    w.add_data("bulk_step", {str(n): mp.nstr(steps[n], 40) for n in steps})
    w.add_data("surface_estimate", {str(n): mp.nstr(surf[n], 40) for n in surf})
    w.add_data("f_surf_extrapolated_1_over_n", {"even": mp.nstr(ext[0], 30), "odd": mp.nstr(ext[1], 30)})
    w.add_data("binding_A_E0_3_minus_E0_3A", {str(A): mp.nstr(B[A], 40) for A in (2, 3, 4)})
    w.add_data("comparison_only_AME2020_ratios", ame_ratio)
    for n in full:
        w.add_assertion(f"E0_link_module_eq_full_space_n{n}",
                        mp.nstr(rows[n], 40), mp.nstr(full[n], 40), "1e-25")
    w.save()
    print(f"wrote witness [{time.time()-t0:.0f}s]")


if __name__ == "__main__":
    main()
