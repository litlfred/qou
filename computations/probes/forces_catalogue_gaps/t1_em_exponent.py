"""T1 probe: candidate readings of the EM exponent a in q^{a Q1 Q2}. Exact (Fraction). No float."""
from fractions import Fraction as F

Q = {"e": F(-1), "nu": F(0), "u": F(2, 3), "d": F(-1, 3)}
T3 = {"u": F(1, 2), "d": F(-1, 2), "nu": F(1, 2), "e": F(-1, 2)}

# Cartan part of sigma^2 on V x V for h = 2 T3 = +-1: exponent 2 h1 h2 (sigma has eigenvalue q on the symmetric channel)
def cartan_exp(h1, h2):
    return 2 * h1 * h2

assert cartan_exp(1, 1) == 2 and cartan_exp(1, -1) == -2   # pure phase q^{+-2} on like / unlike weights (section 6c M3)
A1, A3 = F(1), F(2)
A2 = F(cartan_exp(1, 1)) / (F(1, 2) * F(1, 2))             # per unit T3 T3
assert A2 == 8
print("candidate a: A1 (tree prefactor, one fused vertex) =", A1, " A2 (per unit T3 T3) =", A2, " A3 (per unit h h) =", A3)
assert len({A1, A2, A3}) == 3, "P6: readings differ"
print("pairs, exponent under A2 with T3 replaced by Q (A2 * Q1 * Q2):")
for p in (("e", "e"), ("u", "u"), ("u", "d"), ("d", "d"), ("e", "u"), ("e", "nu")):
    print("  %s-%s  Q1Q2 = %s  exponent %s" % (p[0], p[1], Q[p[0]] * Q[p[1]], A2 * Q[p[0]] * Q[p[1]]))
nonint = [A2 * Q[a] * Q[b] for a, b in (("u", "u"), ("u", "d"), ("d", "d"))]
assert any(x.denominator != 1 for x in nonint), "P7"
assert A2 * Q["e"] * Q["nu"] == 0
# tree prefactor identity: q[9][10] = p_+ * [2][9][10] with p_+ = q/[2]: exponent of q in the prefactor is exactly 1
print("tree prefactor exponent per fused vertex: 1 (identity p_+ [2] = q); no reading ties it to A2 or A3")
print("RESULT: a is not fixed; obstruction = identification of Q with a Cartan weight (HyperchargeInputs, no instance). P6-P8 held.")
