"""F3c: can the colour ladder be embedded isoradially with angles forced by q? FV at our b.

Owner 2026-11-30: "work - What would make it a derivation: a rhombic embedding of the colour ladder
whose angles are forced by q, together with the Faddeev-Volkov model at our b." Pre-registered:
E1  Fan embedding. Ladder = path v_0..v_{K-1} (conductances c_k) + shunts to ground g (s_k). Kenyon
    critical: c = tan(theta). Isoradial angle conditions: each triangular face (v_k, v_{k+1}, g) has
    half-angles summing to pi/2 -> a_k = pi/2 - b_k - b_{k+1}; the ground vertex (interior) has
    Sum_k b_k = pi; path vertices lie on the outer face (no vertex condition). Translation-invariant
    infinite fan: Sum b_k = oo != pi (no embedding). Unknot ladder (c = 1, s = [2] - 2 interior,
    [2] - 1 at the ends), up to an overall scale lam: test whether ONE lam satisfies all face
    conditions and Sum b = pi, K = 2..60. Report the minimal residual.
E2  Z^2 slice. BdTR Def 3.2: rho = sc(theta_bar|k), m^2 = Sum_j [A(theta_bar_j|k) - rho_j],
    A(u|k) = (1/k')(Dc(u|k) + (E - K)/K u), Dc(u) = Int_0^u dc^2. Square lattice theta = pi/4
    (theta_bar = K/2, four edges). The zero transverse-momentum slice is a uniform chain with
    conductance rho and mass m^2; match m^2/rho = [2] - 2 (one condition) -> k forced by q. The
    independent check: its nome q_ell = exp(-pi K'/K) vs Q = 1/q0 (the leg-4 identification).
E3  FV weights at b^2 = i ln(q0)/pi via BMS (6), (B.6): R_theta(s) = W_theta(s)/W_theta(0)
    = e^{2 eta theta s} [phi(s + i eta theta/pi)/phi(s - i eta theta/pi)] / [phi(i eta theta/pi)/
    phi(-i eta theta/pi)], eta = (b + 1/b)/2. Real and positive for real s, theta in (0, pi)?

Run from the repository root:
    python3 computations/probes/mtower/f3c_isoradial_ladder_probe.py
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import f3_presentation_invariance_probe as F3  # noqa: E402

mp, X = F3.mp, F3.X
q0, h = X.q, X.h
s_unk = q0 + 1 / q0 - 2


def fan_residual(K, lam):
    """Given scale lam: b_k = atan(lam s_k); a_k needed = pi/2 - b_k - b_{k+1}; residuals."""
    s = [q0 + 1 / q0 - 1 if k in (0, K - 1) else s_unk for k in range(K)]
    b = [mp.atan(lam * x) for x in s]
    face = [mp.atan(lam * 1) - (mp.pi / 2 - b[k] - b[k + 1]) for k in range(K - 1)]
    ground = mp.fsum(b) - mp.pi
    return face, ground


def main():
    with mp.workdps(40):
        print(f"q0 = {mp.nstr(q0, 25)}  [2]-2 = {mp.nstr(s_unk, 15)}  dps = {mp.mp.dps}")
        print("== E1: fan embedding of the unknot ladder ==")
        best = None
        for K in range(2, 61):
            # choose lam from the ground condition (Sum b = pi), then measure the face residuals
            try:
                lam = mp.findroot(lambda L: fan_residual(K, L)[1], mp.mpf(10))
            except Exception:
                continue
            if lam <= 0:
                continue
            face, g = fan_residual(K, lam)
            r = max(abs(x) for x in face)
            if best is None or r < best[0]:
                best = (r, K, lam)
            if K in (2, 3, 5, 10, 20, 42, 43, 60):
                print(f"  K = {K}: lam (from Sum b = pi) = {mp.nstr(lam, 10)};  max face residual = {mp.nstr(r, 6)} rad")
        print(f"  best over K = 2..60: residual {mp.nstr(best[0], 6)} rad at K = {best[1]}  -> no isoradial fan (needs 0)")
        print("  infinite translation-invariant fan: Sum_k b_k = oo != pi (no embedding, exact)")

        print("== E2: zero-mode slice of BdTR's massive Z^2 ==")
        def rho_m2(k):
            m = k * k
            Kk = mp.ellipk(m); Ek = mp.ellipe(m); kp = mp.sqrt(1 - m)
            u = Kk / 2
            # Exact antiderivative: int_0^u dc^2(v) dv = dn(u) sn(u)/cn(u) - E(am(u), m) + u.
            # At u = K(m)/2, dn*sn/cn = 1 and E(am(K/2), m) = (E(m) + 1 - k')/2, so Dc = (K - E + 1 + k')/2.
            Dc = (Kk - Ek + 1 + kp) / 2
            A = (Dc + (Ek - Kk) / Kk * u) / kp
            rho = mp.ellipfun('sn', u, m=m) / mp.ellipfun('cn', u, m=m)
            return rho, 4 * (A - rho), Kk, kp
        for k in (mp.mpf("0.3"), mp.mpf("0.6")):
            rho, m2, Kk, kp = rho_m2(k)
            print(f"  k = {k}: rho = {mp.nstr(rho, 15)} (1/sqrt k' = {mp.nstr(1 / mp.sqrt(kp), 15)}), m^2 = {mp.nstr(m2, 15)}")
        kf = mp.findroot(lambda k: (lambda r: r[1] / r[0])(rho_m2(k)) - s_unk, mp.mpf("0.3"))
        rho, m2, Kk, kp = rho_m2(kf)
        Kp = mp.ellipk(1 - kf * kf)
        nome = mp.exp(-mp.pi * Kp / Kk)
        print(f"  matched m^2/rho = [2]-2: k = {mp.nstr(kf, 20)}, k' = {mp.nstr(kp, 12)}")
        print(f"  its nome q_ell = {mp.nstr(nome, 20)}  vs  Q = 1/q0 = {mp.nstr(1 / q0, 20)}"
              f"  -> equal: {abs(nome - 1 / q0) < mp.mpf(10) ** -30}")

        print("== E3: Faddeev-Volkov weights at b^2 = i ln q0/pi ==")
        b2 = 1j * mp.log(q0) / mp.pi
        b = mp.sqrt(b2)
        eta = (b + 1 / b) / 2
        qF = mp.exp(1j * mp.pi * b2); qt = mp.exp(-1j * mp.pi / b2)

        def qpoch(a, qq):
            tot = mp.mpc(1); k = 0
            while True:
                t = a * qq ** k
                tot *= (1 - t)
                if abs(t) < mp.mpf(10) ** (-mp.mp.dps - 5) and k > 5:
                    return tot
                k += 1
                if k > 200000:
                    return tot

        def phi(z):
            return qpoch(-qF * mp.exp(2 * mp.pi * z * b), qF ** 2) / qpoch(-qt * mp.exp(2 * mp.pi * z / b), qt ** 2)

        print(f"  b = {mp.nstr(b, 12)}, eta = {mp.nstr(eta, 12)}")
        for th in (mp.pi / 4, mp.pi / 2, 3 * mp.pi / 4):
            ref = phi(1j * eta * th / mp.pi) / phi(-1j * eta * th / mp.pi)
            row = []
            for sv in (mp.mpf("0.05"), mp.mpf("0.2")):
                R = mp.exp(2 * eta * th * sv) * (phi(sv + 1j * eta * th / mp.pi) / phi(sv - 1j * eta * th / mp.pi)) / ref
                row.append(f"s = {sv}: R = {mp.nstr(R, 10)}")
            print(f"  theta = {mp.nstr(th / mp.pi, 4)} pi: " + ";  ".join(row))


if __name__ == "__main__":
    main()
