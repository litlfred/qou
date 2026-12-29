import QOU.Transcendental.MathlibExt.BringSchottkyZeros.SquareRoots.NomeLine
import MathlibExt.BringSchottkyLine

/-!
# The three products on the line `Re τ = 1/2`: `prodP_line`

One step towards `no_holomorphic_root`: no holomorphic function gives the Schottky relation with
square roots on Bring's half-plane; see `SquareRoots/NoHolomorphicRoot.lean`.

Archimedean step: T2 `prodP_line`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology MathlibExt.SingularModuli MathlibExt.BringSchottkyLine
open scoped Real ComplexConjugate

namespace MathlibExt.BringSchottkyZeros

noncomputable section

/-- The three products of the relation on the line `Re τ = 1/2`, up to the factor `2⁸`. -/
theorem prodP_line {t : ℝ} (ht : 0 < t) :
    let x := Real.exp (-π * t)
    let p := ser3 (I * (x ^ 5 : ℝ)) ^ 3 * ser3 (I * (x : ℝ))
    let u := ser3 (-(I * (x ^ 5 : ℝ))) ^ 2 * ser3 (I * (x ^ 5 : ℝ)) * ser3 (I * (x : ℝ))
    let r := 16 * x ^ 4 * (serU (I * (x ^ 5 : ℝ))).re ^ 3 * (serU (I * (x : ℝ))).re
    2 ^ 8 * prodP ![0, 0, 0, 0] 0 (lineP t) =
      ((4 * p.re ^ 2 - r ^ 2) * (2 * u.re) ^ 6 : ℝ) ∧
    2 ^ 8 * prodP ![0, 0, 0, 1] 0 (lineP t) =
      (64 * u.im ^ 6 * (4 * p.im ^ 2 + r ^ 2) : ℝ) ∧
    2 ^ 8 * prodP ![0, 0, 0, 0] 1 (lineP t) = ((2 * u.re) ^ 4 * (2 * p.re - r) ^ 4 : ℝ) := by
  intro x p u r
  have h1 : 0 < (lineP t).im := by simpa [lineP] using ht
  have h5 : 0 < (5 * lineP t).im := by simpa [lineP] using ht
  obtain ⟨n1, n5⟩ := nome_line t
  have cn : ∀ y : ℝ, conj (I * (y : ℂ)) = -(I * y) := fun y => by
    rw [map_mul, conj_I, conj_ofReal, neg_mul]
  have cs : ∀ y : ℝ, conj (ser3 (I * y)) = ser3 (-(I * y)) := fun y => by
    rw [(conj_series _).1, cn]
  have cs' : ∀ y : ℝ, conj (ser3 (-(I * y))) = ser3 (I * y) := fun y => by
    rw [← cs, conj_conj]
  have cu : ∀ y : ℝ, serU (I * y) = ((serU (I * y)).re : ℝ) := fun y => by
    refine (conj_eq_iff_re.1 ?_).symm
    rw [(conj_series _).2, cn, serU, serU]
    exact tsum_congr fun n => (Nat.even_mul_succ_self n).neg_pow _
  have hr : th2 (5 * lineP t) ^ 3 * th2 (lineP t) = (r : ℝ) := by
    have e : cexp (π * I * (5 * lineP t) / 4) ^ 3 * cexp (π * I * lineP t / 4) =
        nome (lineP t) ^ 4 := by
      rw [nome, ← Complex.exp_nat_mul, ← Complex.exp_nat_mul, ← Complex.exp_add]
      congr 1; push_cast; ring
    rw [th2_eq h5, th2_eq h1, n5, n1, cu, cu x]
    have e' : nome (lineP t) ^ 4 = (x : ℂ) ^ 4 := by rw [n1, mul_pow, I_pow_four, one_mul]
    simp only [r, ofReal_mul, ofReal_pow, ofReal_ofNat]
    rw [e'] at e
    linear_combination (16 * ((serU (I * (x : ℂ) ^ 5)).re : ℂ) ^ 3 *
      ((serU (I * (x : ℂ))).re : ℂ)) * e
  have hp : th3 (5 * lineP t) ^ 3 * th3 (lineP t) = p := by rw [th3_eq h5, th3_eq h1, n5, n1]
  have hq : th4 (5 * lineP t) ^ 3 * th4 (lineP t) = conj p := by
    rw [th4_eq h5, th4_eq h1, n5, n1]; simp only [p, map_mul, map_pow, cs]; rfl
  have hu : th4 (5 * lineP t) ^ 2 * th3 (5 * lineP t) * th3 (lineP t) = u := by
    rw [th4_eq h5, th3_eq h5, th3_eq h1, n5, n1]
  have hv : th3 (5 * lineP t) ^ 2 * th4 (5 * lineP t) * th4 (lineP t) = conj u := by
    rw [th4_eq h5, th3_eq h5, th4_eq h1, n5, n1]; simp only [u, map_mul, map_pow, cs, cs']; rfl
  obtain ⟨f1, f2, f3⟩ := prodP_formula h1
  obtain ⟨g1, g2, g3⟩ := products_line I_sq (p.re : ℂ) p.im u.re u.im r
  have c1 : ∀ z : ℂ, (z.re - z.im * I : ℂ) = conj z := fun z => by
    apply Complex.ext <;> simp
  rw [c1, c1, re_add_im, re_add_im] at g1 g2 g3
  rw [← (th_eq_theta _).1, ← (th_eq_theta _).1, ← (th_eq_theta _).2.1, ← (th_eq_theta _).2.1,
    ← (th_eq_theta _).2.2, ← (th_eq_theta _).2.2] at f1 f2 f3
  rw [hp, hq, hr, hu, hv] at f1 f2 f3
  exact ⟨by rw [f1, g1]; push_cast; rfl, by rw [f2, g2]; push_cast; rfl,
    by rw [f3, g3]; push_cast; rfl⟩

end

end MathlibExt.BringSchottkyZeros
