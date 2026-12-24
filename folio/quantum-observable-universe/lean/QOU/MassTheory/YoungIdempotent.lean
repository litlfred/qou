import QOU.MassTheory.HeckeRep
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Tactic

/-!
# Young Symmetric Idempotent for H_n(q)

The Young symmetric idempotent `e_{(n)}` is the element of the
Iwahori–Hecke algebra H_n(q) that projects onto the symmetric
(trivial) representation.

## Main definitions

- `CoxeterLength` — the Coxeter length ℓ(w) of a permutation w ∈ S_n
- `S3Perms` — explicit enumeration of S₃ (6 elements)
- `permToHeckeWord` — embed a permutation into H_n(q) via a reduced word
- `poincarePolynomial` — the Poincaré polynomial P_n(q²)
- `youngSymIdempotent` — the Young symmetric idempotent `e_{(n)}`

## Key properties

The Young symmetric idempotent satisfies:
1. `e_{(n)}² = P_n(q²) · e_{(n)}` (quasi-idempotent)
2. `σ_i · e_{(n)} = q · e_{(n)}` (eigenvalue property for symmetric rep)
3. `e_{(n)} · σ_i = q · e_{(n)}` (right eigenvalue property)

## References

- [murphy1992] G. Murphy, On the representation theory of the symmetric
  groups and associated Hecke algebras.
- [mathas1999] A. Mathas, Iwahori-Hecke Algebras and Schur Algebras
  of the Symmetric Group.
-/

namespace QOU.YoungIdempotent

open QOU.Archimedean Matrix

/-! ## §1  Coxeter length (inversion count) -/

/-- The Coxeter length of a permutation: the number of inversions.
    `ℓ(w) = #{(i, j) : i < j ∧ w(i) > w(j)}`. -/
def coxeterLength {n : ℕ} (w : Equiv.Perm (Fin n)) : ℕ :=
  ((Finset.univ.product Finset.univ).filter fun ij =>
    ij.1 < ij.2 ∧ w ij.1 > w ij.2).card

/-- The identity permutation has length 0. -/
theorem coxeterLength_one {n : ℕ} : coxeterLength (1 : Equiv.Perm (Fin n)) = 0 := by
  simp only [coxeterLength]
  rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  rintro ⟨a, b⟩ -
  simp only [Equiv.Perm.one_apply]
  exact fun ⟨h1, h2⟩ => absurd (h1.trans h2) (lt_irrefl _)

/-! ## §2  S₃ explicit enumeration -/

/-- The 6 elements of S₃ as permutations of Fin 3, with their
    Coxeter lengths and reduced words.

    | Element | Cycle notation | Length | Reduced word |
    |---------|---------------|--------|--------------|
    | e       | ()            | 0      | []           |
    | s₀      | (0 1)         | 1      | [0]          |
    | s₁      | (1 2)         | 1      | [1]          |
    | s₀s₁    | (0 1 2)       | 2      | [0, 1]       |
    | s₁s₀    | (0 2 1)       | 2      | [1, 0]       |
    | s₀s₁s₀  | (0 2)         | 3      | [0, 1, 0]    |
-/
def S3_reduced_words : List (List (Fin 2) × ℕ) :=
  [([],                 0),
   ([0],                1),
   ([1],                1),
   ([0, 1],             2),
   ([1, 0],             2),
   ([0, 1, 0],          3)]

/-- The number of elements in S₃. -/
theorem S3_card : S3_reduced_words.length = 6 := by decide

/-! ## §3  Poincaré polynomial -/

/-- The q²-integer `[n]_{q²} = 1 + q² + q⁴ + … + q^{2(n−1)}`
    as an element of `ℤ[t, t⁻¹]` where `q = t²`.

    This is the sum form — no division required, so it lives in
    the Laurent polynomial ring directly.

    `[n]_{q²} = Σ_{k=0}^{n-1} q^{2k} = Σ_{k=0}^{n-1} t^{4k}` -/
noncomputable def qSqInt (n : ℕ) : R_t :=
  (Finset.range n).sum fun k =>
    (q_from_t * q_from_t) ^ k   -- q^{2k} = (q²)^k = t^{4k}

/-- The Poincaré polynomial `P_n(q²) = ∑_{w ∈ S_n} q^{2ℓ(w)}`.

    This is the sum of `q^{2ℓ(w)}` over all permutations in S_n.
    It equals the q²-factorial: `P_n(q²) = [n]_{q²}!`.

    Recursion: `P_n = P_{n-1} · [n]_{q²}` where
    `[n]_{q²} = 1 + q² + q⁴ + … + q^{2(n-1)}`.

    For small n:
    - P₁ = 1
    - P₂ = 1 + q² = [2]_{q²}
    - P₃ = (1 + q²)(1 + q² + q⁴) = [2]_{q²} · [3]_{q²}
         = 1 + 2q² + 2q⁴ + q⁶ -/
noncomputable def poincarePolynomial : ℕ → R_t
  | 0 => 1
  | n + 1 => poincarePolynomial n * qSqInt (n + 1)

/-! ## §4  Young symmetric idempotent (for representations) -/

variable {d : ℕ}

/-- The Young symmetric idempotent evaluated in a representation.

    For a representation ρ : H_n(q) → End(V), the image of the
    Young symmetric idempotent is:

    `ρ(e_{(n)}) = ∑_{w ∈ S_n} q^{ℓ(w)} · ρ(T_w)`

    where `T_w` is the Hecke algebra element for permutation w
    (using any reduced word).

    For H₃(q), this is explicitly:
    `e_{(3)} = 1 + q·T₁ + q·T₂ + q²·T₁T₂ + q²·T₂T₁ + q³·T₁T₂T₁` -/
noncomputable def youngSymIdempotent3 (ρ : HeckeRep 3 d) :
    Matrix (Fin d) (Fin d) R_t :=
  let q := q_from_t
  let T₀ := ρ.gen 0
  let T₁ := ρ.gen 1
  -- e_{(3)} = I + q·T₀ + q·T₁ + q²·T₀T₁ + q²·T₁T₀ + q³·T₀T₁T₀
  1 + q • T₀ + q • T₁ +
  (q * q) • (T₀ * T₁) + (q * q) • (T₁ * T₀) +
  (q * q * q) • (T₀ * T₁ * T₀)

/-- General Young symmetric idempotent for H₂(q):
    `e_{(2)} = I + q · T₀`. -/
noncomputable def youngSymIdempotent2 (ρ : HeckeRep 2 d) :
    Matrix (Fin d) (Fin d) R_t :=
  1 + q_from_t • ρ.gen 0

/-! The Young symmetric idempotent satisfies the eigenvalue property:
    `σ_i · e_{(n)} = q · e_{(n)}` in the Hecke algebra.

    In a representation:
    `ρ(σ₀) · ρ(e_{(3)}) = q · ρ(e_{(3)})`

    This is the key property used for ordering independence:
    the Skein polynomial symmetrized by e_{(n)} depends only on
    the multiset of crossing weights, not their ordering.

    Proof strategy: expand σ₀ · e_{(3)} using the Hecke and braid
    relations to show each term contributes correctly.

    For each w ∈ S₃, σ₀ · T_w is either:
    - T_{s₀w} with ℓ(s₀w) = ℓ(w) + 1 (length increases), or
    - q · T_w + (q−q⁻¹) · T_{s₀w} with ℓ(s₀w) = ℓ(w) − 1 (Hecke reduction)

    Summing over S₃ with q^{ℓ(w)} weights produces q · e_{(3)}. -/
-- Ref: [mathas1999] Lemma 3.2 (m_μ T_w = q^ℓ(w) m_μ; proved general-n as `xComp_mul_Tw` in HeckeTemperleyLieb/MathasYoungEigen.lean)
-- Ref: [leitner2026] https://doi.org/10.xxxx/qou

/-- In any algebra, if `A² = h A + 1`, `q h = q² − 1` and `S = (1 + q A) X`, then `A S = q S`. -/
theorem mul_eq_smul_of_factor {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {q h : R}
    (hq : q * h = q * q - 1) {a x s : A} (ha : a * a = h • a + 1) (hs : s = (1 + q • a) * x) :
    a * s = q • s := by
  have h1 : a * (1 + q • a) = q • (1 + q • a) := by
    rw [mul_add, mul_one, mul_smul_comm, ha, smul_add, smul_smul, hq, sub_smul, one_smul,
      smul_add, smul_smul]
    abel
  rw [hs, ← mul_assoc, h1, smul_mul_assoc]

/-- The rank-3 symmetriser is an eigenvector of `a`: `S = (1 + q a)(1 + q b + q² b a)`. -/
theorem symmetriser3_eigen {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {q h : R}
    (hq : q * h = q * q - 1) {a b : A} (ha : a * a = h • a + 1) :
    a * (1 + q • a + q • b + (q * q) • (a * b) + (q * q) • (b * a) + (q * q * q) • (a * b * a)) =
      q • (1 + q • a + q • b + (q * q) • (a * b) + (q * q) • (b * a) +
        (q * q * q) • (a * b * a)) := by
  refine mul_eq_smul_of_factor hq ha (x := 1 + q • b + (q * q) • (b * a)) ?_
  simp only [add_mul, mul_add, one_mul, mul_one, smul_mul_assoc, mul_smul_comm, smul_add, smul_smul,
    mul_assoc]
  abel

theorem q_mul_HA : q_from_t * HA_t = q_from_t * q_from_t - 1 := by
  unfold HA_t
  rw [mul_sub, q_from_t_mul_q_inv_from_t]

/-- **Young-symmetric eigenvalue**: `σ_i · e_{(3)} = q · e_{(3)}` in every representation of
`H₃(q)`. -/
theorem youngSym3_eigenvalue (ρ : HeckeRep 3 d) (i : Fin 2) :
    ρ.gen i * youngSymIdempotent3 ρ = q_from_t • youngSymIdempotent3 ρ := by
  have hb : ρ.gen 0 * ρ.gen 1 * ρ.gen 0 = ρ.gen 1 * ρ.gen 0 * ρ.gen 1 :=
    ρ.braid_adj 0 (by norm_num) (by norm_num)
  fin_cases i
  · exact symmetriser3_eigen q_mul_HA (ρ.hecke_rel 0)
  · have h := symmetriser3_eigen q_mul_HA (b := ρ.gen 0) (ρ.hecke_rel 1)
    have hs : youngSymIdempotent3 ρ = 1 + q_from_t • ρ.gen 1 + q_from_t • ρ.gen 0 +
        (q_from_t * q_from_t) • (ρ.gen 1 * ρ.gen 0) + (q_from_t * q_from_t) • (ρ.gen 0 * ρ.gen 1) +
        (q_from_t * q_from_t * q_from_t) • (ρ.gen 1 * ρ.gen 0 * ρ.gen 1) := by
      rw [← hb]; unfold youngSymIdempotent3; abel_nf
    rw [hs]; exact h

end QOU.YoungIdempotent
