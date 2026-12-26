import BraidKnotOctonion.WenzlPath.Corollary

/-!
# Markov traces and weights (Wenzl 1988, Proposition 3.3(a))

Let `R` be a commutative ring in which `q` and all `[m]_q` are units. A trace on the tower
`H_1(q) ⊂ H_2(q) ⊂ ⋯` takes one value `W_λ` on the path idempotents of the tableaux of shape `λ`
(`TraceTower.exists_isWeight`). It satisfies `tr(x e_n) = η tr(x)` for all `n` and `x ∈ H_n(q)` if and
only if

`∑_{t' = r} a_{d(t)} W_{λ(t)} = η W_{λ(r)}`

for all standard tableaux `r` (`TraceTower.isMarkov_iff`). For `x ∈ H_n(q)` write `x p_r e_n` as a sum
of `x p_t e_n p_u` with `t' = r`. The trace of such a term is zero for `t ≠ u`: either the shapes of `t`
and `u` differ, or those of `t'` and `u'` differ, or `t` and `u` have the same last box, and then
`p_t e_n p_u = 0`.
-/

set_option autoImplicit false

namespace QOU.WenzlPath

open Finset QOU.SchurWeyl QOU.SchurWeyl.TableauCells
open QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.HeckeSeparable QOU.SchurWeyl.HeckeSplit
open QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.JMProjector
open QOU.Mathlib (StandardYoungTableau partitionShape)
open MathlibExt.SymmetricCasimir (elem elem_apply)

variable {n : ℕ}

/-! ## Shapes -/

theorem mem_shape_iff (S : Tab n) (c : ℕ × ℕ) :
    c ∈ partitionShape S.1 ↔ ∃ k ≤ n, cellOf S.2 (k + 1) = c := by
  have hN := partitionShape_card_succ S.1
  constructor
  · intro hc
    have hc' := (YoungDiagram.mem_cells c).2 hc
    have hr := S.2.mapsTo_cells (mem_coe.2 hc')
    rw [hN] at hr
    obtain ⟨h1, h2⟩ : 1 ≤ S.2.entry c.1 c.2 ∧ S.2.entry c.1 c.2 ≤ n + 1 := hr
    exact ⟨S.2.entry c.1 c.2 - 1, by omega, by
      rw [Nat.sub_add_cancel h1]; exact cellOf_unique S.2 hc' rfl⟩
  · rintro ⟨k, hk, rfl⟩
    exact (YoungDiagram.mem_cells _).1 (cellOf_mem S.2 ⟨by omega, by omega⟩)

/-- The cell of the largest entry. -/
def top (T : Tab n) : ℕ × ℕ := cellOf T.2 (n + 1)

theorem top_not_mem {T : Tab (n + 1)} {S : Tab n} (h : Restricts T S) :
    top T ∉ partitionShape S.1 := by
  have hN := partitionShape_card_succ T.1
  rw [mem_shape_iff]
  rintro ⟨k, hk, e⟩
  rw [← h k hk] at e
  have e1 := entry_cellOf T.2 (k := k + 1) ⟨by omega, by omega⟩
  rw [e, top, entry_cellOf T.2 ⟨by omega, by omega⟩] at e1
  omega

theorem mem_shape_succ {T : Tab (n + 1)} {S : Tab n} (h : Restricts T S) (c : ℕ × ℕ) :
    c ∈ partitionShape T.1 ↔ c = top T ∨ c ∈ partitionShape S.1 := by
  rw [mem_shape_iff, mem_shape_iff]
  constructor
  · rintro ⟨k, hk, rfl⟩
    rcases Nat.lt_or_ge n k with h1 | h1
    · obtain rfl : k = n + 1 := by omega
      exact Or.inl rfl
    · exact Or.inr ⟨k, h1, (h k h1).symm⟩
  · rintro (rfl | ⟨k, hk, rfl⟩)
    · exact ⟨n + 1, le_rfl, rfl⟩
    · exact ⟨k, by omega, h k hk⟩

/-- The last box is determined by the shapes of `T` and `T'`. -/
theorem top_eq_of_shape {T U : Tab (n + 1)} {S S' : Tab n} (h : Restricts T S) (h' : Restricts U S')
    (e : T.1 = U.1) (e' : S.1 = S'.1) : top T = top U := by
  have h1 := (mem_shape_succ h (top T)).2 (Or.inl rfl)
  rw [e, mem_shape_succ h', ← e'] at h1
  exact h1.resolve_right (top_not_mem h)

/-! ## The path idempotents of one shape -/

variable {R : Type*} [CommRing R] {q qi : R}

section

variable (hqi : q * qi = 1) (hN : Regular q (n + 1))

include hqi hN

/-- Different shapes are in different blocks. -/
theorem pathIdem_mul_mul_of_shape_ne {T U : Tab n} (h : T.1 ≠ U.1) (x : Hecke R q qi n) :
    pathIdem q qi T * x * pathIdem q qi U = 0 := by
  obtain ⟨e, he⟩ := exists_split_quantum_integers q qi hqi n hN
  apply e.injective
  rw [map_mul, map_mul, map_zero, apply_pathIdem e he hqi hN, apply_pathIdem e he hqi hN]
  funext mu
  by_cases h1 : mu = T.1
  · subst h1
    simp only [Pi.mul_apply, Pi.single_eq_of_ne h, mul_zero, Pi.zero_apply]
  · simp only [Pi.mul_apply, Pi.single_eq_of_ne h1, zero_mul, Pi.zero_apply]

/-- A trace takes the same value on the idempotents of one shape. -/
theorem trace_pathIdem_eq (φ : Hecke R q qi n →ₗ[R] R) (hφ : ∀ x y, φ (x * y) = φ (y * x))
    {T U : Tab n} (h : T.1 = U.1) : φ (pathIdem q qi T) = φ (pathIdem q qi U) := by
  obtain ⟨e, he⟩ := exists_split_quantum_integers q qi hqi n hN
  obtain ⟨lam, T⟩ := T
  obtain ⟨mu, U⟩ := U
  obtain rfl : lam = mu := h
  have key : ∀ A B : StandardYoungTableau (partitionShape lam),
      e.symm (Pi.single lam (elem A B)) * e.symm (Pi.single lam (elem B A))
        = pathIdem q qi (⟨lam, A⟩ : Tab n) := fun A B => by
    rw [← map_mul, AlgEquiv.symm_apply_eq, apply_pathIdem e he hqi hN, ← Pi.single_mul]
    congr 1
    refine LinearMap.ext fun v => ?_
    rw [Module.End.mul_apply, elem_apply, elem_apply, elem_apply, Pi.smul_apply, Pi.single_eq_same,
      smul_eq_mul, mul_one]
  rw [← key T U, ← key U T, hφ]

end

section

variable (hqi : q * qi = 1) (hN : Regular q (n + 2))

include hqi hN

theorem pathIdem_projGen_of_top {T U : Tab (n + 1)} (hne : T ≠ U)
    (h : T.content (n + 1) = U.content (n + 1)) :
    pathIdem q qi T * projGen q qi (Fin.last n) * pathIdem q qi U = 0 := by
  have h1 := pathIdem_σ_pathIdem hqi hN T U (k := n) (Nat.lt_succ_self n)
  rw [pathIdem_mul_of_ne hqi hN hne, smul_zero, ← h] at h1
  have hu : IsUnit (num q qi (T.content (n + 1)) - num q qi (T.content n)) := by
    have hd := dist_ne_zero T (k := n) le_rfl
    have hd' := natAbs_dist_le T (k := n) le_rfl
    simp only [dist] at hd hd'
    exact isUnit_num_sub' hqi hN (by omega) (by omega)
  have h2 : pathIdem q qi T * Hecke.σ R q qi (n + 1) (Fin.last n) * pathIdem q qi U = 0 :=
    (hu.smul_eq_zero).1 h1
  rw [projGen, mul_smul_comm, smul_mul_assoc, mul_sub, sub_mul, mul_smul_comm, mul_smul_comm,
    smul_mul_assoc, smul_mul_assoc, mul_one, h2, pathIdem_mul_of_ne hqi hN hne, smul_zero, smul_zero,
    sub_zero, smul_zero]

/-- The terms `t ≠ u` do not contribute to the trace. -/
theorem trace_offdiag (φ : Hecke R q qi (n + 1) →ₗ[R] R) (hφ : ∀ x y, φ (x * y) = φ (y * x))
    (x : Hecke R q qi n) {T U : Tab (n + 1)} (hne : T ≠ U) :
    φ (heckeIncl R q qi n x * (pathIdem q qi T * projGen q qi (Fin.last n) * pathIdem q qi U))
      = 0 := by
  obtain ⟨S, hS⟩ := exists_restricts T
  obtain ⟨S', hS'⟩ := exists_restricts U
  by_cases h1 : T.1 = U.1
  · by_cases h2 : S.1 = S'.1
    · have h3 := top_eq_of_shape hS hS' h1 h2
      rw [pathIdem_projGen_of_top hqi hN hne, mul_zero, map_zero]
      rw [Tab.content, Tab.content]
      exact congrArg cellContent h3
    · have h3 := congrArg (heckeIncl R q qi n) (pathIdem_mul_mul_of_shape_ne hqi
        (hN.mono (Nat.le_succ _)) (Ne.symm h2) x)
      rw [map_mul, map_mul, map_zero] at h3
      rw [← mul_assoc, hφ, ← mul_assoc, ← mul_assoc, ← pathIdem_mul_incl hqi hN hS',
        ← incl_mul_pathIdem hqi hN hS, ← mul_assoc,
        mul_assoc (pathIdem q qi U) (heckeIncl R q qi n _) (heckeIncl R q qi n x),
        mul_assoc (pathIdem q qi U), h3, mul_zero, zero_mul, zero_mul, map_zero]
  · rw [← mul_assoc, hφ, ← mul_assoc, ← mul_assoc,
      pathIdem_mul_mul_of_shape_ne hqi hN (Ne.symm h1), zero_mul, map_zero]

/-- `tr(x p_r e_n) = ∑_{t' = r} a_{d(t)} tr(x p_t)`. -/
theorem trace_mul_projGen (φ : Hecke R q qi (n + 1) →ₗ[R] R) (hφ : ∀ x y, φ (x * y) = φ (y * x))
    (x : Hecke R q qi n) (S : Tab n) :
    φ (heckeIncl R q qi n x * heckeIncl R q qi n (pathIdem q qi S) * projGen q qi (Fin.last n))
      = ∑ T : Tab (n + 1) with Restricts T S,
          coeff q qi (dist T n) * φ (heckeIncl R q qi n x * pathIdem q qi T) := by
  rw [heckeIncl_pathIdem hqi hN, mul_sum, sum_mul, map_sum]
  refine sum_congr rfl fun T _ => ?_
  calc φ (heckeIncl R q qi n x * pathIdem q qi T * projGen q qi (Fin.last n))
      = ∑ U, φ (heckeIncl R q qi n x *
          (pathIdem q qi T * projGen q qi (Fin.last n) * pathIdem q qi U)) := by
        rw [← map_sum, ← mul_sum, ← mul_sum, sum_pathIdem hqi hN, mul_one, mul_assoc]
    _ = φ (heckeIncl R q qi n x *
          (pathIdem q qi T * projGen q qi (Fin.last n) * pathIdem q qi T)) :=
        sum_eq_single T (fun U _ hU => trace_offdiag hqi hN φ hφ x hU.symm)
          fun h => absurd (mem_univ T) h
    _ = _ := by
        have h := pathIdem_projGen hqi hN T (Nat.lt_succ_self n)
        rw [show projGen q qi (Fin.last n) = projGen q qi ⟨n, Nat.lt_succ_self n⟩ from rfl, h,
          mul_smul_comm, map_smul, smul_eq_mul]

/-- `tr(x p_t)` is the multiple `α(x)` of `tr(p_t)` with `p_r x p_r = α(x) p_r`, `r = t'`. -/
theorem trace_mul_pathIdem (φ : Hecke R q qi (n + 1) →ₗ[R] R)
    (hφ : ∀ x y, φ (x * y) = φ (y * x)) {x : Hecke R q qi n} {S : Tab n} {r : R}
    (hr : pathIdem q qi S * x * pathIdem q qi S = r • pathIdem q qi S) {T : Tab (n + 1)}
    (h : Restricts T S) :
    φ (heckeIncl R q qi n x * pathIdem q qi T) = r * φ (pathIdem q qi T) := by
  have h1 := congrArg (heckeIncl R q qi n) hr
  rw [map_mul, map_mul, map_smul] at h1
  have h2 : pathIdem q qi T * heckeIncl R q qi n x * pathIdem q qi T = r • pathIdem q qi T := by
    calc pathIdem q qi T * heckeIncl R q qi n x * pathIdem q qi T
        = pathIdem q qi T * heckeIncl R q qi n (pathIdem q qi S) * heckeIncl R q qi n x
            * (heckeIncl R q qi n (pathIdem q qi S) * pathIdem q qi T) := by
          rw [pathIdem_mul_incl hqi hN h, incl_mul_pathIdem hqi hN h]
      _ = pathIdem q qi T * (heckeIncl R q qi n (pathIdem q qi S) * heckeIncl R q qi n x
            * heckeIncl R q qi n (pathIdem q qi S)) * pathIdem q qi T := by simp only [mul_assoc]
      _ = _ := by
          rw [h1, mul_smul_comm, smul_mul_assoc, pathIdem_mul_incl hqi hN h,
            pathIdem_mul_self hqi hN]
  have h3 := congrArg φ h2
  rw [hφ (pathIdem q qi T * _), ← mul_assoc, pathIdem_mul_self hqi hN, hφ, map_smul,
    smul_eq_mul] at h3
  exact h3

end

/-! ## Traces on the tower -/

variable (q qi) in
/-- A normalised trace on `H_∞(q)`: compatible normalised traces on the `H_{n+1}(q)`. -/
structure TraceTower where
  tr : (n : ℕ) → Hecke R q qi n →ₗ[R] R
  tr_one : ∀ n, tr n 1 = 1
  tr_cyclic : ∀ n (x y : Hecke R q qi n), tr n (x * y) = tr n (y * x)
  tr_incl : ∀ n (x : Hecke R q qi n), tr (n + 1) (heckeIncl R q qi n x) = tr n x

namespace TraceTower

variable (τ : TraceTower q qi)

/-- `tr(x e_n) = η tr(x)` for all `n` and all `x ∈ H_n(q)`. -/
def IsMarkov (η : R) : Prop := ∀ n (x : Hecke R q qi n),
  τ.tr (n + 1) (heckeIncl R q qi n x * projGen q qi (Fin.last n)) = η * τ.tr n x

/-- `W` is the weight vector: the value of the trace on the minimal idempotents of the block `λ`. -/
def IsWeight (W : YoungDiagram → R) : Prop :=
  ∀ n (T : Tab n), τ.tr n (pathIdem q qi T) = W (partitionShape T.1)

variable (hqi : q * qi = 1) (hN : ∀ N, Regular q N)

include hqi hN

/-- Every trace has a weight vector. -/
theorem exists_isWeight : ∃ W, τ.IsWeight W := by
  have key : ∀ μ : YoungDiagram, ∃ w : R, ∀ n (T : Tab n), partitionShape T.1 = μ →
      τ.tr n (pathIdem q qi T) = w := fun μ => by
    by_cases h : ∃ (n : ℕ) (T : Tab n), partitionShape T.1 = μ
    · obtain ⟨n, T, rfl⟩ := h
      refine ⟨τ.tr n (pathIdem q qi T), fun m U hU => ?_⟩
      have h1 := partitionShape_card_succ T.1
      have h2 := partitionShape_card_succ U.1
      rw [hU, h1] at h2
      obtain rfl : n = m := by omega
      exact trace_pathIdem_eq hqi (hN _) _ (τ.tr_cyclic n)
        ((QOU.Mathlib.partitionShapeEquiv _).injective (Subtype.ext hU))
    · exact ⟨0, fun n T hT => absurd ⟨n, T, hT⟩ h⟩
  choose W hW using key
  exact ⟨W, fun n T => hW _ n T rfl⟩

/-- **Wenzl 1988, Proposition 3.3(a), over a commutative ring** in which `q` and all `[m]_q` are units.
A trace with weights `W` is a Markov trace with `tr(e_n) = η` if and only if
`∑_{t' = r} a_{d(t)} W_{λ(t)} = η W_{λ(r)}` for all standard tableaux `r`. -/
-- Ref: [wenzl1988] Proposition 3.3(a)
theorem isMarkov_iff {W : YoungDiagram → R} (hW : τ.IsWeight W) (η : R) :
    τ.IsMarkov η ↔ ∀ n (S : Tab n),
      ∑ T : Tab (n + 1) with Restricts T S, coeff q qi (dist T n) * W (partitionShape T.1)
        = η * W (partitionShape S.1) := by
  constructor
  · intro h n S
    rw [← hW, ← h n]
    have h1 := trace_mul_projGen hqi (hN _) (τ.tr (n + 1)) (τ.tr_cyclic _) 1 S
    simp only [map_one, one_mul] at h1
    rw [h1]
    exact sum_congr rfl fun T _ => by rw [hW]
  · intro h n x
    have h1 : heckeIncl R q qi n x * projGen q qi (Fin.last n)
        = ∑ S, heckeIncl R q qi n x * heckeIncl R q qi n (pathIdem q qi S)
            * projGen q qi (Fin.last n) := by
      rw [← sum_mul, ← mul_sum, ← map_sum, sum_pathIdem hqi (hN _), map_one, mul_one]
    have h2 : x = ∑ S, x * pathIdem q qi S := by
      rw [← mul_sum, sum_pathIdem hqi (hN _), mul_one]
    rw [h1, map_sum]
    conv_rhs => rw [h2, map_sum, mul_sum]
    refine sum_congr rfl fun S _ => ?_
    obtain ⟨r, hr⟩ := pathIdem_mul_mul hqi (hN (n + 1)) S x
    have h3 : τ.tr n (x * pathIdem q qi S) = r * W (partitionShape S.1) := by
      have h4 := congrArg (τ.tr n) hr
      rw [τ.tr_cyclic n (pathIdem q qi S * x), ← mul_assoc, pathIdem_mul_self hqi (hN _),
        τ.tr_cyclic, map_smul, smul_eq_mul, hW] at h4
      exact h4
    rw [trace_mul_projGen hqi (hN _) _ (τ.tr_cyclic _), h3, mul_left_comm, ← h n S, mul_sum]
    refine sum_congr rfl fun T hT => ?_
    rw [trace_mul_pathIdem hqi (hN _) _ (τ.tr_cyclic _) hr (mem_filter.1 hT).2, hW]
    ring

end TraceTower

end QOU.WenzlPath
