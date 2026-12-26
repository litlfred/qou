import MathlibExt.PBWCrystal.TypeG2Kashiwara
import MathlibExt.PBWCrystal.StringLemma

/-!
# The adjoint of `F₂` on the PBW basis of type `G₂`

Kashiwara's operator `e'₂` acts on the PBW basis `B` of `U_q^-(G₂)` for the word `(1,2,1,2,1,2)` by six shifts, opposite to those of `F₂`, with explicit
coefficients (`e_B`). With the norms `(1-q²)^m (1-q⁶)^n / ∏ (q_k²; q_k²)_{c_k}` in weight `nα₁ + mα₂`, it is the adjoint of `F₂` (`F_B`).

*Proof.* Let `P2` be the operator on functions on `ℤ⁶` with these coefficients. Then `P2 T2 = q⁻² T2 P2 + (q − q⁻¹)` and `P2 T1 = q³ T1 P2` (`P2_T2`,
`P2_T1`), one identity between Laurent polynomials for each of 29 and 6 shifts. These are the relations that determine `(q − q⁻¹)e'₂`. ∎

-- Ref: Kashiwara, Duke Math. J. 63 (1991), §3; Lusztig, *Introduction to quantum groups*, 1.2
-/

namespace QuantumWeight.PBWCrystal.G2

open UqMinus UqSl2Mod

variable {K : Type*} [CommRing K] (q : Kˣ)

local notation "𝐪" => ((q : Kˣ) : K)
local notation "𝐩" => (((q⁻¹ : Kˣ)) : K)

/-! ### The operator -/

/-- The action of `(q − q⁻¹)e'₂`. -/
def P2 : Module.End K (Z → K) where
  toFun f := fun (a, b, c, d, e, g) =>
    v q (-b) * (1 - v q (6 * a)) * f (a + -1, b + 1, c, d, e, g)
    + v q (3 * a - 3 * c - d - 1) * (1 + v q 2) * (1 - v q (2 * b)) * f (a, b + -1, c, d + 1, e, g)
    + v q (3 * a - b - 3 * c) * (1 - v q (2 * b - 2)) * (1 - v q (2 * b)) * f (a, b + -2, c + 1, d, e, g)
    + v q (3 * a + b - 3 * c - 2 * d) * (1 - v q (6 * c)) * f (a, b, c + -1, d + 2, e, g)
    + v q (3 * a + b - 2 * d - 3 * e) * (1 - v q (2 * d)) * f (a, b, c, d + -1, e + 1, g)
    + v q (3 * a + b - d - 3 * e - g) * f (a, b, c, d, e, g + 1)
  map_add' f h := by funext m; simp only [Pi.add_apply]; ring
  map_smul' r f := by funext m; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem P2_apply (f : Z → K) (a b c d e g : ℤ) : P2 q f (a, b, c, d, e, g) =
    v q (-b) * (1 - v q (6 * a)) * f (a + -1, b + 1, c, d, e, g)
    + v q (3 * a - 3 * c - d - 1) * (1 + v q 2) * (1 - v q (2 * b)) * f (a, b + -1, c, d + 1, e, g)
    + v q (3 * a - b - 3 * c) * (1 - v q (2 * b - 2)) * (1 - v q (2 * b)) * f (a, b + -2, c + 1, d, e, g)
    + v q (3 * a + b - 3 * c - 2 * d) * (1 - v q (6 * c)) * f (a, b, c + -1, d + 2, e, g)
    + v q (3 * a + b - 2 * d - 3 * e) * (1 - v q (2 * d)) * f (a, b, c, d + -1, e + 1, g)
    + v q (3 * a + b - d - 3 * e - g) * f (a, b, c, d, e, g + 1) := rfl

private theorem P2_T1_0 (a b d e g : ℤ) :
    (v q (3 * a + b - d - 3 * e - g)) * (br q (3 * a))
      = v q 3 * ((br q (3 * a)) * (v q (3 * (a + -1) + b - d - 3 * e - g))) := by
  v_ring q [a, b, d, e, g, 1]

private theorem P2_T1_1 (a b d e : ℤ) :
    (v q (3 * a + b - 2 * d - 3 * e) * (1 - v q (2 * d))) * (br q (3 * a))
      = v q 3 * ((br q (3 * a)) * (v q (3 * (a + -1) + b - 2 * d - 3 * e) * (1 - v q (2 * d)))) := by
  v_ring q [a, b, d, e, 1]

private theorem P2_T1_2 (a b c d : ℤ) :
    (v q (3 * a + b - 3 * c - 2 * d) * (1 - v q (6 * c))) * (br q (3 * a))
      = v q 3 * ((br q (3 * a)) * (v q (3 * (a + -1) + b - 3 * c - 2 * d) * (1 - v q (6 * c)))) := by
  v_ring q [a, b, c, d, 1]

private theorem P2_T1_3 (a b c d : ℤ) :
    (v q (3 * a - 3 * c - d - 1) * (1 + v q 2) * (1 - v q (2 * b))) * (br q (3 * a))
      = v q 3 * ((br q (3 * a)) * (v q (3 * (a + -1) - 3 * c - d - 1) * (1 + v q 2) * (1 - v q (2 * b)))) := by
  v_ring q [a, b, c, d, 1]

private theorem P2_T1_4 (a b c : ℤ) :
    (v q (3 * a - b - 3 * c) * (1 - v q (2 * b - 2)) * (1 - v q (2 * b))) * (br q (3 * a))
      = v q 3 * ((br q (3 * a)) * (v q (3 * (a + -1) - b - 3 * c) * (1 - v q (2 * b - 2)) * (1 - v q (2 * b)))) := by
  v_ring q [a, b, c, 1]

private theorem P2_T1_5 (a b : ℤ) :
    (v q (-b) * (1 - v q (6 * a))) * (br q (3 * (a + -1)))
      = v q 3 * ((br q (3 * a)) * (v q (-b) * (1 - v q (6 * (a + -1))))) := by
  v_ring q [a, b, 1]

theorem P2_T1 : P2 q * T1 q = v q 3 • (T1 q * P2 q) := by
  refine LinearMap.ext fun f => funext fun ⟨a, b, c, d, e, g⟩ => ?_
  have h0 := P2_T1_0 q a b d e g
  have h1 := P2_T1_1 q a b d e
  have h2 := P2_T1_2 q a b c d
  have h3 := P2_T1_3 q a b c d
  have h4 := P2_T1_4 q a b c
  have h5 := P2_T1_5 q a b
  simp only [LinearMap.smul_apply, Module.End.mul_apply, Pi.smul_apply, smul_eq_mul, T1_apply, P2_apply,
    add_assoc, Int.reduceAdd, Int.reduceNeg] at *
  linear_combination f (a + -1, b, c, d, e, g + 1) * h0
    + f (a + -1, b, c, d + -1, e + 1, g) * h1
    + f (a + -1, b, c + -1, d + 2, e, g) * h2
    + f (a + -1, b + -1, c, d + 1, e, g) * h3
    + f (a + -1, b + -2, c + 1, d, e, g) * h4
    + f (a + -2, b + 1, c, d, e, g) * h5

private theorem P2_T2_0 (a b d e g : ℤ) :
    (v q (3 * a + b - d - 3 * e - g)) * (br q (b))
      = v q (-2) * ((br q (b)) * (v q (3 * (a + 1) + (b + -1) - d - 3 * e - g))) := by
  v_ring q [a, b, d, e, g, 1]

private theorem P2_T2_1 (a b d e : ℤ) :
    (v q (3 * a + b - 2 * d - 3 * e) * (1 - v q (2 * d))) * (br q (b))
      = v q (-2) * ((br q (b)) * (v q (3 * (a + 1) + (b + -1) - 2 * d - 3 * e) * (1 - v q (2 * d)))) := by
  v_ring q [a, b, d, e, 1]

private theorem P2_T2_2 (a b c d : ℤ) :
    (v q (3 * a + b - 3 * c - 2 * d) * (1 - v q (6 * c))) * (br q (b))
      = v q (-2) * ((br q (b)) * (v q (3 * (a + 1) + (b + -1) - 3 * c - 2 * d) * (1 - v q (6 * c)))) := by
  v_ring q [a, b, c, d, 1]

private theorem P2_T2_3 (a b c d : ℤ) :
    (v q (3 * a - 3 * c - d - 1) * (1 + v q 2) * (1 - v q (2 * b))) * (br q ((b + -1)))
      = v q (-2) * ((br q (b)) * (v q (3 * (a + 1) - 3 * c - d - 1) * (1 + v q 2) * (1 - v q (2 * (b + -1))))) := by
  v_ring q [a, b, c, d, 1]

private theorem P2_T2_4 (a b c : ℤ) :
    (v q (3 * a - b - 3 * c) * (1 - v q (2 * b - 2)) * (1 - v q (2 * b))) * (br q ((b + -2)))
      = v q (-2) * ((br q (b)) * (v q (3 * (a + 1) - (b + -1) - 3 * c) * (1 - v q (2 * (b + -1) - 2)) * (1 - v q (2 * (b + -1))))) := by
  v_ring q [a, b, c, 1]

private theorem P2_T2_5 (a b c d e g : ℤ) :
    (v q (3 * a + b - d - 3 * e - g)) * (v q (3 * a - b) * br q (3 * c))
      = v q (-2) * ((v q (3 * a - b) * br q (3 * c)) * (v q (3 * a + (b + 2) - d - 3 * e - g))) := by
  v_ring q [a, b, c, d, e, g, 1]

private theorem P2_T2_6 (a b c d e : ℤ) :
    (v q (3 * a + b - 2 * d - 3 * e) * (1 - v q (2 * d))) * (v q (3 * a - b) * br q (3 * c))
      = v q (-2) * ((v q (3 * a - b) * br q (3 * c)) * (v q (3 * a + (b + 2) - 2 * d - 3 * e) * (1 - v q (2 * d)))) := by
  v_ring q [a, b, c, d, e, 1]

private theorem P2_T2_7 (a b c d : ℤ) :
    (v q (3 * a + b - 3 * c - 2 * d) * (1 - v q (6 * c))) * (v q (3 * a - b) * br q (3 * (c + -1)))
      = v q (-2) * ((v q (3 * a - b) * br q (3 * c)) * (v q (3 * a + (b + 2) - 3 * (c + -1) - 2 * d) * (1 - v q (6 * (c + -1))))) := by
  v_ring q [a, b, c, d, 1]

private theorem P2_T2_8 (a b c d e g : ℤ) :
    (v q (3 * a + b - d - 3 * e - g)) * (v q (3 * a - 3 * c) * two q * br q (d))
      = v q (-2) * ((v q (3 * a - 3 * c) * two q * br q (d)) * (v q (3 * a + (b + 1) - (d + -1) - 3 * e - g))) := by
  v_ring q [a, b, c, d, e, g, 1]

private theorem P2_T2_9 (a b c d e : ℤ) :
    (v q (3 * a + b - 2 * d - 3 * e) * (1 - v q (2 * d))) * (v q (3 * a - 3 * c) * two q * br q ((d + -1)))
      = v q (-2) * ((v q (3 * a - 3 * c) * two q * br q (d)) * (v q (3 * a + (b + 1) - 2 * (d + -1) - 3 * e) * (1 - v q (2 * (d + -1))))) := by
  v_ring q [a, b, c, d, e, 1]

private theorem P2_T2_10 (a b c d : ℤ) :
    (v q (3 * a - 3 * c - d - 1) * (1 + v q 2) * (1 - v q (2 * b))) * (v q (3 * a - (b + -1)) * br q (3 * c)) + (v q (3 * a + b - 3 * c - 2 * d) * (1 - v q (6 * c))) * (v q (3 * a - 3 * (c + -1)) * two q * br q ((d + 2)))
      = v q (-2) * ((v q (3 * a - 3 * c) * two q * br q (d)) * (v q (3 * a + (b + 1) - 3 * c - 2 * (d + -1)) * (1 - v q (6 * c))) + (v q (3 * a - b) * br q (3 * c)) * (v q (3 * a - 3 * (c + -1) - d - 1) * (1 + v q 2) * (1 - v q (2 * (b + 2))))) := by
  v_ring q [a, b, c, d, 1]

private theorem P2_T2_11 (a b c d e g : ℤ) :
    (v q (3 * a + b - d - 3 * e - g)) * (-(v q (3 * a + b - 3 * c - 1) * br q (d) * br q (d - 1)))
      = v q (-2) * ((-(v q (3 * a + b - 3 * c - 1) * br q (d) * br q (d - 1))) * (v q (3 * a + b - (d + -2) - 3 * e - g))) := by
  v_ring q [a, b, c, d, e, g, 1]

private theorem P2_T2_12 (a b c d e : ℤ) :
    (v q (3 * a + b - 2 * d - 3 * e) * (1 - v q (2 * d))) * (-(v q (3 * a + b - 3 * c - 1) * br q ((d + -1)) * br q ((d + -1) - 1)))
      = v q (-2) * ((-(v q (3 * a + b - 3 * c - 1) * br q (d) * br q (d - 1))) * (v q (3 * a + b - 2 * (d + -2) - 3 * e) * (1 - v q (2 * (d + -2))))) := by
  v_ring q [a, b, c, d, e, 1]

private theorem P2_T2_13 (a b d e g : ℤ) :
    (v q (3 * a + b - d - 3 * e - g)) * (v q (3 * a + b - 2 * d) * br q (3 * e))
      = v q (-2) * ((v q (3 * a + b - 2 * d) * br q (3 * e)) * (v q (3 * a + b - (d + 1) - 3 * (e + -1) - g))) := by
  v_ring q [a, b, d, e, g, 1]

private theorem P2_T2_14 (a b c d e g : ℤ) :
    (v q (-b) * (1 - v q (6 * a))) * (br q ((b + 1))) + (v q (3 * a - 3 * c - d - 1) * (1 + v q 2) * (1 - v q (2 * b))) * (v q (3 * a - 3 * c) * two q * br q ((d + 1))) + (v q (3 * a - b - 3 * c) * (1 - v q (2 * b - 2)) * (1 - v q (2 * b))) * (v q (3 * a - (b + -2)) * br q (3 * (c + 1))) + (v q (3 * a + b - 3 * c - 2 * d) * (1 - v q (6 * c))) * (-(v q (3 * a + b - 3 * (c + -1) - 1) * br q ((d + 2)) * br q ((d + 2) - 1))) + (v q (3 * a + b - 2 * d - 3 * e) * (1 - v q (2 * d))) * (v q (3 * a + b - 2 * (d + -1)) * br q (3 * (e + 1))) + (v q (3 * a + b - d - 3 * e - g)) * (v q (3 * a + b - d - 3 * e) * br q ((g + 1)))
      = v q (-2) * ((br q (b)) * (v q (-(b + -1)) * (1 - v q (6 * (a + 1)))) + (v q (3 * a - 3 * c) * two q * br q (d)) * (v q (3 * a - 3 * c - (d + -1) - 1) * (1 + v q 2) * (1 - v q (2 * (b + 1)))) + (v q (3 * a - b) * br q (3 * c)) * (v q (3 * a - (b + 2) - 3 * (c + -1)) * (1 - v q (2 * (b + 2) - 2)) * (1 - v q (2 * (b + 2)))) + (-(v q (3 * a + b - 3 * c - 1) * br q (d) * br q (d - 1))) * (v q (3 * a + b - 3 * (c + 1) - 2 * (d + -2)) * (1 - v q (6 * (c + 1)))) + (v q (3 * a + b - 2 * d) * br q (3 * e)) * (v q (3 * a + b - 2 * (d + 1) - 3 * (e + -1)) * (1 - v q (2 * (d + 1)))) + (v q (3 * a + b - d - 3 * e) * br q (g)) * (v q (3 * a + b - d - 3 * e - (g + -1)))) + br q 1 := by
  v_ring q [a, b, c, d, e, g, 1]

private theorem P2_T2_15 (a b d e g : ℤ) :
    (v q (3 * a + b - 2 * d - 3 * e) * (1 - v q (2 * d))) * (v q (3 * a + b - (d + -1) - 3 * (e + 1)) * br q (g))
      = v q (-2) * ((v q (3 * a + b - d - 3 * e) * br q (g)) * (v q (3 * a + b - 2 * d - 3 * e) * (1 - v q (2 * d)))) := by
  v_ring q [a, b, d, e, g, 1]

private theorem P2_T2_16 (a b c d e : ℤ) :
    (v q (3 * a + b - 3 * c - 2 * d) * (1 - v q (6 * c))) * (v q (3 * a + b - 2 * (d + 2)) * br q (3 * e))
      = v q (-2) * ((v q (3 * a + b - 2 * d) * br q (3 * e)) * (v q (3 * a + b - 3 * c - 2 * (d + 1)) * (1 - v q (6 * c)))) := by
  v_ring q [a, b, c, d, e, 1]

private theorem P2_T2_17 (a b c d e g : ℤ) :
    (v q (3 * a + b - 3 * c - 2 * d) * (1 - v q (6 * c))) * (v q (3 * a + b - (d + 2) - 3 * e) * br q (g))
      = v q (-2) * ((v q (3 * a + b - d - 3 * e) * br q (g)) * (v q (3 * a + b - 3 * c - 2 * d) * (1 - v q (6 * c)))) := by
  v_ring q [a, b, c, d, e, g, 1]

private theorem P2_T2_18 (a b c d : ℤ) :
    (v q (3 * a - 3 * c - d - 1) * (1 + v q 2) * (1 - v q (2 * b))) * (-(v q (3 * a + (b + -1) - 3 * c - 1) * br q ((d + 1)) * br q ((d + 1) - 1))) + (v q (3 * a - b - 3 * c) * (1 - v q (2 * b - 2)) * (1 - v q (2 * b))) * (v q (3 * a - 3 * (c + 1)) * two q * br q (d))
      = v q (-2) * ((v q (3 * a - 3 * c) * two q * br q (d)) * (v q (3 * a - (b + 1) - 3 * c) * (1 - v q (2 * (b + 1) - 2)) * (1 - v q (2 * (b + 1)))) + (-(v q (3 * a + b - 3 * c - 1) * br q (d) * br q (d - 1))) * (v q (3 * a - 3 * (c + 1) - (d + -2) - 1) * (1 + v q 2) * (1 - v q (2 * b)))) := by
  v_ring q [a, b, c, d, 1]

private theorem P2_T2_19 (a b c d e : ℤ) :
    (v q (3 * a - 3 * c - d - 1) * (1 + v q 2) * (1 - v q (2 * b))) * (v q (3 * a + (b + -1) - 2 * (d + 1)) * br q (3 * e))
      = v q (-2) * ((v q (3 * a + b - 2 * d) * br q (3 * e)) * (v q (3 * a - 3 * c - (d + 1) - 1) * (1 + v q 2) * (1 - v q (2 * b)))) := by
  v_ring q [a, b, c, d, e, 1]

private theorem P2_T2_20 (a b c d e g : ℤ) :
    (v q (3 * a - 3 * c - d - 1) * (1 + v q 2) * (1 - v q (2 * b))) * (v q (3 * a + (b + -1) - (d + 1) - 3 * e) * br q (g))
      = v q (-2) * ((v q (3 * a + b - d - 3 * e) * br q (g)) * (v q (3 * a - 3 * c - d - 1) * (1 + v q 2) * (1 - v q (2 * b)))) := by
  v_ring q [a, b, c, d, e, g, 1]

private theorem P2_T2_21 (a b c d : ℤ) :
    (v q (3 * a - b - 3 * c) * (1 - v q (2 * b - 2)) * (1 - v q (2 * b))) * (-(v q (3 * a + (b + -2) - 3 * (c + 1) - 1) * br q (d) * br q (d - 1)))
      = v q (-2) * ((-(v q (3 * a + b - 3 * c - 1) * br q (d) * br q (d - 1))) * (v q (3 * a - b - 3 * (c + 1)) * (1 - v q (2 * b - 2)) * (1 - v q (2 * b)))) := by
  v_ring q [a, b, c, d, 1]

private theorem P2_T2_22 (a b c d e : ℤ) :
    (v q (3 * a - b - 3 * c) * (1 - v q (2 * b - 2)) * (1 - v q (2 * b))) * (v q (3 * a + (b + -2) - 2 * d) * br q (3 * e))
      = v q (-2) * ((v q (3 * a + b - 2 * d) * br q (3 * e)) * (v q (3 * a - b - 3 * c) * (1 - v q (2 * b - 2)) * (1 - v q (2 * b)))) := by
  v_ring q [a, b, c, d, e, 1]

private theorem P2_T2_23 (a b c d e g : ℤ) :
    (v q (3 * a - b - 3 * c) * (1 - v q (2 * b - 2)) * (1 - v q (2 * b))) * (v q (3 * a + (b + -2) - d - 3 * e) * br q (g))
      = v q (-2) * ((v q (3 * a + b - d - 3 * e) * br q (g)) * (v q (3 * a - b - 3 * c) * (1 - v q (2 * b - 2)) * (1 - v q (2 * b)))) := by
  v_ring q [a, b, c, d, e, g, 1]

private theorem P2_T2_24 (a b c : ℤ) :
    (v q (-b) * (1 - v q (6 * a))) * (v q (3 * (a + -1) - (b + 1)) * br q (3 * c))
      = v q (-2) * ((v q (3 * a - b) * br q (3 * c)) * (v q (-(b + 2)) * (1 - v q (6 * a)))) := by
  v_ring q [a, b, c, 1]

private theorem P2_T2_25 (a b c d : ℤ) :
    (v q (-b) * (1 - v q (6 * a))) * (v q (3 * (a + -1) - 3 * c) * two q * br q (d))
      = v q (-2) * ((v q (3 * a - 3 * c) * two q * br q (d)) * (v q (-(b + 1)) * (1 - v q (6 * a)))) := by
  v_ring q [a, b, c, d, 1]

private theorem P2_T2_26 (a b c d : ℤ) :
    (v q (-b) * (1 - v q (6 * a))) * (-(v q (3 * (a + -1) + (b + 1) - 3 * c - 1) * br q (d) * br q (d - 1)))
      = v q (-2) * ((-(v q (3 * a + b - 3 * c - 1) * br q (d) * br q (d - 1))) * (v q (-b) * (1 - v q (6 * a)))) := by
  v_ring q [a, b, c, d, 1]

private theorem P2_T2_27 (a b d e : ℤ) :
    (v q (-b) * (1 - v q (6 * a))) * (v q (3 * (a + -1) + (b + 1) - 2 * d) * br q (3 * e))
      = v q (-2) * ((v q (3 * a + b - 2 * d) * br q (3 * e)) * (v q (-b) * (1 - v q (6 * a)))) := by
  v_ring q [a, b, d, e, 1]

private theorem P2_T2_28 (a b d e g : ℤ) :
    (v q (-b) * (1 - v q (6 * a))) * (v q (3 * (a + -1) + (b + 1) - d - 3 * e) * br q (g))
      = v q (-2) * ((v q (3 * a + b - d - 3 * e) * br q (g)) * (v q (-b) * (1 - v q (6 * a)))) := by
  v_ring q [a, b, d, e, g, 1]

theorem P2_T2 : P2 q * T2 q = v q (-2) • (T2 q * P2 q) + br q 1 • 1 := by
  refine LinearMap.ext fun f => funext fun ⟨a, b, c, d, e, g⟩ => ?_
  have h0 := P2_T2_0 q a b d e g
  have h1 := P2_T2_1 q a b d e
  have h2 := P2_T2_2 q a b c d
  have h3 := P2_T2_3 q a b c d
  have h4 := P2_T2_4 q a b c
  have h5 := P2_T2_5 q a b c d e g
  have h6 := P2_T2_6 q a b c d e
  have h7 := P2_T2_7 q a b c d
  have h8 := P2_T2_8 q a b c d e g
  have h9 := P2_T2_9 q a b c d e
  have h10 := P2_T2_10 q a b c d
  have h11 := P2_T2_11 q a b c d e g
  have h12 := P2_T2_12 q a b c d e
  have h13 := P2_T2_13 q a b d e g
  have h14 := P2_T2_14 q a b c d e g
  have h15 := P2_T2_15 q a b d e g
  have h16 := P2_T2_16 q a b c d e
  have h17 := P2_T2_17 q a b c d e g
  have h18 := P2_T2_18 q a b c d
  have h19 := P2_T2_19 q a b c d e
  have h20 := P2_T2_20 q a b c d e g
  have h21 := P2_T2_21 q a b c d
  have h22 := P2_T2_22 q a b c d e
  have h23 := P2_T2_23 q a b c d e g
  have h24 := P2_T2_24 q a b c
  have h25 := P2_T2_25 q a b c d
  have h26 := P2_T2_26 q a b c d
  have h27 := P2_T2_27 q a b d e
  have h28 := P2_T2_28 q a b d e g
  simp only [LinearMap.add_apply, LinearMap.smul_apply, Module.End.mul_apply, Module.End.one_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul, T2_apply, P2_apply,
    add_assoc, Int.reduceAdd, Int.reduceNeg, add_zero] at *
  linear_combination f (a + 1, b + -1, c, d, e, g + 1) * h0
    + f (a + 1, b + -1, c, d + -1, e + 1, g) * h1
    + f (a + 1, b + -1, c + -1, d + 2, e, g) * h2
    + f (a + 1, b + -2, c, d + 1, e, g) * h3
    + f (a + 1, b + -3, c + 1, d, e, g) * h4
    + f (a, b + 2, c + -1, d, e, g + 1) * h5
    + f (a, b + 2, c + -1, d + -1, e + 1, g) * h6
    + f (a, b + 2, c + -2, d + 2, e, g) * h7
    + f (a, b + 1, c, d + -1, e, g + 1) * h8
    + f (a, b + 1, c, d + -2, e + 1, g) * h9
    + f (a, b + 1, c + -1, d + 1, e, g) * h10
    + f (a, b, c + 1, d + -2, e, g + 1) * h11
    + f (a, b, c + 1, d + -3, e + 1, g) * h12
    + f (a, b, c, d + 1, e + -1, g + 1) * h13
    + f (a, b, c, d, e, g) * h14
    + f (a, b, c, d + -1, e + 1, g + -1) * h15
    + f (a, b, c + -1, d + 3, e + -1, g) * h16
    + f (a, b, c + -1, d + 2, e, g + -1) * h17
    + f (a, b + -1, c + 1, d + -1, e, g) * h18
    + f (a, b + -1, c, d + 2, e + -1, g) * h19
    + f (a, b + -1, c, d + 1, e, g + -1) * h20
    + f (a, b + -2, c + 2, d + -2, e, g) * h21
    + f (a, b + -2, c + 1, d + 1, e + -1, g) * h22
    + f (a, b + -2, c + 1, d, e, g + -1) * h23
    + f (a + -1, b + 3, c + -1, d, e, g) * h24
    + f (a + -1, b + 2, c, d + -1, e, g) * h25
    + f (a + -1, b + 1, c + 1, d + -2, e, g) * h26
    + f (a + -1, b + 1, c, d + 1, e + -1, g) * h27
    + f (a + -1, b + 1, c, d, e, g + -1) * h28

theorem P2_dl_zero : Ag (P2 q (dl 0)) (0 : Z → K) := by
  rintro ⟨a, b, c, d, e, g⟩ ⟨ha, hb, hc, hd, he, hg⟩
  simp only at ha hb hc hd he hg
  have k1 : ¬ b + 1 = 0 := by omega
  have k2 : ¬ c + 1 = 0 := by omega
  have k3 : ¬ d + 1 = 0 := by omega
  have k4 : ¬ d + 2 = 0 := by omega
  have k5 : ¬ e + 1 = 0 := by omega
  have k6 : ¬ g + 1 = 0 := by omega
  rw [P2_apply, show (0 : Z) = (0, 0, 0, 0, 0, 0) from rfl]
  simp only [dl, Prod.mk.injEq, k1, k2, k3, k4, k5, k6, false_and, and_false, if_false, mul_zero, add_zero, Pi.zero_apply]

variable {q}

section Units

variable (hu : ∀ n, IsUnit (qInt q (n + 1))) (hn : IsUnit (br q 1))

/-- `(q − q⁻¹)e'₂` acts by `P2`. -/
theorem ρ_e (k : KashiwaraOps cartan q 1) (x : Uq q) : Ag (br q 1 • ρ q (k.e x) (dl 0)) (P2 q (ρ q x (dl 0))) := by
  have hs : ∀ x, k.e (x2 q * x) = x + v q (-2) • (x2 q * k.e x) := fun x => by
    have := k.e_F_mul 1 x; rw [if_pos rfl, ← chi, chi11] at this; rw [vm2, v_neg_one]; exact this
  have ho : ∀ x, k.e (x1 q * x) = v q 3 • (x1 q * k.e x) := fun x => by
    have := k.e_F_mul 0 x; rw [if_neg (by decide), zero_add, ← chi, chi10, val_cube] at this; rw [v_three]; exact this
  let L : Submodule K (Uq q) :=
    { carrier := {x | Ag (br q 1 • ρ q (k.e x) (dl 0)) (P2 q (ρ q x (dl 0)))}
      add_mem' := fun {x y} hx hy m hm => by
        have h1 := hx m hm; have h2 := hy m hm
        simp only [map_add, LinearMap.add_apply, Pi.smul_apply, Pi.add_apply, smul_eq_mul] at h1 h2 ⊢
        linear_combination h1 + h2
      zero_mem' := fun m _ => by simp
      smul_mem' := fun r x hx m hm => by
        have h1 := hx m hm
        simp only [map_smul, LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul] at h1 ⊢
        linear_combination r * h1 }
  have hL : L = ⊤ := by
    refine top_of_stable cartan q L ?_ fun i x hx => ?_
    · intro m hm
      simp only [k.e_one, map_zero, map_one, LinearMap.zero_apply, Module.End.one_apply, smul_zero]
      exact (P2_dl_zero q m hm).symm
    · have hx : Ag (br q 1 • ρ q (k.e x) (dl 0)) (P2 q (ρ q x (dl 0))) := hx
      have h2 : ∀ (T : Module.End K (Z → K)), Loc T → ∀ m, Nn m → br q 1 * T (ρ q (k.e x) (dl 0)) m = T (P2 q (ρ q x (dl 0))) m := by
        intro T hT m hm
        have := hT _ _ hx m hm
        simpa using this
      fin_cases i
      · intro m hm
        change (br q 1 • ρ q (k.e (x1 q * x)) (dl 0)) m = P2 q (ρ q (x1 q * x) (dl 0)) m
        have h3 := congrFun (LinearMap.congr_fun (P2_T1 q) (ρ q x (dl 0))) m
        have h4 := h2 _ (loc_T1 q) m hm
        simp only [ho, map_mul, map_smul, ρ_x1, Module.End.mul_apply, LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul] at h3 h4 ⊢
        rw [h3, ← h4]; ring
      · intro m hm
        change (br q 1 • ρ q (k.e (x2 q * x)) (dl 0)) m = P2 q (ρ q (x2 q * x) (dl 0)) m
        have h3 := congrFun (LinearMap.congr_fun (P2_T2 q) (ρ q x (dl 0))) m
        have h4 := h2 _ (loc_T2 q) m hm
        simp only [hs, map_add, map_mul, map_smul, ρ_x2, Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply, Pi.add_apply,
          Pi.smul_apply, smul_eq_mul, Module.End.one_apply] at h3 h4 ⊢
        rw [h3, ← h4]; ring
  exact (hL ▸ Submodule.mem_top : x ∈ L)

/-! ### Matrix entries -/

/-- `Stp y d n`: the label `d` is obtained from `y` by one of the six shifts of `e'₂`, and the entry of `e'₂` there is `qⁿ(1 + ⋯)`. -/
def Stp (y d : Dat) (n : ℤ) : Prop :=
  match y, d with
  | (a', b', c', d', e', g'), (a, b, c, d, e, g) =>
    (a = a' + 1 ∧ b' = b + 1 ∧ c = c' ∧ d = d' ∧ e = e' ∧ g = g' ∧ n = -b) ∨
    (a = a' ∧ b = b' + 1 ∧ c = c' ∧ d' = d + 1 ∧ e = e' ∧ g = g' ∧ n = 3 * a - 3 * c - d - 1) ∨
    (a = a' ∧ b = b' + 2 ∧ c' = c + 1 ∧ d = d' ∧ e = e' ∧ g = g' ∧ n = 3 * a - b - 3 * c) ∨
    (a = a' ∧ b = b' ∧ c = c' + 1 ∧ d' = d + 2 ∧ e = e' ∧ g = g' ∧ n = 3 * a + b - 3 * c - 2 * d) ∨
    (a = a' ∧ b = b' ∧ c = c' ∧ d = d' + 1 ∧ e' = e + 1 ∧ g = g' ∧ n = 3 * a + b - 2 * d - 3 * e) ∨
    (a = a' ∧ b = b' ∧ c = c' ∧ d = d' ∧ e = e' ∧ g' = g + 1 ∧ n = 3 * a + b - d - 3 * e - g)

/-- The entry of `e'₂` at `(y, d)`. -/
def ent (q : Kˣ) (y d : Dat) : K := P2 q (dl (toZ y)) (toZ d)

theorem ent_eq_zero {y d : Dat} (h : ∀ n, ¬ Stp y d n) : ent q y d = 0 := by
  obtain ⟨a', b', c', d', e', g'⟩ := y; obtain ⟨a, b, c, d, e, g⟩ := d
  simp only [Stp, not_or] at h
  rw [ent, toZ, toZ, P2_apply]
  simp only [dl, Prod.mk.injEq]
  rw [if_neg (fun k => (h (-b)).1 (by omega)), if_neg (fun k => (h (3 * a - 3 * c - d - 1)).2.1 (by omega)),
    if_neg (fun k => (h (3 * a - b - 3 * c)).2.2.1 (by omega)), if_neg (fun k => (h (3 * a + b - 3 * c - 2 * d)).2.2.2.1 (by omega)),
    if_neg (fun k => (h (3 * a + b - 2 * d - 3 * e)).2.2.2.2.1 (by omega)),
    if_neg (fun k => (h (3 * a + b - d - 3 * e - g)).2.2.2.2.2 (by omega))]
  ring

theorem T2_eq_zero {x y : Dat} (h : ∀ n, ¬ Stp y x n) : T2 q (dl (toZ x)) (toZ y) = 0 := by
  obtain ⟨a', b', c', d', e', g'⟩ := y; obtain ⟨a, b, c, d, e, g⟩ := x
  simp only [Stp, not_or] at h
  rw [toZ, toZ, T2_apply]
  simp only [dl, Prod.mk.injEq]
  rw [if_neg (fun k => (h (-b)).1 (by omega)), if_neg (fun k => (h (3 * a - 3 * c - d - 1)).2.1 (by omega)),
    if_neg (fun k => (h (3 * a - b - 3 * c)).2.2.1 (by omega)), if_neg (fun k => (h (3 * a + b - 3 * c - 2 * d)).2.2.2.1 (by omega)),
    if_neg (fun k => (h (3 * a + b - 2 * d - 3 * e)).2.2.2.2.1 (by omega)),
    if_neg (fun k => (h (3 * a + b - d - 3 * e - g)).2.2.2.2.2 (by omega))]
  ring

theorem wt_stp {y d : Dat} {n : ℤ} (h : Stp y d n) : (wt y).1 = (wt d).1 ∧ (wt y).2 = (wt d).2 + 1 := by
  obtain ⟨a', b', c', d', e', g'⟩ := y; obtain ⟨a, b, c, d, e, g⟩ := d
  simp only [Stp] at h
  simp only [wt]
  omega

/-- `(1 - u)(1 - u²)⋯(1 - uⁿ)`. -/
def po (u : K) : ℕ → K
  | 0 => 1
  | n + 1 => po u n * (1 - u ^ (n + 1))

/-- The product of the `(q_k²; q_k²)_{c_k}`. -/
def den (q : Kˣ) (c : Dat) : K :=
  po (v q 6) c.1 * po (v q 2) c.2.1 * po (v q 6) c.2.2.1 * po (v q 2) c.2.2.2.1 * po (v q 6) c.2.2.2.2.1 * po (v q 2) c.2.2.2.2.2

/-- The norm of `B c`. -/
noncomputable def nrm (q : Kˣ) (c : Dat) : K := (1 - v q 6) ^ (wt c).1 * (1 - v q 2) ^ (wt c).2 * Ring.inverse (den q c)

theorem po_two (n : ℕ) : po (v q 2) (n + 1) = po (v q 2) n * (1 - v q (2 * (n + 1))) := by
  rw [po, v_pow]; congr 3; push_cast; ring
theorem po_six (n : ℕ) : po (v q 6) (n + 1) = po (v q 6) n * (1 - v q (6 * (n + 1))) := by
  rw [po, v_pow]; congr 3; push_cast; ring

private theorem ad0 (a b : ℤ) : br q (b + 1) * (1 - v q 2) * (1 - v q (6 * (a + 1))) =
    br q 1 * (v q (-b) * (1 - v q (6 * (a + 1)))) * (1 - v q (2 * (b + 1))) := by v_ring q [a, b, 1]
private theorem ad1 (a b c d : ℤ) : v q (3 * a - 3 * c) * two q * br q (d + 1) * (1 - v q 2) * (1 - v q (2 * (b + 1))) =
    br q 1 * (v q (3 * a - 3 * c - d - 1) * (1 + v q 2) * (1 - v q (2 * (b + 1)))) * (1 - v q (2 * (d + 1))) := by v_ring q [a, b, c, d, 1]
private theorem ad2 (a b c : ℤ) : v q (3 * a - b) * br q (3 * (c + 1)) * (1 - v q 2) * ((1 - v q (2 * (b + 1))) * (1 - v q (2 * (b + 1 + 1)))) =
    br q 1 * (v q (3 * a - (b + 2) - 3 * c) * (1 - v q (2 * (b + 2) - 2)) * (1 - v q (2 * (b + 2)))) * (1 - v q (6 * (c + 1))) := by
  v_ring q [a, b, c, 1]
private theorem ad3 (a b c d : ℤ) : -(v q (3 * a + b - 3 * c - 1) * br q (d + 2) * br q (d + 2 - 1)) * (1 - v q 2) * (1 - v q (6 * (c + 1))) =
    br q 1 * (v q (3 * a + b - 3 * (c + 1) - 2 * d) * (1 - v q (6 * (c + 1)))) * ((1 - v q (2 * (d + 1))) * (1 - v q (2 * (d + 1 + 1)))) := by
  v_ring q [a, b, c, d, 1]
private theorem ad4 (a b d e : ℤ) : v q (3 * a + b - 2 * d) * br q (3 * (e + 1)) * (1 - v q 2) * (1 - v q (2 * (d + 1))) =
    br q 1 * (v q (3 * a + b - 2 * (d + 1) - 3 * e) * (1 - v q (2 * (d + 1)))) * (1 - v q (6 * (e + 1))) := by v_ring q [a, b, d, e, 1]
private theorem ad5 (a b d e g : ℤ) : v q (3 * a + b - d - 3 * e) * br q (g + 1) * (1 - v q 2) =
    br q 1 * v q (3 * a + b - d - 3 * e - g) * (1 - v q (2 * (g + 1))) := by v_ring q [a, b, d, e, g, 1]

/-- The entries of `F₂` and `e'₂`, before division by the norms. -/
theorem T2_den (x y : Dat) : T2 q (dl (toZ x)) (toZ y) * (1 - v q 2) * den q x = br q 1 * ent q y x * den q y := by
  by_cases h : ∃ n, Stp y x n
  swap
  · have h : ∀ n, ¬ Stp y x n := fun n hn => h ⟨n, hn⟩
    rw [T2_eq_zero h, ent_eq_zero h]; ring
  obtain ⟨n, h⟩ := h
  obtain ⟨a', b', c', d', e', g'⟩ := y; obtain ⟨a, b, c, d, e, g⟩ := x
  simp only [Stp] at h
  rw [ent, toZ, toZ, T2_apply, P2_apply]
  simp only [dl, Prod.mk.injEq, den]
  rcases h with h | h | h | h | h | h <;> obtain ⟨h1, h2, h3, h4, h5, h6, -⟩ := h
  · subst h1 h2 h3 h4 h5 h6
    rw [if_pos (by push_cast; omega), if_neg (by push_cast; omega), if_neg (by push_cast; omega), if_neg (by push_cast; omega),
      if_neg (by push_cast; omega), if_neg (by push_cast; omega), if_pos (by push_cast; omega), if_neg (by push_cast; omega),
      if_neg (by push_cast; omega), if_neg (by push_cast; omega), if_neg (by push_cast; omega), if_neg (by push_cast; omega)]
    have k := ad0 (q := q) a' b
    rw [po_two, po_six]; push_cast
    linear_combination (po (v q 6) a' * po (v q 2) b * po (v q 6) c * po (v q 2) d * po (v q 6) e * po (v q 2) g) * k
  · subst h1 h2 h3 h4 h5 h6
    rw [if_neg (by push_cast; omega), if_pos (by push_cast; omega), if_neg (by push_cast; omega), if_neg (by push_cast; omega),
      if_neg (by push_cast; omega), if_neg (by push_cast; omega), if_neg (by push_cast; omega), if_pos (by push_cast; omega),
      if_neg (by push_cast; omega), if_neg (by push_cast; omega), if_neg (by push_cast; omega), if_neg (by push_cast; omega)]
    have k := ad1 (q := q) a b' c d
    rw [po_two, po_two]; push_cast
    linear_combination (po (v q 6) a * po (v q 2) b' * po (v q 6) c * po (v q 2) d * po (v q 6) e * po (v q 2) g) * k
  · subst h1 h2 h3 h4 h5 h6
    rw [if_neg (by push_cast; omega), if_neg (by push_cast; omega), if_pos (by push_cast; omega), if_neg (by push_cast; omega),
      if_neg (by push_cast; omega), if_neg (by push_cast; omega), if_neg (by push_cast; omega), if_neg (by push_cast; omega),
      if_pos (by push_cast; omega), if_neg (by push_cast; omega), if_neg (by push_cast; omega), if_neg (by push_cast; omega)]
    have k := ad2 (q := q) a b' c
    rw [show b' + 2 = b' + 1 + 1 from rfl, po_two, po_two, po_six]; push_cast at k ⊢
    simp only [add_assoc, Int.reduceAdd] at k ⊢
    linear_combination (po (v q 6) a * po (v q 2) b' * po (v q 6) c * po (v q 2) d * po (v q 6) e * po (v q 2) g) * k
  · subst h1 h2 h3 h4 h5 h6
    rw [if_neg (by push_cast; omega), if_neg (by push_cast; omega), if_neg (by push_cast; omega), if_pos (by push_cast; omega),
      if_neg (by push_cast; omega), if_neg (by push_cast; omega), if_neg (by push_cast; omega), if_neg (by push_cast; omega),
      if_neg (by push_cast; omega), if_pos (by push_cast; omega), if_neg (by push_cast; omega), if_neg (by push_cast; omega)]
    have k := ad3 (q := q) a b c' d
    rw [show d + 2 = d + 1 + 1 from rfl, po_two, po_two, po_six]; push_cast at k ⊢
    simp only [add_assoc, Int.reduceAdd] at k ⊢
    linear_combination (po (v q 6) a * po (v q 2) b * po (v q 6) c' * po (v q 2) d * po (v q 6) e * po (v q 2) g) * k
  · subst h1 h2 h3 h4 h5 h6
    rw [if_neg (by push_cast; omega), if_neg (by push_cast; omega), if_neg (by push_cast; omega), if_neg (by push_cast; omega),
      if_pos (by push_cast; omega), if_neg (by push_cast; omega), if_neg (by push_cast; omega), if_neg (by push_cast; omega),
      if_neg (by push_cast; omega), if_neg (by push_cast; omega), if_pos (by push_cast; omega), if_neg (by push_cast; omega)]
    have k := ad4 (q := q) a b d' e
    rw [po_two, po_six]; push_cast
    linear_combination (po (v q 6) a * po (v q 2) b * po (v q 6) c * po (v q 2) d' * po (v q 6) e * po (v q 2) g) * k
  · subst h1 h2 h3 h4 h5 h6
    rw [if_neg (by push_cast; omega), if_neg (by push_cast; omega), if_neg (by push_cast; omega), if_neg (by push_cast; omega),
      if_neg (by push_cast; omega), if_pos (by push_cast; omega), if_neg (by push_cast; omega), if_neg (by push_cast; omega),
      if_neg (by push_cast; omega), if_neg (by push_cast; omega), if_neg (by push_cast; omega), if_pos (by push_cast; omega)]
    have k := ad5 (q := q) a b d e g
    rw [po_two]; push_cast
    linear_combination (po (v q 6) a * po (v q 2) b * po (v q 6) c * po (v q 2) d * po (v q 6) e * po (v q 2) g) * k

include hu hn

theorem repr_eq (x : Uq q) (c : Dat) : (coords hu hn).basis.repr x c = co q x c := by
  have := (coords hu hn).basis.ext (f₁ := (coords hu hn).basis.coord c) (f₂ := LinearMap.proj c ∘ₗ co q) fun d => by
    rw [Module.Basis.coord_apply, Module.Basis.repr_self, Finsupp.single_apply, LinearMap.comp_apply, Coords.basis_apply,
      co_B hu hn, LinearMap.proj_apply, Pi.single_apply]
    simp only [eq_comm]
  exact LinearMap.congr_fun this x

/-- The matrix of `e'₂` in the basis `B`. -/
theorem e_B (k : KashiwaraOps cartan q 1) (y d : Dat) : (coords hu hn).basis.repr (k.e (B q y)) d = ent q y d := by
  have hd : Nn (toZ d) := by simp [Nn, toZ]
  have hl : ∀ f h : Z → K, Ag f h → P2 q f (toZ d) = P2 q h (toZ d) := by
    intro f h hf
    obtain ⟨a, b, c, d, e, g⟩ := d
    simp only [toZ]
    rw [P2_apply, P2_apply]
    refine congrArg₂ (· + ·) (congrArg₂ (· + ·) (congrArg₂ (· + ·) (congrArg₂ (· + ·) (congrArg₂ (· + ·)
      (loc_term hf ?_) (loc_term hf ?_)) (loc_term hf ?_)) (loc_term hf ?_)) (loc_term hf ?_)) (loc_term hf ?_)
    · rcases Nat.eq_zero_or_pos a with rfl | h
      · right; simp [v_zero]
      · left; simp only [Nn]; omega
    · rcases Nat.eq_zero_or_pos b with rfl | h
      · right; simp [v_zero]
      · left; simp only [Nn]; omega
    · rcases cases3 (Int.natCast_nonneg b) with h | h | h | h
      · right; rw [h]; simp [v_zero]
      · right; rw [h]; simp [v_zero]
      · left; simp only [Nn]; omega
      · left; simp only [Nn]; omega
    · rcases Nat.eq_zero_or_pos c with rfl | h
      · right; simp [v_zero]
      · left; simp only [Nn]; omega
    · rcases Nat.eq_zero_or_pos d with rfl | h
      · right; simp [v_zero]
      · left; simp only [Nn]; omega
    · left; simp only [Nn]; omega
  have h1 := ρ_e k (B q y) (toZ d) hd
  rw [hl _ _ (ρ_B hu hn y), map_smul, Pi.smul_apply, Pi.smul_apply, smul_eq_mul, smul_eq_mul] at h1
  rw [repr_eq hu hn]
  change Ring.inverse (scale q d) * ρ q (k.e (B q y)) (dl 0) (toZ d) = ent q y d
  have h2 : scale q y * ent q y d = br q 1 * scale q d * ent q y d := by
    by_cases h : ∃ n, Stp y d n
    · obtain ⟨n, h⟩ := h
      rw [scale, scale, (wt_stp h).1, (wt_stp h).2]; ring
    · rw [ent_eq_zero fun n hn => h ⟨n, hn⟩]; ring
  apply hn.mul_left_cancel
  apply (unit_scale hu hn d).mul_left_cancel
  have h3 := Ring.mul_inverse_cancel _ (unit_scale hu hn d)
  change _ = scale q y * ent q y d at h1
  linear_combination br q 1 * ρ q (k.e (B q y)) (dl 0) (toZ d) * h3 + h1 + h2

/-- The matrix of `F₂` in the basis `B`. -/
theorem F_B (x y : Dat) : br q 1 * (coords hu hn).basis.repr (x2 q * B q x) y = T2 q (dl (toZ x)) (toZ y) := by
  rw [repr_eq hu hn]
  change br q 1 * (Ring.inverse (scale q y) * ρ q (x2 q * B q x) (dl 0) (toZ y)) = _
  rw [map_mul, ρ_x2, Module.End.mul_apply, loc_T2 q _ _ (ρ_B hu hn x) (toZ y) (by simp [Nn, toZ]), map_smul, Pi.smul_apply, smul_eq_mul]
  have h2 : scale q y * T2 q (dl (toZ x)) (toZ y) = br q 1 * scale q x * T2 q (dl (toZ x)) (toZ y) := by
    by_cases h : ∃ n, Stp y x n
    · obtain ⟨n, h⟩ := h
      rw [scale, scale, (wt_stp h).1, (wt_stp h).2]; ring
    · rw [T2_eq_zero fun n hn => h ⟨n, hn⟩]; ring
  have h3 := Ring.mul_inverse_cancel _ (unit_scale hu hn y)
  linear_combination T2 q (dl (toZ x)) (toZ y) * h3 - Ring.inverse (scale q y) * h2

end Units

end QuantumWeight.PBWCrystal.G2
