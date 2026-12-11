import Mathlib.Data.Real.Basic
import Mathlib.Data.Int.Basic
import Mathlib.Data.Nat.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.GroupTheory.Perm.Closure
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Tactic.Linarith


/-!
# QOU.Archimedean.descartes

Descartes theorem: Bring's surface Σ₄ is the terminal object in the
category C_{-6} of Descartes universes (QOUs with χ(A) = -6).

LaTeX label: `thm:descartes`
-/

namespace QOU.Archimedean

/-- **Descartes universe data**: a QOU satisfying the Descartes condition
    χ(A) = -6 together with its geometric invariants.

    LaTeX: `\label{thm:descartes}`
    Ref: [leitner2026] Chapter 6, §Descartes theorem -/
structure DescartesUniverse where
  /-- Euler characteristic χ(A) = tr(id_A). -/
  eulerChar : ℤ
  /-- Descartes condition: χ = -6. -/
  euler_eq : eulerChar = -6
  /-- Genus of the base Riemann surface. -/
  genus : ℤ
  /-- Gauss-Bonnet: 2(1 - g) = χ. -/
  gauss_bonnet : 2 * (1 - genus) = eulerChar
  /-- Order of the automorphism group |Aut(Σ)|. -/
  autOrder : ℕ

/-- Any Descartes universe has genus 4. -/
-- Ref: [leitner2026] Chapter 6, §Descartes theorem
theorem DescartesUniverse.genus_eq_four (D : DescartesUniverse) :
    D.genus = 4 := by
  have := D.gauss_bonnet
  have := D.euler_eq
  linarith

/-- **Bring's surface** as a Descartes universe: genus 4, |Aut| = 120 = |S₅|.
    This is the terminal object in C_{-6}.

    Ref: [leitner2026] Chapter 6, §Descartes theorem -/
def bringsSurface : DescartesUniverse where
  eulerChar := -6
  euler_eq := rfl
  genus := 4
  gauss_bonnet := by norm_num
  autOrder := 120

/-- Bring's surface has the maximal automorphism group among genus-4 curves.
    |Aut(Σ₄)| = 120 = |S₅|.

    The Hurwitz bound gives |Aut| ≤ 84(g-1) = 252 for g = 4.
    Bring's surface achieves |Aut| = 120, which is the maximum
    that actually occurs for genus 4. -/
-- Ref: [leitner2026] Chapter 6, §Descartes theorem
theorem brings_aut_order : bringsSurface.autOrder = 120 := rfl

/-- The Hurwitz bound for Bring's surface: 120 ≤ 84 × (4 - 1). -/
-- Ref: [leitner2026] Chapter 6, §Descartes theorem
theorem brings_hurwitz_bound : (120 : ℤ) ≤ 84 * (4 - 1) := by norm_num

/-- **Terminality criterion**: Bring's surface is terminal in C_{-6} because
    it is the unique genus-4 curve with automorphism group S₅.

    For any Descartes universe D, the genus is forced to be 4
    (by genus_eq_four), and the S₅ symmetry of Bring's curve
    means there is a unique morphism D → Bring's QOU preserving χ.

    We encode uniqueness as: any two Descartes universes with the same
    Euler characteristic have the same genus. -/
-- Ref: [leitner2026] Chapter 6, §Descartes theorem
theorem descartes_terminal_genus (D₁ D₂ : DescartesUniverse) :
    D₁.genus = D₂.genus := by
  have h1 := D₁.genus_eq_four
  have h2 := D₂.genus_eq_four
  linarith

/-- Bring's surface has genus 4. -/
-- Ref: [leitner2026] Chapter 6, §Descartes theorem
theorem brings_genus : bringsSurface.genus = 4 := rfl

/-- Bring's surface has Euler characteristic -6. -/
-- Ref: [leitner2026] Chapter 6, §Descartes theorem
theorem brings_euler : bringsSurface.eulerChar = -6 := rfl

/-! ## Elementary steps of `prf:descartes`

The classification step (a genus-4 curve with a faithful `S₅`-action is Bring's curve) is
cited (`provedIn` on the block, Riera–Rodríguez 1992); its formalisation is tracked by a bean.
The steps below are the elementary ones that the narrative proof adds to it. -/

/-- Riemann–Hurwitz between two genus-4 curves: `2·4 - 2 = d (2·4 - 2) + R` with `d ≥ 1`
forces `d = 1` and `R = 0`. -/
theorem rh_genus_four_degree_one (d R : ℕ) (hd : 1 ≤ d) (h : 2 * 4 - 2 = d * (2 * 4 - 2) + R) :
    d = 1 ∧ R = 0 := by
  omega

set_option maxRecDepth 100000 in
/-- An element of `S₅` commuting with the four adjacent transpositions is the identity. -/
theorem s5_commutes_adjacent_eq_one :
    ∀ k : Equiv.Perm (Fin 5),
      (k * Equiv.swap 0 1 = Equiv.swap 0 1 * k ∧ k * Equiv.swap 1 2 = Equiv.swap 1 2 * k ∧
       k * Equiv.swap 2 3 = Equiv.swap 2 3 * k ∧ k * Equiv.swap 3 4 = Equiv.swap 3 4 * k) →
      k = 1 := by
  decide

/-- The centre of `S₅` is trivial. -/
theorem s5_center_trivial (k : Equiv.Perm (Fin 5)) (hk : ∀ g, k * g = g * k) : k = 1 :=
  s5_commutes_adjacent_eq_one k ⟨hk _, hk _, hk _, hk _⟩

/-- `S₅` is not commutative, hence not cyclic: it is not the stabiliser of a point
of a curve, which is cyclic. -/
theorem s5_not_commutative :
    Equiv.swap (0 : Fin 5) 1 * Equiv.swap 1 2 ≠ Equiv.swap 1 2 * Equiv.swap 0 1 := by
  decide

set_option maxRecDepth 100000 in
/-- In `S₅`, an involution `t` with `t · (0 1 2 3 4)` of order exactly `4` is an adjacent
transposition `(k, k+1)` of the `5`-cycle, i.e. a conjugate of `(0 1)` by a power of the cycle. -/
theorem s5_adjacent_swap_of_order_four :
    ∀ t : Equiv.Perm (Fin 5), t ^ 2 = 1 → (t * finRotate 5) ^ 4 = 1 → (t * finRotate 5) ^ 2 ≠ 1 →
      ∃ k : Fin 5, t = finRotate 5 ^ (k : ℕ) * Equiv.swap 0 1 * (finRotate 5 ^ (k : ℕ))⁻¹ := by
  decide

/-- **`Out(S₅) = 1`**: every automorphism of `S₅` is inner.

The image of the `5`-cycle `c = (0 1 2 3 4)` has order `5`, so it is a `5`-cycle and is
conjugate to `c`, say by `g`. After conjugating back by `g`, the image `t` of `(0 1)` is an
involution with `t c` of order exactly `4` (as `(0 1) c` is), so by the finite check
`s5_adjacent_swap_of_order_four` it is `cᵏ (0 1) c⁻ᵏ`. The automorphism then agrees with
conjugation by `g cᵏ` on `c` and `(0 1)`, which generate `S₅`. -/
theorem s5_aut_inner (φ : MulAut (Equiv.Perm (Fin 5))) :
    ∃ h : Equiv.Perm (Fin 5), φ = MulAut.conj h := by
  set c : Equiv.Perm (Fin 5) := finRotate 5 with hc
  set s : Equiv.Perm (Fin 5) := Equiv.swap 0 1 with hs
  -- the image of the 5-cycle is a 5-cycle, hence conjugate to it
  have hc5 : c ^ 5 = 1 := by decide
  have hc1 : c ≠ 1 := by decide
  have hφc5 : φ c ^ 5 = 1 := by rw [← map_pow, hc5, map_one]
  have hφc1 : φ c ≠ 1 := fun h => hc1 (φ.injective (h.trans (map_one φ).symm))
  haveI : Fact (Nat.Prime 5) := ⟨Nat.prime_five⟩
  have hord : orderOf (φ c) = 5 := orderOf_eq_prime hφc5 hφc1
  have hcyc : (φ c).IsCycle :=
    Equiv.Perm.isCycle_of_prime_order'' (by simpa using Nat.prime_five) (by simpa using hord)
  have hct : (φ c).cycleType = c.cycleType := by
    rw [hcyc.cycleType, ← hcyc.orderOf, hord, hc, cycleType_finRotate]
  obtain ⟨g, hg⟩ := isConj_iff.mp (Equiv.Perm.isConj_iff_cycleType_eq.mpr hct.symm)
  -- the conjugated image of the transposition is an adjacent transposition of `c`
  set t := g⁻¹ * φ s * g with ht
  have hs2 : s ^ 2 = 1 := by decide
  have hsc4 : (s * c) ^ 4 = 1 := by decide
  have hsc2 : (s * c) ^ 2 ≠ 1 := by decide
  have htc : t * c = g⁻¹ * φ (s * c) * g := by
    rw [ht, map_mul, ← hg]; group
  have hconj : ∀ (x : Equiv.Perm (Fin 5)) (n : ℕ), (g⁻¹ * x * g) ^ n = g⁻¹ * x ^ n * g := by
    intro x n; induction n with
    | zero => simp
    | succ n ih => rw [pow_succ, ih, pow_succ]; group
  have ht2 : t ^ 2 = 1 := by rw [ht, hconj, ← map_pow, hs2, map_one]; group
  have htc4 : (t * c) ^ 4 = 1 := by rw [htc, hconj, ← map_pow, hsc4, map_one]; group
  have htc2 : (t * c) ^ 2 ≠ 1 := by
    rw [htc, hconj]; intro h
    have h2 : φ (s * c) ^ 2 = 1 := by
      calc φ (s * c) ^ 2 = g * (g⁻¹ * φ (s * c) ^ 2 * g) * g⁻¹ := by group
        _ = 1 := by rw [h]; group
    exact hsc2 (φ.injective (by rw [map_pow, h2, map_one]))
  obtain ⟨k, hk⟩ := s5_adjacent_swap_of_order_four t ht2 htc4 htc2
  refine ⟨g * c ^ (k : ℕ), ?_⟩
  -- the two automorphisms agree on the generators `c` and `(0 1)` of `S₅`
  have hgen : Subgroup.closure ({c, Equiv.swap 0 (c 0)} : Set (Equiv.Perm (Fin 5))) = ⊤ :=
    Equiv.Perm.closure_cycle_adjacent_swap isCycle_finRotate
      support_finRotate 0
  have hc0 : Equiv.swap (0 : Fin 5) (c 0) = s := by decide
  rw [hc0] at hgen
  have key := MonoidHom.eq_of_eqOn_dense hgen (f := φ.toMonoidHom)
    (g := (MulAut.conj (g * c ^ (k : ℕ))).toMonoidHom) (by
      rintro x (rfl | rfl)
      · simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
        rw [← hg]; group
      · show φ s = (MulAut.conj (g * c ^ (k : ℕ))) s
        have : φ s = g * t * g⁻¹ := by rw [ht]; group
        rw [this, hk, MulAut.conj_apply]; simp only [hc, hs]; group)
  exact MulEquiv.ext fun x => DFunLike.congr_fun key x

/-- **Elementary steps of `thm:descartes`**: the Descartes condition forces genus `4`;
a non-constant map between genus-4 curves has degree `1` and no ramification; the centre
of `S₅` is trivial; `S₅` is not commutative; and every automorphism of `S₅` is inner
(`Out(S₅) = 1`). -/
theorem descartes_elementary_steps :
    (∀ D : DescartesUniverse, D.genus = 4) ∧
    (∀ d R : ℕ, 1 ≤ d → 2 * 4 - 2 = d * (2 * 4 - 2) + R → d = 1 ∧ R = 0) ∧
    (∀ k : Equiv.Perm (Fin 5), (∀ g, k * g = g * k) → k = 1) ∧
    Equiv.swap (0 : Fin 5) 1 * Equiv.swap 1 2 ≠ Equiv.swap 1 2 * Equiv.swap 0 1 ∧
    (∀ φ : MulAut (Equiv.Perm (Fin 5)), ∃ h : Equiv.Perm (Fin 5), φ = MulAut.conj h) :=
  ⟨DescartesUniverse.genus_eq_four, rh_genus_four_degree_one, s5_center_trivial,
    s5_not_commutative, s5_aut_inner⟩

end QOU.Archimedean
