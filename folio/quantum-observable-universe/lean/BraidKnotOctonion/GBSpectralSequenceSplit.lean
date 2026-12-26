import BraidKnotOctonion.GBSpectralSequenceLimitPage
import BraidKnotOctonion.HeckeSeparable

/-!
# `QOU.BraidKnot` — the length spectral sequence, with its limit in the split case

`gb_spectral_sequence_converges` identifies the limit page with the graded pieces of Hochschild
cohomology. Here the limit is computed when `H_{n+1}(R, q)` is a product of endomorphism algebras of
free modules, which over a field is the split semisimple case:

* every cocycle of positive degree is a coboundary, so the late pages are zero in positive degree;
* `HH^0` is the centre, free of rank the number of partitions of `n + 1`.

The rank of the centre needs only that `q` is a unit
(`QOU.SchurWeyl.HeckeSpecialization.centreEquiv`).

## Base ring (§7c)

Generic `[CommRing R]`; no field, no fraction.

`hecke_length_limit_page_vanishing` is the vanishing in positive degree when `[1]_q, …, [n+1]_q` are
units; the split is not needed there.

LaTeX labels: `prop:gb-spectral-sequence`, `cor:hecke-length-limit-page-vanishing`
-/

namespace QOU.BraidKnot

open Equiv QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset
open LengthFiltration FirstPage FirstPage.PermLength MathlibExt.HochschildSeparableVanishing

/-- **The abutment for a split Hecke algebra.** -/
theorem hecke_split_abutment {R : Type*} [CommRing R] (q qi : R) (hqi : q * qi = 1) (n : ℕ)
    {ι : Type*} [Fintype ι] [DecidableEq ι] (d : ι → ℕ)
    (e : (∀ i, Module.End R (Fin (d i) → R)) ≃ₐ[R] Hecke R q qi n) :
    (∀ (k : ℕ) (f : (Fin (k + 1) → Perm (Fin (n + 1))) → Perm (Fin (n + 1)) → R),
      coordDiff (permHeckeC n (q - qi)) f = 0 →
        ∃ w, coordDiff (permHeckeC n (q - qi)) w = f) ∧
    (∀ (k : ℕ) (p : ℤ), -((n * (n + 1) / 2 : ℕ) : ℤ) ≤ p → ∀ r : ℕ,
      (k + 1 + 2) * (n * (n + 1) / 2) ≤ r →
      ∀ x, ZrH (permLengthData n).zlen (permHeckeC n (q - qi)) (r + 1) p (k + 1) x →
        ErDenom (permLengthData n).zlen (permHeckeC n (q - qi)) r p k x) ∧
    (∀ x : (Fin 0 → Perm (Fin (n + 1))) → Perm (Fin (n + 1)) → R,
      coordDiff (permHeckeC n (q - qi)) x = 0 ↔
        toVal (stdBasisAny q qi n) x Fin.elim0 ∈ Subalgebra.center R (Hecke R q qi n)) ∧
    Nonempty (Subalgebra.toSubmodule (Subalgebra.center R (Hecke R q qi n)) ≃ₗ[R]
      (Nat.Partition (n + 1) → R)) := by
  obtain ⟨a, b, h⟩ := exists_isSeparabilityFamily_of_algEquiv e
  obtain ⟨h1, h2, -⟩ := hecke_limit_page q qi hqi n h
  refine ⟨h1, h2, fun x => ?_, ⟨HeckeSpecialization.centreEquiv qi hqi n⟩⟩
  rw [← tableOf_stdBasis q qi hqi n, coordDiff_eq_zero_iff_center]

universe u v w

/-- **`prop:gb-spectral-sequence`, whole statement.** `gb_spectral_sequence_converges` together
with the limit for a split Hecke algebra. -/
theorem gb_spectral_sequence_full (A : Type v) [Ring A] (R : Type w) [CommRing R] :
    type_of% (gb_spectral_sequence_converges.{u} A R) ∧
    ∀ (q qi : R) (hqi : q * qi = 1) (n m : ℕ) (d : Fin m → ℕ)
      (e : (∀ i, Module.End R (Fin (d i) → R)) ≃ₐ[R] Hecke R q qi n),
      type_of% (hecke_split_abutment q qi hqi n d e) :=
  ⟨gb_spectral_sequence_converges A R, fun q qi hqi n _ d e =>
    hecke_split_abutment q qi hqi n d e⟩

/-- **`cor:hecke-length-limit-page-vanishing`.** If `[1]_q, …, [n+1]_q` are units
(`q^{m-1} [m]_q = 1 + q² + ⋯ + q^{2(m-1)}`), the late pages of the length spectral sequence of
`H_{n+1}(R, q)` are zero in every positive cochain degree. -/
theorem hecke_length_limit_page_vanishing {R : Type*} [CommRing R] (q qi : R) (hqi : q * qi = 1)
    (n : ℕ) (hN : ∀ m, 1 ≤ m → m ≤ n + 1 → IsUnit (∑ i ∈ Finset.range m, q ^ (2 * i)))
    (k : ℕ) (p : ℤ) (hp : -((n * (n + 1) / 2 : ℕ) : ℤ) ≤ p) (r : ℕ)
    (hr : (k + 1 + 2) * (n * (n + 1) / 2) ≤ r)
    (x : (Fin (k + 1) → Perm (Fin (n + 1))) → Perm (Fin (n + 1)) → R)
    (hx : ZrH (permLengthData n).zlen (permHeckeC n (q - qi)) (r + 1) p (k + 1) x) :
    ErDenom (permLengthData n).zlen (permHeckeC n (q - qi)) r p k x := by
  obtain ⟨a, b, h⟩ := HeckeSeparable.exists_isSeparabilityFamily q qi hqi n hN
  exact (hecke_limit_page q qi hqi n h).2.1 k p hp r hr x hx

end QOU.BraidKnot
