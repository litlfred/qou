import Mathlib.Data.Nat.Basic
import Mathlib.Data.Finset.Basic
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Finset.Card
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Data.Set.Finite.Basic
import Mathlib.LinearAlgebra.InvariantBasisNumber
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.SymplecticGroup

/-!
# QOU.Torsion.torus_knot_generators

A compact connected oriented surface `F` of genus `k` with one boundary circle embeds in a closed
connected oriented surface of genus `G` if and only if `k ≤ G`.  For a knot this is applied to a
Seifert surface of smallest genus.

What is proved here:

1. **The algebraic part of "only if"** (`rank_le_of_form_factors`, `genus_le_of_form_factors`).
   A square matrix `B` of size `2k` with invertible determinant that factors as `B = Pᵀ J P`
   through a matrix `J` of size `2G` forces `k ≤ G`, over every nontrivial commutative ring.
   `B` is the intersection form on `H₁(F)`, `J` the one on `H₁` of the closed surface and `P`
   the map induced by the inclusion.
2. **The algebraic part of "if"** (`standard_form_factors`).  For `k ≤ G` the standard alternating
   form of rank `2k` is the restriction of the standard alternating form of rank `2G`.
3. **The list.**  A torus knot `T_{m,n}` (`2 ≤ m < n`, `gcd(m, n) = 1`) has Seifert genus
   `(m - 1)(n - 1) / 2`.  For every `G` only finitely many have genus at most `G`, and for
   `G = 4` these are `(2, 3), (2, 5), (2, 7), (2, 9), (3, 4), (3, 5)`; with the unknot
   `T_{1,0} = (1, 0)` there are seven.

What is **not** proved here, and is argued or cited in the narrative proof: that the intersection
form of `F` has invertible determinant, that an inclusion preserves it, the gluing of two surfaces
along their boundary circles together with the classification of closed surfaces, and the value of
the Seifert genus of a torus knot.

LaTeX label: `prop:torus-knot-generators`
-/

namespace QOU.Torsion

/-! ## The intersection form bounds the genus -/

section Form

open Matrix

variable {R : Type*} [CommRing R]

/-- A matrix `B` with invertible determinant that factors as `Pᵀ * J * P` through a matrix `J` of
    another size has at most as many rows as `J`: `B⁻¹ * Pᵀ * J` is a left inverse of `P`, so `P`
    is injective. -/
theorem rank_le_of_form_factors [Nontrivial R] {ι κ : Type*} [Fintype ι] [DecidableEq ι]
    [Fintype κ] (B : Matrix ι ι R) (J : Matrix κ κ R) (P : Matrix κ ι R)
    (hB : IsUnit B.det) (h : Pᵀ * J * P = B) : Fintype.card ι ≤ Fintype.card κ := by
  have hinv : (B⁻¹ * (Pᵀ * J)) * P = 1 := by
    rw [Matrix.mul_assoc, h, Matrix.nonsing_inv_mul B hB]
  refine card_le_of_injective R P.mulVecLin (Function.LeftInverse.injective
    (g := (B⁻¹ * (Pᵀ * J)).mulVecLin) fun v => ?_)
  simp only [Matrix.mulVecLin_apply, Matrix.mulVec_mulVec, hinv, Matrix.one_mulVec]

/-- Genus form of `rank_le_of_form_factors`: ranks `2k` and `2G` give `k ≤ G`. -/
theorem genus_le_of_form_factors [Nontrivial R] {k G : ℕ}
    (B : Matrix (Fin k ⊕ Fin k) (Fin k ⊕ Fin k) R) (J : Matrix (Fin G ⊕ Fin G) (Fin G ⊕ Fin G) R)
    (P : Matrix (Fin G ⊕ Fin G) (Fin k ⊕ Fin k) R)
    (hB : IsUnit B.det) (h : Pᵀ * J * P = B) : k ≤ G := by
  have := rank_le_of_form_factors B J P hB h
  simp only [Fintype.card_sum, Fintype.card_fin] at this
  omega

/-- For `k ≤ G` the standard alternating form of rank `2k` is the restriction of the one of rank
    `2G` to the first `k` pairs of basis vectors. -/
theorem standard_form_factors {k G : ℕ} (h : k ≤ G) :
    ∃ P : Matrix (Fin G ⊕ Fin G) (Fin k ⊕ Fin k) R,
      Pᵀ * Matrix.J (Fin G) R * P = Matrix.J (Fin k) R := by
  let E : Matrix (Fin G) (Fin k) R := (1 : Matrix (Fin G) (Fin G) R).submatrix id (Fin.castLE h)
  have hE : Eᵀ * E = 1 := by
    rw [show Eᵀ = (1 : Matrix (Fin G) (Fin G) R).submatrix (Fin.castLE h) id by
        simp [E, Matrix.transpose_submatrix],
      ← Matrix.submatrix_mul _ _ _ id _ Function.bijective_id, Matrix.one_mul,
      Matrix.submatrix_one _ (Fin.castLE_injective h)]
  refine ⟨Matrix.fromBlocks E 0 0 E, ?_⟩
  simp [Matrix.J, Matrix.fromBlocks_transpose, Matrix.fromBlocks_multiply, hE]

/-- The standard alternating form of rank `2k` is a restriction of the one of rank `2G` exactly
    when `k ≤ G`. -/
theorem standard_form_factors_iff [Nontrivial R] {k G : ℕ} :
    (∃ P : Matrix (Fin G ⊕ Fin G) (Fin k ⊕ Fin k) R,
      Pᵀ * Matrix.J (Fin G) R * P = Matrix.J (Fin k) R) ↔ k ≤ G :=
  ⟨fun ⟨P, h⟩ => genus_le_of_form_factors _ _ P (Matrix.isUnit_det_J (Fin k) R) h,
    standard_form_factors⟩

end Form

/-! ## The torus knots within the bound -/

/-- Seifert genus `g(T_{m,n}) = (m - 1)(n - 1) / 2` of a torus knot `T_{m,n}`. -/
def seifertGenus (m n : ℕ) : ℕ := (m - 1) * (n - 1) / 2

/-- Coprime natural numbers cannot both be even, so at least one is odd. -/
-- Ref: [turaev2010] Turaev, "Quantum Invariants of Knots and 3-Manifolds," de Gruyter 2010
theorem coprime_odd_left_or_right {m n : ℕ} (hcop : Nat.Coprime m n) :
    m % 2 = 1 ∨ n % 2 = 1 := by
  by_contra h
  push_neg at h
  have hm2 : 2 ∣ m := Nat.dvd_of_mod_eq_zero (by omega)
  have hn2 : 2 ∣ n := Nat.dvd_of_mod_eq_zero (by omega)
  have h21 : 2 ∣ 1 := hcop.gcd_eq_one ▸ Nat.dvd_gcd hm2 hn2
  omega

/-- Because at least one of two coprime parameters `m, n` is odd, `(m - 1)(n - 1)`
    is always even, so `2 * seifertGenus m n = (m - 1) * (n - 1)` holds with no
    integer-division rounding loss. -/
-- Ref: [turaev2010] Turaev, "Quantum Invariants of Knots and 3-Manifolds," de Gruyter 2010
theorem two_mul_seifertGenus_of_coprime {m n : ℕ} (hcop : Nat.Coprime m n) :
    2 * seifertGenus m n = (m - 1) * (n - 1) := by
  unfold seifertGenus
  rcases Nat.eq_zero_or_pos m with rfl | hmpos
  · simp
  rcases Nat.eq_zero_or_pos n with rfl | hnpos
  · simp
  have hdvd : 2 ∣ (m - 1) * (n - 1) := by
    rcases coprime_odd_left_or_right hcop with hm_odd | hn_odd
    · exact dvd_mul_of_dvd_left ⟨(m - 1) / 2, by omega⟩ (n - 1)
    · exact dvd_mul_of_dvd_right ⟨(n - 1) / 2, by omega⟩ (m - 1)
  exact Nat.mul_div_cancel' hdvd

/-- Explicit parameter bounds for any coprime torus knot `T_{m,n}` (`2 ≤ m < n`)
    with Seifert genus `g(T_{m,n}) ≤ g`:
    `(m - 1)(n - 1) ≤ 2g`, `m ≤ 2g + 1`, and `n ≤ 2g + 1`. -/
-- Ref: [leitner2026] Ch. 5, §torus-knot-generators
theorem torus_knot_bounds_of_seifertGenus_le {g m n : ℕ}
    (hm : 2 ≤ m) (hmn : m < n) (hcop : Nat.Coprime m n)
    (hg : seifertGenus m n ≤ g) :
    (m - 1) * (n - 1) ≤ 2 * g ∧ m ≤ 2 * g + 1 ∧ n ≤ 2 * g + 1 := by
  have h2 : 2 * seifertGenus m n = (m - 1) * (n - 1) :=
    two_mul_seifertGenus_of_coprime hcop
  have hprod : (m - 1) * (n - 1) ≤ 2 * g := by omega
  have hn1_le : n - 1 ≤ (m - 1) * (n - 1) := by
    simpa using Nat.mul_le_mul_right (n - 1) (by omega : 1 ≤ m - 1)
  refine ⟨hprod, by omega, by omega⟩

/-- The set of nontrivial coprime torus-knot parameter pairs `(m, n)` (`2 ≤ m < n`,
    `gcd(m, n) = 1`) whose Seifert genus is at most `g`. -/
def torusKnotPairs (g : ℕ) : Set (ℕ × ℕ) :=
  { pq | 2 ≤ pq.1 ∧ pq.1 < pq.2 ∧ Nat.Coprime pq.1 pq.2 ∧ seifertGenus pq.1 pq.2 ≤ g }

/-- Computable finite enumeration of all coprime torus-knot generators up to
    Seifert genus `g`, cut out inside `[2, 2g + 1] × [2, 2g + 1]`. -/
def torusKnotFinset (g : ℕ) : Finset (ℕ × ℕ) :=
  (Finset.Icc 2 (2 * g + 1) ×ˢ Finset.Icc 2 (2 * g + 1)).filter
    (fun pq => pq.1 < pq.2 ∧ Nat.Coprime pq.1 pq.2 ∧ seifertGenus pq.1 pq.2 ≤ g)

/-- Exact equivalence between membership in the computable `torusKnotFinset g`
    and the mathematical set `torusKnotPairs g`, valid for all `g : ℕ`. -/
-- Ref: [leitner2026] Ch. 5, §torus-knot-generators
theorem mem_torusKnotFinset_iff (g : ℕ) (pq : ℕ × ℕ) :
    pq ∈ torusKnotFinset g ↔ pq ∈ torusKnotPairs g := by
  unfold torusKnotFinset torusKnotPairs
  simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_Icc, Set.mem_setOf_eq]
  constructor
  · rintro ⟨⟨⟨hm, _⟩, _⟩, hmn, hcop, hg⟩
    exact ⟨hm, hmn, hcop, hg⟩
  · rintro ⟨hm, hmn, hcop, hg⟩
    obtain ⟨_, hm_ub, hn_ub⟩ := torus_knot_bounds_of_seifertGenus_le hm hmn hcop hg
    exact ⟨⟨⟨hm, hm_ub⟩, ⟨by omega, hn_ub⟩⟩, hmn, hcop, hg⟩

/-- **Finiteness of the `T_{m,n}` generator set** (`prop:torus-knot-generators`):
    for **every** surface genus `g : ℕ`, the set `torusKnotPairs g` of coprime
    torus knots `T_{m,n}` (`2 ≤ m < n`, `gcd(m, n) = 1`, `g(T_{m,n}) ≤ g`) is
    finite (`Set.Finite`), witnessed explicitly by `torusKnotFinset g`. -/
-- Ref: [leitner2026] Ch. 5, §torus-knot-generators
-- Ref: [turaev2010] Turaev, "Quantum Invariants of Knots and 3-Manifolds," de Gruyter 2010
theorem torus_knot_generators_finite (g : ℕ) :
    (torusKnotPairs g).Finite ∧
    ∃ (S : Finset (ℕ × ℕ)),
      ∀ m n, 2 ≤ m → m < n → Nat.Coprime m n →
        seifertGenus m n ≤ g → (m, n) ∈ S := by
  have hfin : (torusKnotPairs g).Finite := by
    refine (torusKnotFinset g).finite_toSet.subset ?_
    intro pq hpq
    exact Finset.mem_coe.mpr ((mem_torusKnotFinset_iff g pq).mpr hpq)
  refine ⟨hfin, torusKnotFinset g, ?_⟩
  intro m n hm hmn hcop hg
  exact (mem_torusKnotFinset_iff g (m, n)).mpr ⟨hm, hmn, hcop, hg⟩

/-- The six nontrivial coprime torus knots `(m, n)` satisfying
    `(m - 1)(n - 1) ≤ 8` on Bring's surface (`g = 4`, `χ_eu = -6`). -/
def bringsTorusKnotFinset : Finset (ℕ × ℕ) :=
  {(2, 3), (2, 5), (2, 7), (2, 9), (3, 4), (3, 5)}

/-- Full torus-knot seed set `𝒢` at genus `g`, adjoining the unknot `T_{1,0} = (1, 0)`
    to `torusKnotFinset g`. -/
def fullTorusGeneratorFinset (g : ℕ) : Finset (ℕ × ℕ) :=
  insert (1, 0) (torusKnotFinset g)

/-- **Exact enumeration at Bring's genus `g = 4`**:
    `torusKnotFinset 4` consists of the exact six coprime pairs
    `{(2, 3), (2, 5), (2, 7), (2, 9), (3, 4), (3, 5)}`, and adjoining the
    unknot `T_{1,0} = (1, 0)` gives `|𝒢| = 7`. -/
-- Ref: [leitner2026] Ch. 5, §torus-knot-generators
theorem brings_torus_knot_generators_eq :
    torusKnotFinset 4 = bringsTorusKnotFinset ∧
    (torusKnotFinset 4).card = 6 ∧
    (1, 0) ∉ torusKnotFinset 4 ∧
    (fullTorusGeneratorFinset 4).card = 7 := by
  decide

/-- **`prop:torus-knot-generators`, bundled.** Over every nontrivial commutative ring, a form of
    rank `2k` with invertible determinant that factors through a form of rank `2G` has `k ≤ G`, and
    the standard form of rank `2k` is such a restriction of the one of rank `2G` exactly when
    `k ≤ G`.  The coprime torus knots of Seifert genus at most `G` are finite in number, at `G = 4`
    they are exactly the six pairs `bringsTorusKnotFinset`, and with the unknot there are seven. -/
-- Ref: [leitner2026] Ch. 5, §torus-knot-generators
theorem torus_knot_generators (R : Type*) [CommRing R] [Nontrivial R] :
    (∀ (k G : ℕ) (B : Matrix (Fin k ⊕ Fin k) (Fin k ⊕ Fin k) R)
      (J : Matrix (Fin G ⊕ Fin G) (Fin G ⊕ Fin G) R) (P : Matrix (Fin G ⊕ Fin G) (Fin k ⊕ Fin k) R),
      IsUnit B.det → P.transpose * J * P = B → k ≤ G) ∧
    (∀ k G : ℕ, (∃ P : Matrix (Fin G ⊕ Fin G) (Fin k ⊕ Fin k) R,
      P.transpose * Matrix.J (Fin G) R * P = Matrix.J (Fin k) R) ↔ k ≤ G) ∧
    (∀ G : ℕ, (torusKnotPairs G).Finite) ∧
    (∀ pq : ℕ × ℕ, pq ∈ torusKnotPairs 4 ↔ pq ∈ bringsTorusKnotFinset) ∧
    (fullTorusGeneratorFinset 4).card = 7 := by
  obtain ⟨hEq, -, -, h7⟩ := brings_torus_knot_generators_eq
  refine ⟨fun _ _ B J P hB h => genus_le_of_form_factors B J P hB h,
    fun _ _ => standard_form_factors_iff, fun G => (torus_knot_generators_finite G).1,
    fun pq => ?_, h7⟩
  rw [← mem_torusKnotFinset_iff, hEq]

end QOU.Torsion
