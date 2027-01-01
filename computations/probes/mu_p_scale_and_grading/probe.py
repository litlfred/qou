"""Scale factors and q^k gradings in the muon and proton laws. Preregistration: PREREGISTRATION.md.

Exact rational arithmetic, standard library only. Pins are enclosed by bisection in v = sqrt(q) to 2^-110, so half-integer
powers of q are powers of v. Logarithms are truncated series with remainder below 1e-40. Measured ratios are comparison data only.
"""
from fractions import Fraction as D

VOL = D("2.02988321281930725004240510854904057188337861506060")  # Vol(4_1) = 2 Cl2(pi/3)
R_P, R_MU, S_MU = D("1836.152673426"), D("206.7682827"), D("0.0000046")  # CODATA 2022
ALPHA_OFF, ALPHA_SIG = D("0.0035e-9"), D("0.0224e-9")  # alpha pin over proton pin, Form C (audit 2026-12-23)


def fbor(q):
    h2 = (q - 1 / q) ** 2
    q3 = q * q + 1 + 1 / q**2
    return (1 - h2 * h2 * q3 / (q + 1 / q) ** 2) * q3 * (q + 1 / q) / q**3


def carrier(q):
    return VOL / (1 - 1 / q) ** 2


def ln(x):
    y = (x - 1) / (x + 1)
    y = D(round(y * 2**150), 2**150)
    return 2 * sum(y ** (2 * n + 1) / (2 * n + 1) for n in range(40))


def solve(f, lo="1.01", hi="1.17"):
    """Root v = sqrt(q) of f(v), by bisection."""
    lo, hi = D(lo), D(hi)
    s = f(lo) > 0
    if (f(hi) > 0) == s:
        return None
    for _ in range(110):
        m = (lo + hi) / 2
        lo, hi = (m, hi) if (f(m) > 0) == s else (lo, m)
    return lo


def dec(x, n):
    k = str(round(x * 10**n))
    return f"{k[:-n]}.{k[-n:]}"


def main():
    vp = solve(lambda v: 2 * (carrier(v * v) * fbor(v * v) - 6) - R_P)
    vm = solve(lambda v: carrier(v * v) - R_MU)
    qp, qm = vp * vp, vm * vm
    lp, lm = ln(qp), ln(qm)
    print(f"proton pin {dec(qp, 24)}\nmuon pin   {dec(qm, 24)}  (+{float((qm/qp-1)*10**9):.3f} ppb)")
    print(f"gap in m_mu/m_e at the proton pin: {float((carrier(qp)/R_MU-1)*10**9):.2f} ppb")

    print("\n1. One grading power")
    k_m = ln(R_MU / carrier(qp)) / lp
    k_f = ln((R_P / 2 + 6) / (carrier(qm) * fbor(qm))) / lm
    k_6 = ln((carrier(qm) * fbor(qm) - R_P / 2) / 6) / lm
    for name, k in (("M in the muon law", k_m), ("F_Bor", k_f), ("the 6", k_6)):
        print(f"  {name:18s} k = {float(k):+.3e}")
    print(f"  one unit of k is a factor {float(qp):.4f}; half a unit {float(vp):.4f}")

    print("\n2. A shared scale lambda on both ratios")
    qr = solve(lambda v: 2 * (fbor(v * v) - 6 / carrier(v * v)) - R_P / R_MU) ** 2
    lam = R_MU / carrier(qr)
    off = qr / qp - 1
    print(f"  q from m_p/m_mu alone: {float(off*10**9):+.2f} ppb from the proton pin; lambda - 1 = {float(lam-1):+.4e}"
          f" (as q^k: k = {float(ln(lam)/ln(qr)):+.2e})")
    slope = (solve(lambda v: 2 * (fbor(v * v) - 6 / carrier(v * v)) - R_P / (R_MU + S_MU)) ** 2 / qr - 1)
    print(f"  uncertainty of that q from the muon ratio: {float(abs(slope)*10**9):.2f} ppb; distance to the alpha pin"
          f" {float(abs(off-ALPHA_OFF)/abs(slope)):.1f} sigma")

    print("\n3. Joint half-integer gradings (a, b, c), |.| <= 6")
    tri = range(-12, 13)  # powers of v, i.e. twice the power of q
    hits, seen, tol = [], [], float(3 * S_MU / R_MU)
    for a in tri:
        v = solve(lambda v: carrier(v * v) * v**a - R_MU, "1.01", "1.42") if a else vm
        if v is None:
            continue
        v = D(round(v * 2**110), 2**110)
        F = fbor(v * v)
        for b in tri:
            for c in tri:
                miss = float(2 * (R_MU * F * v**b - 6 * v**c) / R_P - 1)
                seen.append(miss)
                if abs(miss) <= 1.2 * tol:
                    hits.append((a, b, c, miss))
    near = sum(1 for m in seen if abs(m) < 0.05)
    print(f"  {len(seen)} triples; {near} within 5 %, so {float(near*tol*1.2/0.05):.4f} expected by chance; hits: {hits}")
    best = sorted(seen, key=abs)[:3]
    print(f"  smallest misses: {', '.join(f'{m*10**9:+.0f} ppb' for m in best)}")
    print("  with alpha: q is fixed, so M q^a must equal the muon ratio at that q, which needs a = %.2e" % float(k_m))

    print("\n4. Writhe (exponent sum) of each word, relative to the electron word s0 s1 s0")
    w = {"electron": 3, "muon s0^4 s1^-1": 4 - 1, "proton (s0 s1^-1)^3": 0}
    for n, x in w.items():
        print(f"  {n:20s} writhe {x}, relative {x-3:+d}")
    print("  gradings in the laws: muon q^0, proton q^-3")

    print("\n5. Weight on the two-dimensional block, S = 6(1 - (p/2) h^4 [3])")
    h4 = (qm - 1 / qm) ** 4
    q3 = qm**2 + 1 + 1 / qm**2
    S = carrier(qm) * fbor(qm) - R_P / 2
    print(f"  needed p = {float(2*(1-S/6)/(h4*q3)):.5f}")
    for N in (1, 2, 3, 4):
        n = sum(qm ** (N - 1 - 2 * j) for j in range(N))
        print(f"  Markov trace, N={N}: p = {float(2*(1-1/n**2)/q3):.5f}")
    print(f"  Markov trace, N to infinity: p = {float(2/q3):.5f};  regular trace of the group algebra: p = {2/3:.5f}")


if __name__ == "__main__":
    main()
