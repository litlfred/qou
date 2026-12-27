import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.LinearAlgebra.Dimension.Free
import Mathlib.Algebra.BigOperators.Fin
import MathlibExt.MagicNumbers

/-!
# QOU.ShellCondensation.BringLatticeRanks

Tests the Bring-surface reading of `conj:homological-shell-condensation` /
`conj:magic-numbers-bring`: "a magic number `n` is the rank of an `S₅`-stable
(`τ̂`-stable) sub-lattice of `H₁(𝓑, ℤ)^{k(n)}`".

1. **Isotypic divisibility** (`finrank_dvd_of_isotypic`). If `M` is a
   finite-dimensional semisimple module over a `k`-algebra `R`, isotypic of type
   `S`, then every `R`-submodule `N` has `dim_k S ∣ dim_k N`. Proved from
   Mathlib's `IsIsotypicOfType.linearEquiv_finsupp`.

2. **Character arithmetic for `H₁(Bring, ℚ)`** (`bring_H1_character`). On the
   seven conjugacy classes of `S₅`, the Lefschetz character `2 − #Fix(g)` of
   `H₁` of Bring's curve (signature `(2,4,5)`) has inner product `2` with
   `std ⊗ sgn`, `0` with `std`, and norm `4`; hence `H₁(Bring, ℚ) ≅ 2·(std ⊗ sgn)`,
   isotypic of a 4-dimensional type. The character values are inputs, computed
   exactly in `computations/probes/bring_s5_sublattice_rank_probe.py`; Lean checks
   the arithmetic only.

3. **Consequence for the magic set** (`magic_not_four_dvd`, `four_dvd_ne_saturated`).
   With (1) applied to `R = ℚ[S₅]`, `M = H₁(Bring, ℚ)^k`, `dim S = 4`, the rank of
   an `S₅`-stable sub-lattice (= `dim_ℚ` of its `ℚ`-span) is a multiple of 4.
   The magic numbers `2, 50, 82, 126` are not; and `4` is a multiple of 4 that is
   not magic. So this reading cannot produce the magic set.

-- Ref: [leitner2026] conj:magic-numbers-bring, conj:homological-shell-condensation
-/

namespace QOU.ShellCondensation.BringLatticeRanks

universe u
open Module

/-- **Isotypic divisibility.** Let `k` be a commutative ring, `R` a `k`-algebra, and `M` a
    semisimple `R`-module, finite over `k` and isotypic of type `S`, with `S` free over `k`
    (over a field, every `S` is). Then every `R`-submodule of `M` has `k`-rank divisible by
    the `k`-rank of `S`. -/
theorem finrank_dvd_of_isotypic
    {k R : Type*} {M S : Type u} [CommRing k] [Ring R] [Algebra k R]
    [AddCommGroup M] [Module R M] [Module k M] [IsScalarTower k R M]
    [AddCommGroup S] [Module R S] [Module k S] [IsScalarTower k R S] [Module.Free k S]
    [IsSemisimpleModule R M] [Module.Finite k M]
    (hM : IsIsotypicOfType R M S) (N : Submodule R M) :
    finrank k S ∣ finrank k N := by
  rcases subsingleton_or_nontrivial k with hk | hk
  · rw [Module.finrank_subsingleton]
    exact one_dvd _
  haveI : IsSemisimpleModule R N := IsSemisimpleModule.submodule R M
  have hN : IsIsotypicOfType R N S :=
    isIsotypicOfType_submodule_iff.mpr (fun m _ _ => hM m)
  obtain ⟨ι, ⟨e⟩⟩ := hN.linearEquiv_finsupp
  let e' : N ≃ₗ[k] (ι →₀ S) := e.restrictScalars k
  rcases subsingleton_or_nontrivial S with hS | hS
  · haveI : Subsingleton N := e'.toEquiv.subsingleton
    rw [finrank_zero_of_subsingleton (R := k) (M := N)]
    exact dvd_zero _
  obtain ⟨Q, hQ⟩ := exists_isCompl N
  haveI : Module.Finite k N :=
    Module.Finite.of_surjective ((N.linearProjOfIsCompl Q hQ).restrictScalars k)
      fun x => ⟨x, Submodule.linearProjOfIsCompl_apply_left hQ x⟩
  haveI : Module.Finite k (ι →₀ S) := Module.Finite.equiv e'
  rw [e'.finrank_eq]
  haveI : Finite ι := by
    let b := Finsupp.basis (R := k) fun _ : ι => Module.Free.chooseBasis k S
    haveI : Finite (Σ _ : ι, Module.Free.ChooseBasisIndex k S) := Module.Finite.finite_basis b
    obtain ⟨j₀⟩ := (Module.Free.chooseBasis k S).index_nonempty
    exact Finite.of_surjective (fun x : (Σ _ : ι, Module.Free.ChooseBasisIndex k S) => x.1)
      fun i => ⟨⟨i, j₀⟩, rfl⟩
  haveI : Fintype ι := Fintype.ofFinite ι
  rcases isEmpty_or_nonempty ι with hι | ⟨⟨i₀⟩⟩
  · rw [finrank_zero_of_subsingleton (R := k) (M := ι →₀ S)]
    exact dvd_zero _
  · haveI : Module.Finite k S :=
      Module.Finite.of_surjective (Finsupp.lapply (R := k) (M := S) i₀)
        fun s => ⟨Finsupp.single i₀ s, Finsupp.single_eq_same⟩
    rw [Module.finrank_finsupp]
    exact Dvd.intro_left _ rfl

/-- Specialisation to a type of rank 4 (the `S₅`-type `std ⊗ sgn`). -/
theorem four_dvd_finrank_of_isotypic
    {k R : Type*} {M S : Type u} [CommRing k] [Ring R] [Algebra k R]
    [AddCommGroup M] [Module R M] [Module k M] [IsScalarTower k R M]
    [AddCommGroup S] [Module R S] [Module k S] [IsScalarTower k R S] [Module.Free k S]
    [IsSemisimpleModule R M] [Module.Finite k M]
    (hM : IsIsotypicOfType R M S) (hS : finrank k S = 4) (N : Submodule R M) :
    4 ∣ finrank k N :=
  hS ▸ finrank_dvd_of_isotypic hM N

/-! ### Character data on the classes of `S₅`

Class order: `1, (12), (12)(34), (123), (123)(45), (1234), (12345)`. -/

/-- Conjugacy-class sizes of `S₅`. -/
def classSize : Fin 7 → ℤ := ![1, 10, 15, 20, 20, 30, 24]

/-- `tr(g | H₁(Bring))`: `8` at the identity, `2 − #Fix(g)` otherwise, with
    `#Fix = 6, 2, 0, 0, 2, 4` on the non-trivial classes. -/
def chiH1 : Fin 7 → ℤ := ![8, -4, 0, 2, 2, 0, -2]

/-- Character of the standard representation (permutation character minus 1). -/
def chiStd : Fin 7 → ℤ := ![4, 2, 0, 1, -1, 0, -1]

/-- Character of `std ⊗ sgn`. -/
def chiStdSgn : Fin 7 → ℤ := ![4, -2, 0, 1, 1, 0, -1]

/-- Unnormalised inner product `|G|·⟨χ, ψ⟩` (all characters here are real). -/
def ip (χ ψ : Fin 7 → ℤ) : ℤ := ∑ i, classSize i * χ i * ψ i

/-- **`H₁(Bring, ℚ) = 2·(std ⊗ sgn)`** at the level of characters:
    multiplicity 2 of `std ⊗ sgn`, multiplicity 0 of `std`, norm 4 (so no other
    constituent), and `std ⊗ sgn` has norm 1 (irreducible). -/
theorem bring_H1_character :
    ip chiH1 chiStdSgn = 2 * 120 ∧ ip chiH1 chiStd = 0 ∧
    ip chiH1 chiH1 = 4 * 120 ∧ ip chiStdSgn chiStdSgn = 120 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp [ip, Fin.sum_univ_succ, classSize, chiH1, chiStd, chiStdSgn]

/-- So the character of `H₁` equals twice that of `std ⊗ sgn`, pointwise. -/
theorem chiH1_eq_two_stdSgn : chiH1 = 2 • chiStdSgn := by
  funext i; fin_cases i <;> rfl

/-! ### Consequence for the magic set -/

open _root_.MagicNumbers

/-- The magic numbers that are multiples of 4 are exactly `8, 20, 28`. -/
theorem magic_four_dvd_iff (n : ℕ) (hn : Saturated n) :
    4 ∣ n ↔ n = 8 ∨ n = 20 ∨ n = 28 := by
  simp only [Saturated, magicSet, Finset.mem_insert, Finset.mem_singleton] at hn
  rcases hn with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> omega

/-- Four magic numbers are not ranks of `S₅`-stable sub-lattices. -/
theorem magic_not_four_dvd : ¬ 4 ∣ 2 ∧ ¬ 4 ∣ 50 ∧ ¬ 4 ∣ 82 ∧ ¬ 4 ∣ 126 := by
  omega

/-- The realisable-rank predicate `4 ∣ n` disagrees with saturation in both
    directions on `0..126`: `2` is magic and not realisable, `4` is realisable
    and not magic. -/
theorem four_dvd_ne_saturated :
    (Saturated 2 ∧ ¬ 4 ∣ 2) ∧ (4 ∣ 4 ∧ ¬ Saturated 4) := by
  refine ⟨⟨by simp [Saturated, magicSet], by omega⟩, ⟨by omega, ?_⟩⟩
  simp [Saturated, magicSet]

end QOU.ShellCondensation.BringLatticeRanks
