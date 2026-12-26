import MathlibExt.PBWCrystal.TypeG2Action

/-!
# The second Serre relation of type `G₂` for the operators of `TypeG2Action`

`T2 U = q⁻³ U T2` (`T2_U`), where `U` is a multiple of the triple `q`-commutator of `T2` with `T1`. As in `TypeG2Action`, there is one identity of Laurent
polynomials for each shift.
-/

namespace QuantumWeight.PBWCrystal.G2
variable {K : Type*} [CommRing K] (q : Kˣ)

private theorem T2_U_0 (a b c d e : ℤ) :
    ((br q b) * (v q (3 * (a + 1) - 3 * c - 3 * d) * br q (3 * e))) + ((v q (3 * a + b - 2 * d)
        * br q (3 * e)) * (-(three q * v q (-b - 3 * c) * br q b * br q (d + 1))))
      = v q (-3) * ((v q (3 * a - 3 * c - 3 * d) * br q (3 * e)) * (br q b)) + v q (-3) * ((-(three q
        * v q (-b - 3 * c) * br q b * br q d)) * (v q (3 * (a + 1) + (b + -1) - 2 * (d + -1)) * br q (3 * e))) := by
  v_ring q [a, b, c, d, e, 1]

private theorem T2_U_1 (a b c d : ℤ) :
    ((br q b) * (v q (3 * (a + 1) - 6 * c - 3) * br q d * br q (d - 1) * br q (d - 2))) + ((-(v q (3
        * a + b - 3 * c - 1) * br q d * br q (d - 1))) * (-(three q * v q (-b - 3 * (c + 1)) * br q b
        * br q (d + -2))))
      = v q (-3) * ((v q (3 * a - 6 * c - 3) * br q d * br q (d - 1) * br q (d - 2)) * (br q b)) + v q (-3)
        * ((-(three q * v q (-b - 3 * c) * br q b * br q d)) * (-(v q (3 * (a + 1) + (b + -1) - 3 * c - 1)
        * br q (d + -1) * br q ((d + -1) - 1)))) := by
  v_ring q [a, b, c, d, 1]

private theorem T2_U_2 (a b c d : ℤ) :
    ((br q b) * (-(three q * v q (3 * (a + 1) - (b + -1) - 6 * c - 1) * br q d
        * br q (d - 1)))) + ((v q (3 * a - 3 * c) * two q * br q d) * (-(three q * v q (-(b + 1) - 3 * c)
        * br q (b + 1) * br q (d + -1)))) + ((-(v q (3 * a + b - 3 * c - 1) * br q d * br q (d - 1)))
        * (-(v q (-(3 * b) - 3) * (v q (2 * b) * (v q 6 + v q 4 + v q 2) - v q 6 - 1) * br q (3 * (c + 1)))))
      = v q (-3) * ((-(three q * v q (3 * a - b - 6 * c - 1) * br q d * br q (d - 1)))
        * (br q (b + 1))) + v q (-3) * ((-(three q * v q (-b - 3 * c) * br q b * br q d)) * (v q (3
        * (a + 1) - 3 * c) * two q * br q (d + -1))) + v q (-3) * ((-(v q (-(3 * b) - 3) * (v q (2 * b)
        * (v q 6 + v q 4 + v q 2) - v q 6 - 1) * br q (3 * c))) * (-(v q (3 * (a + 1) + b - 3
        * (c + -1) - 1) * br q d * br q (d - 1)))) := by
  v_ring q [a, b, c, d, 1]

private theorem T2_U_3 (a b c d : ℤ) :
    ((br q b) * (-(three q * v q (3 * (a + 1) - 2 * (b + -1) - 3 * c) * br q d * br q (3
        * c)))) + ((v q (3 * a - 3 * c) * two q * br q d) * (-(v q (-(3 * (b + 1)) - 3) * (v q (2
        * (b + 1)) * (v q 6 + v q 4 + v q 2) - v q 6 - 1) * br q (3 * c)))) + ((v q (3 * a - b) * br q (3
        * c)) * (-(three q * v q (-(b + 2) - 3 * (c + -1)) * br q (b + 2) * br q d)))
      = v q (-3) * ((-(three q * v q (3 * a - 2 * b - 3 * c) * br q d * br q (3 * c)))
        * (br q (b + 2))) + v q (-3) * ((-(three q * v q (-b - 3 * c) * br q b * br q d)) * (v q (3
        * (a + 1) - (b + -1)) * br q (3 * c))) + v q (-3) * ((-(v q (-(3 * b) - 3) * (v q (2 * b)
        * (v q 6 + v q 4 + v q 2) - v q 6 - 1) * br q (3 * c))) * (v q (3 * (a + 1) - 3 * (c + -1)) * two q
        * br q d)) := by
  v_ring q [a, b, c, d, 1]

private theorem T2_U_4 (a b c : ℤ) :
    ((br q b) * (-(v q (3 * (a + 1) - 3 * (b + -1) - 3) * br q (3 * c) * br q (3 * c - 3)))) + ((v q (3
        * a - b) * br q (3 * c)) * (-(v q (-(3 * (b + 2)) - 3) * (v q (2 * (b + 2))
        * (v q 6 + v q 4 + v q 2) - v q 6 - 1) * br q (3 * (c + -1)))))
      = v q (-3) * ((-(v q (3 * a - 3 * b - 3) * br q (3 * c) * br q (3 * c - 3)))
        * (br q (b + 3))) + v q (-3) * ((-(v q (-(3 * b) - 3) * (v q (2 * b)
        * (v q 6 + v q 4 + v q 2) - v q 6 - 1) * br q (3 * c))) * (v q (3 * (a + 1) - b) * br q (3 * (c + -1)))) := by
  v_ring q [a, b, c, 1]

private theorem T2_U_5 (a b c d : ℤ) :
    ((br q b) * (-(three q * v q (-(b + -1) - 3 * c) * br q (b + -1) * br q d))) + ((v q (3 * a - 3
        * c) * two q * br q d) * (v q (-(3 * a) - 3) * br q (b + 1) * br q ((b + 1) - 1) * br q ((b + 1) - 2)))
      = v q (-3) * ((-(three q * v q (-b - 3 * c) * br q b * br q d)) * (br q (b + -1))) + v q (-3)
        * ((v q (-(3 * a) - 3) * br q b * br q (b - 1) * br q (b - 2)) * (v q (3 * (a + 2) - 3 * c) * two q
        * br q d)) := by
  v_ring q [a, b, c, d, 1]

private theorem T2_U_6 (a b c : ℤ) :
    ((br q b) * (-(v q (-(3 * (b + -1)) - 3) * (v q (2 * (b + -1))
        * (v q 6 + v q 4 + v q 2) - v q 6 - 1) * br q (3 * c)))) + ((v q (3 * a - b) * br q (3 * c))
        * (v q (-(3 * a) - 3) * br q (b + 2) * br q ((b + 2) - 1) * br q ((b + 2) - 2)))
      = v q (-3) * ((-(v q (-(3 * b) - 3) * (v q (2 * b) * (v q 6 + v q 4 + v q 2) - v q 6 - 1) * br q (3
        * c))) * (br q b)) + v q (-3) * ((v q (-(3 * a) - 3) * br q b * br q (b - 1) * br q (b - 2))
        * (v q (3 * (a + 2) - (b + -3)) * br q (3 * c))) := by
  v_ring q [a, b, c, 1]

private theorem T2_U_7 (a b : ℤ) :
    ((br q b) * (v q (-(3 * (a + 1)) - 3) * br q (b + -1) * br q ((b + -1) - 1) * br q ((b + -1) - 2)))
      = v q (-3) * ((v q (-(3 * a) - 3) * br q b * br q (b - 1) * br q (b - 2)) * (br q (b + -3))) := by
  v_ring q [a, b, 1]

private theorem T2_U_8 (a b c d e : ℤ) :
    ((v q (3 * a - 3 * c) * two q * br q d) * (v q (3 * a - 3 * c - 3 * (d + -1)) * br q (3
        * e))) + ((v q (3 * a + b - 2 * d) * br q (3 * e)) * (-(three q * v q (3 * a - b - 6 * c - 1)
        * br q (d + 1) * br q ((d + 1) - 1))))
      = v q (-3) * ((v q (3 * a - 3 * c - 3 * d) * br q (3 * e)) * (v q (3 * a - 3 * c) * two q
        * br q d)) + v q (-3) * ((-(three q * v q (3 * a - b - 6 * c - 1) * br q d * br q (d - 1)))
        * (v q (3 * a + (b + 1) - 2 * (d + -2)) * br q (3 * e))) := by
  v_ring q [a, b, c, d, e, 1]

private theorem T2_U_9 (a b c d : ℤ) :
    ((v q (3 * a - 3 * c) * two q * br q d) * (v q (3 * a - 6 * c - 3) * br q (d + -1)
        * br q ((d + -1) - 1) * br q ((d + -1) - 2))) + ((-(v q (3 * a + b - 3 * c - 1) * br q d
        * br q (d - 1))) * (-(three q * v q (3 * a - b - 6 * (c + 1) - 1) * br q (d + -2)
        * br q ((d + -2) - 1))))
      = v q (-3) * ((v q (3 * a - 6 * c - 3) * br q d * br q (d - 1) * br q (d - 2)) * (v q (3 * a - 3
        * (c + 1)) * two q * br q (d + -3))) + v q (-3) * ((-(three q * v q (3 * a - b - 6 * c - 1)
        * br q d * br q (d - 1))) * (-(v q (3 * a + (b + 1) - 3 * c - 1) * br q (d + -2)
        * br q ((d + -2) - 1)))) := by
  v_ring q [a, b, c, d, 1]

private theorem T2_U_10 (a b c d : ℤ) :
    ((v q (3 * a - 3 * c) * two q * br q d) * (-(three q * v q (3 * a - (b + 1) - 6 * c - 1)
        * br q (d + -1) * br q ((d + -1) - 1)))) + ((v q (3 * a - b) * br q (3 * c)) * (v q (3 * a - 6
        * (c + -1) - 3) * br q d * br q (d - 1) * br q (d - 2))) + ((-(v q (3 * a + b - 3 * c - 1) * br q d
        * br q (d - 1))) * (-(three q * v q (3 * a - 2 * b - 3 * (c + 1)) * br q (d + -2) * br q (3
        * (c + 1)))))
      = v q (-3) * ((v q (3 * a - 6 * c - 3) * br q d * br q (d - 1) * br q (d - 2)) * (v q (3 * a - b)
        * br q (3 * (c + 1)))) + v q (-3) * ((-(three q * v q (3 * a - b - 6 * c - 1) * br q d
        * br q (d - 1))) * (v q (3 * a - 3 * c) * two q * br q (d + -2))) + v q (-3) * ((-(three q * v q (3
        * a - 2 * b - 3 * c) * br q d * br q (3 * c))) * (-(v q (3 * a + (b + 2) - 3 * (c + -1) - 1)
        * br q (d + -1) * br q ((d + -1) - 1)))) := by
  v_ring q [a, b, c, d, 1]

private theorem T2_U_11 (a b c d : ℤ) :
    ((v q (3 * a - 3 * c) * two q * br q d) * (-(three q * v q (3 * a - 2 * (b + 1) - 3 * c)
        * br q (d + -1) * br q (3 * c)))) + ((v q (3 * a - b) * br q (3 * c)) * (-(three q * v q (3
        * a - (b + 2) - 6 * (c + -1) - 1) * br q d * br q (d - 1)))) + ((-(v q (3 * a + b - 3 * c - 1)
        * br q d * br q (d - 1))) * (-(v q (3 * a - 3 * b - 3) * br q (3 * (c + 1)) * br q (3 * (c + 1) - 3))))
      = v q (-3) * ((-(three q * v q (3 * a - b - 6 * c - 1) * br q d * br q (d - 1))) * (v q (3
        * a - (b + 1)) * br q (3 * c))) + v q (-3) * ((-(three q * v q (3 * a - 2 * b - 3 * c) * br q d
        * br q (3 * c))) * (v q (3 * a - 3 * (c + -1)) * two q * br q (d + -1))) + v q (-3) * ((-(v q (3
        * a - 3 * b - 3) * br q (3 * c) * br q (3 * c - 3))) * (-(v q (3 * a + (b + 3) - 3 * (c + -2) - 1)
        * br q d * br q (d - 1)))) := by
  v_ring q [a, b, c, d, 1]

private theorem T2_U_12 (a b c d : ℤ) :
    ((v q (3 * a - 3 * c) * two q * br q d) * (-(v q (3 * a - 3 * (b + 1) - 3) * br q (3 * c) * br q (3
        * c - 3)))) + ((v q (3 * a - b) * br q (3 * c)) * (-(three q * v q (3 * a - 2 * (b + 2) - 3
        * (c + -1)) * br q d * br q (3 * (c + -1)))))
      = v q (-3) * ((-(three q * v q (3 * a - 2 * b - 3 * c) * br q d * br q (3 * c))) * (v q (3
        * a - (b + 2)) * br q (3 * (c + -1)))) + v q (-3) * ((-(v q (3 * a - 3 * b - 3) * br q (3 * c)
        * br q (3 * c - 3))) * (v q (3 * a - 3 * (c + -2)) * two q * br q d)) := by
  v_ring q [a, b, c, d, 1]

private theorem T2_U_13 (a b c d e : ℤ) :
    ((v q (3 * a - b) * br q (3 * c)) * (v q (3 * a - 3 * (c + -1) - 3 * d) * br q (3 * e))) + ((v q (3
        * a + b - 2 * d) * br q (3 * e)) * (-(three q * v q (3 * a - 2 * b - 3 * c) * br q (d + 1)
        * br q (3 * c))))
      = v q (-3) * ((v q (3 * a - 3 * c - 3 * d) * br q (3 * e)) * (v q (3 * a - b) * br q (3
        * c))) + v q (-3) * ((-(three q * v q (3 * a - 2 * b - 3 * c) * br q d * br q (3 * c))) * (v q (3
        * a + (b + 2) - 2 * (d + -1)) * br q (3 * e))) := by
  v_ring q [a, b, c, d, e, 1]

private theorem T2_U_14 (a b c : ℤ) :
    ((v q (3 * a - b) * br q (3 * c)) * (-(v q (3 * a - 3 * (b + 2) - 3) * br q (3 * (c + -1))
        * br q (3 * (c + -1) - 3))))
      = v q (-3) * ((-(v q (3 * a - 3 * b - 3) * br q (3 * c) * br q (3 * c - 3))) * (v q (3 * a - (b + 3))
        * br q (3 * (c + -2)))) := by
  v_ring q [a, b, c, 1]

private theorem T2_U_15 (a b c d e : ℤ) :
    ((-(v q (3 * a + b - 3 * c - 1) * br q d * br q (d - 1))) * (v q (3 * a - 3 * (c + 1) - 3
        * (d + -2)) * br q (3 * e))) + ((v q (3 * a + b - 2 * d) * br q (3 * e)) * (v q (3 * a - 6 * c - 3)
        * br q (d + 1) * br q ((d + 1) - 1) * br q ((d + 1) - 2)))
      = v q (-3) * ((v q (3 * a - 3 * c - 3 * d) * br q (3 * e)) * (-(v q (3 * a + b - 3 * c - 1) * br q d
        * br q (d - 1)))) + v q (-3) * ((v q (3 * a - 6 * c - 3) * br q d * br q (d - 1) * br q (d - 2))
        * (v q (3 * a + b - 2 * (d + -3)) * br q (3 * e))) := by
  v_ring q [a, b, c, d, e, 1]

private theorem T2_U_16 (a b c d : ℤ) :
    ((-(v q (3 * a + b - 3 * c - 1) * br q d * br q (d - 1))) * (v q (3 * a - 6 * (c + 1) - 3)
        * br q (d + -2) * br q ((d + -2) - 1) * br q ((d + -2) - 2)))
      = v q (-3) * ((v q (3 * a - 6 * c - 3) * br q d * br q (d - 1) * br q (d - 2)) * (-(v q (3
        * a + b - 3 * (c + 1) - 1) * br q (d + -3) * br q ((d + -3) - 1)))) := by
  v_ring q [a, b, c, d, 1]

private theorem T2_U_17 (a b c d : ℤ) :
    ((-(v q (3 * a + b - 3 * c - 1) * br q d * br q (d - 1))) * (v q (-(3 * a) - 3) * br q b
        * br q (b - 1) * br q (b - 2)))
      = v q (-3) * ((v q (-(3 * a) - 3) * br q b * br q (b - 1) * br q (b - 2)) * (-(v q (3
        * (a + 2) + (b + -3) - 3 * c - 1) * br q d * br q (d - 1)))) := by
  v_ring q [a, b, c, d, 1]

private theorem T2_U_18 (a b c d e : ℤ) :
    ((v q (3 * a + b - 2 * d) * br q (3 * e)) * (v q (3 * a - 3 * c - 3 * (d + 1)) * br q (3 * (e + -1))))
      = v q (-3) * ((v q (3 * a - 3 * c - 3 * d) * br q (3 * e)) * (v q (3 * a + b - 2 * d) * br q (3
        * (e + -1)))) := by
  v_ring q [a, b, c, d, e, 1]

private theorem T2_U_19 (a b c d e : ℤ) :
    ((v q (3 * a + b - 2 * d) * br q (3 * e)) * (-(v q (3 * a - 3 * b - 3) * br q (3 * c) * br q (3
        * c - 3))))
      = v q (-3) * ((-(v q (3 * a - 3 * b - 3) * br q (3 * c) * br q (3 * c - 3))) * (v q (3
        * a + (b + 3) - 2 * d) * br q (3 * e))) := by
  v_ring q [a, b, c, d, e, 1]

private theorem T2_U_20 (a b c d e : ℤ) :
    ((v q (3 * a + b - 2 * d) * br q (3 * e)) * (-(v q (-(3 * b) - 3) * (v q (2 * b)
        * (v q 6 + v q 4 + v q 2) - v q 6 - 1) * br q (3 * c))))
      = v q (-3) * ((-(v q (-(3 * b) - 3) * (v q (2 * b) * (v q 6 + v q 4 + v q 2) - v q 6 - 1) * br q (3
        * c))) * (v q (3 * (a + 1) + b - 2 * d) * br q (3 * e))) := by
  v_ring q [a, b, c, d, e, 1]

private theorem T2_U_21 (a b d e : ℤ) :
    ((v q (3 * a + b - 2 * d) * br q (3 * e)) * (v q (-(3 * a) - 3) * br q b * br q (b - 1) * br q (b - 2)))
      = v q (-3) * ((v q (-(3 * a) - 3) * br q b * br q (b - 1) * br q (b - 2)) * (v q (3
        * (a + 2) + (b + -3) - 2 * d) * br q (3 * e))) := by
  v_ring q [a, b, d, e, 1]

private theorem T2_U_22 (a b c d e g : ℤ) :
    ((v q (3 * a + b - d - 3 * e) * br q g) * (v q (3 * a - 3 * c - 3 * d) * br q (3 * e)))
      = v q (-3) * ((v q (3 * a - 3 * c - 3 * d) * br q (3 * e)) * (v q (3 * a + b - d - 3 * (e + -1))
        * br q g)) := by
  v_ring q [a, b, c, d, e, g, 1]

private theorem T2_U_23 (a b c d e g : ℤ) :
    ((v q (3 * a + b - d - 3 * e) * br q g) * (v q (3 * a - 6 * c - 3) * br q d * br q (d - 1)
        * br q (d - 2)))
      = v q (-3) * ((v q (3 * a - 6 * c - 3) * br q d * br q (d - 1) * br q (d - 2)) * (v q (3
        * a + b - (d + -3) - 3 * e) * br q g)) := by
  v_ring q [a, b, c, d, e, g, 1]

private theorem T2_U_24 (a b c d e g : ℤ) :
    ((v q (3 * a + b - d - 3 * e) * br q g) * (-(three q * v q (3 * a - b - 6 * c - 1) * br q d
        * br q (d - 1))))
      = v q (-3) * ((-(three q * v q (3 * a - b - 6 * c - 1) * br q d * br q (d - 1))) * (v q (3
        * a + (b + 1) - (d + -2) - 3 * e) * br q g)) := by
  v_ring q [a, b, c, d, e, g, 1]

private theorem T2_U_25 (a b c d e g : ℤ) :
    ((v q (3 * a + b - d - 3 * e) * br q g) * (-(three q * v q (3 * a - 2 * b - 3 * c) * br q d
        * br q (3 * c))))
      = v q (-3) * ((-(three q * v q (3 * a - 2 * b - 3 * c) * br q d * br q (3 * c))) * (v q (3
        * a + (b + 2) - (d + -1) - 3 * e) * br q g)) := by
  v_ring q [a, b, c, d, e, g, 1]

private theorem T2_U_26 (a b c d e g : ℤ) :
    ((v q (3 * a + b - d - 3 * e) * br q g) * (-(v q (3 * a - 3 * b - 3) * br q (3 * c) * br q (3
        * c - 3))))
      = v q (-3) * ((-(v q (3 * a - 3 * b - 3) * br q (3 * c) * br q (3 * c - 3))) * (v q (3
        * a + (b + 3) - d - 3 * e) * br q g)) := by
  v_ring q [a, b, c, d, e, g, 1]

private theorem T2_U_27 (a b c d e g : ℤ) :
    ((v q (3 * a + b - d - 3 * e) * br q g) * (-(three q * v q (-b - 3 * c) * br q b * br q d)))
      = v q (-3) * ((-(three q * v q (-b - 3 * c) * br q b * br q d)) * (v q (3
        * (a + 1) + (b + -1) - (d + -1) - 3 * e) * br q g)) := by
  v_ring q [a, b, c, d, e, g, 1]

private theorem T2_U_28 (a b c d e g : ℤ) :
    ((v q (3 * a + b - d - 3 * e) * br q g) * (-(v q (-(3 * b) - 3) * (v q (2 * b)
        * (v q 6 + v q 4 + v q 2) - v q 6 - 1) * br q (3 * c))))
      = v q (-3) * ((-(v q (-(3 * b) - 3) * (v q (2 * b) * (v q 6 + v q 4 + v q 2) - v q 6 - 1) * br q (3
        * c))) * (v q (3 * (a + 1) + b - d - 3 * e) * br q g)) := by
  v_ring q [a, b, c, d, e, g, 1]

private theorem T2_U_29 (a b d e g : ℤ) :
    ((v q (3 * a + b - d - 3 * e) * br q g) * (v q (-(3 * a) - 3) * br q b * br q (b - 1) * br q (b - 2)))
      = v q (-3) * ((v q (-(3 * a) - 3) * br q b * br q (b - 1) * br q (b - 2)) * (v q (3
        * (a + 2) + (b + -3) - d - 3 * e) * br q g)) := by
  v_ring q [a, b, d, e, g, 1]

theorem T2_U : T2 q * U q = v q (-3) • (U q * T2 q) := by
  refine LinearMap.ext fun f => funext fun ⟨a, b, c, d, e, g⟩ => ?_
  have h0 := T2_U_0 q a b c d e
  have h1 := T2_U_1 q a b c d
  have h2 := T2_U_2 q a b c d
  have h3 := T2_U_3 q a b c d
  have h4 := T2_U_4 q a b c
  have h5 := T2_U_5 q a b c d
  have h6 := T2_U_6 q a b c
  have h7 := T2_U_7 q a b
  have h8 := T2_U_8 q a b c d e
  have h9 := T2_U_9 q a b c d
  have h10 := T2_U_10 q a b c d
  have h11 := T2_U_11 q a b c d
  have h12 := T2_U_12 q a b c d
  have h13 := T2_U_13 q a b c d e
  have h14 := T2_U_14 q a b c
  have h15 := T2_U_15 q a b c d e
  have h16 := T2_U_16 q a b c d
  have h17 := T2_U_17 q a b c d
  have h18 := T2_U_18 q a b c d e
  have h19 := T2_U_19 q a b c d e
  have h20 := T2_U_20 q a b c d e
  have h21 := T2_U_21 q a b d e
  have h22 := T2_U_22 q a b c d e g
  have h23 := T2_U_23 q a b c d e g
  have h24 := T2_U_24 q a b c d e g
  have h25 := T2_U_25 q a b c d e g
  have h26 := T2_U_26 q a b c d e g
  have h27 := T2_U_27 q a b c d e g
  have h28 := T2_U_28 q a b c d e g
  have h29 := T2_U_29 q a b d e g
  simp only [LinearMap.smul_apply, Module.End.mul_apply, Pi.smul_apply, smul_eq_mul, T2_apply, U_apply,
    add_assoc, Int.reduceAdd, Int.reduceNeg, add_zero] at *
  linear_combination f (a + 1, b + -1, c, d, e + -1, g) * h0
    + f (a + 1, b + -1, c + 1, d + -3, e, g) * h1
    + f (a + 1, b, c, d + -2, e, g) * h2
    + f (a + 1, b + 1, c + -1, d + -1, e, g) * h3
    + f (a + 1, b + 2, c + -2, d, e, g) * h4
    + f (a + 2, b + -2, c, d + -1, e, g) * h5
    + f (a + 2, b + -1, c + -1, d, e, g) * h6
    + f (a + 3, b + -4, c, d, e, g) * h7
    + f (a, b + 1, c, d + -1, e + -1, g) * h8
    + f (a, b + 1, c + 1, d + -4, e, g) * h9
    + f (a, b + 2, c, d + -3, e, g) * h10
    + f (a, b + 3, c + -1, d + -2, e, g) * h11
    + f (a, b + 4, c + -2, d + -1, e, g) * h12
    + f (a, b + 2, c + -1, d, e + -1, g) * h13
    + f (a, b + 5, c + -3, d, e, g) * h14
    + f (a, b, c + 1, d + -2, e + -1, g) * h15
    + f (a, b, c + 2, d + -5, e, g) * h16
    + f (a + 2, b + -3, c + 1, d + -2, e, g) * h17
    + f (a, b, c, d + 1, e + -2, g) * h18
    + f (a, b + 3, c + -2, d + 1, e + -1, g) * h19
    + f (a + 1, b, c + -1, d + 1, e + -1, g) * h20
    + f (a + 2, b + -3, c, d + 1, e + -1, g) * h21
    + f (a, b, c, d, e + -1, g + -1) * h22
    + f (a, b, c + 1, d + -3, e, g + -1) * h23
    + f (a, b + 1, c, d + -2, e, g + -1) * h24
    + f (a, b + 2, c + -1, d + -1, e, g + -1) * h25
    + f (a, b + 3, c + -2, d, e, g + -1) * h26
    + f (a + 1, b + -1, c, d + -1, e, g + -1) * h27
    + f (a + 1, b, c + -1, d, e, g + -1) * h28
    + f (a + 2, b + -3, c, d, e, g + -1) * h29

end QuantumWeight.PBWCrystal.G2
