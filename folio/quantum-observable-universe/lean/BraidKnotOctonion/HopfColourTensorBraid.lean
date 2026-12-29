import Mathlib.RingTheory.Adjoin.Basic
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import BraidKnotOctonion.FibreDimensionForcesTL

/-!
# Colour carried by a tensor braiding (working assumption, issue #9106)

**Setting.** A strand carries colour `ℂ³` and flavour. A colour action that is a genuine Hopf
action at generic `q` cannot commute with a single Hecke braiding on the combined space
(`QOU.StandardModel.q_eq_one_of_primDelta_commute`). The tensor braiding `X = a·b` escapes this: `a = Ř_c ⊗ 1`
acts on colour, `b = 1 ⊗ Ř_f` on flavour, they commute, and each is Hecke at the same `q`.

Proved here, over any commutative ring (or for commuting elements of any algebra), with no
numerical input:

* `tensor_braid_cubic` / `tensor_braid_cubic_of_commute`: `X` satisfies
  `(X − q²)(X + 1)(X − qi²) = 0`.
* `tensor_braid_not_hecke`: `X` is not Hecke in general (explicit witness over `ℚ`).
* `singlet_hecke`: if `a` acts on a vector by `−qi` (the value of the `q`-antisymmetriser on the
  colour singlet `ε`, cited, not proved here), then on that sector `X = −qi·b`,
  `(X + 1)(X − qi²) = 0` and `−q·X = b`.
* `singlet_threeRow_eq_zero_of_conventionD`: so a Markov trace on the singlet sector, written in
  the recovered generator `−q·X = b`, has the same Ocneanu weights as the flavour trace, and
  under convention D its `(1³)` weight is zero.

**Inputs, now proved concretely** in `QOU.Braiding.JimboGl3Singlet` (over any field, `q ≠ 0`):
Jimbo's `Ř` for `gl₃` acts on `ε_q` by `−q⁻¹` in both positions (`R12_eps`, `R23_eps`); `Ř`
commutes with the coproducts of the `U_q(gl₃)` generators (`comm_E`, `comm_F`, `comm_L`); `ε_q`
spans the `q`-determinant line (`E_eps`, `F_eps`, `L_eps`); and when `q² + 1 ≠ 0` that line is the
whole joint `−q⁻¹`-eigenspace (`singlet_unique`). So the hypothesis "`a` acts as `−qi`" in
`singlet_hecke` holds on the colour singlet with `qi = q⁻¹`; it is no longer a citation.

**Sector and trace scaling (items 3 and 4 of `prop:colour-singlet-flavour-generator`).**
`singlet_sector`: in any `K`-algebra `A`, if `b` is Hecke and the colour factor is the scalar `−qi`,
then `X = (−qi)·b` satisfies `(X + 1)(X − qi²) = 0` and `(−q)·X = b`. `wordEval_scale`: scaling
the generators of a braid word by a central `u` multiplies its value by `u ^ e(w)` (`e` the exponent
sum, `expSum`); `trace_word_scale`: so every `K`-linear map takes the value `c ^ e(w)` times its
value on the unscaled word. The bundled statement is `JimboGl3Singlet.colour_singlet_flavour_generator`.
NOT proved here: that `X` restricted to `K·ε_q ⊗ W` is this algebra element (it is the reading of
`R12_eps`, `R23_eps`), and anything on `(K³)^{⊗n}` for `n ≥ 4`.
-/

namespace QOU.Braiding.HopfColourTensorBraid

section CommRingCase

variable {K : Type*} [CommRing K]

/-- **Cubic for the tensor braiding.** In a commutative ring, if `a` and `b` each satisfy the
Hecke relation at `q` (with `q·qi = 1`), then `X = a·b` satisfies
`(X − q²)(X + 1)(X − qi²) = 0`. -/
theorem tensor_braid_cubic (q qi a b : K) (hqi : q * qi = 1)
    (ha : (a - q) * (a + qi) = 0) (hb : (b - q) * (b + qi) = 0) :
    (a * b - q ^ 2) * (a * b + 1) * (a * b - qi ^ 2) = 0 := by
  linear_combination (b^2*(a*b + b*q - b*qi - q^2 - qi^2 + 1)) * ha
    + (a*b*q^2 - a*b*q*qi + a*b*qi^2 - a*q^2*qi + a*q*qi^2 + a*q - a*qi + b*q^2*qi
        - b*q*qi^2 - 2*q^2*qi^2 + q*qi) * hb
    + (-q*qi*(-2*a*b + a*q - a*qi + b*q - b*qi + 2*q*qi)) * hqi

/-- **On a colour-singlet sector the tensor braiding is Hecke again.** If `a` acts as the
scalar `−qi`, then `X = −qi·b` satisfies `(X + 1)(X − qi²) = 0`. -/
theorem singlet_hecke (q qi b : K) (hqi : q * qi = 1) (hb : (b - q) * (b + qi) = 0) :
    (-qi * b + 1) * (-qi * b - qi ^ 2) = 0 := by
  linear_combination qi ^ 2 * hb + qi * (b + qi) * hqi

/-- **The recovered generator is the flavour generator.** `−q·(−qi·b) = b`. -/
theorem singlet_rescale (q qi b : K) (hqi : q * qi = 1) : -q * (-qi * b) = b := by
  linear_combination b * hqi

end CommRingCase

section Algebra

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- **Cubic for commuting Hecke elements of any algebra.** -/
theorem tensor_braid_cubic_of_commute (q qi : K) (a b : A) (hab : Commute a b)
    (hqi : q * qi = 1)
    (ha : (a - algebraMap K A q) * (a + algebraMap K A qi) = 0)
    (hb : (b - algebraMap K A q) * (b + algebraMap K A qi) = 0) :
    (a * b - algebraMap K A (q ^ 2)) * (a * b + 1) * (a * b - algebraMap K A (qi ^ 2)) = 0 := by
  rw [map_pow, map_pow]
  let S := Algebra.adjoin K ({a, b} : Set A)
  haveI hS : IsMulCommutative S :=
    Algebra.isMulCommutative_adjoin K (by
      intro x hx y hy _
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx hy
      rcases hx with rfl | rfl <;> rcases hy with rfl | rfl
      · exact Commute.refl _
      · exact hab
      · exact hab.symm
      · exact Commute.refl _)
  letI R : CommRing S :=
    { (inferInstance : Ring S) with mul_comm := fun x y => hS.is_comm.comm x y }
  let a' : S := ⟨a, Algebra.subset_adjoin (by simp)⟩
  let b' : S := ⟨b, Algebra.subset_adjoin (by simp)⟩
  let q' : S := ⟨algebraMap K A q, Subalgebra.algebraMap_mem _ _⟩
  let qi' : S := ⟨algebraMap K A qi, Subalgebra.algebraMap_mem _ _⟩
  have hqi' : q' * qi' = 1 := Subtype.ext (by
    show algebraMap K A q * algebraMap K A qi = 1
    rw [← map_mul, hqi, map_one])
  have ha' : (a' - q') * (a' + qi') = 0 := Subtype.ext ha
  have hb' : (b' - q') * (b' + qi') = 0 := Subtype.ext hb
  have key := congrArg Subtype.val (tensor_braid_cubic q' qi' a' b' hqi' ha' hb')
  exact key

end Algebra

section Sector

open Polynomial

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- **Item 3 in an algebra.** If `b ∈ A` is a flavour Hecke generator, `(b − q)(b + qi) = 0`, and the
colour factor acts by the scalar `−qi`, the tensor braiding is `X = (−qi)·b`; it satisfies the
Hecke relation `(X + 1)(X − qi²) = 0`, and `(−q)·X = b`. -/
theorem singlet_sector (q qi : K) (hqi : q * qi = 1) (b : A)
    (hb : (b - algebraMap K A q) * (b + algebraMap K A qi) = 0) :
    (algebraMap K A (-qi) * b + 1) * (algebraMap K A (-qi) * b - algebraMap K A (qi ^ 2)) = 0 ∧
      algebraMap K A (-q) * (algebraMap K A (-qi) * b) = b := by
  have hC : (C q * C qi : K[X]) = 1 := by rw [← C_mul, hqi, C_1]
  constructor
  · have key : (C (-qi) * X + 1) * (C (-qi) * X - C (qi ^ 2)) =
        C (qi ^ 2) * ((X - C q) * (X + C qi)) + (C qi * X + C (qi ^ 2)) * (C q * C qi - 1) := by
      simp only [C_neg, C_pow]; ring
    rw [hC, sub_self, mul_zero, add_zero] at key
    have := congrArg (aeval b) key
    simp only [map_mul, map_add, map_sub, map_one, aeval_X, aeval_C] at this
    rw [this, hb, mul_zero]
  · rw [← mul_assoc, ← map_mul, show -q * -qi = 1 by linear_combination hqi, map_one, one_mul]

/-- Evaluation of a braid word (a list of generators with signs) on invertible generators. -/
def wordEval {ι : Type*} {G : Type*} [Group G] (g : ι → G) (w : List (ι × Bool)) : G :=
  (w.map fun p => if p.2 then g p.1 else (g p.1)⁻¹).prod

/-- The exponent sum of a braid word. -/
def expSum {ι : Type*} (w : List (ι × Bool)) : ℤ :=
  (w.map fun p => if p.2 then (1 : ℤ) else -1).sum

/-- Scaling every generator by a central element `u` multiplies a word by `u ^ e(w)`. -/
theorem wordEval_scale {ι G : Type*} [Group G] (u : G) (hu : ∀ x : G, Commute u x)
    (g : ι → G) (w : List (ι × Bool)) :
    wordEval (fun i => u * g i) w = u ^ expSum w * wordEval g w := by
  induction w with
  | nil => simp [wordEval, expSum]
  | cons p w ih =>
    obtain ⟨i, s⟩ := p
    unfold wordEval expSum at ih ⊢
    simp only [List.map_cons, List.prod_cons, List.sum_cons] at ih ⊢
    rw [ih]
    set E := u ^ (List.map (fun p : ι × Bool => if p.2 then (1 : ℤ) else -1) w).sum
    have hE : ∀ x : G, Commute E x := fun x => (hu x).zpow_left _
    generalize (List.map (fun p : ι × Bool => if p.2 then g p.1 else (g p.1)⁻¹) w).prod = P
    cases s
    · simp only [Bool.false_eq_true, ↓reduceIte]
      rw [add_comm, zpow_add, zpow_neg_one, mul_inv_rev]
      calc (g i)⁻¹ * u⁻¹ * (E * P) = ((g i)⁻¹ * u⁻¹ * E) * P := by simp only [mul_assoc]
        _ = (E * ((g i)⁻¹ * u⁻¹)) * P := by rw [(hE _).symm.eq]
        _ = (E * (u⁻¹ * (g i)⁻¹)) * P := by rw [← ((hu (g i)⁻¹).inv_left).eq]
        _ = E * u⁻¹ * ((g i)⁻¹ * P) := by simp only [mul_assoc]
    · simp only [↓reduceIte]
      rw [add_comm, zpow_add, zpow_one]
      calc u * g i * (E * P) = u * (g i * E) * P := by simp only [mul_assoc]
        _ = u * (E * g i) * P := by rw [(hE _).symm.eq]
        _ = (u * E) * (g i * P) := by simp only [mul_assoc]
        _ = E * u * (g i * P) := by rw [(hE u).symm.eq]

/-- **Item 4.** Scaling the generators by a unit scalar `c` multiplies the value of every
`K`-linear map `τ` on a braid word by `c ^ e(w)`. -/
theorem trace_word_scale {ι M : Type*} [AddCommMonoid M] [Module K M] (τ : A →ₗ[K] M)
    (c : Kˣ) (g : ι → Aˣ) (w : List (ι × Bool)) :
    τ ((wordEval (fun i => Units.map (algebraMap K A).toMonoidHom c * g i) w : Aˣ) : A)
      = ((c ^ expSum w : Kˣ) : K) • τ ((wordEval g w : Aˣ) : A) := by
  have hu : ∀ x : Aˣ, Commute (Units.map (algebraMap K A).toMonoidHom c) x := by
    intro x; ext; exact Algebra.commutes _ _
  have key : ((Units.map (algebraMap K A).toMonoidHom c ^ expSum w : Aˣ) : A)
      = algebraMap K A ((c ^ expSum w : Kˣ) : K) := by
    rw [← map_zpow]; rfl
  rw [wordEval_scale _ hu, Units.val_mul, key, ← Algebra.smul_def, map_smul]

end Sector

/-- **The tensor braiding is not Hecke.** Over `ℚ` at `q = 2`, `a = b = q` (both Hecke),
`X = 4` is neither `q` nor `−qi`. -/
theorem tensor_braid_not_hecke :
    ∃ q qi a b : ℚ, q * qi = 1 ∧ (a - q) * (a + qi) = 0 ∧ (b - q) * (b + qi) = 0 ∧
      (a * b - q) * (a * b + qi) ≠ 0 :=
  ⟨2, 1 / 2, 2, 2, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- **Convention D survives on colour singlets.** Let `(y₃, y₂₁, y₁₃)` be the Ocneanu weights of
a Markov trace with parameter `z` on the singlet sector, written in the recovered generator
`−q·X`, which equals the flavour generator `b` (`singlet_rescale`). If `z` is the convention-D
parameter, then `y₁₃ = 0`: the colour singlets keep D's zero on `(1³)`. -/
theorem singlet_threeRow_eq_zero_of_conventionD {K : Type*} [CommRing K] [IsDomain K]
    (q qi z y₃ y₂₁ y₁₃ : K) (hqi : q * qi = 1)
    (hnorm : y₃ + 2 * y₂₁ + y₁₃ = 1)
    (hsigma : q * y₃ + (q - qi) * y₂₁ + (-qi) * y₁₃ = z)
    (hsigmasigma : q ^ 2 * y₃ + (-1) * y₂₁ + qi ^ 2 * y₁₃ = z ^ 2)
    (hzD : z * (q + qi) = q ^ 2)
    (hb2ne : q + qi ≠ 0) (h3ne : (q + qi) ^ 2 - 1 ≠ 0) :
    y₁₃ = 0 :=
  QOU.BraidsAndKnots.threeRow_eq_zero_of_jones_ocneanu q qi z y₃ y₂₁ y₁₃ hqi hnorm hsigma
    hsigmasigma hzD hb2ne h3ne

end QOU.Braiding.HopfColourTensorBraid
