"""Probe (numerical, not a proof): Kashaev invariant of twist knots via Masbaum's
cyclotomic expansion, evaluated at q = e^{2πi/N}(1+δ) for the Laurent-polynomial
coefficients f_n (poles cancel in the k-sum) and exactly for the colour factor
(-1)^n ∏|1-ζ^j|²; K_{-1} = 4₁, K_1 = 3₁, K_2 = 5₂, K_{-2} = 6₁. Used to (i) identify which p is 5₂, (ii) compare |⟨5₂⟩_N| with
Ohtsuki's 1 + κ₁·(2πi/N) to see the size of the O(1/N²) remainder."""
import mpmath as mp, sys
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(80)

def kashaev(N, p, delta=mp.mpf('1e-35')):
    zeta = mp.exp(2j*mp.pi/N); q = zeta*(1+delta)
    # (q;q)_m
    poch = [mp.mpc(1)]
    for j in range(1, 2*N+1): poch.append(poch[-1]*(1-q**j))
    total = mp.mpc(0); colour = mp.mpf(1)
    for n in range(N):
        # colour factor ∏_{j≤n}(q^j + q^{-j} - q^N - q^{-N}) = (-1)^n ∏|1-ζ^j|² at the exact root
        if n > 0: colour *= -abs(1-zeta**n)**2
        f = mp.mpc(0)
        for k in range(n+1):
            f += (-1)**k * q**(k*(k+1)*p + k*(k-1)//2) * (1-q**(2*k+1)) * poch[n] / (poch[n+k+1]*poch[n-k])
        total += q**(n*(n+3)//2) * f * colour
    return total

if __name__ == "__main__":
    for p in (-2,-1,1,2):
        a = kashaev(60,p); b = kashaev(80,p)
        print(p, float(2*mp.pi/60*mp.log(abs(a))), float(2*mp.pi/80*mp.log(abs(b))))
