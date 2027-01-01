"""Row sums of the q-Schulten-Gordon recursion: exact test of hypothesis H (sg_row_sum_register.md).

Exact integer arithmetic in the loop variable delta ([0] = 0, [1] = 1, [n+2] = delta [n+1] - [n]).
Definitions copied from QOU/MassTheory/RacahSchultenGordon.lean (midP, coefUp, coefDn, upF, dnF, Tri),
with natural-number (truncated) subtraction as there.
"""
import itertools
import sys


def qints(delta, n):
    u = [0, 1]
    while len(u) <= n:
        u.append(delta * u[-1] - u[-2])
    return u


def sub(a, b):
    return a - b if a >= b else 0


def tri(a, b, c):
    return a <= b + c and b <= a + c and c <= a + b


def control(delta, L=4):
    """Instrument check, added after the first run (see the register): the transcribed coefficients satisfy the
    proved recursion with the Racah column. Exact rationals."""
    from fractions import Fraction
    Q = qints(delta, 8 * L + 40)
    fact = [1]
    for n in range(1, len(Q)):
        fact.append(fact[-1] * Q[n])

    def racah(j1, j2, j3, j4, j5, j6):
        lo = max(j1 + j2 + j3, j1 + j5 + j6, j2 + j4 + j6, j3 + j4 + j5)
        hi = min(j1 + j2 + j4 + j5, j1 + j3 + j4 + j6, j2 + j3 + j5 + j6)
        tot = Fraction(0)
        for z in range(lo, hi + 1):
            parts = [z - (j1 + j2 + j3), z - (j1 + j5 + j6), z - (j2 + j4 + j6), z - (j3 + j4 + j5),
                     (j1 + j2 + j4 + j5) - z, (j1 + j3 + j4 + j6) - z, (j2 + j3 + j5 + j6) - z]
            den = 1
            for x in parts:
                den *= fact[x]
            tot += (-1) ** z * Fraction(fact[z + 1], den)
        return tot

    def col(j, j2, j3, j4, j5, j6):
        return racah(j, j2, j3, j4, j5, j6) if tri(j, j2, j3) and tri(j, j5, j6) else Fraction(0)

    n = bad = 0
    for j2, j3, j4, j5, j6 in itertools.product(range(L + 1), repeat=5):
        if not (tri(j2, j4, j6) and tri(j3, j4, j5)):
            continue
        for j in range(0, 2 * L + 1):
            if not (tri(j, j2, j3) and tri(j, j5, j6)):
                continue
            W = Q[2 * j] * Q[2 * j + 1] * Q[2 * j + 2]
            E = Q[j4 + j3 + j5 + 1] * Q[sub(j3 + j5, j4)]
            t2 = Q[2 * j] * Q[sub(j2 + j3, j)] * Q[sub(j2 + j, j3) + 1] * Q[sub(j6 + j5, j)] * Q[sub(j6 + j, j5) + 1]
            t3 = Q[2 * j + 2] * Q[j2 + j + j3 + 1] * Q[sub(j3 + j, j2)] * Q[j6 + j5 + j + 1] * Q[sub(j5 + j, j6)]
            cu = Q[2 * j] * Q[sub(j + 1 + j2, j3)] * Q[sub(j + 1 + j3, j2)] * Q[sub(j + 1 + j5, j6)] * Q[sub(j + 1 + j6, j5)]
            cd = Q[2 * j + 2] * Q[sub(j2 + j3 + 1, j)] * Q[j2 + j3 + 1 + j] * Q[sub(j5 + j6 + 1, j)] * Q[j5 + j6 + 1 + j]
            lhs = cu * col(j + 1, j2, j3, j4, j5, j6) + (W * E - t2 - t3) * col(j, j2, j3, j4, j5, j6) \
                + cd * (0 if j == 0 else col(j - 1, j2, j3, j4, j5, j6))
            n += 1
            bad += (lhs != 0)
    print(f"control, delta = {delta}: recursion with the Racah column on {n} label tuples (entries 0..{L}), {bad} failures")
    return bad


def main():
    if control(3) or control(5):
        print("CONTROL FAILED: the transcription is wrong; the H verdict below is void")
    LMAX = 6
    total_fail = 0
    for delta in (3, 5, 7):
        Q = qints(delta, 8 * LMAX + 16)
        up = lambda j, b, c: Q[sub(j + 1 + b, c)] * Q[sub(j + 1 + c, b)]      # noqa: E731
        dn = lambda j, b, c: Q[sub(b + c + 1, j)] * Q[b + c + 1 + j]            # noqa: E731
        tuples = pairs = fails = skipped = 0
        first = None
        for j2, j3, j5, j6 in itertools.product(range(LMAX + 1), repeat=4):
            js = [j for j in range(1, 2 * LMAX + 1) if tri(j, j2, j3) and tri(j, j5, j6)]
            if len(js) < 2:
                skipped += 1
                continue
            tuples += 1
            rho, W = {}, {}
            for j in js:
                W[j] = Q[2 * j] * Q[2 * j + 1] * Q[2 * j + 2]
                t2 = Q[2 * j] * Q[sub(j2 + j3, j)] * Q[sub(j2 + j, j3) + 1] * Q[sub(j6 + j5, j)] * Q[sub(j6 + j, j5) + 1]
                t3 = Q[2 * j + 2] * Q[j2 + j + j3 + 1] * Q[sub(j3 + j, j2)] * Q[j6 + j5 + j + 1] * Q[sub(j5 + j, j6)]
                cu = Q[2 * j] * up(j, j2, j3) * up(j, j5, j6)
                cd = Q[2 * j + 2] * dn(j, j2, j3) * dn(j, j5, j6)
                rho[j] = cu + cd - t2 - t3
            for a, b in itertools.combinations(js, 2):
                pairs += 1
                if rho[a] * W[b] != rho[b] * W[a]:
                    fails += 1
                    if first is None:
                        first = (j2, j3, j5, j6, a, b)
        total_fail += fails
        print(f"delta = {delta}: {tuples} label tuples (entries 0..{LMAX}), {skipped} skipped (< 2 admissible j), "
              f"{pairs} pairs tested, {fails} failures" + (f"; smallest failing (j2,j3,j5,j6,j,j') = {first}" if first else ""))
    print("H", "PASSES" if total_fail == 0 else "FAILS")
    return 0


if __name__ == "__main__":
    sys.exit(main())
