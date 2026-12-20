-- TODO upstream: Mathlib.Algebra.Lie.SkewedPoisson
import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Tactic.LinearCombination

/-!
# Chapter 2 of the 2005 thesis: the skewed bracket `π_<` on `S𝔤`

F. C. Leitner, *Deformation Theory of Non-Commutative Formal Groups in Positive Characteristic*,
thesis, U. Arizona 2005, §2.2. `S𝔤` is the polynomial ring `k[x_α]` on an ordered basis of `𝔤`,
and the Lie bracket enters only through the polynomials `br α β`, the images of `[x_α, x_β]`
in `S𝔤`.

* `skewedBracket` is the skewed bracket (2.2.2):
  `π_<(x^I, x^J) = Σ_{α>β} I_α J_β x^{I−ε_α} x^{J−ε_β} [x_α, x_β]`, written as
  `Σ_{α>β} ∂_α a · ∂_β b · [x_α, x_β]`, which agrees with (2.2.2) on monomials.
* `kksBracket` is the KKS bracket `{a, b} = Σ_{α,β} ∂_α a · ∂_β b · [x_α, x_β]`.
* `skewedBracket_mul_left`, `skewedBracket_mul_right`: Proposition 2.2.3, `π_<` is a bi-derivation. This needs
  no hypothesis on `k` (the thesis assumes a `ℚ`-algebra).
* `skewedBracket_cohomologous`: Lemma 2.2.4, `π_<` and `½{ , }` are cohomologous: `π_< − ½{ , } = −δφ` for an
  explicit `k`-linear `φ`, where `(δφ)(a, b) = aφ(b) − φ(ab) + φ(a)b`. This uses only that `2` is
  invertible and that the bracket is alternating. The proof is the editor's check recorded as
  erratum E2.8 (the thesis leaves it to the reader).

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, (2.2.2), Prop. 2.2.3,
--   Lemma 2.2.4.
-/

namespace PoissonAlgebra

open MvPolynomial

variable {σ : Type*} [Fintype σ] [LinearOrder σ] {k : Type*} [CommRing k]

/-- The skewed bracket `π_<` of (2.2.2). -/
noncomputable def skewedBracket (br : σ → σ → MvPolynomial σ k) (a b : MvPolynomial σ k) :
    MvPolynomial σ k :=
  ∑ α, ∑ β, if β < α then pderiv α a * pderiv β b * br α β else 0

/-- The KKS bracket `{a, b} = Σ_{α,β} ∂_α a ∂_β b [x_α, x_β]`. -/
noncomputable def kksBracket (br : σ → σ → MvPolynomial σ k) (a b : MvPolynomial σ k) :
    MvPolynomial σ k :=
  ∑ α, ∑ β, pderiv α a * pderiv β b * br α β

/-- **Proposition 2.2.3**, first slot: `π_<(a a', b) = a π_<(a', b) + π_<(a, b) a'`. -/
theorem skewedBracket_mul_left (br : σ → σ → MvPolynomial σ k) (a a' b : MvPolynomial σ k) :
    skewedBracket br (a * a') b = a * skewedBracket br a' b + skewedBracket br a b * a' := by
  simp only [skewedBracket, Finset.mul_sum, Finset.sum_mul, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun α _ => Finset.sum_congr rfl fun β _ => ?_
  split_ifs
  · rw [Derivation.leibniz, smul_eq_mul, smul_eq_mul]; ring
  · simp

/-- **Proposition 2.2.3**, second slot: `π_<(a, b b') = b π_<(a, b') + π_<(a, b) b'`. -/
theorem skewedBracket_mul_right (br : σ → σ → MvPolynomial σ k) (a b b' : MvPolynomial σ k) :
    skewedBracket br a (b * b') = b * skewedBracket br a b' + skewedBracket br a b * b' := by
  simp only [skewedBracket, Finset.mul_sum, Finset.sum_mul, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun α _ => Finset.sum_congr rfl fun β _ => ?_
  split_ifs
  · rw [Derivation.leibniz, smul_eq_mul, smul_eq_mul]; ring
  · simp

/-- **Proposition 2.2.3**: `π_<` is a bi-derivation on `S𝔤`, that is, it is a derivation in each
argument. -/
theorem skewedBracket_biderivation (br : σ → σ → MvPolynomial σ k) :
    (∀ a a' b : MvPolynomial σ k,
      skewedBracket br (a * a') b = a * skewedBracket br a' b + skewedBracket br a b * a') ∧
    (∀ a b b' : MvPolynomial σ k,
      skewedBracket br a (b * b') = b * skewedBracket br a b' + skewedBracket br a b * b') :=
  ⟨skewedBracket_mul_left br, skewedBracket_mul_right br⟩

/-- The symmetric coefficients `d_{αβ} = ½[x_{max}, x_{min}]` of `π_< − ½{ , }`. -/
noncomputable def skewedDefect [Invertible (2 : k)] (br : σ → σ → MvPolynomial σ k) (α β : σ) :
    MvPolynomial σ k :=
  if β < α then C (⅟2 : k) * br α β else if α < β then C (⅟2 : k) * br β α else 0

/-- The 1-cochain `φ(a) = ½ Σ_{α,β} d_{αβ} ∂_α ∂_β a`. -/
noncomputable def skewedCochain [Invertible (2 : k)] (br : σ → σ → MvPolynomial σ k) :
    MvPolynomial σ k →ₗ[k] MvPolynomial σ k :=
  ∑ α, ∑ β, (LinearMap.mulLeft k (C (⅟2 : k) * skewedDefect br α β)) ∘ₗ
    ((pderiv α).toLinearMap ∘ₗ (pderiv β).toLinearMap)

theorem skewedDefect_symm [Invertible (2 : k)] (br : σ → σ → MvPolynomial σ k) (α β : σ) :
    skewedDefect br α β = skewedDefect br β α := by
  unfold skewedDefect
  rcases lt_trichotomy α β with h | rfl | h
  · simp [h, not_lt_of_gt h]
  · simp
  · simp [h, not_lt_of_gt h]

theorem C_half_add_C_half [Invertible (2 : k)] :
    C (⅟2 : k) + C (⅟2 : k) = (1 : MvPolynomial σ k) := by
  rw [← C_add, ← two_mul, mul_invOf_self, C_1]

/-- `π_< − ½{ , } = Σ_{α,β} d_{αβ} ∂_α a ∂_β b` for an alternating bracket. -/
theorem skewedBracket_sub_half_kksBracket [Invertible (2 : k)] (br : σ → σ → MvPolynomial σ k)
    (hskew : ∀ α β, br β α = -br α β) (a b : MvPolynomial σ k) :
    skewedBracket br a b - C (⅟2 : k) * kksBracket br a b =
      ∑ α, ∑ β, skewedDefect br α β * pderiv α a * pderiv β b := by
  have hC := C_half_add_C_half (σ := σ) (k := k)
  have hdiag : ∀ α, br α α = 0 := by
    intro α
    have h := hskew α α
    linear_combination (C (⅟2 : k)) * h - br α α * hC
  rw [skewedBracket, kksBracket, Finset.mul_sum, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun α _ => ?_
  rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun β _ => ?_
  unfold skewedDefect
  rcases lt_trichotomy α β with h | rfl | h
  · rw [if_neg (not_lt_of_gt h), if_neg (not_lt_of_gt h), if_pos h, hskew α β]
    ring
  · simp [hdiag]
  · rw [if_pos h, if_pos h]
    linear_combination (-(pderiv α a * pderiv β b * br α β)) * hC

theorem skewedCochain_apply [Invertible (2 : k)] (br : σ → σ → MvPolynomial σ k)
    (a : MvPolynomial σ k) :
    skewedCochain br a = ∑ α, ∑ β, C (⅟2 : k) * skewedDefect br α β * pderiv α (pderiv β a) := by
  simp [skewedCochain, LinearMap.sum_apply, mul_assoc]

/-- **Lemma 2.2.4.** For an alternating bracket and `2` invertible in `k`, the skewed bracket
`π_<` and `½{ , }` are cohomologous: `π_<(a, b) − ½{a, b} = φ(ab) − aφ(b) − φ(a)b`, i.e.
`π_< − ½{ , } = −δφ`. -/
theorem skewedBracket_cohomologous [Invertible (2 : k)] (br : σ → σ → MvPolynomial σ k)
    (hskew : ∀ α β, br β α = -br α β) :
    ∃ φ : MvPolynomial σ k →ₗ[k] MvPolynomial σ k, ∀ a b : MvPolynomial σ k,
      skewedBracket br a b - C (⅟2 : k) * kksBracket br a b = φ (a * b) - a * φ b - φ a * b := by
  refine ⟨skewedCochain br, fun a b => ?_⟩
  have hC := C_half_add_C_half (σ := σ) (k := k)
  rw [skewedBracket_sub_half_kksBracket br hskew, skewedCochain_apply, skewedCochain_apply, skewedCochain_apply]
  -- the swapped sum equals the original one, by the symmetry of `d`
  have hswap : ∑ α, ∑ β, skewedDefect br α β * pderiv β a * pderiv α b =
      ∑ α, ∑ β, skewedDefect br α β * pderiv α a * pderiv β b := by
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun α _ => Finset.sum_congr rfl fun β _ => ?_
    rw [skewedDefect_symm]
  have expand : ∀ α β, C (⅟2 : k) * skewedDefect br α β * pderiv α (pderiv β (a * b)) -
        a * (C (⅟2 : k) * skewedDefect br α β * pderiv α (pderiv β b)) -
        C (⅟2 : k) * skewedDefect br α β * pderiv α (pderiv β a) * b =
      C (⅟2 : k) * (skewedDefect br α β * pderiv β a * pderiv α b) +
        C (⅟2 : k) * (skewedDefect br α β * pderiv α a * pderiv β b) := by
    intro α β
    simp only [Derivation.leibniz, smul_eq_mul, map_add]
    ring
  have hsplit : (∑ α, ∑ β, C (⅟2 : k) * skewedDefect br α β * pderiv α (pderiv β (a * b))) -
        a * (∑ α, ∑ β, C (⅟2 : k) * skewedDefect br α β * pderiv α (pderiv β b)) -
        (∑ α, ∑ β, C (⅟2 : k) * skewedDefect br α β * pderiv α (pderiv β a)) * b =
      ∑ α, ∑ β, (C (⅟2 : k) * (skewedDefect br α β * pderiv β a * pderiv α b) +
        C (⅟2 : k) * (skewedDefect br α β * pderiv α a * pderiv β b)) := by
    simp only [Finset.mul_sum, Finset.sum_mul, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun α _ => Finset.sum_congr rfl fun β _ => ?_
    rw [← expand α β]
  rw [hsplit]
  simp only [Finset.sum_add_distrib, ← Finset.mul_sum, hswap]
  rw [← add_mul, hC, one_mul]

/-- `π_<` as a `k`-bilinear map. -/
noncomputable def skewedBracketBilin (br : σ → σ → MvPolynomial σ k) :
    MvPolynomial σ k →ₗ[k] MvPolynomial σ k →ₗ[k] MvPolynomial σ k :=
  ∑ α, ∑ β, if β < α then
    ((LinearMap.mul k (MvPolynomial σ k)).comp (pderiv α).toLinearMap).compl₂
      ((LinearMap.mulRight k (br α β)).comp (pderiv β).toLinearMap)
  else 0

/-- The KKS bracket `{ , }` as a `k`-bilinear map. -/
noncomputable def kksBracketBilin (br : σ → σ → MvPolynomial σ k) :
    MvPolynomial σ k →ₗ[k] MvPolynomial σ k →ₗ[k] MvPolynomial σ k :=
  ∑ α, ∑ β,
    ((LinearMap.mul k (MvPolynomial σ k)).comp (pderiv α).toLinearMap).compl₂
      ((LinearMap.mulRight k (br α β)).comp (pderiv β).toLinearMap)

theorem skewedBracketBilin_apply (br : σ → σ → MvPolynomial σ k) (a b : MvPolynomial σ k) :
    skewedBracketBilin br a b = skewedBracket br a b := by
  simp only [skewedBracketBilin, skewedBracket, LinearMap.coeFn_sum, Finset.sum_apply]
  refine Finset.sum_congr rfl fun α _ => Finset.sum_congr rfl fun β _ => ?_
  split_ifs <;> simp [mul_assoc]

theorem kksBracketBilin_apply (br : σ → σ → MvPolynomial σ k) (a b : MvPolynomial σ k) :
    kksBracketBilin br a b = kksBracket br a b := by
  simp [kksBracketBilin, kksBracket, LinearMap.coeFn_sum, Finset.sum_apply, mul_assoc]

end PoissonAlgebra
