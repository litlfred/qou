import QOU.Observations.QuotientAtomTermCount
import QOU.Observations.NucleusGeneratorSupport

/-!
# Two open statements on Gröbner–Shirshov normal forms

Nothing here proves either statement. They are written as propositions, so that the two conjecture
blocks have an exact formal counterpart.

* `QuotientAtomTermCount` (`conj:shell-closure-nf-term-count`): over `ℤ[q, q⁻¹]` the quotient atom
  with `Z ≥ 1` electrons has exactly `(⌈Z/2⌉ + 1)!` terms. Proved: the count is at most that
  (`quotientAtom_termCount_le`), and it is that at `Z = 5` and `Z = 6`
  (`QuotientAtom.termCount_five_six_laurent`).
* `NucleusPrefixClosedSupport` (`conj:optimal-normal-form-valley-coefficients`): over `ℚ[q, q⁻¹]` the
  normal form of the nucleus has a prefix-closed support with the empty word and every generator,
  for `N ≥ Z - 1` and `A ≥ 2`, apart from `(Z, N) = (1, 2)` and `(2, 3)`. Proved: the whole
  statement for `Z = 0` (`NeutronSupport.neutron_normal_form_support`), and that the empty word and
  the generators occur for `Z = 1` with `N` odd (`NucleusSupport.one_proton_support`).
-/

set_option autoImplicit false

namespace QOU.Molecular.NormalFormConjectures

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeGS QOU.Molecular.HeckeNormalForm
open QOU.Molecular.QuotientAtom LaurentPolynomial

/-- The quotient atom with `Z` electrons, with nucleus–electron crossing `(σ₀⁻¹)^Z`. -/
noncomputable def quotientAtom {K : Type*} [CommRing K] (q qi : K) (Z : ℕ) : Hecke K q qi Z :=
  atom (gen q qi Z) ((gen q qi Z 0 - (q - qi) • 1) ^ Z) Z

/-- **Open.** The quotient atom with `Z` electrons has exactly `(⌈Z/2⌉ + 1)!` terms. -/
def QuotientAtomTermCount : Prop :=
  ∀ Z : ℕ, 1 ≤ Z →
    termCount (T 1 : ℤ[T;T⁻¹]) (T (-1)) (quotientAtom (T 1) (T (-1)) Z) = ((Z + 1) / 2 + 1).factorial

/-- The power of the inverse crossing is a linear expression in `σ₀`. -/
theorem exists_crossing {K : Type*} [CommRing K] (q qi : K) {Z : ℕ} (hZ : 1 ≤ Z) (n : ℕ) :
    ∃ c d : K, (gen q qi Z 0 - (q - qi) • 1) ^ n = crossing q qi Z c d := by
  induction n with
  | zero => exact ⟨0, 1, by simp [crossing]⟩
  | succ n ih =>
      obtain ⟨c, d, h⟩ := ih
      refine ⟨d, c * (q * qi) - d * (q - qi), ?_⟩
      have hs := σ_quadratic K q qi Z ⟨0, hZ⟩
      rw [pow_succ, h, crossing, crossing, gen_of_lt q qi hZ, add_mul, mul_sub, mul_sub,
        smul_mul_assoc, hs]
      simp only [smul_mul_assoc, mul_smul_comm, mul_one, one_mul, smul_smul, smul_add]
      module

/-- **The upper bound**, for every `Z ≥ 1` and over every commutative ring. -/
theorem quotientAtom_termCount_le {K : Type*} [CommRing K] (q qi : K) {Z : ℕ} (hZ : 1 ≤ Z) :
    termCount q qi (quotientAtom q qi Z) ≤ ((Z + 1) / 2 + 1).factorial := by
  obtain ⟨c, d, h⟩ := exists_crossing q qi hZ Z
  rw [quotientAtom, h]
  clear h
  obtain ⟨m, rfl | rfl⟩ : ∃ m, Z = 2 * m + 1 ∨ Z = 2 * m + 2 := ⟨(Z - 1) / 2, by omega⟩
  · rw [show (2 * m + 1 + 1) / 2 + 1 = m + 2 by omega]
    exact (termCount_atom_le q qi m c d).1
  · rw [show (2 * m + 2 + 1) / 2 + 1 = m + 2 by omega]
    exact (termCount_atom_le q qi m c d).2

/-- The statement holds at five and at six electrons. -/
theorem quotientAtom_termCount_five_six :
    (∀ Z : ℕ, Z = 5 ∨ Z = 6 →
      termCount (T 1 : ℤ[T;T⁻¹]) (T (-1)) (quotientAtom (T 1) (T (-1)) Z)
        = ((Z + 1) / 2 + 1).factorial) := by
  rintro Z (rfl | rfl)
  · exact termCount_five_six_laurent.1
  · exact termCount_five_six_laurent.2

/-- The support of a family of coefficients is prefix-closed: if a normal word with one more letter
occurs, so does the word without it. -/
def PrefixClosed {K : Type*} [CommRing K] {m : ℕ} (c : NormalWord m → K) : Prop :=
  ∀ (u w : NormalWord m) (j : Fin m), w.1 = u.1 ++ [j] → c w ≠ 0 → c u ≠ 0

/-- **Open.** The nucleus with `Z` protons and `N` neutrons, `A = Z + N = m + 1`. -/
def NucleusPrefixClosedSupport : Prop :=
  ∀ Z N m : ℕ, Z + N = m + 1 → 1 ≤ m → Z ≤ N + 1 → (Z, N) ≠ (1, 2) → (Z, N) ≠ (2, 3) →
    let c := normalForm (T 1 : ℚ[T;T⁻¹]) (T (-1)) (NucleusSupport.nucleus (T 1) (T (-1)) Z m)
    PrefixClosed c ∧ c (emptyWord m) ≠ 0 ∧ ∀ i, c (letter i) ≠ 0

end QOU.Molecular.NormalFormConjectures
