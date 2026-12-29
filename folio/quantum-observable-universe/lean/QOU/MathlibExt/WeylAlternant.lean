/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Data.Fintype.Perm
import Mathlib.Order.Fin.Basic
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# Orthogonality of alternants: Weyl integration for `U(n)`, algebraically

Tier A (`MathlibExt`) staging file; no `QOU.*` import, no physical input, generic over a
commutative ring `R` and every rank `n`.

The character ring of the maximal torus of `U(n)` is the Laurent ring
`R[x₁^{±1}, …, xₙ^{±1}] = AddMonoidAlgebra R (Fin n → ℤ)`.  The Weyl group `Sₙ` permutes the
exponents.  For an exponent vector `α` the *alternant* is
`a_α = ∑_{σ ∈ Sₙ} sgn σ · x^{α ∘ σ⁻¹}`, and its *conjugate* `ā_α` uses the exponents `-(α ∘ σ⁻¹)`
(the inverse torus element, i.e. complex conjugation on the unit torus).

Main result (`ct_alt_mul_altConj`): for strictly decreasing `α, β`,
`CT[a_α · ā_β] = n! · δ_{αβ}`.

This is the combinatorial core of Weyl integration for `U(n)`.  The Weyl integration formula
reads `∫_{U(n)} f = (1/n!) · CT[f · a_δ · ā_δ]` with `δ = (n-1, …, 1, 0)`, and the Weyl character
formula `s_λ · a_δ = a_{λ+δ}`; with those two classical inputs the theorem is the orthonormality
`∫ s_λ s̄_μ = δ_{λμ}` (`ct_orthonormal_of_weyl`, which takes the character formula as a hypothesis
on the two functions, and states the result multiplied by `n!` so that no division appears).
No analysis enters: the integral is a constant term.
-/

set_option autoImplicit false
namespace Alternant
open Finset Equiv

variable (R : Type*) [CommRing R] (n : ℕ)

/-- Laurent polynomials in `n` torus variables. -/
abbrev Lau := AddMonoidAlgebra R (Fin n → ℤ)

variable {n}

/-- The monomial `x^α`. -/
noncomputable def mono (α : Fin n → ℤ) : Lau R n := AddMonoidAlgebra.single α 1

/-- Constant term. -/
noncomputable def ct (f : Lau R n) : R := f.coeff 0

/-- Alternant `a_α = ∑ sgn σ · x^{α ∘ σ⁻¹}`. -/
noncomputable def alt (α : Fin n → ℤ) : Lau R n :=
  ∑ σ : Perm (Fin n), ((Perm.sign σ : ℤ) : R) • mono R (α ∘ σ.symm)

/-- Conjugate alternant: the alternant evaluated at the inverse torus element. -/
noncomputable def altConj (α : Fin n → ℤ) : Lau R n :=
  ∑ σ : Perm (Fin n), ((Perm.sign σ : ℤ) : R) • mono R (-(α ∘ σ.symm))

variable {R}

/-- A strictly monotone permutation of `Fin n` is the identity. -/
theorem perm_eq_one_of_strictMono (π : Perm (Fin n)) (h : StrictMono π) : π = 1 := by
  have e : StrictMono.orderIsoOfSurjective π h π.surjective = OrderIso.refl _ :=
    Subsingleton.elim _ _
  ext i
  have := congrArg (fun f : Fin n ≃o Fin n => f i) e
  simp at this
  simp [this]

/-- Uniqueness of the dominant representative: if two strictly decreasing exponent vectors are
related by permutations, the vectors and the permutations agree. -/
theorem eq_of_comp_eq {α β : Fin n → ℤ} (hα : StrictAnti α) (hβ : StrictAnti β)
    (σ τ : Perm (Fin n)) (h : α ∘ σ.symm = β ∘ τ.symm) : α = β ∧ σ = τ := by
  -- `α = β ∘ π` with `π = τ⁻¹ σ`
  have hαβ : α = β ∘ (τ.symm * σ) := by
    funext i
    have := congrFun h (σ i)
    simp only [Function.comp_apply, Equiv.symm_apply_apply] at this
    simpa [Perm.mul_apply] using this
  have hmono : StrictMono (τ.symm * σ) := by
    intro i j hij
    have h1 : α j < α i := hα hij
    rw [hαβ] at h1
    exact hβ.lt_iff_gt.mp h1
  have hπ := perm_eq_one_of_strictMono _ hmono
  refine ⟨by rw [hαβ, hπ]; rfl, ?_⟩
  have := congrArg (τ * ·) hπ
  simpa [← mul_assoc, Equiv.Perm.mul_symm] using this

theorem ct_mono_mul_mono (a b : Fin n → ℤ) :
    ct R (mono R a * mono R (-b)) = if a = b then 1 else 0 := by
  simp only [ct, mono, AddMonoidAlgebra.single_mul_single, mul_one]
  rw [AddMonoidAlgebra.coeff_single, Finsupp.single_apply]
  by_cases h : a = b
  · subst h; simp
  · have : a + -b ≠ 0 := fun h' => h (by simpa [add_neg_eq_zero] using h')
    simp [this, h]

/-- **Orthogonality of alternants.**  For strictly decreasing exponent vectors `α, β`,
`CT[a_α · ā_β] = n! · δ_{αβ}`. -/
theorem ct_alt_mul_altConj {α β : Fin n → ℤ} (hα : StrictAnti α) (hβ : StrictAnti β) :
    ct R (alt R α * altConj R β) = if α = β then (n.factorial : R) else 0 := by
  have hct : ∀ (s : Finset (Perm (Fin n))) (g : Perm (Fin n) → Lau R n),
      ct R (∑ x ∈ s, g x) = ∑ x ∈ s, ct R (g x) := by
    intro s g; simp only [ct, AddMonoidAlgebra.coeff_sum]; exact Finsupp.finset_sum_apply _ _ _
  have hsm : ∀ (r : R) (f : Lau R n), ct R (r • f) = r * ct R f := by
    intro r f; simp [ct]
  rw [alt, altConj, Finset.sum_mul_sum, hct]
  simp_rw [hct, smul_mul_smul_comm, hsm, ct_mono_mul_mono]
  split_ifs with hab
  · subst hab
    have : ∀ σ τ : Perm (Fin n),
        (((Perm.sign σ : ℤ) : R) * ((Perm.sign τ : ℤ) : R)) *
            (if α ∘ σ.symm = α ∘ τ.symm then (1 : R) else 0) =
          if σ = τ then 1 else 0 := by
      intro σ τ
      by_cases hst : σ = τ
      · subst hst
        simp only [if_true, mul_one]
        rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]; simp
      · have : ¬ α ∘ σ.symm = α ∘ τ.symm := fun h => hst (eq_of_comp_eq hα hα σ τ h).2
        simp [this, hst]
    simp_rw [this]
    simp [Fintype.card_perm]
  · refine Finset.sum_eq_zero fun σ _ => Finset.sum_eq_zero fun τ _ => ?_
    have : ¬ α ∘ σ.symm = β ∘ τ.symm := fun h => hab (eq_of_comp_eq hα hβ σ τ h).1
    simp [this]

/-- **Orthonormality of characters under Weyl integration, from the character formula.**
If `f · a_δ = a_{λ+δ}` and `ḡ · ā_δ = ā_{μ+δ}` (the Weyl character formula for `f = s_λ`,
`g = s_μ`, with `ḡ` the conjugate), then `CT[f ḡ · a_δ ā_δ] = n! · δ_{λμ}`, i.e.
`∫_{U(n)} s_λ s̄_μ = δ_{λμ}`.  The character formula enters as a hypothesis. -/
theorem ct_orthonormal_of_weyl {δ l m : Fin n → ℤ} (hl : StrictAnti l) (hm : StrictAnti m)
    (f gbar : Lau R n) (hf : f * alt R δ = alt R l) (hg : gbar * altConj R δ = altConj R m) :
    ct R ((f * gbar) * (alt R δ * altConj R δ)) = if l = m then (n.factorial : R) else 0 := by
  have : (f * gbar) * (alt R δ * altConj R δ) = (f * alt R δ) * (gbar * altConj R δ) := mul_mul_mul_comm _ _ _ _
  rw [this, hf, hg, ct_alt_mul_altConj hl hm]

/-- **Molien–Weyl multiplicity extraction.**  Let `χ` be a character whose numerator decomposes
into alternants, `χ · a_δ = ∑_{ℓ ∈ S} m_ℓ · a_ℓ` over a finite set `S` of strictly decreasing
exponent vectors (for a genuine character this is the decomposition into irreducibles,
`ℓ = λ + δ`).  Then `CT[χ · a_δ ā_δ] = n! · m_δ`: `n!` times the multiplicity of the trivial
representation, i.e. `∫_{U(n)} χ` counts invariants.  The decomposition enters as a hypothesis. -/
theorem ct_multiplicity {δ : Fin n → ℤ} (hδ : StrictAnti δ) (S : Finset (Fin n → ℤ))
    (hS : ∀ l ∈ S, StrictAnti l) (m : (Fin n → ℤ) → R) (χ : Lau R n)
    (hχ : χ * alt R δ = ∑ l ∈ S, m l • alt R l) :
    ct R (χ * (alt R δ * altConj R δ)) = (n.factorial : R) * (if δ ∈ S then m δ else 0) := by
  rw [← mul_assoc, hχ, Finset.sum_mul]
  have hct : ct R (∑ l ∈ S, m l • alt R l * altConj R δ) =
      ∑ l ∈ S, m l * ct R (alt R l * altConj R δ) := by
    simp only [ct]
    rw [AddMonoidAlgebra.coeff_sum, Finsupp.finset_sum_apply]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [smul_mul_assoc]; rfl
  rw [hct]
  rw [Finset.sum_congr rfl fun l hl => by rw [ct_alt_mul_altConj (hS l hl) hδ]]
  simp only [mul_ite, mul_zero]
  rw [Finset.sum_ite_eq']
  split_ifs <;> simp [mul_comm]

/-! ### Molien–Weyl count in weight-list form, with no character formula

For a Weyl-invariant `χ` (coefficients constant on `Sₙ`-orbits of exponents), the Weyl integral
`(1/n!)·CT[χ · a_δ ā_δ]` equals the signed sum `∑_τ sgn τ · χ(δ - δ∘τ⁻¹)` of `n!` weight
multiplicities.  For `n = 3`, `δ = (2,1,0)` the six shifts `δ - δ∘τ⁻¹` are `0`, the two simple
roots, `2α₁+α₂`, `α₁+2α₂` and `2α₁+2α₂`: the six-term functional `haar3` of `WeylSU3.lean`. -/

theorem coeff_mul_alt (g : Lau R n) (δ β : Fin n → ℤ) :
    (g * alt R δ).coeff β =
      ∑ τ : Perm (Fin n), ((Perm.sign τ : ℤ) : R) * g.coeff (β - δ ∘ τ.symm) := by
  rw [alt, Finset.mul_sum, AddMonoidAlgebra.coeff_sum, Finsupp.finset_sum_apply]
  refine Finset.sum_congr rfl fun τ _ => ?_
  rw [mul_smul_comm, AddMonoidAlgebra.coeff_smul, Finsupp.smul_apply, mono, AddMonoidAlgebra.coeff_mul_single_apply, mul_one,
    smul_eq_mul, sub_eq_add_neg]

theorem ct_mul_altConj (g : Lau R n) (δ : Fin n → ℤ) :
    ct R (g * altConj R δ) = ∑ τ : Perm (Fin n), ((Perm.sign τ : ℤ) : R) * g.coeff (δ ∘ τ.symm) := by
  rw [ct, altConj, Finset.mul_sum, AddMonoidAlgebra.coeff_sum, Finsupp.finset_sum_apply]
  refine Finset.sum_congr rfl fun τ _ => ?_
  rw [mul_smul_comm, AddMonoidAlgebra.coeff_smul, Finsupp.smul_apply, mono, AddMonoidAlgebra.coeff_mul_single_apply, mul_one,
    smul_eq_mul, zero_add, neg_neg]

/-- `χ` is Weyl-invariant: its coefficients are constant on `Sₙ`-orbits of exponents. -/
def WeylInvariant (χ : Lau R n) : Prop :=
  ∀ (σ : Perm (Fin n)) (β : Fin n → ℤ), χ.coeff (β ∘ σ) = χ.coeff β

theorem sign_cast_mul_self (σ : Perm (Fin n)) :
    ((Perm.sign σ : ℤ) : R) * ((Perm.sign σ : ℤ) : R) = 1 := by
  rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]; simp

/-- For Weyl-invariant `χ`, the numerator `χ · a_δ` is alternating. -/
theorem coeff_mul_alt_comp (χ : Lau R n) (hχ : WeylInvariant χ) (δ β : Fin n → ℤ)
    (σ : Perm (Fin n)) :
    (χ * alt R δ).coeff (β ∘ σ.symm) = ((Perm.sign σ : ℤ) : R) * (χ * alt R δ).coeff β := by
  rw [coeff_mul_alt, coeff_mul_alt, Finset.mul_sum]
  -- reindex `τ = σ * ρ`
  rw [← Equiv.sum_comp (Equiv.mulLeft σ)]
  refine Finset.sum_congr rfl fun ρ _ => ?_
  have hw : β ∘ σ.symm - δ ∘ (Equiv.mulLeft σ ρ).symm = (β - δ ∘ ρ.symm) ∘ σ.symm := by
    funext i; rfl
  rw [hw, hχ σ.symm]
  simp only [Equiv.coe_mulLeft, Perm.sign_mul, Units.val_mul, Int.cast_mul]
  exact mul_assoc _ _ _

/-- **Molien–Weyl count, weight-list form.**  For Weyl-invariant `χ`,
`CT[χ · a_δ ā_δ] = n! · ∑_τ sgn τ · χ(δ - δ∘τ⁻¹)`.  No character formula and no decomposition
is assumed. -/
theorem ct_weyl_eq_signed_sum (χ : Lau R n) (hχ : WeylInvariant χ) (δ : Fin n → ℤ) :
    ct R (χ * (alt R δ * altConj R δ)) =
      (n.factorial : R) * ∑ τ : Perm (Fin n), ((Perm.sign τ : ℤ) : R) * χ.coeff (δ - δ ∘ τ.symm) := by
  rw [← mul_assoc, ct_mul_altConj]
  have h : ∀ τ : Perm (Fin n), ((Perm.sign τ : ℤ) : R) * (χ * alt R δ).coeff (δ ∘ τ.symm) =
      (χ * alt R δ).coeff δ := by
    intro τ
    rw [coeff_mul_alt_comp χ hχ, ← mul_assoc, sign_cast_mul_self, one_mul]
  simp_rw [h]
  rw [Finset.sum_const, Finset.card_univ, Fintype.card_perm, nsmul_eq_mul, coeff_mul_alt,
    Fintype.card_fin]

/-! ### Restriction to `SU(n)`

An `SU(n)` invariant is a `U(n)` invariant up to a power of the determinant, so the `SU(n)`
integral of a Laurent polynomial reads its coefficients on the diagonal `c · (1, …, 1)`, not
only at `0`. The next theorem gives each such coefficient of `χ · a_δ · ā_δ` as the same
signed sum, shifted by the diagonal weight. -/

/-- The diagonal weight `c · (1, …, 1)`, the exponent of `det^c`. -/
def diag (c : ℤ) : Fin n → ℤ := fun _ => c

lemma ct_mono_neg_mul (w : Fin n → ℤ) (f : Lau R n) : ct R (mono R (-w) * f) = f.coeff w := by
  unfold ct mono
  rw [AddMonoidAlgebra.coeff_single_mul_apply, neg_neg, add_zero, one_mul]

lemma weylInvariant_mono_diag_mul (χ : Lau R n) (hχ : WeylInvariant χ) (c : ℤ) :
    WeylInvariant (mono R (-diag c) * χ) := by
  intro σ β
  unfold mono
  rw [AddMonoidAlgebra.coeff_single_mul_apply, AddMonoidAlgebra.coeff_single_mul_apply, neg_neg]
  have : diag c + β ∘ σ = (diag c + β) ∘ σ := by
    funext k
    rfl
  rw [this, hχ]

/-- **Weyl integration for `SU(n)`, weight-list form.** For a Weyl-invariant `χ`, the
coefficient of `χ · a_δ · ā_δ` at the diagonal weight `c · (1, …, 1)` is
`n! · ∑_τ sgn τ · χ(δ - δ ∘ τ⁻¹ + c · (1, …, 1))`. Summing over `c` gives the `SU(n)`
integral; `c = 0` is `ct_weyl_eq_signed_sum`. -/
theorem coeff_diag_weyl_eq_signed_sum (χ : Lau R n) (hχ : WeylInvariant χ) (δ : Fin n → ℤ)
    (c : ℤ) :
    (χ * (alt R δ * altConj R δ)).coeff (diag c) =
      (n.factorial : R) *
        ∑ τ : Perm (Fin n), ((Perm.sign τ : ℤ) : R) * χ.coeff (δ - δ ∘ τ.symm + diag c) := by
  rw [← ct_mono_neg_mul, ← mul_assoc,
    ct_weyl_eq_signed_sum _ (weylInvariant_mono_diag_mul χ hχ c)]
  congr 1
  refine Finset.sum_congr rfl fun τ _ => ?_
  unfold mono
  rw [AddMonoidAlgebra.coeff_single_mul_apply, neg_neg, one_mul, add_comm]

end Alternant
