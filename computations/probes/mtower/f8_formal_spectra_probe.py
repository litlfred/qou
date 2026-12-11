"""F8 formal side: the tower spectra in the Hecke parameter h = q - 1/q, as exact series.

Owner, 2026-11-30: "'The tower operators have real spectra' --> can we work in categorical R? or
R[[sometihng formtal]]?". Companion to f8_lawvere_spectra.lean (section F), which proves the exact
identities tr V = -(1+h^2), tr^2 - 4 = (h^2-1)(h^2+3), tan^2 theta = (1-h^2)(3+h^2)/(1+h^2)^2.

PRE-REGISTERED (lead brief F1-F4): F1 wrap spectra {1+hz, hz}, {1,0} with signs from leading terms;
F2 unit modulus on the infinitesimal neighbourhood of q = 1; F3 Hensel lift of V's eigenvalues in
Q(omega)[[h]], V^3 = 1 + O(h^2), first two coefficients exactly, tan theta in Q(sqrt 3)[[h]];
F4 the transfer caveat to q0.

Exact sympy (no float). Convention: the corpus Hecke relation sigma^2 = h sigma + 1 fixes h = q - 1/q,
so q is the root q = (h + sqrt(h^2+4))/2 in Q[[h]] (Hensel; disc 4 at h = 0). An hbar convention
q = e^{hbar/2} has h = 2 sinh(hbar/2) = hbar + O(hbar^3): the same leading terms, so every sign below
is the same in either convention (not chosen here).
Run: python3 computations/probes/mtower/f8_formal_spectra_probe.py
"""
import sympy as sp

h = sp.symbols('h')
N = 6


def ser(e, n=N):
    return sp.expand(sp.series(e, h, 0, n).removeO())


def main():
    q = (h + sp.sqrt(h ** 2 + 4)) / 2
    print("q (root of q^2 - h q - 1) =", ser(q), "+ O(h^6)")
    print("check q - 1/q - h =", sp.simplify(q - 1 / q - h))
    z = q ** 3 / (q ** 2 + 1)
    print("\n== F1: conditional wraps ==")
    print("  hz   =", ser(h * z), "+ O(h^6)   leading term h/2 > 0 for h > 0")
    print("  1+hz =", ser(1 + h * z), "+ O(h^6)  leading term 1 > 0; 1+hz - 1 = hz > 0")
    print("  spectra {1+hz, hz} and {1, 0} lie in Q[[h]] (Lean wrap_plus/wrap_minus over any field)")

    t = sp.simplify(-(q ** 4 - q ** 2 + 1) / q ** 2)
    print("\n== F2: unit modulus ==")
    print("  tr V =", sp.factor(t), "   (exact polynomial in h; Lean trace_h)")
    print("  tr^2 - 4 =", sp.factor(sp.expand(t ** 2 - 4)), "= -3 + O(h^2) < 0  (Lean disc_h, unit_strict_of_h)")

    print("\n== F3: Hensel lift ==")
    w = sp.Rational(-1, 2) + sp.sqrt(3) * sp.I / 2
    lam = (t + sp.sqrt(t ** 2 - 4)) / 2
    lam_s = ser(lam)
    ratio = sp.expand(sp.simplify(ser(lam / w)))
    print("  lambda_+ =", lam_s, "+ O(h^6)")
    c2 = sp.radsimp(ratio.coeff(h, 2)); c4 = sp.radsimp(ratio.coeff(h, 4))
    print(f"  => lambda_+ = omega (1 + ({c2}) h^2 + ({c4}) h^4 + O(h^6)),  lambda_- = conjugate")
    mod2 = sp.expand(ser(sp.expand((1 + c2 * h ** 2 + c4 * h ** 4) * (1 + sp.conjugate(c2) * h ** 2
                                                                        + sp.conjugate(c4) * h ** 4))))
    print("  |1 + c2 h^2 + c4 h^4|^2 =", sp.simplify(mod2.coeff(h, 0)), "+",
          sp.simplify(mod2.coeff(h, 2)), "h^2 +", sp.simplify(mod2.coeff(h, 4)), "h^4 + O(h^6)  (unimodular)")
    V = sp.Matrix([[1 - q ** 2, 1 / q], [-1 / q, -1 / q ** 2]])
    V3 = (V ** 3).applyfunc(sp.simplify)
    print("  V at h = 0:", V.subs(h, 0).tolist(), " (3-cycle; Lean V_one, V_one_cube)")
    print("  V^3 - 1 =", [[ser(V3[i, j] - (1 if i == j else 0), 3) for j in range(2)] for i in range(2)], "+ O(h^3)")
    c = sp.sqrt((1 - h ** 2) * (3 + h ** 2)) / (1 + h ** 2)
    print("  tan theta = sqrt((1-h^2)(3+h^2))/(1+h^2) =", ser(c), "+ O(h^6)  in Q(sqrt 3)[[h]]")
    print("  check tan^2 vs (4 - tr^2)/tr^2:", sp.simplify(c ** 2 - (4 - t ** 2) / t ** 2))

    print("\n== F4: caveat ==")
    print("  The formal statements hold in Q[[h]] / Q((h)) (h infinitesimal). They reach q0 (h0 = q0 - 1/q0 ~ 0.21,")
    print("  not infinitesimal) only by convergence on a disc containing h0: the Archimedean step. For V that")
    print("  step is unnecessary, because tr V = -(1+h^2) is a polynomial, exact at h0; and the q0 window is")
    print("  certified by rational probes (Lean q0_window, unit_window_of_cut). For hz the series has radius")
    print("  2 (branch point h = 2i of sqrt(h^2+4)), which contains h0, but its exact value at q0 is a")
    print("  rational function of q0, so no series is needed there either.")


if __name__ == "__main__":
    main()
