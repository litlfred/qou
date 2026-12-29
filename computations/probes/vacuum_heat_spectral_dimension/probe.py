"""Local spectral dimension of the vacuum algebra's q-Laplacian on Vac(V) ⊗ Vac(V̄).

Eigenvalue E_m = q^(m+1) + q^-(m+1) - q - q^-1 on degree m (rank m+1), the cleared U_q(sl2)
Casimir above the vacuum (Lean: BraidKnotOctonion/QuantumPlaneHeatSpectralDimension.lean).
Heat trace Θ(t) = θ(t)², θ(t) = Σ (m+1) exp(-t E_m). Local dimension d(t) = -2 dlogΘ/dlog t.
mpmath throughout; no measured input except the proton-pin q0 used as one sample value.
"""
from mpmath import mp, mpf, exp, log, nstr

mp.dps = 40
from qou_substrate.constants import q_at  # proton-pinned q0 at full precision (reference-literal ratchet)


def theta(t, q):
    c0 = q + 1 / q
    s, m = mpf(0), 0
    while True:
        E = q ** (m + 1) + q ** (-(m + 1)) - c0
        s += (m + 1) * exp(-t * E)
        m += 1
        if t * E > 300 and m > 5:
            return s


def dspec(t, q):
    h = mpf("1e-8")
    a = 2 * log(theta(t * (1 + h), q))
    b = 2 * log(theta(t * (1 - h), q))
    return -2 * (a - b) / (log(1 + h) - log(1 - h))


if __name__ == "__main__":
    for q in [q_at(mp.dps), mpf("1.05"), mpf("1.01"), mpf("1.001")]:
        best = (mpf(0), mpf(0))
        for k in range(0, 121):
            t = mpf(10) ** (mpf(-1) + mpf(k) / 20)
            d = dspec(t, q)
            if d > best[0]:
                best = (d, t)
        uv = dspec(mpf("1e-6"), q)
        print(f"q={nstr(q, 17)}  peak d={nstr(best[0], 6)} at t={nstr(best[1], 4)}  "
              f"1/ln(q)^2={nstr(1 / log(q) ** 2, 6)}  d(t=1e-6)={nstr(uv, 6)}")
