import BraidKnotOctonion.TwoFiltrationBridge
import HeckeTemperleyLieb.QJucysMurphyEigen

/-!
# The GB-depth counts the eigenvalues of the Jucys–Murphy elements

`gbDepth λ` is the largest hook length of `λ`. On the seminormal representation `ρ_λ` of the Hecke
algebra `H_{n+1}(q)` each basis vector, one for every standard tableau `T` of shape `λ`, is a common
eigenvector of the Jucys–Murphy elements `L_0, …, L_n`. These have exactly `gbDepth λ` distinct
eigenvalues on it, whichever `T` is taken (`card_qJM_eigenvalues_eq_gbDepth`).

The eigenvalue of `L_k` at `T` is `q^{2c}`, with `c` the content of the cell holding `k + 1`
(`seminormalRepOf_qJM`; Ram 1997, Theorem 3.22). As `k` runs over `0, …, n` the cell runs over all of
`λ`, the contents of `λ` fill an interval of length `gbDepth λ`, and `c ↦ q^{2c}` is injective because
every `1 - q^m`, `m ≠ 0`, is a unit.

Base ring: any nontrivial commutative ring in which `q` and every `1 - q^m`, `m ≠ 0`, are units.

References: Ram (1997) `[ram1997]`, Murphy (1995) `[murphy1995]`.
-/

namespace QOU.BraidKnot

open QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.GenericParameter QOU.SchurWeyl.SeminormalRep
open QOU.SchurWeyl.TableauCells

/-- At generic `q` the function `m ↦ q^m` is injective on `ℤ`. -/
theorem rzpow_injective {R : Type*} [CommRing R] [Nontrivial R] {q : R} (hq : IsUnit q)
    (hg : GenericUnits q) : Function.Injective (rzpow q) := by
  intro a b h
  by_contra hne
  have h1 := hg (a - b) (sub_ne_zero.mpr hne)
  rw [sub_eq_add_neg a b, rzpow_add hq, h, rzpow_mul_neg hq, sub_self] at h1
  exact not_isUnit_zero h1

/-- **The number of distinct eigenvalues of the Jucys–Murphy elements `L_0, …, L_n` on a seminormal
basis vector is the GB-depth of the shape.** -/
theorem card_qJM_eigenvalues_eq_gbDepth {R : Type*} [CommRing R] [Nontrivial R] [DecidableEq R]
    (q qi : R) (hqi : q * qi = 1) (hg : GenericUnits q) (n : ℕ) {μ : YoungDiagram}
    (hN : μ.cells.card = n + 1) (T : QOU.Mathlib.StandardYoungTableau μ) :
    ((Finset.range (n + 1)).image fun k =>
      seminormalRepOf q qi hqi hg n hN (qJM R q qi n k) T T).card = gbDepth μ := by
  have hq := IsUnit.of_mul_eq_one (a := q) qi hqi
  have hinj : Function.Injective fun c : ℤ => rzpow q (2 * c) := fun a b h => by
    have := rzpow_injective hq hg h
    omega
  rw [← card_image_content_comp hinj μ (Finset.card_pos.mp (by omega))]
  congr 1
  ext x
  simp only [Finset.mem_image, Finset.mem_range]
  constructor
  · rintro ⟨k, hk, rfl⟩
    refine ⟨cellOf T (k + 1), cellOf_mem T ⟨by omega, by omega⟩, ?_⟩
    rw [seminormalRepOf_qJM q qi hqi hg n hN k (by omega), jmDiagValR_diag]
    rfl
  · rintro ⟨c, hc, rfl⟩
    have he : T.entry c.1 c.2 ∈ Set.Icc 1 μ.cells.card := T.mapsTo_cells (by simpa using hc)
    obtain ⟨h1, h2⟩ := he
    refine ⟨T.entry c.1 c.2 - 1, by omega, ?_⟩
    rw [seminormalRepOf_qJM q qi hqi hg n hN _ (by omega), jmDiagValR_diag,
      Nat.sub_add_cancel h1, cellOf_unique T hc rfl]
    rfl

end QOU.BraidKnot
