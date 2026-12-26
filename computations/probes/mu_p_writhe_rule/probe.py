"""Sources of the writhe rule, and its tau prediction. Preregistration: PREREGISTRATION.md.
Exact integers and rationals, standard library. Volumes: SnapPy (b++RL, b++RRRL), quoted as 10-digit strings.
"""
from fractions import Fraction as F

Q = F("1.109978582751380807591669")  # proton pin
VOL_RL, VOL_RRRL, VOL_WHITEHEAD = F("2.0298832128"), F("2.9891202829"), F("3.6638623767")
M_TAU = F("3477.23")  # m_tau/m_e, CODATA 2022, comparison only
WORDS = {  # (strand, sign)
    "electron s0 s1 s0": [(0, 1), (1, 1), (0, 1)],
    "muon s0^4 s1^-1": [(0, 1)] * 4 + [(1, -1)],
    "tau s0^6 s1^-1 (ruled)": [(0, 1)] * 6 + [(1, -1)],
    "tau s0^2 s1^-1 s0 s1^-1": [(0, 1)] * 2 + [(1, -1), (0, 1), (1, -1)],
    "proton (s0 s1^-1)^3": [(0, 1), (1, -1)] * 3,
    "s0^2 s1^-1 (Hopf again)": [(0, 1)] * 2 + [(1, -1)],
}


def writhes(word):
    """Total writhe and the part from crossings of a component with itself."""
    pos, cross = [0, 1, 2], []
    for i, s in word:
        cross.append((pos[i], pos[i + 1], s))
        pos[i], pos[i + 1] = pos[i + 1], pos[i]
    comp = list(range(3))
    for start, end in ((pos[k], k) for k in range(3)):
        a, b = comp[start], comp[end]
        comp = [a if c == b else c for c in comp]
    return (sum(s for *_, s in cross), sum(s for a, b, s in cross if comp[a] == comp[b]), len(set(comp)))


def mul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in (0, 1)) for j in (0, 1)] for i in (0, 1)]


GEN = {(0, 1): [[1, 1], [0, 1]], (0, -1): [[1, -1], [0, 1]], (1, 1): [[1, 0], [-1, 1]], (1, -1): [[1, 0], [1, 1]]}


def ratio_matrix(word):
    M = [[1, 0], [0, 1]]
    for g in word + [(0, -1), (1, -1), (0, -1)]:
        M = mul(M, GEN[g])
    return M


def main():
    we, se, _ = writhes(WORDS["electron s0 s1 s0"])
    print("word                       writhe  self  comps | relative: writhe  self | trace of word * electron^-1")
    for n, w in WORDS.items():
        a, b, c = writhes(w)
        M = ratio_matrix(w)
        print(f"{n:27s}{a:5d}{b:7d}{c:6d}  | {a-we:+15d}{b-se:+6d}  | {M[0][0]+M[1][1]}")
    hb2 = (1 - 1 / Q) ** 2
    print(f"\nTau prediction, ruled word: Vol(b++RRRL)/hbar^2 * q^2 = {float(VOL_RRRL/hb2*Q**2):.1f}; measured {float(M_TAU):.1f}")
    print(f"  without the grading: {float(VOL_RRRL/hb2):.1f}")
    print(f"  volume needed with q^2: {float(M_TAU*hb2/Q**2):.1f}; with q^-2: {float(M_TAU*hb2*Q**2):.1f};"
          f" the family stays below {float(VOL_WHITEHEAD):.4f}")
    k = 0
    while VOL_RRRL / hb2 * Q**k < M_TAU:
        k += 1
    print(f"  the power of q needed with this volume lies between {k-1} and {k}")


if __name__ == "__main__":
    main()
