"""Front F10g (epic qou-mfx2, PR #10489): Faddeev's modular double and the colour measure (lead item 5).

Owner-approved (~18:42Z, relayed): "F10 ... takes 2 and 5". Probe only. Pre-registered (sent to the lead):
  (5a) w_k = tau(P_k) = [k+1]/[2]^k; Sum_k w_k = [2]^2 (two geometric series). Lean HasSum.
  (5b) modular double q = e^(i pi b^2): at real q the dual is q~ = e^(i pi/b^2) = e^(-pi^2/ln q), predicted to be
       exactly F10f's dual nome (theta corrections ~1e-41 at q0).
  (5c) root of unity q = e^(i pi/r): Markov-trace block weights mu_n(k) = m_(n,k) [k+1]/[2]^n (TL path counts)
       -> Plancherel/Verlinde [k+1]^2/D^2 as n -> oo. Real q: where does mu_n go; is w_k its continuation?
  Prediction: no (Plancherel quadratic in qdim, w_k linear; no normalisable real-q limit).

Run from the repository root:
    python3 computations/probes/mtower/f10g_modular_double_probe.py
"""
import sys
from math import comb
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / "computations" / "probes" / "local_hamiltonian"))
import exact_atom_trace as X  # noqa: E402  (COMPUTE_DPS; q0)

mp = X.mp
q0 = X.q


def e(v, d=15):
    return mp.nstr(v, d)


def qi(n, q):
    return (q ** n - q ** -n) / (q - 1 / q)


def m_paths(n, k):
    """Multiplicity of V_k in V^(x n) (TL path count): C(n, (n-k)/2) - C(n, (n-k)/2 - 1)."""
    if (n - k) % 2 or k > n:
        return 0
    j = (n - k) // 2
    return comb(n, j) - (comb(n, j - 1) if j >= 1 else 0)


def main():
    q = q0
    print(f"q0 = {e(q, 25)}  dps = {mp.mp.dps}")

    print("\n== (5a) w_k = tau(P_k) = [k+1]/[2]^k, Sum_k w_k = [2]^2 ==")
    # Direct series evaluation with proved geometric tail bound:
    # 0 < [j+1]_q / [2]_q^j < (q / (q - 1/q)) * (q / [2]_q)^j, so remainder past K is
    # bounded by (q / (q - 1/q)) * r^{K+1} / (1 - r) where r = q / [2]_q < 1.
    q2 = qi(2, q)
    r = q / q2
    pref = q / ((q - 1 / q) * (1 - r))
    tol = mp.mpf(10) ** (-(mp.mp.dps + 5))
    S = mp.mpf(0)
    r_pow = mp.mpf(1)
    q2_pow = mp.mpf(1)
    k = 0
    while True:
        S += qi(k + 1, q) / q2_pow
        r_pow *= r
        if pref * r_pow < tol:
            break
        q2_pow *= q2
        k += 1
    print(f"  Sum w_k = {e(S, 30)}   [2]^2 = {e(qi(2, q) ** 2, 30)}   diff {e(S - qi(2, q) ** 2, 3)}")
    print(f"  bar-invariant: [k+1] and [2] are symmetric in q <-> 1/q (exact).")

    print("\n== (5b) modular double at real q ==")
    L = mp.log(q)
    b2 = L / (mp.j * mp.pi)
    qt = mp.exp(mp.j * mp.pi / b2)
    print(f"  b^2 = ln q/(i pi) = {e(b2)};  q~ = e^(i pi/b^2) = {e(qt)};  e^(-pi^2/ln q) = {e(mp.exp(-mp.pi ** 2 / L))}")
    print("  -> q~ is exactly F10f's dual nome: the q~-sector of the modular double is the dual-nome theta")
    print("     correction, ~1e-41 at q0. It cannot carry an O(1) colour measure at real q0.")

    print("\n== (5c) Markov block weights mu_n(k) = m_(n,k) [k+1]/[2]^n ==")
    for r in (5, 7):
        qr = mp.exp(mp.j * mp.pi / r)
        D2 = sum(qi(k + 1, qr) ** 2 for k in range(r - 1)).real
        planch = [(qi(k + 1, qr) ** 2).real / D2 for k in range(r - 1)]
        for n in (40, 41):
            # at a root of unity the TL path counts are truncated at level r-2 (restricted paths)
            cnt = {0: 1}
            for _ in range(n):
                new = {}
                for k, c in cnt.items():
                    for k2 in (k - 1, k + 1):
                        if 0 <= k2 <= r - 2:
                            new[k2] = new.get(k2, 0) + c
                cnt = new
            mu = {k: c * qi(k + 1, qr).real / qi(2, qr).real ** n for k, c in cnt.items()}
            # parity: only k = n mod 2 occur; compare with Plancherel restricted to that parity, renormalised
            par = [k for k in range(r - 1) if (k - n) % 2 == 0]
            pz = sum(planch[k] for k in par)
            dev = max(abs(mu.get(k, 0) - planch[k] / pz) for k in par)
            print(f"  r = {r}, n = {n}: Sum mu = {e(sum(mu.values()), 12)};  max |mu_n(k) - Plancherel(k | parity)| = {e(dev, 3)}")
    print("  -> at roots of unity the Markov block weights converge to Plancherel [k+1]^2/D^2 (classical).")
    print("  real q0: mass of mu_n by level k (n = 40), and its mean level:")
    n = 40
    mu = [m_paths(n, k) * qi(k + 1, q) / qi(2, q) ** n for k in range(n + 1)]
    tot = mp.fsum(mu)
    mean = mp.fsum(k * v for k, v in enumerate(mu)) / tot
    print(f"    Sum = {e(tot, 12)} (= tau(1) = 1);  mean level <k> = {e(mean, 8)} at n = {n}")
    for n in (80, 160):
        mu = [m_paths(n, k) * qi(k + 1, q) / qi(2, q) ** n for k in range(n + 1)]
        mean = mp.fsum(k * v for k, v in enumerate(mu)) / mp.fsum(mu)
        print(f"    n = {n}: mean level <k> = {e(mean, 8)}  (<k>/n = {e(mean / n, 6)})")
    print("  -> at real q the mean level grows without bound (here ~ n^0.65): no normalisable n -> oo limit over k.")
    print("     w_k = tau(P_k) = mu_k(k) is the top block at its own level (m_(k,k) = 1), not a limit of mu_n.")
    print("  Plancherel continued to real q: [k+1]^2 grows like q^(2k), Sum diverges (no D^2).")
    print("  w_k is linear in [k+1] with the [2]^-k damping: the level-k top block of the Markov state.")

    print("\n== verdicts ==")
    print("  (5a) exact + Lean: Sum tau(P_k) = [2]^2.")
    print("  (5b) exact: the modular-double dual q~ = e^(-pi^2/ln q) IS F10f's dual nome (~1e-41 at q0).")
    print("  (5c) refuted-(a): the modular double / Plancherel continuation does not give w_k. Plancherel is the")
    print("       root-of-unity n -> oo limit of the Markov block weights; at real q that limit does not exist")
    print("       (the mean level <k> grows without bound). w_k is the top-block weight tau(P_k) at level k: derived from the Markov")
    print("       trace directly, not from a Plancherel continuation.")


if __name__ == "__main__":
    main()
