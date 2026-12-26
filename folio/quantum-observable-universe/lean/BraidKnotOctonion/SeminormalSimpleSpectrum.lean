import HeckeTemperleyLieb.QJucysMurphyEigen
import BraidKnotOctonion.SytContentTuple

/-!
# QOU.SchurWeyl.SeminormalSimpleSpectrum — the `q`-Jucys–Murphy spectrum is simple

**The separation half of general irreducibility** (SW-5, bean `qou-jfr8`).

Two facts combine here, and neither suffices alone:

* **Ram (1997) Thm 3.22** (`SeminormalRep.seminormalRep_qJM`, proved in `QJucysMurphyEigen`):
  each `L_k` acts *diagonally* on the SYT basis, with entry `q^{2·cellContent (cellOf T k)}`.
  Diagonal is not separating — a diagonal matrix with a repeated entry has a whole plane of
  eigenvectors, and any subspace of that plane would be invariant.
* **Separation** (`syt_eq_of_cellContent_eq`, transported from the Okounkov–Vershik stack in
  `SytContentTuple`): distinct tableaux of one shape have distinct *content tuples*.

Together they give what irreducibility actually needs: the map sending a tableau to its **tuple**
of `L_k`-eigenvalues is injective, so the joint eigenspaces of the commuting family
`{L_0, …, L_n}` are the individual coordinate *lines*.  Any subspace invariant under the whole
family is then a span of a subset of the SYT basis — which is the step that reduces irreducibility
to connectivity under admissible swaps.

**Where the genericity hypothesis earns its keep.** Passing from equal eigenvalues
`q^{2c} = q^{2c'}` to equal contents `c = c'` is exactly where `q ^ 2 ≠ 1` is used
(`SeminormalRep.zpow_ne_one`): at a root of unity distinct contents can share an eigenvalue, the
spectrum stops being simple, and this argument — not merely this proof — fails.  That regime is
tracked as bean `qou-4lft`.

Refs:
- [ram1997] Ram, *Seminormal representations of Weyl groups and Iwahori–Hecke algebras*,
  https://doi.org/10.1112/S0024611597000373
- [okounkov1996] Okounkov–Vershik — the Gelfand–Tsetlin/content-tuple separation at `q = 1`.

LaTeX label: `lem:seminormal-simple-spectrum`
-/

namespace QOU.SchurWeyl

open QOU.Mathlib (StandardYoungTableau)
open TableauCells SeminormalRep

variable {μ : YoungDiagram}

section Ring

variable {R : Type*} [CommRing R] [Nontrivial R]

/-- **Equal powers force equal exponents** over a nontrivial commutative ring: for a unit `q`
with `GenericUnits q`, `rzpow q a = rzpow q b` forces `a = b`.  If `a ≠ b`, then
`1 - rzpow q (a - b)` is a unit, but it is `0`. -/
theorem rzpow_injective_of_genericUnits {q : R} (hq : IsUnit q)
    (hq2 : GenericParameter.GenericUnits q) {a b : ℤ}
    (h : GenericParameter.rzpow q a = GenericParameter.rzpow q b) : a = b := by
  by_contra hne
  have hsub : GenericParameter.rzpow q (a - b) = 1 := by
    have e := GenericParameter.rzpow_mul_neg hq b
    rw [sub_eq_add_neg, GenericParameter.rzpow_add hq, h, e]
  have hu := hq2.isUnit (sub_ne_zero_of_ne hne)
  rw [hsub, sub_self] at hu
  exact not_isUnit_zero hu

/-- The diagonal entry of `ρ(L_k)` at `T`, over a commutative ring, is `rzpow q (2·content)` at
the cell holding `k+1`. -/
theorem seminormalRepOf_qJM_diag (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ)
    (hN : μ.cells.card = n + 1) (k : ℕ) (hk : k ≤ n) (T : StandardYoungTableau μ) :
    seminormalRepOf q qi hqi hq2 n hN (qJM R q qi n k) T T
      = GenericParameter.rzpow q (2 * cellContent (cellOf T (k + 1))) := by
  rw [seminormalRepOf_qJM q qi hqi hq2 n hN k hk, jmDiagValR_diag]

/-- **The `q`-Jucys–Murphy spectrum is simple**, over a nontrivial commutative ring: a tableau
is determined by its tuple of `L_k`-eigenvalues in the seminormal representation. -/
theorem seminormalRepOf_qJM_spectrum_injective (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ) (hN : μ.cells.card = n + 1) :
    Function.Injective (fun (T : StandardYoungTableau μ) (k : Fin (n + 1)) =>
      seminormalRepOf q qi hqi hq2 n hN (qJM R q qi n k.val) T T) := by
  intro T T' h
  refine syt_eq_of_cellContent_eq T T' (fun j hj1 hjc => ?_)
  obtain ⟨k, rfl⟩ : ∃ k, j = k + 1 := ⟨j - 1, by omega⟩
  have hk : k ≤ n := by omega
  have hentry : seminormalRepOf q qi hqi hq2 n hN (qJM R q qi n k) T T
      = seminormalRepOf q qi hqi hq2 n hN (qJM R q qi n k) T' T' :=
    congrFun h ⟨k, by omega⟩
  rw [seminormalRepOf_qJM_diag q qi hqi hq2 n hN k hk T,
    seminormalRepOf_qJM_diag q qi hqi hq2 n hN k hk T'] at hentry
  have := rzpow_injective_of_genericUnits (IsUnit.of_mul_eq_one (a := q) qi hqi) hq2 hentry
  omega

/-- **Content-exponent separation** over a nontrivial commutative ring. -/
theorem rzpow_two_mul_injective_of_genericUnits {q : R} (hq : IsUnit q)
    (hq2 : GenericParameter.GenericUnits q) {a b : ℤ}
    (h : GenericParameter.rzpow q (2 * a) = GenericParameter.rzpow q (2 * b)) : a = b := by
  have h2 : 2 * a = 2 * b := rzpow_injective_of_genericUnits hq hq2 h
  omega

end Ring

section FieldForm

variable {K : Type*} [Field K]

/-- **Equal powers force equal exponents**, for a `q` that is not a root of unity: the field
form of `rzpow_injective_of_genericUnits`. -/
theorem zpow_injective_of_not_root_of_unity {q : K} (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) {a b : ℤ}
    (h : q ^ a = q ^ b) : a = b := by
  refine rzpow_injective_of_genericUnits (isUnit_iff_ne_zero.mpr hq0)
    (GenericParameter.notRootOfUnity_iff_genericUnits.mp hq2) ?_
  rwa [GenericParameter.rzpow_eq_zpow, GenericParameter.rzpow_eq_zpow]

/-- The diagonal entry of `ρ(L_k)` at `T` is `q^{2·content}` at the cell holding `k+1`. -/
theorem seminormalRep_qJM_diag (q : K) (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) (n : ℕ)
    (hN : μ.cells.card = n + 1) (k : ℕ) (hk : k ≤ n) (T : StandardYoungTableau μ) :
    seminormalRep q hq0 hq2 n hN (qJM K q q⁻¹ n k) T T
      = q ^ (2 * cellContent (cellOf T (k + 1))) := by
  rw [← GenericParameter.rzpow_eq_zpow]
  exact seminormalRepOf_qJM_diag q q⁻¹ _ _ n hN k hk T

/-- **The `q`-Jucys–Murphy spectrum is simple** over a field: the field form of
`seminormalRepOf_qJM_spectrum_injective`. -/
theorem seminormalRep_qJM_spectrum_injective (q : K) (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) (n : ℕ)
    (hN : μ.cells.card = n + 1) :
    Function.Injective (fun (T : StandardYoungTableau μ) (k : Fin (n + 1)) =>
      seminormalRep q hq0 hq2 n hN (qJM K q q⁻¹ n k.val) T T) :=
  seminormalRepOf_qJM_spectrum_injective q q⁻¹ _ _ n hN

/-- **Content-exponent separation (`qou-yuyz`).** For a generic parameter `q`
(`q ≠ 0`, `NotRootOfUnity q`), equal even powers `q ^ (2 * a) = q ^ (2 * b)`
force equal integer contents `a = b`. -/
theorem zpow_two_mul_injective_of_not_root_of_unity {q : K}
    (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) {a b : ℤ}
    (h : q ^ (2 * a) = q ^ (2 * b)) : a = b := by
  have h2 : 2 * a = 2 * b := zpow_injective_of_not_root_of_unity hq0 hq2 h
  omega

end FieldForm

end QOU.SchurWeyl
