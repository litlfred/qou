import BraidKnotOctonion.HeckeSplitQuantumIntegers
import BraidKnotOctonion.JMProjector

/-!
# The idempotent of a standard tableau when the quantum integers are units

Let `R` be a commutative ring and `q` a unit of `R` such that `[1]_q, …, [n+1]_q` are units. For a
standard tableau `T` with `n + 1` cells, `pathIdem T` is the Lagrange product in the Jucys–Murphy
elements of `H_{n+1}(q)` at the contents of `T`, over the contents at distance at most `n + 1`. Under
the splitting of `H_{n+1}(q)` it is the projection to the coordinate of `T` (`apply_pathIdem`). So the
`pathIdem T` are orthogonal idempotents with sum `1`, and the Jucys–Murphy elements act on them by the
contents.

`q` may be a root of unity of large order, and `q = 1` is allowed.
-/

set_option autoImplicit false

namespace QOU.WenzlPath

open Finset QOU.SchurWeyl QOU.SchurWeyl.TableauCells QOU.SchurWeyl.JMProjector
open QOU.SchurWeyl.HeckeSeparable QOU.SchurWeyl.HeckeSplit
open QOU.Mathlib (StandardYoungTableau partitionShape)
open MathlibExt.SymmetricCasimir

variable {R : Type*} [CommRing R] (q qi : R)

/-- `[1]_q, …, [N]_q` are units. Here `q^{m-1} [m]_q = 1 + q² + ⋯ + q^{2(m-1)}`. -/
def Regular (N : ℕ) : Prop := ∀ m, 1 ≤ m → m ≤ N → IsUnit (∑ i ∈ range m, q ^ (2 * i))

/-- The pairs `(k, d)` with `k ≤ n` and `d` a content other than that of `k + 1` in `T`, at distance
at most `n + 1`. -/
def nodes {n : ℕ} (T : Tab n) : List (ℕ × ℤ) :=
  (List.range (n + 1)).flatMap fun k =>
    ((contentRange n).filter fun d =>
      1 ≤ (T.content k - d).natAbs ∧ (T.content k - d).natAbs ≤ n + 1).map (k, ·)

theorem mem_nodes {n : ℕ} {T : Tab n} {k : ℕ} {d : ℤ} :
    (k, d) ∈ nodes T ↔ k ≤ n ∧ d ∈ contentRange n ∧
      1 ≤ (T.content k - d).natAbs ∧ (T.content k - d).natAbs ≤ n + 1 := by
  simp [nodes, Nat.lt_succ_iff]

/-- **The idempotent of the standard tableau `T`**: the product of
`(L̃_k - q^d [d]) / (q^c [c] - q^d [d])` over the nodes `(k, d)`, with `c` the content of `k + 1` in
`T`. -/
noncomputable def pathIdem {n : ℕ} (T : Tab n) : Hecke R q qi n :=
  ((nodes T).map fun x => Ring.inverse (num q qi (T.content x.1) - num q qi x.2) •
    (jm q qi n x.1 - num q qi x.2 • 1)).prod

variable {q qi} {n : ℕ}

theorem isUnit_num_sub' (hqi : q * qi = 1) {N : ℕ} (hN : Regular q N) {c d : ℤ}
    (h1 : 1 ≤ (c - d).natAbs) (h2 : (c - d).natAbs ≤ N) :
    IsUnit (num q qi c - num q qi d) :=
  isUnit_num_sub ⟨q, qi, hqi, (mul_comm qi q).trans hqi⟩ hN c d h1 h2

section Split

variable (e : Hecke R q qi n ≃ₐ[R]
    ∀ lam : Nat.Partition (n + 1), Module.End R (StandardYoungTableau (partitionShape lam) → R))
  (he : ∀ (s : Tab n), ∀ k ≤ n,
    e (jm q qi n k) s.1 (Pi.single s.2 1) = num q qi (s.content k) • Pi.single s.2 1)

include he in
theorem apply_prod (T S : Tab n) : ∀ l : List (ℕ × ℤ), (∀ x ∈ l, x.1 ≤ n) →
    e ((l.map fun x => Ring.inverse (num q qi (T.content x.1) - num q qi x.2) •
        (jm q qi n x.1 - num q qi x.2 • 1)).prod) S.1 (Pi.single S.2 1) =
      ((l.map fun x => Ring.inverse (num q qi (T.content x.1) - num q qi x.2) *
        (num q qi (S.content x.1) - num q qi x.2)).prod) • Pi.single S.2 1
  | [], _ => by simp
  | x :: l, hl => by
    have h := he S x.1 (hl x List.mem_cons_self)
    rw [List.map_cons, List.prod_cons, List.map_cons, List.prod_cons, map_mul, Pi.mul_apply,
      Module.End.mul_apply, apply_prod T S l fun y hy => hl y (List.mem_cons_of_mem _ hy),
      map_smul, map_smul, map_sub, map_smul, map_one]
    simp only [Pi.smul_apply, Pi.sub_apply, Pi.one_apply, LinearMap.smul_apply, LinearMap.sub_apply,
      Module.End.one_apply, h, ← sub_smul, smul_smul]
    congr 1; ring

include he in
/-- **The idempotent of `T` is the coordinate projection of `T`.** -/
theorem apply_pathIdem (hqi : q * qi = 1) (hN : Regular q (n + 1)) (T : Tab n) :
    e (pathIdem q qi T) = Pi.single T.1 (elem T.2 T.2) := by
  funext mu
  refine LinearMap.pi_ext' fun S => LinearMap.ext_ring ?_
  change e (pathIdem q qi T) mu (Pi.single S 1) = _
  rw [pathIdem, apply_prod e he T ⟨mu, S⟩ _ fun x hx =>
    (mem_nodes.1 (show (x.1, x.2) ∈ nodes T from hx)).1]
  by_cases h : (⟨mu, S⟩ : Tab n) = T
  · subst h
    rw [Pi.single_eq_same, List.prod_eq_one, one_smul]
    · change _ = elem S S (Pi.single S 1)
      rw [elem_apply, Pi.single_eq_same, one_smul]
    · intro y hy
      obtain ⟨x, hx, rfl⟩ := List.mem_map.1 hy
      obtain ⟨-, -, h1, h2⟩ := mem_nodes.1 (show (x.1, x.2) ∈ nodes _ from hx)
      exact Ring.inverse_mul_cancel _ (isUnit_num_sub' hqi hN h1 h2)
  · obtain ⟨k, hk, h1, h2⟩ := Tab.exists_content_ne (Ne.symm h)
    have h3 : Tab.content (⟨mu, S⟩ : Tab n) k ∈ contentRange n :=
      contentVec_mem (n := n) (partitionShape_card_succ mu) S (mem_range.2 (Nat.lt_succ_of_le hk))
    rw [List.prod_eq_zero (List.mem_map.2 ⟨(k, Tab.content (⟨mu, S⟩ : Tab n) k),
      mem_nodes.2 ⟨hk, h3, h1, h2⟩, by rw [sub_self, mul_zero]⟩), zero_smul]
    obtain ⟨lam, T⟩ := T
    by_cases hmu : mu = lam
    · subst hmu
      have hST : T ≠ S := fun h' => h (by rw [h'])
      rw [Pi.single_eq_same]
      change _ = elem T T (Pi.single S 1)
      rw [elem_apply, Pi.single_eq_of_ne hST, zero_smul]
    · rw [Pi.single_eq_of_ne hmu]; rfl

end Split

section Family

variable (hqi : q * qi = 1) (hN : Regular q (n + 1))

include hqi hN

theorem pathIdem_mul_self (T : Tab n) :
    pathIdem q qi T * pathIdem q qi T = pathIdem q qi T := by
  obtain ⟨e, he⟩ := exists_split_quantum_integers q qi hqi n hN
  apply e.injective
  rw [map_mul, apply_pathIdem e he hqi hN, ← Pi.single_mul, elem_mul_elem]

theorem pathIdem_mul_of_ne {S T : Tab n} (h : S ≠ T) :
    pathIdem q qi S * pathIdem q qi T = 0 := by
  obtain ⟨e, he⟩ := exists_split_quantum_integers q qi hqi n hN
  apply e.injective
  rw [map_mul, map_zero, apply_pathIdem e he hqi hN, apply_pathIdem e he hqi hN]
  obtain ⟨lam, S⟩ := S
  obtain ⟨mu, T⟩ := T
  by_cases hl : lam = mu
  · subst hl
    have hST : S ≠ T := fun h' => h (by rw [h'])
    rw [← Pi.single_mul]
    have : (elem S S * elem T T : Module.End R _) = 0 := by
      refine LinearMap.ext fun v => ?_
      simp [elem_apply, Pi.single_eq_of_ne hST]
    rw [this, Pi.single_zero]
  · funext nu
    rw [Pi.mul_apply, Pi.zero_apply]
    by_cases hnu : nu = lam
    · subst hnu; rw [Pi.single_eq_of_ne hl, mul_zero]
    · rw [Pi.single_eq_of_ne hnu, zero_mul]

/-- The idempotents of one shape add up to the unit of the block. -/
theorem apply_sum_shape (e : Hecke R q qi n ≃ₐ[R]
      ∀ lam : Nat.Partition (n + 1), Module.End R (StandardYoungTableau (partitionShape lam) → R))
    (he : ∀ (s : Tab n), ∀ k ≤ n,
      e (jm q qi n k) s.1 (Pi.single s.2 1) = num q qi (s.content k) • Pi.single s.2 1)
    (lam : Nat.Partition (n + 1)) :
    e (∑ T, pathIdem q qi (⟨lam, T⟩ : Tab n)) = Pi.single lam 1 := by
  rw [map_sum]
  simp only [apply_pathIdem e he hqi hN]
  rw [← sum_elem]
  exact (map_sum (AddMonoidHom.single (fun lam : Nat.Partition (n + 1) =>
    Module.End R (StandardYoungTableau (partitionShape lam) → R)) lam) _ _).symm

theorem sum_pathIdem : ∑ T : Tab n, pathIdem q qi T = 1 := by
  obtain ⟨e, he⟩ := exists_split_quantum_integers q qi hqi n hN
  apply e.injective
  rw [Fintype.sum_sigma, map_sum, map_one]
  simp only [apply_sum_shape hqi hN e he]
  exact univ_sum_single (1 : ∀ lam : Nat.Partition (n + 1),
    Module.End R (StandardYoungTableau (partitionShape lam) → R))

/-- `p_T x p_T` is a multiple of `p_T`, for every `x`: the idempotent is minimal. -/
theorem pathIdem_mul_mul (T : Tab n) (x : Hecke R q qi n) :
    ∃ r : R, pathIdem q qi T * x * pathIdem q qi T = r • pathIdem q qi T := by
  obtain ⟨e, he⟩ := exists_split_quantum_integers q qi hqi n hN
  refine ⟨e x T.1 (Pi.single T.2 1) T.2, e.injective ?_⟩
  rw [map_mul, map_mul, map_smul, apply_pathIdem e he hqi hN]
  funext mu
  by_cases h : mu = T.1
  · subst h
    simp only [Pi.mul_apply, Pi.smul_apply, Pi.single_eq_same]
    exact elem_mul_mul _ _ _ _ _
  · simp only [Pi.mul_apply, Pi.smul_apply, Pi.single_eq_of_ne h, mul_zero, smul_zero]

theorem jm_mul_pathIdem (T : Tab n) {k : ℕ} (hk : k ≤ n) :
    jm q qi n k * pathIdem q qi T = num q qi (T.content k) • pathIdem q qi T := by
  obtain ⟨e, he⟩ := exists_split_quantum_integers q qi hqi n hN
  apply e.injective
  rw [map_mul, map_smul, apply_pathIdem e he hqi hN]
  funext mu
  by_cases h : mu = T.1
  · subst h
    simp only [Pi.mul_apply, Pi.smul_apply, Pi.single_eq_same]
    refine LinearMap.ext fun v => ?_
    rw [Module.End.mul_apply, elem_apply, map_smul, he T k hk, LinearMap.smul_apply, elem_apply,
      smul_comm]
  · simp only [Pi.mul_apply, Pi.smul_apply, Pi.single_eq_of_ne h, mul_zero, smul_zero]

theorem pathIdem_mul_jm (T : Tab n) {k : ℕ} (hk : k ≤ n) :
    pathIdem q qi T * jm q qi n k = num q qi (T.content k) • pathIdem q qi T := by
  calc pathIdem q qi T * jm q qi n k
      = ∑ S, pathIdem q qi T * (jm q qi n k * pathIdem q qi S) := by
        rw [← mul_sum, ← mul_sum, sum_pathIdem hqi hN, mul_one]
    _ = _ := by
        rw [sum_eq_single T]
        · rw [jm_mul_pathIdem hqi hN T hk, mul_smul_comm, pathIdem_mul_self hqi hN]
        · intro S _ hS
          rw [jm_mul_pathIdem hqi hN S hk, mul_smul_comm, pathIdem_mul_of_ne hqi hN hS.symm,
            smul_zero]
        · exact fun h => absurd (mem_univ T) h

end Family

end QOU.WenzlPath
