"""Muonium ground-state hyperfine theory (CODATA 2022, arXiv:2409.03787, eqs. 160-174) and the muon gap.
Preregistration: PREREGISTRATION.md. Rational arithmetic, standard library; logarithms are truncated series below 1e-40.
All numbers are measured or published values. Comparison only: nothing here is an input of the model.
"""
from fractions import Fraction as F

PI = F("3.14159265358979323846264338327950288")
Z3 = F("1.20205690315959428539973816151144999")
AL = 1 / F("137.035999177")
CR = F("3289841960250000")            # c R_infinity, Hz (3.289 841 960 2500e15)
A_MU = F("0.00116592062")
A1, A2, A3 = F(1, 2), F("-0.328478444"), F("1.181234017")  # leading radiative coefficients
EXP, S_EXP = F(4463302765), F(53)
MODEL, CODATA, S_CODATA = F("206.7683264"), F("206.7682827"), F("0.0000046")


def ln(x):
    y = (x - 1) / (x + 1)
    if y > F(1, 3):
        return ln(x / 2) + LN2
    y = F(round(y * 2**150), 2**150)
    return 2 * sum(y ** (2 * n + 1) / (2 * n + 1) for n in range(44))


LN2 = 2 * sum(F(1, 3) ** (2 * n + 1) / (2 * n + 1) for n in range(44))
LA = ln(1 / AL**2)


def terms(r, al=AL, amu=A_MU, la=LA):
    m, lr = 1 / r, ln(r)
    ef = F(16, 3) * CR * al**2 * m / (1 + m) ** 3
    k = ef * (1 + amu)
    d2 = (F(5, 2) * LN2 - F(547, 96)) * la * PI * al**3 + (F("-13.8308") + F("7.227")) * al**3
    t = {
        "Fermi energy": ef,
        "muon anomaly": ef * amu,
        "Dirac, a^2": k * (F(3, 2) * al**2 + F(17, 8) * al**4),
        "radiative, one loop free": k * A1 * al / PI,
        "radiative, a(Za)": k * (LN2 - F(5, 2)) * PI * al * al / PI,
        "radiative, a(Za)^2": k * (-F(2, 3) * la**2 + (F(281, 360) - F(8, 3) * LN2) * la + F("16.9037")) * al**3 / PI,
        "radiative, a(Za)^3": k * d2 * al / PI,
        "radiative, two loop": k * (A2 + F("0.77099") * PI * al + (-la**2 / 3 - F("0.6390") * la + 10) * al**2) * (al / PI) ** 2,
        "radiative, three loop": k * A3 * (al / PI) ** 3,
        "recoil, Za": -ef * m * 3 / (1 - m * m) * lr * al / PI,
        "recoil, (Za)^2": ef * m / (1 + m) ** 2 * al**2 * (
            la - 8 * LN2 + F(65, 18) + m * (F(9, 2) / PI**2 * lr**2 + (F(27, 2) / PI**2 - 1) * lr
                                               + F(93, 4) / PI**2 + 33 * Z3 / PI**2 - F(13, 12) - 12 * LN2)),
        "recoil, (Za)^3": ef * m * al**3 / PI * (-F(3, 2) * lr * la - la**2 / 6 + (F(101, 18) - 10 * LN2) * la + 40),
        "radiative recoil, a^2": ef * m * (al / PI) ** 2 * (-2 * lr**2 + F(13, 12) * lr + F(21, 2) * Z3 + PI**2 / 6 + F(35, 9))
        - ef * al**2 * m * m * (6 * LN2 + F(13, 6)),
        "radiative recoil, a^3": ef * m * (al / PI) ** 2 * (
            (F(4, 3) * la**2 + (F(16, 3) * LN2 - F(341, 180)) * la - 40) * PI * al + (-F(4, 3) * lr**3 + F(4, 3) * lr**2) * al / PI)
        - F("30.99"),
        "weak": F(-65),
        "hadronic": F("237.7"),
    }
    return t


def total(r, **kw):
    return sum(terms(r, **kw).values())


def solve(nu):
    lo, hi = F(206), F(208)
    for _ in range(60):
        mid = F(round((lo + hi) / 2 * 2**80), 2**80)
        lo, hi = (mid, hi) if total(mid) > nu else (lo, mid)
    return lo


def main():
    r = solve(EXP)
    print(f"mass ratio from the rebuild {float(r):.7f}; CODATA 2022 {float(CODATA)}; difference {float(r-CODATA):+.1e}")
    ok = min(abs(r - CODATA), abs(r - F("206.768281"))) <= F(1, 10**6)
    print("rebuild criterion met:", ok)
    if not ok:
        for k, v in terms(CODATA).items():
            print(f"  {k:26} {float(v):+18.1f}")
        return
    t = terms(MODEL)
    need = EXP - sum(t.values())
    print(f"theory at the model ratio {float(sum(t.values())):.0f} Hz; missing {float(need):+.0f} Hz"
          f" = {float(need)/(53**2+85**2)**0.5:.1f} sigma (53 Hz measured, 85 Hz theory)")
    print("\ncontribution                       Hz    change needed")
    for k, v in t.items():
        print(f"{k:26} {float(v):+16.1f}   {float(need/v)*100:+.3g} %")
    m, ef = 1 / MODEL, t["Fermi energy"]
    print("\nuncomputed or uncertain orders: size of coefficient 1 in Hz, coefficient needed")
    rows = {"(Za)^3 m/M /pi, constant 40(10) in recoil": ef * m * AL**3 / PI,
            "a^2(Za) m/M /pi, constant -40(10) in radiative recoil": ef * m * AL**3 / PI,
            "a^3 m/M /pi^3, constant 68.5": ef * m * (AL / PI) ** 3,
            "(Za)^4 m/M": ef * m * AL**4,
            "a(Za)^3": ef * AL**4,
            "a^2(Za)^2 /pi^2, constant 10(2.5)": ef * AL**4 / PI**2,
            "a^3(Za) /pi^2": ef * AL**4 / PI**2}
    for k, v in rows.items():
        print(f"  {k:55} {float(v):8.3f}  {float(need/v):+9.0f}")
    print("\ninputs: relative shift needed, and in units of the published error")
    rel = need / EXP
    print(f"  alpha {float(rel/2):+.2e}  ({float(rel/2/F('1.6e-10')):.0f} x its 1.6e-10)")
    print(f"  Rydberg {float(rel):+.2e}  ({float(rel/F('1.1e-12')):.0f} x its 1.1e-12)")
    print(f"  muon anomaly {float(rel):+.2e} absolute  ({float(rel/F('4.1e-10')):.0f} x 4.1e-10)")
    print(f"  measured frequency {float(-need):+.0f} Hz  ({float(need/S_EXP):.0f} x 53 Hz)")


if __name__ == "__main__":
    main()
