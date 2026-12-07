"""F3c T1: angles from the q-tetrahedra (q-6j recoupling) of the colour network vs the ladder pivots.

Owner 2026-11-30: "can we get angles from q-tetraherda on netwrok ?". Pre-registered:
At colour k (spin a = k/2, three strands) the recoupling U (q-6j, f3c_framed_colour_tower_probe.U)
between the bases (a a)s, a -> j and a, (a a)c -> j is a real orthogonal involution; on the
two-dimensional block (j = 3a - 1) it is a reflection [[cos al, sin al], [sin al, -cos al]], so it
defines an angle al_k forced by q. Test: |cos al_k| = 1/r_k = [k]/[k+1] (unknot ladder pivot) for
k = 1..6, exactly. Also report al_k, and Kenyon candidates tan al_k, tan(al_k/2), vs 1/r_k, r_k.

Run from the repository root:
    python3 computations/probes/mtower/f3c_qtet_angles_probe.py
"""
import sys
from fractions import Fraction as Fr
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import f3c_framed_colour_tower_probe as T  # noqa: E402

mp, q, h = T.mp, T.q, T.h
qn = T.qn


def main():
    print(f"q0 = {mp.nstr(q, 25)}  dps = {mp.mp.dps}")
    print("| k | j | basis s / c | U (2x2) | cos al | [k]/[k+1] | |cos al| - [k]/[k+1] | al/pi |")
    for k in range(1, 7):
        a = Fr(k, 2)
        j = 3 * a - 1
        S = [t for t in (2 * a, 2 * a - 1) if T._tri(a, t, j) or True]
        S = [t for t in (2 * a, 2 * a - 1)]
        Uij = [[T.U(a, a, s, a, j, c) for c in S] for s in S]
        orth = max(abs(mp.fsum(Uij[i][l] * Uij[m][l] for l in range(2)) - (1 if i == m else 0)) for i in range(2) for m in range(2))
        ca = Uij[0][0]
        al = mp.acos(ca)
        ratio = qn(k) / qn(k + 1)
        print(f"| {k} | {j} | {[str(x) for x in S]} | {[[mp.nstr(v, 10) for v in row] for row in Uij]} | "
              f"{mp.nstr(ca, 15)} | {mp.nstr(ratio, 15)} | {mp.nstr(abs(ca) - ratio, 6)} | {mp.nstr(al / mp.pi, 12)} |"
              f"  (orthogonality {mp.nstr(orth, 3)})")


def main_jw():
    print("== T2: the Jones-Wenzl step tetrahedron: V_{k/2} (x) V_{1/2} (x) V_{1/2} -> j = k/2 ==")
    print("| k | U (2x2), rows s = (k+1)/2, (k-1)/2; cols c = 1, 0 | cos al = |U_00| | [k]/[k+1] | 1/[k+1] | U_11^2 vs [k]/[k+1] | al/pi |")
    half = Fr(1, 2)
    for k in range(1, 9):
        a = Fr(k, 2); j = a
        S = [a + half, a - half]; Cc = [Fr(1), Fr(0)]
        Uij = [[T.U(a, half, s_, half, j, c) for c in Cc] for s_ in S]
        r1 = qn(k) / qn(k + 1); r2 = 1 / qn(k + 1)
        print(f"| {k} | {[[mp.nstr(v, 12) for v in row] for row in Uij]} | {mp.nstr(abs(Uij[0][0]), 15)} | "
              f"{mp.nstr(r1, 15)} | {mp.nstr(r2, 15)} | {mp.nstr(Uij[1][1] ** 2 - r1, 4)} | "
              f"{mp.nstr(mp.acos(abs(Uij[0][0])) / mp.pi, 12)} |")


def main_ident():
    print("== T3: exact identities for the JW-step angle al_k (pre-registered after T2's k = 1, 2 pattern) ==")
    half = Fr(1, 2)
    w1 = w2 = w3 = mp.mpf(0)
    for k in range(1, 9):
        a = Fr(k, 2)
        c2 = T.U(a, half, a + half, half, a, Fr(1)) ** 2
        rk = qn(k + 1) / qn(k); rk1 = qn(k + 2) / qn(k + 1)
        w1 = max(w1, abs(c2 - qn(k) / (qn(2) * qn(k + 1))))
        w2 = max(w2, abs((1 - c2) / c2 - rk * rk1))
        # pivot-normalised ladder coupling vs cot al_k
        w3 = max(w3, abs(1 / mp.sqrt(rk * rk1) - mp.sqrt(c2 / (1 - c2))))
    print(f"  max |cos^2 al_k - [k]/([2][k+1])| = {mp.nstr(w1, 3)}  (i.e. 1/r_k = [2] cos^2 al_k)")
    print(f"  max |tan^2 al_k - r_k r_(k+1)| = {mp.nstr(w2, 3)}")
    print(f"  max |1/sqrt(r_k r_(k+1)) - cot al_k| = {mp.nstr(w3, 3)}  (pivot-normalised coupling = cot al_k)")
    print(f"  limit k -> oo: tan al_oo = q -> al_oo/pi = {mp.nstr(mp.atan(q) / mp.pi, 15)}")


if __name__ == "__main__":
    main_jw()
    main_ident()
    main()
