"""5₂ boundary values as strange functions (exploratory probe, not production).

Checks, with mpmath at 80 digits, for N = 2..40 and ζ = e^{2πi/N}:
  (BOPR)  Σ_{n<N} ζ^{n+1} (ζ;ζ)_n² = Σ_{n<N} (ζ⁻¹;ζ⁻¹)_n
  (Fine)  Σ_{n<N} (ζ;ζ)_n² = Σ_{n<N} Ψ_n (ζ⁻¹;ζ⁻¹)_n,  Ψ_n = Σ_{c≤n} (−1)^c ζ^{c(c+1)/2}
Both are proved in Lean (QOU/BraidsAndKnots/StrangeFineRootOfUnity.lean). This probe
only cross-checks the statements and prints the measured size of Σ(ζ;ζ)_n² / N².
"""
import mpmath as mp

mp.mp.dps = 80


def check(N):
    z = mp.exp(2j * mp.pi / N)
    a, b = [mp.mpc(1)], [mp.mpc(1)]
    for k in range(1, N):
        a.append(a[-1] * (1 - z**k))
        b.append(b[-1] * (1 - z**(-k)))
    S = sum(x * x for x in a)
    U = sum(z**(n + 1) * a[n]**2 for n in range(N))
    w, R = 0, 0
    for n in range(N):
        w += (-1)**n * z**(n * (n + 1) // 2)
        R += w * b[n]
    return abs(U - sum(b)) / abs(U), abs(S - R) / abs(S), S / N**2


if __name__ == "__main__":
    worst_b = worst_f = 0
    for N in range(2, 41):
        eb, ef, s = check(N)
        worst_b, worst_f = max(worst_b, eb), max(worst_f, ef)
    print("BOPR max rel err", mp.nstr(worst_b, 3))
    print("Fine max rel err", mp.nstr(worst_f, 3))
    for N in (40, 80, 160):
        print(N, "S/N^2 =", mp.nstr(check(N)[2], 8))
