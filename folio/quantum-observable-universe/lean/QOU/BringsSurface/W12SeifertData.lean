/-!
# W12 (x^2+y^4+z^5) Seifert data, plumbing determinant, Saito exponents (core-only)

Arithmetic checks only. Source for the data: Orlik-Wagreich 1971 Thm 3.6.1 (b = d/(q0 q1 q2) + sum beta/alpha),
Saito 1998 table (W12: 255/255). Nothing here derives the physical reading.
-/
namespace QOU.BringsSurface.W12

/-- weights (10,5,4;20) are homogeneous for x^2+y^4+z^5 -/
theorem weights_homogeneous : 2 * 10 = 20 ∧ 4 * 5 = 20 ∧ 5 * 4 = 20 := by decide

/-- Slice congruence w*beta = -1 mod alpha pins beta=1 on the 2-arm and 5-arms
(here weight*beta+1 divisible by alpha, 0<beta<alpha). -/
theorem beta_pinned :
    (∀ β : Nat, 0 < β → β < 2 → (5 * β + 1) % 2 = 0 → β = 1) ∧
    (∀ β : Nat, 0 < β → β < 5 → (4 * β + 1) % 5 = 0 → β = 1) := by
  constructor
  · intro β h0 h1 _; omega
  · intro β h0 h1 h; omega

/-- Euler number equation with the two 5-arms equal: -b + 1/2 + 2β/5 = -1/10,
cleared of denominators: 10 b = 6 + 4 β. Unique solution b=1, β=1 for 0<β<5. -/
theorem euler_unique (b : Int) (β : Int) (h0 : 0 < β) (h5 : β < 5)
    (h : 10 * b = 6 + 4 * β) : b = 1 ∧ β = 1 := by omega

/-- Plumbing matrix of the star: central -1, arms -2,-5,-5, negated. -/
def negI : Int → Int → Int
  | 0, 0 => 1 | 0, _ => -1 | _, 0 => -1
  | 1, 1 => 2 | 2, 2 => 5 | 3, 3 => 5 | _, _ => 0

/-- det of the negated intersection form, explicit expansion along the star:
det = 2*5*5*(1 - 1/2 - 1/5 - 1/5) = 5 (cleared: 50 - 25 - 10 - 10). -/
theorem det_star : (2 * 5 * 5 : Int) - 5 * 5 - 2 * 5 - 2 * 5 = 5 := by decide

/-- |H1| = α1 α2 α3 |e| with e = -1/10 : 2*5*5/10 = 5. -/
theorem h1_order : 2 * 5 * 5 / 10 = 5 := by decide

def saitoExp : Nat → Int
  | 20 => 1 | 10 => -1 | 5 => 1 | 4 => -1 | 2 => 1 | 1 => -1 | _ => 0

theorem milnor_number : (20:Int) * 1 + 10 * (-1) + 5 * 1 + 4 * (-1) + 2 * 1 + 1 * (-1) = 12 := by decide

theorem fricke_self_dual :
    ∀ k ∈ [1, 2, 4, 5, 10, 20], saitoExp k + saitoExp (20 / k) = 0 := by decide

end QOU.BringsSurface.W12
