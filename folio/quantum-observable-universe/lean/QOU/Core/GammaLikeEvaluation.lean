import QOU.Core.GammaMonomialReduction
import Mathlib.Algebra.Algebra.Rat

/-!
# Evaluating Γ-monomials at an abstract Γ-like pair

The algebraic part of the Rohrlich–Lang cases in `QOU.Transcendental.Zeta.GammaKnownCases`.
A `GammaLike` is a pair `(γ, s)` of complex numbers, `γ : ℚ → ℂ` standing for `a ↦ Γ(a)` and `s`
for `π^{1/2}`, whose standard-relation monomials take algebraic nonzero values. Evaluation of a
monomial, its additivity on admissible monomials, the subgroup of good relations, the reduction
to one value and the denominator-`N` form of Rohrlich–Lang are stated for an arbitrary
`GammaLike`. No value of `Γ`, `π` or any archimedean function is named here; the one archimedean
step is the transcendental module's proof that `(Γ, π^{1/2})` is a `GammaLike`.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.GammaStandard

open GammaRational

noncomputable section

/-- Value `s^b ∏ γ(a)^{m_a}` of the monomial `(m, b)`. -/
def monoEval (γ : ℚ → ℂ) (s : ℂ) (v : GammaMonomial) : ℂ :=
  s ^ v.2 * v.1.prod (fun a k => γ a ^ k)

/-- An abstract Γ-like pair: nonvanishing, and every standard-relation generator has an
algebraic nonzero value. -/
structure GammaLike where
  γ : ℚ → ℂ
  s : ℂ
  s_ne : s ≠ 0
  γ_ne : ∀ a, Admissible a → γ a ≠ 0
  translation : ∀ a, Admissible a →
    IsAlgebraic ℚ (monoEval γ s (translationRel a)) ∧ monoEval γ s (translationRel a) ≠ 0
  reflection : ∀ a : ℚ, (∀ z : ℤ, a ≠ z) →
    IsAlgebraic ℚ (monoEval γ s (reflectionRel a)) ∧ monoEval γ s (reflectionRel a) ≠ 0
  integer : ∀ n : ℕ,
    IsAlgebraic ℚ (monoEval γ s (integerRel n)) ∧ monoEval γ s (integerRel n) ≠ 0
  multiplication_sixth :
    IsAlgebraic ℚ (monoEval γ s (multiplicationRel 2 (1 / 6))) ∧
      monoEval γ s (multiplicationRel 2 (1 / 6)) ≠ 0

variable (L : GammaLike)

theorem monoEval_zero (γ : ℚ → ℂ) (s : ℂ) : monoEval γ s 0 = 1 := by
  simp [monoEval]

theorem monoEval_neg (γ : ℚ → ℂ) (s : ℂ) (v : GammaMonomial) :
    monoEval γ s (-v) = (monoEval γ s v)⁻¹ := by
  simp only [monoEval, Prod.fst_neg, Prod.snd_neg]
  rw [Finsupp.prod_neg_index (by simp), zpow_neg, mul_inv]
  congr 1
  simp only [Finsupp.prod, zpow_neg, Finset.prod_inv_distrib]

theorem monoEval_add {γ : ℚ → ℂ} {s : ℂ} (hs : s ≠ 0) (hγ : ∀ a, Admissible a → γ a ≠ 0)
    {v w : GammaMonomial} (hv : IsAdmissible v) (hw : IsAdmissible w) :
    monoEval γ s (v + w) = monoEval γ s v * monoEval γ s w := by
  simp only [monoEval, Prod.fst_add, Prod.snd_add]
  rw [Finsupp.prod_add_index]
  · rw [zpow_add₀ hs]; ring
  · intro a _; simp
  · intro a ha b₁ b₂
    have hG : γ a ≠ 0 := by
      rcases Finset.mem_union.mp ha with h | h
      · exact hγ a (hv a h)
      · exact hγ a (hw a h)
    exact zpow_add₀ hG _ _

theorem monoEval_gammaBasis (γ : ℚ → ℂ) (s : ℂ) (c : ℚ) : monoEval γ s (gammaBasis c) = γ c := by
  simp [monoEval, gammaBasis]

theorem monoEval_sqrtPiBasis (γ : ℚ → ℂ) (s : ℂ) : monoEval γ s sqrtPiBasis = s := by
  simp [monoEval, sqrtPiBasis]

theorem GammaLike.eval_add {v w : GammaMonomial} (hv : IsAdmissible v) (hw : IsAdmissible w) :
    monoEval L.γ L.s (v + w) = monoEval L.γ L.s v * monoEval L.γ L.s w :=
  monoEval_add L.s_ne L.γ_ne hv hw

theorem GammaLike.eval_gammaBasis (c : ℚ) : monoEval L.γ L.s (gammaBasis c) = L.γ c := by
  simp [monoEval, gammaBasis]

theorem GammaLike.eval_sqrtPiBasis : monoEval L.γ L.s sqrtPiBasis = L.s := by
  simp [monoEval, sqrtPiBasis]

/-- The standard relations that are admissible and evaluate to a nonzero algebraic number. -/
def goodRel : AddSubgroup GammaMonomial where
  carrier := {r | r ∈ standardRelations ∧ IsAdmissible r ∧
    IsAlgebraic ℚ (monoEval L.γ L.s r) ∧ monoEval L.γ L.s r ≠ 0}
  zero_mem' := ⟨standardRelations.zero_mem, isAdmissible_zero, by
    rw [monoEval_zero]; exact isAlgebraic_one, by rw [monoEval_zero]; simp⟩
  add_mem' := by
    rintro r s ⟨hr, hra, hral, hr0⟩ ⟨hs, hsa, hsal, hs0⟩
    refine ⟨standardRelations.add_mem hr hs, IsAdmissible.add hra hsa, ?_, ?_⟩
    · rw [L.eval_add hra hsa]; exact hral.mul hsal
    · rw [L.eval_add hra hsa]; exact mul_ne_zero hr0 hs0
  neg_mem' := by
    rintro r ⟨hr, hra, hral, hr0⟩
    refine ⟨standardRelations.neg_mem hr, IsAdmissible.neg hra, ?_, ?_⟩
    · rw [monoEval_neg]; exact hral.inv
    · rw [monoEval_neg]; exact inv_ne_zero hr0

theorem standardMem_goodRel : StandardMem (goodRel L) where
  translation a ha := by
    have ha1 : Admissible (a + 1) := fun n h => ha (n + 1) (by push_cast; linarith)
    refine ⟨AddSubgroup.subset_closure (StandardGen.translation a ha), ?_,
      (L.translation a ha).1, (L.translation a ha).2⟩
    rw [translationRel_eq]
    exact admissibleMonomials.sub_mem (isAdmissible_gammaBasis ha1) (isAdmissible_gammaBasis ha)
  reflection a ha := by
    have h0 := admissible_of_not_int a ha
    have h1 := admissible_of_not_int (1 - a) (fun z hz => ha (1 - z) (by push_cast; linarith))
    refine ⟨AddSubgroup.subset_closure (StandardGen.reflection a h0 h1), ?_,
      (L.reflection a ha).1, (L.reflection a ha).2⟩
    rw [reflectionRel_eq]
    exact admissibleMonomials.sub_mem
      (admissibleMonomials.add_mem (isAdmissible_gammaBasis h0) (isAdmissible_gammaBasis h1))
      (admissibleMonomials.zsmul_mem isAdmissible_sqrtPiBasis 2)
  integer n := by
    refine ⟨AddSubgroup.subset_closure (StandardGen.integer n), ?_,
      (L.integer n).1, (L.integer n).2⟩
    exact isAdmissible_gammaBasis (admissible_natCast_add_one n)
  multiplication_sixth := by
    refine ⟨AddSubgroup.subset_closure (StandardGen.multiplication 2 (by norm_num) (1 / 6)
      (admissible_of_pos (by norm_num)) (fun k _ => admissible_of_pos (by positivity))), ?_,
      L.multiplication_sixth.1, L.multiplication_sixth.2⟩
    rw [multiplicationRel_two_one_sixth]
    exact admissibleMonomials.sub_mem (admissibleMonomials.sub_mem
      (admissibleMonomials.add_mem
        (isAdmissible_gammaBasis (admissible_of_pos (by norm_num)))
        (isAdmissible_gammaBasis (admissible_of_pos (by norm_num))))
      (isAdmissible_gammaBasis (admissible_of_pos (by norm_num)))) isAdmissible_sqrtPiBasis

/-- **Reduction theorem.** If every `γ(a)` in the support reduces to `γ(g)` and `s`, and the only
algebraic monomial `γ(g)^X s^Y` is trivial, then an algebraic admissible monomial lies in the
saturation of the standard relations (with multiplier `2`). -/
theorem mem_saturation_of_reducibleTo {g : ℚ} (hg : Admissible g)
    (hind : ∀ X Y : ℤ, IsAlgebraic ℚ (L.γ g ^ X * L.s ^ Y) → X = 0 ∧ Y = 0)
    {v : GammaMonomial} (hv : IsAdmissible v) (hred : v ∈ reducibleTo (goodRel L) g)
    (halg : IsAlgebraic ℚ (monoEval L.γ L.s v)) : v ∈ saturation := by
  obtain ⟨x, y, hD⟩ := hred
  obtain ⟨hDstd, hDadm, hDalg, hD0⟩ := hD
  set T : GammaMonomial := x • gammaBasis g + y • sqrtPiBasis with hTdef
  have hT : T = (Finsupp.single g x, y) := by
    ext a <;> simp [hTdef, gammaBasis, sqrtPiBasis]
  have hTadm : IsAdmissible T := by
    rw [hT]; intro a ha
    have : a = g := by simpa using Finsupp.support_single_subset ha
    exact this ▸ hg
  have hTval : monoEval L.γ L.s T = L.γ g ^ x * L.s ^ y := by
    rw [hT]; simp [monoEval, Finsupp.prod_single_index, mul_comm]
  have hsplit : (2 : ℤ) • v = ((2 : ℤ) • v - T) + T := by abel
  have hval : monoEval L.γ L.s v * monoEval L.γ L.s v =
      monoEval L.γ L.s ((2 : ℤ) • v - T) * monoEval L.γ L.s T := by
    rw [← L.eval_add hDadm hTadm, ← hsplit, two_zsmul, L.eval_add hv hv]
  have hTalg : IsAlgebraic ℚ (monoEval L.γ L.s T) := by
    have : monoEval L.γ L.s T = monoEval L.γ L.s v * monoEval L.γ L.s v *
        (monoEval L.γ L.s ((2 : ℤ) • v - T))⁻¹ := by
      exact (eq_mul_inv_iff_mul_eq₀ hD0).mpr (by rw [hval]; ring)
    rw [this]; exact (halg.mul halg).mul hDalg.inv
  rw [hTval] at hTalg
  obtain ⟨rfl, rfl⟩ := hind x y hTalg
  refine ⟨2, by norm_num, ?_⟩
  have : T = 0 := by rw [hTdef]; simp
  rw [this, sub_zero, two_zsmul] at hDstd
  rwa [two_nsmul]

/-- `u^X s^Y` algebraic forces `X = Y = 0` once `s²` and `u` are algebraically independent. -/
theorem eq_zero_of_isAlgebraic_zpow_sq {s u : ℂ} (h : AlgebraicIndependent ℚ ![s ^ 2, u])
    (X Y : ℤ) (halg : IsAlgebraic ℚ (u ^ X * s ^ Y)) : X = 0 ∧ Y = 0 := by
  have hs : s ≠ 0 := by
    intro h0; apply h.transcendental 0; simp [h0]; exact isAlgebraic_zero
  have hu : u ≠ 0 := by
    intro h0; apply h.transcendental 1; simp [h0]; exact isAlgebraic_zero
  have h2 : IsAlgebraic ℚ ((s ^ 2) ^ Y * u ^ (2 * X)) := by
    have hsq := halg.mul halg
    convert hsq using 1
    have e1 : (s ^ 2) ^ Y = s ^ Y * s ^ Y := by
      rw [← sq, ← zpow_natCast s 2, ← zpow_mul, ← zpow_natCast (s ^ Y) 2, ← zpow_mul, mul_comm]
    have e2 : u ^ (2 * X) = u ^ X * u ^ X := by rw [two_mul, zpow_add₀ hu]
    rw [e1, e2]; ring
  obtain ⟨hY, hX⟩ := eq_zero_of_isAlgebraic_zpow_mul_zpow h h2
  exact ⟨by omega, hY⟩

/-- **Rohrlich–Lang for denominator `N`** at `L`. -/
def RLDenominator (N : ℕ) : Prop :=
  ∀ v : GammaMonomial, IsAdmissible v → (∀ a ∈ v.1.support, ∃ z : ℤ, a * N = z) →
    IsAlgebraic ℚ (monoEval L.γ L.s v) → v ∈ saturation

variable {L}

theorem RLDenominator.of_dvd {N M : ℕ} (hNM : N ∣ M) (h : RLDenominator L M) :
    RLDenominator L N := by
  obtain ⟨c, rfl⟩ := hNM
  intro v hv hS halg
  refine h v hv (fun a ha => ?_) halg
  obtain ⟨z, hz⟩ := hS a ha
  exact ⟨z * c, by push_cast; rw [← hz]; ring⟩

/-- The reduction step: `RLDenominator L N` from a single `γ(g)` independent of `s²` to which
all `γ(k/N)`, `1 ≤ k ≤ N`, reduce. -/
theorem rlDenominator_of_reduction {g : ℚ} (hg : 0 < g) {N : ℕ} (hN : 0 < N)
    (hind : AlgebraicIndependent ℚ ![L.s ^ 2, L.γ g])
    (hunit : ∀ k : ℤ, 0 < k → k ≤ N → gammaBasis (k / N) ∈ reducibleTo (goodRel L) g) :
    RLDenominator L N := by
  intro v hv hS halg
  refine mem_saturation_of_reducibleTo L (admissible_of_pos hg)
    (fun X Y hXY => eq_zero_of_isAlgebraic_zpow_sq hind X Y hXY) hv ?_ halg
  exact mem_reducibleTo_of_support fun a ha =>
    gammaBasis_mem_reducibleTo_of_unit (standardMem_goodRel L) hN (hv a ha) (hS a ha) hunit

end

end QOU.Transcendental.Zeta.GammaStandard
