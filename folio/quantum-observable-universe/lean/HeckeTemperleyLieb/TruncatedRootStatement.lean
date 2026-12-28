import HeckeTemperleyLieb.TLGluedFusionRoot
import QOU.FluidDynamics.AetherTLCellMarkovTower
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots

/-!
# The truncated category at every root of unity in one statement

`N = k + 2`. The strand has the loop value `δ = A^2 + A^{-2} = -(q + q^{-1})` with `q = -A^2`, and
`qint (q + q^{-1}) j` is the quantum integer `[j]_q`.

**Status:** no sorry; no axioms beyond Lean's standard three.
-/

namespace QOU.HeckeTemperleyLieb.TLGluedBraided

open CategoryTheory MonoidalCategory
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLQuotientModular QOU.HeckeTemperleyLieb.TLNegligible
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLGluedMonoidal QOU.HeckeTemperleyLieb.TLZigzag
open _root_.MathlibExt _root_.MathlibExt.RibbonTrace

/-- `[n]` changes by the sign `(-1)^{n+1}` when the loop value changes sign. -/
theorem qint_neg {K : Type*} [CommRing K] (δ : K) : ∀ n : ℕ, qint (-δ) n = (-1) ^ (n + 1) * qint δ n
  | 0 => by simp [qint]
  | 1 => by simp [qint]
  | n + 2 => by
    rw [qint, qint, qint_neg δ (n + 1), qint_neg δ n]
    ring

/-- `[1], …, [N-1]` are units and `[N] = 0`, for `N = k + 2`. -/
def RootLevel {K : Type*} [CommRing K] (q : K) (k : ℕ) : Prop :=
  (∀ j ≤ k, IsUnit (qint (q + Ring.inverse q) (j + 1))) ∧ qint (q + Ring.inverse q) (k + 2) = 0

/-- **The truncated category at every root of unity.** Let `A` be a unit, `ι² = -1`, `q = -A²`, and let
`[1], …, [N-1]` be units and `[N] = 0`, where `N = k + 2 ≥ 3`. The category exists (there is a normalised
Markov trace) and is a ribbon category. (1) `V_i` has only scalar endomorphisms for `i ≤ N - 2`, there is no
morphism between different ones, and `V_{N-1} = 0`. (2) Over a local ring every object is a finite direct sum
of the `V_i`, and each `V_i` is isomorphic to its dual. (3) The fusion rule. The last two parts give the
conditions: `q^{2j} - 1` is a unit for `0 < j < N` and `q^{2N} = 1`, or `q² = 1` over a field of
characteristic `N`; and a field with square roots, such as `ℂ`, with `q²` of order `N`. -/
theorem truncated_category_every_root :
    (∀ {K : Type*} [CommRing K] {A ι δ : K} {k : ℕ} (hA : IsUnit A)
      (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (hι : ι ^ 2 = -1), 1 ≤ k → RootLevel (-A ^ 2) k →
      (∃ ε, δ * ε = 1 ∧ Nonempty (MarkovTower δ ε)) ∧
      ∀ (ε : K) (hε : δ * ε = 1) (T : MarkovTower δ ε), ∃ hU : ∀ j ≤ k, IsUnit (qint δ (j + 1)),
        Nonempty (letI := braidedCategory (T := T) (hε := hε) hA hδ hι
          MathlibExt.RibbonCategory (TLMonObj T hε)) ∧
        ((∀ (i : ℕ) (hi : i ≤ k), Function.Bijective fun r : K => r • 𝟙 (obj T hε hU i (by omega))) ∧
          (∀ (i j : ℕ) (hi : i ≤ k) (hj : j ≤ k), i ≠ j →
            ∀ f : obj T hε hU i (by omega) ⟶ obj T hε hU j (by omega), f = 0) ∧
          𝟙 (obj T hε hU (k + 1) le_rfl) = 0) ∧
        ((IsLocalRing K → ∀ X : TLMonObj T hε, ∃ n : Fin (k + 1) → ℕ,
            IsSumOf (fun l : Fin (k + 1) => obj T hε hU l (by omega)) X n) ∧
          ∀ (i : ℕ) (hi : i ≤ k), Nonempty (obj T hε hU i (by omega) ≅ (obj T hε hU i (by omega))ᘁ)) ∧
        ∀ i j : Fin (k + 1), IsSumOf (fun l : Fin (k + 1) => obj T hε hU l (by omega))
          (obj T hε hU i (by omega) ⊗ obj T hε hU j (by omega)) fun l =>
            if l.1 ≤ i + j ∧ i.1 ≤ j + l ∧ j.1 ≤ i + l ∧ i.1 + j + l ≤ 2 * k ∧ (i.1 + j + l) % 2 = 0
              then 1 else 0) ∧
    (∀ {K : Type*} [CommRing K] {q : K} {k : ℕ}, IsUnit q →
      ((∀ j, 0 < j → j < k + 2 → IsUnit (q ^ (2 * j) - 1)) → q ^ (2 * (k + 2)) = 1 → RootLevel q k) ∧
      (IsField K → CharP K (k + 2) → q ^ 2 = 1 → RootLevel q k)) ∧
    ∀ {K : Type*} [CommRing K] {q : K} {k : ℕ}, IsField K → (∀ x : K, ∃ y, y ^ 2 = x) →
      IsPrimitiveRoot (q ^ 2) (k + 2) → RootLevel q k ∧ ∃ A ι : K, IsUnit A ∧ q = -A ^ 2 ∧ ι ^ 2 = -1 := by
  refine ⟨?_, ?_, ?_⟩
  · intro K _ A ι δ k hA hδ hι hk ⟨h1, h0⟩
    have hi : Ring.inverse (-A ^ 2) = -Ring.inverse A ^ 2 := by
      obtain ⟨u, rfl⟩ := hA
      have : (-(u : K) ^ 2) = ((-u ^ 2 : Kˣ) : K) := by push_cast; ring
      rw [this, Ring.inverse_unit, Ring.inverse_unit]
      rw [inv_neg, ← inv_pow]; push_cast; ring
    have hd : -A ^ 2 + Ring.inverse (-A ^ 2) = -δ := by rw [hi, hδ]; ring
    rw [hd] at h1 h0
    have hU : ∀ j ≤ k, IsUnit (qint δ (j + 1)) := fun j hj => by
      have := h1 j hj
      rw [qint_neg] at this
      exact isUnit_of_mul_isUnit_right this
    have h0' : qint δ (k + 2) = 0 := by
      rw [qint_neg] at h0
      exact ((isUnit_one.neg.pow _).mul_right_eq_zero).1 h0
    refine ⟨?_, fun ε hε T => ⟨hU, ⟨ribbonCategory (T := T) (hε := hε) hA hδ hι⟩,
      ⟨fun i hi => end_obj hU i hi, fun i j _ _ h f => hom_obj_eq_zero_root hU h0' _ _ h f,
        id_obj_last hU h0'⟩, ⟨fun _ X => exists_isSumOf_root hU h0' X,
        nonempty_dual_root hU hA hδ hι h0'⟩, fun i j => isSumOf_obj_tensor_root hU h0' i j⟩⟩
    have h2 : IsUnit δ := by simpa [qint] using hU 1 hk
    obtain ⟨ε, hε⟩ := h2.exists_right_inv
    refine ⟨ε, hε, ⟨QOU.FluidDynamics.AetherTLCell.aetherMarkovTower (q := A ^ 2) (t := Ring.inverse A ^ 2)
      δ (by rw [← mul_pow, Ring.mul_inverse_cancel _ hA, one_pow]) hδ (by rw [← hδ, mul_comm]; exact hε)⟩⟩
  · intro K _ q k hq
    refine ⟨fun h1 h2 => qint_of_sq_order (Ring.mul_inverse_cancel _ hq) (fun j hj => ?_) ?_,
      fun hK hc h1 => qint_of_sq_eq_one (Ring.mul_inverse_cancel _ hq) h1 (fun j hj => ?_) (CharP.cast_eq_zero K _)⟩
    · rw [← pow_mul]; exact h1 _ (by omega) (by omega)
    · rw [← pow_mul]; exact h2
    · letI := hK.toField
      refine isUnit_iff_ne_zero.2 fun h => ?_
      have := Nat.le_of_dvd (by omega) ((CharP.cast_eq_zero_iff K (k + 2) (j + 1)).1 h)
      omega
  · intro K _ q k hK hs hq
    letI := hK.toField
    have hq0 : q ≠ 0 := fun h => by
      have := hq.pow_eq_one
      rw [h, zero_pow two_ne_zero, zero_pow (by omega)] at this
      exact zero_ne_one this
    have hN : ((k + 2 : ℕ) : K) ≠ 0 := (hq.neZero' (n := k + 2)).out
    obtain ⟨A, hA⟩ := hs (-q)
    obtain ⟨ι, hι⟩ := hs (-1)
    refine ⟨qint_of_isPrimitiveRoot_sq (Ring.mul_inverse_cancel _ (isUnit_iff_ne_zero.2 hq0)) hq
      (isUnit_iff_ne_zero.2 hN), A, ι, isUnit_iff_ne_zero.2 fun h => hq0 ?_, by rw [hA, neg_neg], hι⟩
    rw [h, zero_pow two_ne_zero] at hA
    exact neg_eq_zero.1 hA.symm

end QOU.HeckeTemperleyLieb.TLGluedBraided
