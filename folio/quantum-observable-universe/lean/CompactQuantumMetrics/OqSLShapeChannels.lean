import CompactQuantumMetrics.OqSLTrace

/-!
# The centre of the algebra of crossings, and the channels sorted by shape

The notation is that of `OqSLTrace`.

* `mem_center_iff`: the centre of the algebra of crossings of `M + 1` strands is spanned by the sums of the channels of one shape.
* `wtr_sum_unit`: the weighted trace of such a sum is the number of standard tableaux times the Schur polynomial.
* `exists_coeff`: the maps `E λ s t` span the algebra of crossings. The weighted trace of `p_λ X`, with `p_λ` the sum of the
  channels of shape `λ`, is the Schur polynomial times the sum of the diagonal coefficients of `X` at `λ`.
* `exists_shape_channels`: the splitting of `V^{⊗(M+1)}` with all these properties, stated without the Hecke algebra.
-/

set_option autoImplicit false

open scoped LaurentPolynomial
namespace QOU.AlgebraicSubstrate.OqMat.WordTower

open Finset Function SchurWeyl Braiding.JimboCoproduct MathlibExt.SymmetricCasimir
open SchurWeyl.HeckeSpecialization SchurWeyl.HeckeInclusion SchurWeyl.CharTableRing SchurWeyl.HeckeTensorFrobenius LittlewoodRichardson
open QOU.Mathlib (StandardYoungTableau partitionShape)
open QOU.Mathlib.RSSYTSchur (bsum)
open SchurWeyl.HeckeFrobenius (map_bsum)
open HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower (jimboDiag)

variable {n M : ℕ} {R : Type*} [CommRing R]

variable {q : Rˣ}

/-! ### The centre -/

/-- The sum of the channels of one shape. -/
theorem e_sum_unit (e : Spl q M) (l : Nat.Partition (M + 1)) : e (∑ s, unit e l s s) = Pi.single l 1 := by
  rw [map_sum]
  simp only [unit, e.apply_symm_apply]
  funext m
  rw [Finset.sum_apply]
  by_cases hm : m = l
  · subst hm
    simp only [Pi.single_eq_same]
    refine LinearMap.ext fun f => ?_
    rw [LinearMap.sum_apply]
    change ∑ d, f d • (Pi.single d 1 : StandardYoungTableau (partitionShape m) → R) = f
    exact (pi_eq_sum_univ' f).symm
  · simp only [Pi.single_eq_of_ne hm, sum_const_zero]

theorem sum_unit_comm (e : Spl q M) (l : Nat.Partition (M + 1)) (a : Hecke R ((q⁻¹ : Rˣ) : R) (q : R) M) :
    (∑ s, unit e l s s) * a = a * ∑ s, unit e l s s := by
  apply e.injective
  rw [map_mul, map_mul, e_sum_unit]
  funext m
  rw [Pi.mul_apply, Pi.mul_apply]
  by_cases hm : m = l
  · subst hm; rw [Pi.single_eq_same, one_mul, mul_one]
  · rw [Pi.single_eq_of_ne hm, zero_mul, mul_zero]

theorem range_tau (q : Rˣ) : (tau n q M).range = BB n q (M + 1) := by
  refine le_antisymm ?_ (Algebra.adjoin_le ?_)
  · rintro _ ⟨a, rfl⟩
    have ha : a ∈ Algebra.adjoin R (Set.range (Hecke.σ R ((q⁻¹ : Rˣ) : R) (q : R) M)) := by
      rw [adjoin_range_σ_eq_top]; trivial
    change tau n q M a ∈ BB n q (M + 1)
    induction ha using Algebra.adjoin_induction with
    | mem x hx => obtain ⟨i, rfl⟩ := hx; rw [tau_σ]; exact neg_mem (g_mem q i.2)
    | algebraMap r => rw [AlgHom.commutes]; exact Subalgebra.algebraMap_mem _ _
    | add x y _ _ hx hy => rw [map_add]; exact add_mem hx hy
    | mul x y _ _ hx hy => rw [map_mul]; exact mul_mem hx hy
  · rintro _ ⟨p, hp, rfl⟩
    exact ⟨-Hecke.σ R _ _ M ⟨p, hp⟩, by
      change tau n q M _ = _
      rw [map_neg, tau_σ, neg_neg]⟩

/-- **The centre of the algebra of crossings is spanned by the sums of the channels of one shape.** -/
theorem mem_center_iff (e : Spl q M) {X : Op R n (M + 1)} (hX : X ∈ BB n q (M + 1)) :
    (∀ Y ∈ BB n q (M + 1), X * Y = Y * X) ↔ ∃ r : Nat.Partition (M + 1) → R, X = ∑ l, r l • ∑ s, tau n q M (unit e l s s) := by
  rw [← range_tau] at hX ⊢
  constructor
  · intro hc
    obtain ⟨a, rfl⟩ := hX
    change ∀ Y ∈ (tau n q M).range, tau n q M a * Y = Y * tau n q M a at hc
    obtain ⟨b⟩ : Nonempty (∀ l : Nat.Partition (M + 1), StandardYoungTableau (partitionShape l)) := inferInstance
    refine ⟨fun l => e a l (Pi.single (b l) 1) (b l), ?_⟩
    have h1 : ∀ l s, tau n q M a * tau n q M (unit e l s s) =
        e a l (Pi.single (b l) 1) (b l) • tau n q M (unit e l s s) := fun l s => by
      have h2 := hc _ ⟨unit e l s (b l), rfl⟩
      change tau n q M a * tau n q M (unit e l s (b l)) = tau n q M (unit e l s (b l)) * tau n q M a at h2
      rw [← unit_mul_unit e l s (b l) s, map_mul, ← mul_assoc, h2, ← map_mul, ← map_mul, unit_mul_mul, map_smul, ← map_mul, unit_mul_unit]
    change tau n q M a = _
    calc tau n q M a = tau n q M a * tau n q M (∑ l, ∑ s, unit e l s s) := by rw [sum_unit, map_one, mul_one]
      _ = _ := by
        rw [map_sum, mul_sum]
        refine sum_congr rfl fun l _ => ?_
        rw [map_sum, mul_sum, smul_sum]
        exact sum_congr rfl fun s _ => h1 l s
  · rintro ⟨r, rfl⟩ _ ⟨b, rfl⟩
    change _ * tau n q M b = tau n q M b * _
    rw [sum_mul, mul_sum]
    refine sum_congr rfl fun l _ => ?_
    rw [smul_mul_assoc, mul_smul_comm, ← map_sum, ← map_mul, ← map_mul, sum_unit_comm]

theorem wtr_sum_unit (h : QUnits q M) {e : Spl q M} (he : ByContents e) (x : Fin n → R) (l : Nat.Partition (M + 1)) :
    wtr x (∑ s, tau n q M (unit e l s s)) = Fintype.card (StandardYoungTableau (partitionShape l)) * bsum (partitionShape l) n x := by
  change wtrₗ x _ = _
  rw [map_sum]
  change ∑ s, wtr x (tau n q M (unit e l s s)) = _
  simp only [wtr_unit h he, sum_const, card_univ, nsmul_eq_mul]

/-- **The maps `E λ s t` span the algebra of crossings**, and the trace on the channels of one shape reads off the diagonal
coefficients. -/
theorem exists_coeff (h : QUnits q M) {e : Spl q M} (he : ByContents e) {X : Op R n (M + 1)} (hX : X ∈ BB n q (M + 1)) :
    ∃ r : ∀ l : Nat.Partition (M + 1), StandardYoungTableau (partitionShape l) → StandardYoungTableau (partitionShape l) → R,
      X = ∑ l, ∑ s, ∑ t, r l s t • tau n q M (unit e l s t) ∧
      ∀ x l, wtr x ((∑ s, tau n q M (unit e l s s)) * X) = bsum (partitionShape l) n x * ∑ s, r l s s := by
  rw [← range_tau] at hX
  obtain ⟨a, rfl⟩ := hX
  refine ⟨fun l s t => e a l (Pi.single t 1) s, ?_, fun x l => ?_⟩
  · change tau n q M a = _
    conv_lhs => rw [HeckeSplit.eq_sum_unit e a]
    simp only [map_sum, map_smul]
  · change wtr x (_ * tau n q M a) = _
    rw [← map_sum, ← map_mul, sum_mul, map_sum, mul_sum]
    change wtrₗ x _ = _
    rw [map_sum]
    refine sum_congr rfl fun s _ => ?_
    change wtr x (tau n q M (unit e l s s * a)) = _
    have h1 : unit e l s s * a = unit e l s s * (unit e l s s * a) := by rw [← mul_assoc, unit_mul_unit]
    rw [h1, wtr_tau_cyclic, unit_mul_mul, map_smul, wtr_smul, wtr_unit h he, mul_comm]

/-- **The strands split into channels sorted by shape.** -/
theorem exists_shape_channels (n : ℕ) (h : QUnits q M) :
    ∃ E : ∀ l : Nat.Partition (M + 1), StandardYoungTableau (partitionShape l) → StandardYoungTableau (partitionShape l) → Op R n (M + 1),
      (∀ l s t, E l s t ∈ BB n q (M + 1)) ∧ (∑ l, ∑ s, E l s s = 1) ∧ (∀ l s t r, E l s t * E l t r = E l s r) ∧
      (∀ X ∈ BB n q (M + 1), (∀ l s t, ∃ r : R, E l s s * X * E l t t = r • E l s t) ∧
        ∀ l m, l ≠ m → ∀ s t, E l s s * X * E m t t = 0) ∧
      (∀ x l s, wtr x (E l s s) = bsum (partitionShape l) n x) ∧
      (∀ l s t, n < (partitionShape l).colLen 0 → E l s t = 0) ∧
      (Nontrivial R → ∀ l s, (partitionShape l).colLen 0 ≤ n → E l s s ≠ 0) ∧
      (∀ X ∈ BB n q (M + 1), (∀ Y ∈ BB n q (M + 1), X * Y = Y * X) ↔
        ∃ r : Nat.Partition (M + 1) → R, X = ∑ l, r l • ∑ s, E l s s) ∧
      ∀ X ∈ BB n q (M + 1), ∃ r : ∀ l, StandardYoungTableau (partitionShape l) → StandardYoungTableau (partitionShape l) → R,
        X = ∑ l, ∑ s, ∑ t, r l s t • E l s t ∧
        ∀ x l, wtr x ((∑ s, E l s s) * X) = bsum (partitionShape l) n x * ∑ s, r l s s := by
  obtain ⟨e, he⟩ := h.exists_spl
  refine ⟨fun l s t => tau n q M (unit e l s t), fun l s t => range_tau (n := n) q ▸ ⟨_, rfl⟩, ?_, fun l s t r => ?_, fun X hX => ?_,
    fun x l s => wtr_unit h he x l s, fun l s t hl => tau_unit_eq_zero h he hl s t, fun _ l s hl => tau_unit_ne_zero h he hl s,
    fun X hX => mem_center_iff e hX, fun X hX => exists_coeff h he hX⟩
  · simp only [← map_sum]; rw [sum_unit, map_one]
  · rw [← map_mul, unit_mul_unit]
  · rw [← range_tau] at hX
    obtain ⟨a, rfl⟩ := hX
    refine ⟨fun l s t => ⟨e a l (Pi.single t 1) s, ?_⟩, fun l m hlm s t => ?_⟩
    · change tau n q M _ * tau n q M a * tau n q M _ = _
      rw [← map_mul, ← map_mul, unit_mul_mul, map_smul]
    · change tau n q M _ * tau n q M a * tau n q M _ = _
      rw [← map_mul, ← map_mul]
      have h1 : unit e l s s * a * unit e m t t = 0 := by
        apply e.injective
        rw [map_mul, map_mul, map_zero, unit, unit, e.apply_symm_apply, e.apply_symm_apply]
        funext k
        rw [Pi.mul_apply, Pi.mul_apply, Pi.zero_apply]
        by_cases hk : k = l
        · rw [Pi.single_eq_of_ne (fun h' => hlm (hk.symm.trans h')), mul_zero]
        · rw [Pi.single_eq_of_ne hk, zero_mul, zero_mul]
      rw [h1, map_zero]

end QOU.AlgebraicSubstrate.OqMat.WordTower
