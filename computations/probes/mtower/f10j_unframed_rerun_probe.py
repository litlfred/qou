"""F10j(b), the F10j(b) amendment and the F10j(c) K = 1 slice, re-run in the DEFINITION's unframing (correction).

The def's omega^_k = J_k/[k+1]^n uses the UNFRAMED coloured trace (F6b / F7 normalisation): each Hecke letter
c s + d = alpha s + beta s^-1 (beta = -d/h, alpha = c - beta... with c = 1: alpha = 1 - beta) is unframed per component,
s -> b s, s^-1 -> s^-1 / b, with b fixed by "the unframed single crossing closes to the unknot":
[2]^2 b tau(s) = [2] at z_D, so b = q^-2 (k = 1). Earlier TL-route runs (f10j_cable_probe rho, f10j_rhat_probe,
f10j_c_probe) applied the framing only through the coupler's writhe q^(-2 w(C)). For pure letters that is
identical; for the MIXED nucleon letters (d not in {0, -h}) it is not. This file recomputes all three with the
per-letter unframing and is checked against F7's engine at k = 1 (R^(p) = 4.03908097872, R^(n) = 5.44906329653,
R^(pn.R33^2) = 16.4077361765).

Run from the repository root:
    python3 computations/probes/mtower/f10j_unframed_rerun_probe.py
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f10j_c_probe as P  # noqa: E402
import f10j_rhat_probe as RH  # noqa: E402

mp, C, F2C = P.mp, P.C, P.F2C
q, h, qi, shifted, f, w = P.q, P.h, P.qi, P.shifted, P.f, P.w
QB, E0, ME, AME = P.QB, P.E0, P.ME, P.AME
b = q ** -2


def unframe(word):
    out = []
    for c, d, g in word:
        beta = -d / h
        alpha = c - beta
        out.append((alpha * b + beta / b, -h * beta / b, g))
    return out


def e(v, d=10):
    return mp.nstr(v, d)


def blocksU(word, n):
    return RH.blocks(unframe(word), n)


def rhatU(word, n):
    return RH.rhat(blocksU(word, n))


def coupled(order, T, W):
    k = len(order)
    n = 3 * k
    base = []
    for i, Y in enumerate(order):
        base += shifted(W[Y], 3 * i)
    if T == "T2":
        coup = []
        for i in range(k - 1):
            coup += C.R33(3 * i) + C.R33(3 * i)
    else:
        coup = C.full_twist(n)
        for i in range(k):
            coup += [C.SINV(3 * i + 1), C.SINV(3 * i)] * 3
    return base, coup, n


def main():
    print(f"q0 = {e(q, 25)}  unframing b = q^-2 = {e(b, 15)}")
    W = {"p": F2C.WP, "n": F2C.WN}
    R = {Y: rhatU(W[Y], 3) for Y in W}
    print(f"  check vs F7 engine (k = 1): R^(p) = {e(R['p'], 12)} (4.03908097872)  R^(n) = {e(R['n'], 12)} (5.44906329653)")
    pnw = W["p"] + shifted(W["n"], 3) + C.R33(0) + C.R33(0)
    print(f"  R^(pn.R33^2) = {e(rhatU(pnw, 6), 12)} (16.4077361765)")
    tau = {Y: C.tau_tl(unframe(W[Y]), 3) for Y in W}

    nuclei = {"2H": "pn", "3H": "pnn", "3He": "ppn", "4He": "pnpn"}
    proj = {"2H": [2, 3], "3H": [4], "3He": [4], "4He": [6]}
    rho, Bh, Bc = {}, {}, {}
    Mfree = {Y: P.Mtower([R[Y]]) for Y in W}
    pair = {}
    for a, c in (("p", "n"), ("p", "p"), ("n", "n")):
        base, coup, n = coupled([a, c], "T2", W)
        pair[(a, c)] = pair[(c, a)] = Mfree[a] + Mfree[c] - P.Mtower([rhatU(base + coup, n)])
    print("  F10j(c) pair bonds: " + "  ".join(f"b({a}{c}) = {e(pair[(a, c)])}" for a, c in (("p", "n"), ("p", "p"), ("n", "n"))))
    for nm, s in nuclei.items():
        A = len(s)
        Rfree = mp.fprod(R[Y] for Y in s)
        free_tau = mp.fprod(tau[Y] for Y in s)
        base, _, n = coupled(list(s), "T1", W)
        bl0 = blocksU(base, n)
        for j in proj[nm]:
            lam = f"[{n - j},{j}]"
            r = RH.rhat_proj(bl0, j)
            Bh[(nm, "proj " + lam)] = h * mp.log(r / Rfree)
            print(f"  amendment (1) {nm} P_{lam}: R^ = {e(r)}  B = {e(Bh[(nm, 'proj ' + lam)])}")
        for T in ("T1", "T2"):
            base, coup, n = coupled(list(s), T, W)
            t = C.tau_tl(unframe(base + coup), n)
            rho[(nm, T)] = t / free_tau
            r = rhatU(base + coup, n)
            Bh[(nm, T)] = h * mp.log(r / Rfree)
            Mb = P.Mtower([r])
            Bw = mp.fsum(Mfree[Y] for Y in s) - Mb
            pairs = [(i, j) for i in range(A) for j in range(i + 1, A)] if T == "T1" else [(i, i + 1) for i in range(A - 1)]
            Bp = mp.fsum(pair[(s[i], s[j])] for i, j in pairs)
            vac = (A - 1) * w(0) * f(mp.mpf(1))
            Bc[(nm, T)] = (Bw, Bw - vac, Bp)
            print(f"  {nm} [{s}] {T}: F10j(b) rho = {e(rho[(nm, T)])}  amendment B_hlnR = {e(Bh[(nm, T)])}  "
                  f"F10j(c) K=1 B_whole = {e(Bw)} (k>=1 {e(Bw - vac)}), B_piece = {e(Bp)}", flush=True)

    tg = {nm: AME[nm] / AME["2H"] for nm in ("3H", "3He", "4He")}
    print("\n== ratios vs 2H (AME 3H 3.8128, 3He 3.4695, 4He 12.720) ==")
    for T in ("T1", "T2"):
        if all(rho[(nm, T)] > 0 for nm in nuclei):
            b2 = -mp.log(rho[("2H", T)])
            print(f"  F10j(b) {T} (-ln rho): " + "  ".join(f"{nm} {e(-mp.log(rho[(nm, T)]) / b2, 6)}" for nm in tg))
    for lab, key in (("proj lowest", {"2H": "proj [3,3]", "3H": "proj [5,4]", "3He": "proj [5,4]", "4He": "proj [6,6]"}),
                     ("proj [4,2]", {"2H": "proj [4,2]", "3H": "proj [5,4]", "3He": "proj [5,4]", "4He": "proj [6,6]"}),
                     ("cable T1", {nm: "T1" for nm in nuclei}), ("cable T2", {nm: "T2" for nm in nuclei})):
        b2 = Bh[("2H", key["2H"])]
        print(f"  amendment {lab}: B(2H) = {e(b2, 8)}  " + "  ".join(f"{nm} {e(Bh[(nm, key[nm])] / b2, 6)}" for nm in tg))
    print(f"  amendment 2H check: B[4,2] = {e(Bh[('2H', 'proj [4,2]')], 8)}  B[3,3] = {e(Bh[('2H', 'proj [3,3]')], 8)}")
    for T in ("T1", "T2"):
        for idx, lab in ((0, "whole"), (1, "whole k>=1"), (2, "piece-local")):
            b2 = Bc[("2H", T)][idx]
            print(f"  F10j(c) K=1 {T} {lab:>11}: " + "  ".join(f"{nm} B={e(Bc[(nm, T)][idx], 8)}" for nm in nuclei)
                  + "  ratios " + " ".join(f"{nm}/2H {e(Bc[(nm, T)][idx] / b2, 5)}" for nm in tg))


if __name__ == "__main__":
    main()
