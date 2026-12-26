"""Scale factors and q^k gradings in the muon and proton laws. Preregistration: PREREGISTRATION.md.

Standard library, 50-digit decimal arithmetic. Measured ratios are comparison data only.
"""
from decimal import Decimal as D, getcontext

getcontext().prec = 50
VOL = D("2.02988321281930725004240510854904057188337861506060")  # Vol(4_1) = 2 Cl2(pi/3)
R_P, R_MU, S_MU = D("1836.152673426"), D("206.7682827"), D("0.0000046")  # CODATA 2022
ALPHA_OFF, ALPHA_SIG = D("0.0035e-9"), D("0.0224e-9")  # alpha pin over proton pin, Form C (audit 2026-12-23)


def fbor(q):
    h2 = (q - 1 / q) ** 2
    q3 = q * q + 1 + 1 / q**2
    return (1 - h2 * h2 * q3 / (q + 1 / q) ** 2) * q3 * (q + 1 / q) / q**3


def carrier(q):
    return VOL / (1 - 1 / q) ** 2


def solve(f, lo="1.02", hi="1.35"):
    lo, hi = D(lo), D(hi)
    s = f(lo) > 0
    if (f(hi) > 0) == s:
        return None
    for _ in range(150):
        m = (lo + hi) / 2
        lo, hi = (m, hi) if (f(m) > 0) == s else (lo, m)
    return lo


def main():
    qp = solve(lambda q: 2 * (carrier(q) * fbor(q) - 6) - R_P)
    qm = solve(lambda q: carrier(q) - R_MU)
    lp, lm = qp.ln(), qm.ln()
    print(f"proton pin {qp:.24f}\nmuon pin   {qm:.24f}  (+{(qm/qp-1)*10**9:.3f} ppb)")
    print(f"gap in m_mu/m_e at the proton pin: {(carrier(qp)/R_MU-1)*10**9:.2f} ppb")

    print("\n1. One grading power")
    k_m = (R_MU / carrier(qp)).ln() / lp
    k_f = ((R_P / 2 + 6) / (carrier(qm) * fbor(qm))).ln() / lm
    k_6 = ((carrier(qm) * fbor(qm) - R_P / 2) / 6).ln() / lm
    for name, k in (("M in the muon law", k_m), ("F_Bor", k_f), ("the 6", k_6)):
        print(f"  {name:18s} k = {k:+.3e}")
    print(f"  one unit of k is a factor {qp:.4f}; half a unit {qp.sqrt():.4f}")

    print("\n2. A shared scale lambda on both ratios")
    qr = solve(lambda q: 2 * (fbor(q) - 6 / carrier(q)) - R_P / R_MU)
    lam = R_MU / carrier(qr)
    off = qr / qp - 1
    print(f"  q from m_p/m_mu alone: {off*10**9:+.2f} ppb from the proton pin; lambda - 1 = {(lam-1):+.4e}"
          f" (as q^k: k = {lam.ln()/qr.ln():+.2e})")
    dq = D("1e-12")
    slope = ((solve(lambda q: 2 * (fbor(q) - 6 / carrier(q)) - R_P / (R_MU + S_MU))) / qr - 1)
    print(f"  uncertainty of that q from the muon ratio: {abs(slope)*10**9:.2f} ppb; distance to the alpha pin"
          f" {abs(off-ALPHA_OFF)/abs(slope):.1f} sigma")

    print("\n3. Joint half-integer gradings (a, b, c), |.| <= 6")
    tri = [D(i) / 2 for i in range(-12, 13)]
    hits, seen, tol = [], [], 3 * S_MU / R_MU
    for a in tri:
        q = solve(lambda q: carrier(q) * q**a - R_MU, "1.02", "2.0") if a else qm
        if q is None:
            continue
        for b in tri:
            for c in tri:
                miss = 2 * (R_MU * fbor(q) * q**b - 6 * q**c) / R_P - 1
                seen.append(miss)
                if abs(miss) <= tol * D("1.2"):
                    hits.append((a, b, c, miss))
    near = sum(1 for m in seen if abs(m) < D("0.05"))
    print(f"  {len(seen)} triples; {near} within 5 %, so {float(near*tol*D('1.2')/D('0.05')):.4f} expected by chance; hits: {hits}")
    best = sorted(seen, key=abs)[:3]
    print(f"  smallest misses: {', '.join(f'{m*10**9:+.0f} ppb' for m in best)}")
    print("  with alpha: q is fixed, so M q^a must equal the muon ratio at that q, which needs a = %.2e" % k_m)

    print("\n4. Writhe (exponent sum) of each word, relative to the electron word s0 s1 s0")
    w = {"electron": 3, "muon s0^4 s1^-1": 4 - 1, "proton (s0 s1^-1)^3": 0}
    for n, x in w.items():
        print(f"  {n:20s} writhe {x}, relative {x-3:+d}")
    print("  gradings in the laws: muon q^0, proton q^-3")

    print("\n5. Weight on the two-dimensional block, S = 6(1 - (p/2) h^4 [3])")
    h4 = (qm - 1 / qm) ** 4
    q3 = qm**2 + 1 + 1 / qm**2
    S = carrier(qm) * fbor(qm) - R_P / 2
    print(f"  needed p = {2*(1-S/6)/(h4*q3):.5f}")
    for N in (1, 2, 3, 4):
        n = sum(qm ** (N - 1 - 2 * j) for j in range(N))
        print(f"  Markov trace, N={N}: p = {2*(1-1/n**2)/q3:.5f}")
    print(f"  Markov trace, N to infinity: p = {2/q3:.5f};  regular trace of the group algebra: p = {D(2)/3:.5f}")


if __name__ == "__main__":
    main()
