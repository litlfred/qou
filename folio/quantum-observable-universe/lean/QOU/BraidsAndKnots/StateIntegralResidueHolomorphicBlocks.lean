/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Ring.Defs
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import MathlibExt.QPochhammer

/-!
# State-Integral $q$-Residues, Hahn–Exton $q$-Bessel Holomorphic Blocks, and `na-Stokes` Bilinear Invariance

This module formalizes over generic commutative rings (`[CommRing R]`, **zero `sorry`**, **zero
custom axioms**, **zero `[Field]`**, **zero `Real.*`**) the algebraic pole-residue mechanism
connecting Faddeev's $\Phi_b$ state integral on Thurston's canonical $2$-tetrahedron ideal
triangulation of $S^3 \setminus 4_1$ to Hahn–Exton $q$-Bessel / 3D-index holomorphic blocks and
non-abelian Stokes (`na-Stokes`) unimodular ray-crossing invariance:

1. **Truncated $q$-Pochhammer Pole-Residue Decomposition (`truncated_qPochhammer_pole_residue`):**
   For any `[CommRing R]`, any unit `u : Rˣ` (representing $q$), and any pole index `m ≤ M`:
   - Factorizes `qPochhammerFinite X u (M + 1) = (1 - X * u^m) * ∏_{j ≠ m} (1 - X * u^j)` for all `X : R`;
   - Evaluates the punctured product `∏_{j ∈ range(M+1) \ {m}} (1 - u^{-m} u^j)` at the simple pole
     $X = q^{-m}$, proving that clearing the $q$-triangular prefactor $q^{\binom{m+1}{2}} = q^{m(m+1)/2}$
     yields `(-1)^m * (q;q)_m * (q;q)_{M-m}` — so the 1-tetrahedron normalized residue factor is
     precisely `(-1)^m q^{m(m+1)/2} / (q;q)_m`.

2. **Two-Tetrahedron ($4_1$) Squared Residue = Hahn–Exton $q$-Bessel / 3D-Index Block Term
   (`two_tetrahedra_residue_sq_eq_hahnExton_block`):**
   Squaring the 1-tetrahedron residue factor `(tetResidueNumer q m, tetResidueDenom q m)` across
   the **two** canonical ideal tetrahedra of $4_1$ cancels the alternating sign `((-1)^m)^2 = 1`
   and doubles the triangular exponent `2 * (m * (m + 1) / 2) = m * (m + 1)`, producing the exact
   Hahn–Exton $q$-Bessel ($\nu = 0$) / DGG 3D-index block summand `q^{m(m+1)} / ((q;q)_m)^2`, while
   twisting by a single Chern–Simons quadratic framing factor `(-1)^m q^{-m(m+1)/2}` recovers the
   Garoufalidis–Kashaev $g_0(q)$ summand `(-1)^m q^{m(m+1)/2} / ((q;q)_m)^2`.

3. **Unimodular $\mathrm{SL}_2(R[[q]])$ `na-Stokes` Contour-Rotation Invariance
   (`holomorphicBlockPairing_naStokes_invariant`):**
   Over Mathlib's formal power-series ring `PowerSeries R` ($R[[q]]$), proves that for **every**
   unimodular Stokes matrix `S : Matrix.SpecialLinearGroup (Fin 2) (PowerSeries R)` ($\det S = 1$),
   the state-integral bilinear holomorphic-block pairing `B 0 * Btilde 0 + B 1 * Btilde 1` is
   strictly invariant under simultaneous covariant block jump `B ↦ B ᵥ* S` and contravariant dual
   jump `Btilde ↦ S⁻¹ *ᵥ Btilde`, composes functorially across multiple Stokes walls, and specializes
   to $4_1$'s upper/lower Stokes shears `!![1, f; 0, 1]` and `!![1, 0; g, 1]` (`A_ω(4_1) = 3` at $q^0$).

-- Ref: [garoufalidis-kashaev2015] Garoufalidis & Kashaev, Commun. Number Theory Phys. 9(3) (2015), 549-582; arXiv:1411.6062
-- Ref: [andersen-kashaev2014] Andersen & Kashaev, Commun. Math. Phys. 330(3) (2014), 887-934; arXiv:1109.6295
-- Ref: [beem-dimofte-pasquetti2014] Beem, Dimofte & Pasquetti, JHEP 12 (2014) 177; DOI 10.1007/JHEP12(2014)177; arXiv:1211.1986
-- Ref: [garoufalidis-gu-marino2021] Garoufalidis, Gu & Mariño, Commun. Math. Phys. 386 (2021), 469-493; arXiv:2007.10190
-/

open scoped BigOperators Matrix
open _root_.QPochhammerMachinery
open _root_.QPochhammerMachinery

namespace QOU.BraidsAndKnots.StateIntegralResidueHolomorphicBlocks

/-! ## Section 1 — Triangular Exponents and Punctured Finite-Product Splitting -/

/-- Exact doubled triangular sum `2 * ∑_{i=0}^{m-1} (i + 1) = m * (m + 1)`. -/
theorem two_mul_sum_range_add_one (m : ℕ) :
    2 * (∑ i ∈ Finset.range m, (i + 1)) = m * (m + 1) := by
  induction m with
  | zero => simp
  | succ k ih =>
    rw [Finset.sum_range_succ, mul_add, ih]
    ring

/-- The sum `∑_{i=0}^{m-1} (i + 1)` equals the triangular number `m * (m + 1) / 2`. -/
theorem sum_range_add_one_eq_triangular (m : ℕ) :
    (∑ i ∈ Finset.range m, (i + 1)) = m * (m + 1) / 2 := by
  have h := two_mul_sum_range_add_one m
  omega

/-- Doubling the triangular exponent `m * (m + 1) / 2` recovers `m * (m + 1)` with zero remainder. -/
theorem two_mul_triangular_eq (m : ℕ) :
    2 * (m * (m + 1) / 2) = m * (m + 1) := by
  rw [← sum_range_add_one_eq_triangular m]
  exact two_mul_sum_range_add_one m

/-- Splitting a punctured `Finset.range` product `∏_{j ∈ range(m + d + 1) \ {m}} f j` into its
lower (`j < m`) and upper (`j > m`, indexed by `k ∈ range d` as `m + 1 + k`) sub-products. -/
theorem prod_range_erase_add {R : Type*} [CommMonoid R] (f : ℕ → R) (m d : ℕ) :
    (∏ j ∈ (Finset.range (m + d + 1)).erase m, f j) =
      (∏ j ∈ Finset.range m, f j) * (∏ k ∈ Finset.range d, f (m + 1 + k)) := by
  induction d with
  | zero =>
    simp only [Nat.add_zero, Finset.range_zero, Finset.prod_empty, mul_one]
    rw [Finset.range_add_one, Finset.erase_insert Finset.notMem_range_self]
  | succ r ih =>
    have hmem : m + (r + 1) ∉ (Finset.range (m + r + 1)).erase m := by
      intro h
      have hr := Finset.mem_of_mem_erase h
      rw [Finset.mem_range] at hr
      omega
    have hset : (Finset.range (m + (r + 1) + 1)).erase m =
        insert (m + (r + 1)) ((Finset.range (m + r + 1)).erase m) := by
      ext x
      simp only [Finset.mem_erase, Finset.mem_range, Finset.mem_insert]
      omega
    rw [hset, Finset.prod_insert hmem, ih, Finset.prod_range_succ]
    have hidx : m + (r + 1) = m + 1 + r := by omega
    rw [hidx, mul_left_comm, mul_comm (f (m + 1 + r))]

/-- Splitting `∏_{j ∈ range(M + 1) \ {m}} f j` for any `m ≤ M`. -/
theorem prod_range_erase_split {R : Type*} [CommMonoid R] (f : ℕ → R) {m M : ℕ} (hm : m ≤ M) :
    (∏ j ∈ (Finset.range (M + 1)).erase m, f j) =
      (∏ j ∈ Finset.range m, f j) * (∏ k ∈ Finset.range (M - m), f (m + 1 + k)) := by
  have hM : M + 1 = m + (M - m) + 1 := by omega
  rw [hM]
  exact prod_range_erase_add f m (M - m)

/-! ## Section 2 — Truncated $q$-Pochhammer Pole-Residue Identity over `[CommRing R]` -/

section PoleResidue

variable {R : Type*} [CommRing R]

/-- Extracting the `m`-th linear pole factor `(1 - X * q^m)` from the truncated $q$-Pochhammer
symbol `qPochhammerFinite X q (M + 1) = ∏_{j=0}^M (1 - X * q^j)` for `m ≤ M`. -/
theorem qPochhammerFinite_factor_pole (X q : R) {m M : ℕ} (hm : m ≤ M) :
    qPochhammerFinite X q (M + 1) =
      (1 - X * q ^ m) * ∏ j ∈ (Finset.range (M + 1)).erase m, (1 - X * q ^ j) := by
  unfold qPochhammerFinite
  have hmem : m ∈ Finset.range (M + 1) := Finset.mem_range.mpr (by omega)
  exact (Finset.mul_prod_erase (Finset.range (M + 1)) (fun j => 1 - X * q ^ j) hmem).symm

/-- Punctured truncated $q$-Pochhammer denominator evaluated at the pole $X = q^{-m}$ (`u : Rˣ`). -/
noncomputable def puncturedPoleProduct (u : Rˣ) (M m : ℕ) : R :=
  ∏ j ∈ (Finset.range (M + 1)).erase m, (1 - ((u⁻¹ : Rˣ) : R) ^ m * (u : R) ^ j)

/-- Normalized 1-tetrahedron $q$-residue numerator `(-1)^m * q^{m(m+1)/2}` at pole `m`. -/
def tetResidueNumer (q : R) (m : ℕ) : R :=
  (-1 : R) ^ m * q ^ (m * (m + 1) / 2)

/-- Normalized 1-tetrahedron $q$-residue denominator `(q;q)_m` at pole `m`. -/
noncomputable def tetResidueDenom (q : R) (m : ℕ) : R :=
  qPochhammerDiag q m

/-- **Lower pole-product identity:** at $X = q^{-m}$, multiplying the `j < m` factors
`∏_{j=0}^{m-1} (1 - q^{j-m})` by the $q$-triangular power `q^{m(m+1)/2}` produces
`(-1)^m * (q;q)_m`. -/
theorem lower_pole_product_eq_signed_qPochhammerDiag (u : Rˣ) (m : ℕ) :
    (u : R) ^ (m * (m + 1) / 2) *
        (∏ j ∈ Finset.range m, (1 - ((u⁻¹ : Rˣ) : R) ^ m * (u : R) ^ j)) =
      (-1 : R) ^ m * qPochhammerDiag (u : R) m := by
  set q : R := (u : R)
  set qi : R := ((u⁻¹ : Rˣ) : R)
  have hqqi : q * qi = 1 := Units.mul_inv u
  have hqiq : qi * q = 1 := Units.inv_mul u
  rw [← sum_range_add_one_eq_triangular m, ← Finset.prod_pow_eq_pow_sum]
  rw [← Finset.prod_range_reflect (fun j => 1 - qi ^ m * q ^ j) m]
  rw [← Finset.prod_mul_distrib]
  have hterm : ∀ i ∈ Finset.range m,
      q ^ (i + 1) * (1 - qi ^ m * q ^ (m - 1 - i)) = (-1 : R) * (1 - q * q ^ i) := by
    intro i hi
    rw [Finset.mem_range] at hi
    have hexp : m = (m - 1 - i) + (i + 1) := by omega
    have hcancel : qi ^ m * q ^ (m - 1 - i) = qi ^ (i + 1) := by
      calc
        qi ^ m * q ^ (m - 1 - i)
            = qi ^ ((m - 1 - i) + (i + 1)) * q ^ (m - 1 - i) := by rw [← hexp]
        _ = (qi ^ (m - 1 - i) * q ^ (m - 1 - i)) * qi ^ (i + 1) := by rw [pow_add]; ring
        _ = (qi * q) ^ (m - 1 - i) * qi ^ (i + 1) := by rw [← mul_pow]
        _ = 1 ^ (m - 1 - i) * qi ^ (i + 1) := by rw [hqiq]
        _ = qi ^ (i + 1) := by rw [one_pow, one_mul]
    rw [hcancel]
    have hq_inv_pow : q ^ (i + 1) * qi ^ (i + 1) = 1 := by
      rw [← mul_pow, hqqi, one_pow]
    calc
      q ^ (i + 1) * (1 - qi ^ (i + 1))
          = q ^ (i + 1) - q ^ (i + 1) * qi ^ (i + 1) := by ring
      _ = q ^ (i + 1) - 1 := by rw [hq_inv_pow]
      _ = q * q ^ i - 1 := by rw [pow_succ']
      _ = (-1 : R) * (1 - q * q ^ i) := by ring
  rw [Finset.prod_congr rfl hterm, Finset.prod_mul_distrib, Finset.prod_const, Finset.card_range]
  rfl

/-- **Upper pole-product identity:** at $X = q^{-m}$, the `j > m` factors
`∏_{k=0}^{M-m-1} (1 - q^{-m} q^{m+1+k})` simplify identically to `(q;q)_{M-m}`. -/
theorem upper_pole_product_eq_qPochhammerDiag (u : Rˣ) {m M : ℕ} (_hm : m ≤ M) :
    (∏ k ∈ Finset.range (M - m),
        (1 - ((u⁻¹ : Rˣ) : R) ^ m * (u : R) ^ (m + 1 + k))) =
      qPochhammerDiag (u : R) (M - m) := by
  set q : R := (u : R)
  set qi : R := ((u⁻¹ : Rˣ) : R)
  have hqiq : qi * q = 1 := Units.inv_mul u
  unfold qPochhammerDiag qPochhammerFinite
  apply Finset.prod_congr rfl
  intro k _
  have hcancel : qi ^ m * q ^ (m + 1 + k) = q * q ^ k := by
    calc
      qi ^ m * q ^ (m + 1 + k)
          = (qi ^ m * q ^ m) * (q ^ 1 * q ^ k) := by rw [pow_add, pow_add]; ring
      _ = (qi * q) ^ m * (q * q ^ k) := by rw [← mul_pow, pow_one]
      _ = q * q ^ k := by rw [hqiq, one_pow, one_mul]
  rw [hcancel]

/-- **Keystone Theorem 1 (`truncated_qPochhammer_pole_residue`):**
Over any `[CommRing R]` and unit `u : Rˣ` ($q$), the punctured truncated $q$-Pochhammer product
at $X = q^{-m}$ (`0 ≤ m ≤ M`) satisfies
`q^{m(m+1)/2} * ∏_{j ∈ range(M+1) \ {m}} (1 - q^{j-m}) = (-1)^m * (q;q)_m * (q;q)_{M-m}`.
Dividing by this punctured denominator (and factoring out the $m$-independent tail `(q;q)_{M-m}`)
produces the exact 1-tetrahedron quantum-dilogarithm pole residue `(-1)^m q^{m(m+1)/2} / (q;q)_m`. -/
theorem truncated_qPochhammer_pole_residue (u : Rˣ) {m M : ℕ} (hm : m ≤ M) :
    (u : R) ^ (m * (m + 1) / 2) * puncturedPoleProduct u M m =
      (-1 : R) ^ m * qPochhammerDiag (u : R) m * qPochhammerDiag (u : R) (M - m) := by
  unfold puncturedPoleProduct
  rw [prod_range_erase_split _ hm, ← mul_assoc, lower_pole_product_eq_signed_qPochhammerDiag,
    upper_pole_product_eq_qPochhammerDiag u hm]

/-- Cross-multiplied residue identity for `(tetResidueNumer, tetResidueDenom)`:
`tetResidueNumer q m * puncturedPoleProduct u M m = q^{m(m+1)} * tetResidueDenom q m * (q;q)_{M-m}`?
Wait: multiplying `q^{m(m+1)/2} * puncturedPoleProduct = (-1)^m (q;q)_m (q;q)_{M-m}` by `(-1)^m`
gives `tetResidueNumer q m * puncturedPoleProduct u M m = tetResidueDenom q m * (q;q)_{M-m}`! -/
theorem tetResidue_cross_mul_identity (u : Rˣ) {m M : ℕ} (hm : m ≤ M) :
    tetResidueNumer (u : R) m * puncturedPoleProduct u M m =
      tetResidueDenom (u : R) m * qPochhammerDiag (u : R) (M - m) := by
  unfold tetResidueNumer tetResidueDenom
  have hsign : ((-1 : R) ^ m) * ((-1 : R) ^ m) = 1 := by
    rw [← mul_pow]
    norm_num
  calc
    ((-1 : R) ^ m * (u : R) ^ (m * (m + 1) / 2)) * puncturedPoleProduct u M m
        = (-1 : R) ^ m * ((u : R) ^ (m * (m + 1) / 2) * puncturedPoleProduct u M m) := by ring
    _ = (-1 : R) ^ m *
          ((-1 : R) ^ m * qPochhammerDiag (u : R) m * qPochhammerDiag (u : R) (M - m)) := by
          rw [truncated_qPochhammer_pole_residue u hm]
    _ = ((-1 : R) ^ m * (-1 : R) ^ m) *
          (qPochhammerDiag (u : R) m * qPochhammerDiag (u : R) (M - m)) := by ring
    _ = qPochhammerDiag (u : R) m * qPochhammerDiag (u : R) (M - m) := by rw [hsign, one_mul]

/-! ## Section 3 — Two-Tetrahedron ($4_1$) Squared Residue = Hahn–Exton $q$-Bessel Holomorphic Block -/

/-- Numerator `q^{m(m+1)}` of the squared 2-tetrahedron ($4_1$) / Hahn–Exton $q$-Bessel ($\nu=0$)
holomorphic block summand `q^{m(m+1)} / ((q;q)_m)^2`. -/
def hahnExtonBlockNumer (q : R) (m : ℕ) : R :=
  q ^ (m * (m + 1))

/-- Denominator `((q;q)_m)^2` of the 2-tetrahedron ($4_1$) Hahn–Exton $q$-Bessel / 3D-index
holomorphic block summand. -/
noncomputable def hahnExtonBlockDenom (q : R) (m : ℕ) : R :=
  (qPochhammerDiag q m) ^ 2

/-- Numerator `(-1)^m q^{m(m+1)/2}` of Garoufalidis–Kashaev's framing-twisted $4_1$ block $g_0(q)$. -/
def gkFramingTwistedBlockNumer (q : R) (m : ℕ) : R :=
  (-1 : R) ^ m * q ^ (m * (m + 1) / 2)

/-- **Keystone Theorem 2 (`two_tetrahedra_residue_sq_eq_hahnExton_block`):**
Squaring the 1-tetrahedron $\Phi_b$ pole-residue pair `(tetResidueNumer q m, tetResidueDenom q m)`
for the **two** ideal tetrahedra of $S^3 \setminus 4_1$ produces the exact Hahn–Exton $q$-Bessel /
3D-index holomorphic block term `(q^{m(m+1)}, ((q;q)_m)^2)`. -/
theorem two_tetrahedra_residue_sq_eq_hahnExton_block (q : R) (m : ℕ) :
    (tetResidueNumer q m) ^ 2 = hahnExtonBlockNumer q m ∧
      (tetResidueDenom q m) ^ 2 = hahnExtonBlockDenom q m := by
  constructor
  · unfold tetResidueNumer hahnExtonBlockNumer
    have hsign : ((-1 : R) ^ m) ^ 2 = 1 := by
      rw [← pow_mul, mul_comm, pow_mul]
      norm_num
    calc
      ((-1 : R) ^ m * q ^ (m * (m + 1) / 2)) ^ 2
          = ((-1 : R) ^ m) ^ 2 * (q ^ (m * (m + 1) / 2)) ^ 2 := by ring
      _ = 1 * q ^ (m * (m + 1) / 2 * 2) := by rw [hsign, ← pow_mul]
      _ = q ^ (2 * (m * (m + 1) / 2)) := by rw [one_mul, mul_comm]
      _ = q ^ (m * (m + 1)) := by rw [two_mul_triangular_eq m]
  · rfl

/-- Twisting `hahnExtonBlockNumer q m = q^{m(m+1)}` by the $4_1$ Chern–Simons quadratic Gaussian
factor `(-1)^m * (q⁻¹)^{m(m+1)/2}` produces Garoufalidis–Kashaev's $g_0(q)$ numerator
`(-1)^m * q^{m(m+1)/2}` over `[CommRing R]`. -/
theorem hahnExton_twist_eq_gk_g0_numer (u : Rˣ) (m : ℕ) :
    hahnExtonBlockNumer (u : R) m * ((-1 : R) ^ m * ((u⁻¹ : Rˣ) : R) ^ (m * (m + 1) / 2)) =
      gkFramingTwistedBlockNumer (u : R) m := by
  unfold hahnExtonBlockNumer gkFramingTwistedBlockNumer
  set q : R := (u : R)
  set qi : R := ((u⁻¹ : Rˣ) : R)
  have hqqi : q * qi = 1 := Units.mul_inv u
  set t := m * (m + 1) / 2
  have h2t : m * (m + 1) = t + t := by
    have h := two_mul_triangular_eq m
    omega
  have hcancel : q ^ t * qi ^ t = 1 := by
    rw [← mul_pow, hqqi, one_pow]
  calc
    q ^ (m * (m + 1)) * ((-1 : R) ^ m * qi ^ t)
        = (-1 : R) ^ m * (q ^ (t + t) * qi ^ t) := by rw [h2t]; ring
    _ = (-1 : R) ^ m * (q ^ t * (q ^ t * qi ^ t)) := by rw [pow_add]; ring
    _ = (-1 : R) ^ m * q ^ t := by rw [hcancel, mul_one]

end PoleResidue

/-! ## Section 4 — Unimodular $\mathrm{SL}_2(R[[q]])$ `na-Stokes` Contour-Rotation Invariance -/

noncomputable section NaStokesHolomorphicBlocks

variable {R : Type*} [CommRing R]

/-- Formal $q$-series ring $R[[q]]$, modeled via Mathlib's `PowerSeries R`. -/
abbrev QSeries (R : Type*) [CommRing R] := PowerSeries R

/-- Two-vacuum state-integral bilinear pairing `∑_{α=0}^1 B_α(q) * Btilde_α(q̃)` over $R[[q]]$. -/
def holomorphicBlockPairing (B Btilde : Fin 2 → QSeries R) : QSeries R :=
  B 0 * Btilde 0 + B 1 * Btilde 1

/-- Covariant row-vector action `(B_0, B_1) ↦ (B_0, B_1) · S` of a unimodular Stokes matrix
`S ∈ SL₂(R[[q]])` across a `na-Stokes` ray. -/
def stokesRotateLeft (B : Fin 2 → QSeries R)
    (S : Matrix.SpecialLinearGroup (Fin 2) (QSeries R)) : Fin 2 → QSeries R :=
  B ᵥ* S.1

/-- Contravariant column-vector action `Btilde ↦ S⁻¹ · Btilde` on the dual holomorphic blocks
across a `na-Stokes` ray. -/
def stokesRotateRight (S : Matrix.SpecialLinearGroup (Fin 2) (QSeries R))
    (Btilde : Fin 2 → QSeries R) : Fin 2 → QSeries R :=
  (S⁻¹).1 *ᵥ Btilde

theorem holomorphicBlockPairing_eq_dotProduct (B Btilde : Fin 2 → QSeries R) :
    holomorphicBlockPairing B Btilde = B ⬝ᵥ Btilde := by
  unfold holomorphicBlockPairing dotProduct
  simp [Fin.sum_univ_two]

/-- **Keystone Theorem 3 (`holomorphicBlockPairing_naStokes_invariant`):**
For any commutative ring `R`, any pair of holomorphic block vectors `B, Btilde : Fin 2 → R[[q]]`,
and any unimodular Stokes matrix `S : SL₂(R[[q]])`, the state-integral bilinear sum
`(B · S) · (S⁻¹ · Btilde)` equals `B · Btilde` identically. -/
theorem holomorphicBlockPairing_naStokes_invariant
    (B Btilde : Fin 2 → QSeries R)
    (S : Matrix.SpecialLinearGroup (Fin 2) (QSeries R)) :
    holomorphicBlockPairing (stokesRotateLeft B S) (stokesRotateRight S Btilde) =
      holomorphicBlockPairing B Btilde := by
  rw [holomorphicBlockPairing_eq_dotProduct, holomorphicBlockPairing_eq_dotProduct]
  unfold stokesRotateLeft stokesRotateRight
  have hmul : S.1 * (S⁻¹).1 = (1 : Matrix (Fin 2) (Fin 2) (QSeries R)) := by
    rw [← Matrix.SpecialLinearGroup.coe_mul, mul_inv_cancel, Matrix.SpecialLinearGroup.coe_one]
  rw [Matrix.dotProduct_mulVec, Matrix.vecMul_vecMul, hmul, Matrix.vecMul_one]

/-- Functorial group composition of covariant `na-Stokes` jumps across two Stokes rays `S₁, S₂`. -/
theorem stokesRotateLeft_comp (B : Fin 2 → QSeries R)
    (S₁ S₂ : Matrix.SpecialLinearGroup (Fin 2) (QSeries R)) :
    stokesRotateLeft (stokesRotateLeft B S₁) S₂ = stokesRotateLeft B (S₁ * S₂) := by
  unfold stokesRotateLeft
  exact Matrix.vecMul_vecMul B S₁.1 S₂.1

/-- Contravariant group composition on the dual blocks across two Stokes rays `S₁, S₂`. -/
theorem stokesRotateRight_comp (S₁ S₂ : Matrix.SpecialLinearGroup (Fin 2) (QSeries R))
    (Btilde : Fin 2 → QSeries R) :
    stokesRotateRight (S₁ * S₂) Btilde =
      stokesRotateRight S₂ (stokesRotateRight S₁ Btilde) := by
  unfold stokesRotateRight
  rw [mul_inv_rev]
  exact (Matrix.mulVec_mulVec Btilde (S₂⁻¹).1 (S₁⁻¹).1).symm

/-- Upper-triangular `na-Stokes` shear `!![1, f; 0, 1] ∈ SL₂(R[[q]])` for any formal $q$-series
`f ∈ R[[q]]` (such as GGM's `S⁺_{12}(q) = 3 + …` for $4_1$). -/
def upperStokesShear (f : QSeries R) : Matrix.SpecialLinearGroup (Fin 2) (QSeries R) :=
  ⟨!![1, f; 0, 1], by simp [Matrix.det_fin_two]⟩

/-- Lower-triangular `na-Stokes` shear `!![1, 0; g, 1] ∈ SL₂(R[[q]])` for any `g ∈ R[[q]]`. -/
def lowerStokesShear (g : QSeries R) : Matrix.SpecialLinearGroup (Fin 2) (QSeries R) :=
  ⟨!![1, 0; g, 1], by simp [Matrix.det_fin_two]⟩

/-- Figure-eight ($4_1$) leading $q^0$ `na-Stokes` matrix `S⁺(0) = !![1, 3; 0, 1] ∈ SL₂(R[[q]])`,
encoding the derived integer Stokes constant `A_ω(4_1) = 3` (`QOU.QBeta.StokesIndexCount41`). -/
def stokesShear41_q0 : Matrix.SpecialLinearGroup (Fin 2) (QSeries R) :=
  upperStokesShear (3 : QSeries R)

/-- Explicit Stokes jump of the $4_1$ holomorphic block pair across the $q^0$ Stokes wall:
`B_0 ↦ B_0` and `B_1 ↦ 3 * B_0 + B_1`, while the state-integral bilinear sum stays invariant. -/
theorem stokesShear41_q0_jump_and_invariance (B Btilde : Fin 2 → QSeries R) :
    stokesRotateLeft B stokesShear41_q0 0 = B 0 ∧
      stokesRotateLeft B stokesShear41_q0 1 = 3 * B 0 + B 1 ∧
      holomorphicBlockPairing
          (stokesRotateLeft B stokesShear41_q0)
          (stokesRotateRight stokesShear41_q0 Btilde) =
        holomorphicBlockPairing B Btilde := by
  refine ⟨?_, ?_, holomorphicBlockPairing_naStokes_invariant B Btilde stokesShear41_q0⟩
  · simp [stokesRotateLeft, stokesShear41_q0, upperStokesShear, Matrix.vecMul,
      dotProduct, Fin.sum_univ_two]
  · simp [stokesRotateLeft, stokesShear41_q0, upperStokesShear, Matrix.vecMul,
      dotProduct, Fin.sum_univ_two]
    ring

end NaStokesHolomorphicBlocks

end QOU.BraidsAndKnots.StateIntegralResidueHolomorphicBlocks
