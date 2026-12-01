"""Choice (a): are the radial levels the one-strand framings? Pre-registered (F9, 2026-12-01).
Exact sympy. (1) per-kink ribbon factors theta_+- = [2] z_D, [2](z_D - h); (2) the m-kinked unknot
sigma_1...sigma_m in B_{m+1} has a framing-normalised value independent of m; (3) negative framings
give non-summable levels."""
import sympy as sp
q = sp.symbols('q', positive=True)
h = q - 1/q; two = q + 1/q; zD = q**3/(q**2 + 1)
th_p = sp.simplify(two*zD); th_m = sp.simplify(two*(zD - h))
print("theta_+ = [2] z_D =", th_p, "  theta_- = [2](z_D - h) =", th_m)
# kinked unknot: Markov trace of s1...sm (each s_i introduces a new strand): tau = z_D^m (Markov property)
for m in range(0, 6):
    n, w = m + 1, m
    raw = zD**m                                   # tau(s1...sm), Markov
    norm = (1 + q**2)**n * q**(-n - 2*w) * raw    # def's framing-normalised value
    print(f"m={m}: normalised value = {sp.simplify(norm)}   per-strand-normalised raw [2]^n * tau = {sp.simplify(two**n*raw)} = [2]*theta_+^m: {sp.simplify(two**n*raw - two*th_p**m) == 0}")
print("K_m = q^-1 * theta_+^-m:", [sp.simplify(q**-1 * th_p**(-m) - q**(-(2*m + 1))) == 0 for m in range(6)])
print("negative framings m = -1..-4: K =", [sp.simplify(q**-1 * th_p**(m)) for m in range(1, 5)], "(>= q > 1: ln(1+xK) does not tend to 0)")
