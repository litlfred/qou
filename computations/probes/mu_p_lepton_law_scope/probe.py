"""Scope of the law m_X/m_e = Vol(T)/hbar^2 on leptons. Preregistration: PREREGISTRATION.md.
Exact rational arithmetic, standard library. Volumes are decimal strings (v_3, v_8 regular ideal tetrahedron and octahedron).
"""
from fractions import Fraction as F
from math import ceil

Q = F("1.109978582751380807591669")
V3, V8 = F("1.01494160640965362502"), F("3.66386237670887606022")
R_MU, S_MU, R_TAU = F("206.7682827"), F("0.0000046"), F("3477.23")  # CODATA 2022, comparison only
LAM = F("1.5773e-6")  # shared relative shift needed (2026-12-26-mu-p-scale-and-grading, part 2)


def tail(N, p):
    """Relative weight of levels n >= N in sum (n+1) p^n: p^N (1 + N (1 - p))."""
    return p**N * (1 + N * (1 - p))


def level(t, p):
    n = 0
    while tail(n, p) > t:
        n += 1
    return n


def main():
    p = 1 / Q
    hb2 = (1 - p) ** 2
    print(f"One block: mass ratio from {float(2*V3/hb2):.2f} (attained by the muon word) to {float(2*V8/hb2):.1f}")
    for name, k in (("no grading", 0), ("grading q^2", 2)):
        need = R_TAU * hb2 / Q**k
        print(f"tau, {name}: volume needed {float(need):.2f}, so blocks from {ceil(need/(2*V8))} to {int(need/(2*V3))};"
              f" the ruled word has 1")
    t = 1 - R_MU / (2 * V3 / hb2)
    s = S_MU / R_MU
    print(f"\ncheck of the tail formula at N=5: {tail(5, p) == 1 - hb2*sum((n+1)*p**n for n in range(5))}")
    print(f"muon-only cutoff: shift {float(t):.4e}; first level left out {level(t, p)}"
          f" (1 sigma range {level(t+s, p)} to {level(t-s, p)})")
    print(f"cutoff shared with the proton: shift {float(LAM):.4e}; level {level(LAM, p)}; leaves alpha 9.5 sigma away")


if __name__ == "__main__":
    main()
