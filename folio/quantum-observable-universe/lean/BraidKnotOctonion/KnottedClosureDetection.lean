import QOU.BraidsAndKnots.KnotClosureDetection
import BraidKnotOctonion.BraidClosureLinkTypes
import Mathlib.GroupTheory.Perm.Fin

/-!
# Every summand of the tensor tower is seen by a braid that closes to a non-trivial knot

Lean for `prop:knot-eigenbasis-detection`. The braid is `σ₁^{e₁} σ₂^{e₂} ⋯ σ_m^{e_m}` on `m + 1`
strands, every exponent `3` or `5` (`runWord`).

* `wordPerm_runWord`: its permutation is the rotation of the strands, so its closure has one
  component (`sameCycle_runWord`).
* `runWord_ne_unknot`: for `m ≥ 1` its closure is not Reidemeister equivalent to the unknot. The
  Jones polynomial at `q = 2` is a product with one factor for each generator, by the Markov
  property, and the factors `67/256` (exponent `3`) and `1075/16384` (exponent `5`) lie strictly
  between `0` and `1`.
* `one_mem_of_runWord`: if a linear functional takes values in an ideal on all these words, its value
  at `1` lies in that ideal, over any commutative ring in which `q - q⁻¹` is a unit.
* `knot_eigenbasis_detection`: for every shape with at most two rows, the components of its block in
  the Markov trace on these words generate an ideal containing the number of standard tableaux of
  the shape. If that number is nonzero in the ring, one of the components is nonzero.

## Base ring (§7c)

Any nonzero commutative ring in which `q` and all `1 - q^m`, `m ≠ 0`, are units. The
statement on the unknot has no ring; its proof specialises to `ℚ`.

-- Ref: [jones1987] https://doi.org/10.2307/1971403

LaTeX label: `prop:knot-eigenbasis-detection`
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.KnottedClosureDetection

open PLDiagram QOU.SchurWeyl.GenericParameter QOU.SchurWeyl.JonesPolynomialClosure HeckeInclusion
open QOU.Mathlib QOU.SchurWeyl.JonesMarkovTrace QOU.SchurWeyl.MarkovWeights
open QOU.Torsion.MassTraceMarkov (signedLength)
open QOU.BraidsAndKnots.KnotClosureDetection (coefA coefB pw pow_pw det_eq)

/-- The exponent `3` or `5`. -/
abbrev ex (c : ℕ → Bool) (i : ℕ) : ℕ := pw (c i)

/-- The word `σ₁^{e₁} σ₂^{e₂} ⋯ σ_m^{e_m}` on `m + 1` strands, with exponents `3` and `5`. -/
def runWord (c : ℕ → Bool) : (m : ℕ) → List (Fin m × Bool)
  | 0 => []
  | m + 1 => up (runWord c m) ++ List.replicate (ex c m) (Fin.last m, true)

theorem runWord_congr {c c' : ℕ → Bool} : ∀ m, (∀ i < m, c i = c' i) → runWord c m = runWord c' m
  | 0, _ => rfl
  | m + 1, h => by
    rw [runWord, runWord, runWord_congr m fun i hi => h i (by omega), ex, ex, h m (by omega)]

/-! ## The closure has one component -/

/-- The permutation of the strands of a braid word. The components of the closure are its cycles. -/
def wordPerm {m : ℕ} (w : List (Fin m × Bool)) : Equiv.Perm (Fin (m + 1)) :=
  (w.map fun x => Equiv.swap x.1.castSucc x.1.succ).prod

theorem wordPerm_up_castSucc {m : ℕ} (w : List (Fin m × Bool)) (i : Fin (m + 1)) :
    wordPerm (up w) i.castSucc = (wordPerm w i).castSucc := by
  induction w with
  | nil => rfl
  | cons x w ih =>
    show Equiv.swap x.1.castSucc.castSucc x.1.castSucc.succ (wordPerm (up w) i.castSucc)
      = (Equiv.swap x.1.castSucc x.1.succ (wordPerm w i)).castSucc
    rw [ih, Fin.succ_castSucc, (Fin.castSucc_injective _).swap_apply]

theorem wordPerm_up_last {m : ℕ} (w : List (Fin m × Bool)) :
    wordPerm (up w) (Fin.last (m + 1)) = Fin.last (m + 1) := by
  induction w with
  | nil => rfl
  | cons x w ih =>
    show Equiv.swap x.1.castSucc.castSucc x.1.castSucc.succ (wordPerm (up w) (Fin.last (m + 1))) = _
    rw [ih, Fin.succ_castSucc]
    exact Equiv.swap_apply_of_ne_of_ne (Fin.castSucc_lt_last _).ne' (Fin.castSucc_lt_last _).ne'

theorem wordPerm_runWord (c : ℕ → Bool) : ∀ m, wordPerm (runWord c m) = finRotate (m + 1)
  | 0 => by ext i; simp [runWord, wordPerm]
  | m + 1 => by
    have ih := wordPerm_runWord c m
    have hs : wordPerm (List.replicate (ex c m) (Fin.last m, true))
        = Equiv.swap (Fin.last m).castSucc (Fin.last m).succ := by
      rw [wordPerm, List.map_replicate, List.prod_replicate, ex]
      cases c m <;> simp [pw, pow_succ, Equiv.swap_mul_self]
    have hm : wordPerm (runWord c (m + 1)) = wordPerm (up (runWord c m))
        * Equiv.swap (Fin.last m).castSucc (Fin.last m).succ := by
      rw [← hs, runWord, wordPerm, List.map_append, List.prod_append]; rfl
    rw [hm]
    ext i
    rw [Equiv.Perm.mul_apply]
    refine Fin.lastCases ?_ (fun j => ?_) i
    · rw [← Fin.succ_last, Equiv.swap_apply_right, wordPerm_up_castSucc, ih, Fin.succ_last,
        finRotate_last, finRotate_last]
      rfl
    · refine Fin.lastCases ?_ (fun k => ?_) j
      · rw [Equiv.swap_apply_left, Fin.succ_last, wordPerm_up_last,
          finRotate_of_lt (by simp)]
        simp
      · rw [Equiv.swap_apply_of_ne_of_ne
          (fun h => (Fin.castSucc_lt_last k).ne (Fin.castSucc_injective _ h))
          (by rw [Fin.succ_last]; exact (Fin.castSucc_lt_last _).ne),
          wordPerm_up_castSucc, ih, finRotate_of_lt (by simp),
          finRotate_of_lt (by simp; omega)]
        simp

/-- **The closure has one component**: all strands lie in one cycle of the permutation. -/
theorem sameCycle_runWord (c : ℕ → Bool) (m : ℕ) (i j : Fin (m + 1)) :
    (wordPerm (runWord c m)).SameCycle i j := by
  rw [wordPerm_runWord]
  cases m with
  | zero => rw [show i = j by omega]
  | succ m =>
    have h : ∀ k, finRotate (m + 1 + 1) k ≠ k := fun k => by
      have := Finset.mem_univ k
      rwa [← support_finRotate, Equiv.Perm.mem_support] at this
    exact isCycle_finRotate.sameCycle (h i) (h j)

/-! ## The words in the Hecke algebra -/

theorem heckeWord_runWord_succ {R : Type*} [CommRing R] (q qi : R) (c : ℕ → Bool) (m : ℕ) :
    heckeWord q qi (runWord c (m + 1)) = heckeIncl R q qi m (heckeWord q qi (runWord c m))
      * Hecke.σ R q qi (m + 1) (Fin.last m) ^ ex c m := by
  rw [runWord, heckeWord_append, heckeWord_up]
  congr 1
  simp [heckeWord, heckeLetter]

theorem sigma_pow {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1) (m : ℕ) (b : Bool)
    (i : Fin m) : Hecke.σ R q qi m i ^ pw b
      = coefA (q - qi) b • Hecke.σ R q qi m i + coefB (q - qi) b • 1 :=
  pow_pw (by rw [Hecke.σ_quadratic, hqi]) b

/-- **Detection.** If a linear functional takes its values at all the words in an ideal, then its value
at `1` lies in that ideal. -/
theorem one_mem_of_runWord {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1)
    (ha : IsUnit (q - qi)) (I : Ideal R) : ∀ (m : ℕ) (ψ : Hecke R q qi m →ₗ[R] R),
      (∀ c : ℕ → Bool, ψ (heckeWord q qi (runWord c m)) ∈ I) → ψ 1 ∈ I
  | 0, _, h => h fun _ => false
  | m + 1, ψ, h => by
    have hb : ∀ b, ψ (Hecke.σ R q qi (m + 1) (Fin.last m) ^ pw b) ∈ I := fun b => by
      have := one_mem_of_runWord hqi ha I m
        (ψ ∘ₗ (LinearMap.mulRight R (Hecke.σ R q qi (m + 1) (Fin.last m) ^ pw b))
          ∘ₗ (heckeIncl R q qi m).toLinearMap) fun c => by
        have hc := h (Function.update c m b)
        rwa [heckeWord_runWord_succ, runWord_congr (c' := c) m fun i hi =>
          Function.update_of_ne hi.ne _ _, ex, Function.update_self] at hc
      simpa using this
    have h3 := hb false
    have h5 := hb true
    rw [sigma_pow hqi, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul] at h3 h5
    refine (Ideal.unit_mul_mem_iff_mem I ha).1 ?_
    have e := I.sub_mem (I.mul_mem_left (coefA (q - qi) false) h5)
      (I.mul_mem_left (coefA (q - qi) true) h3)
    convert e using 1
    linear_combination (-(ψ 1)) * det_eq (q - qi)

/-! ## The closure is not the unknot -/

theorem signedLength_runWord_succ (c : ℕ → Bool) (m : ℕ) :
    signedLength (runWord c (m + 1)) = signedLength (runWord c m) + ex c m := by
  rw [runWord, signedLength_append, signedLength_up]
  congr 1
  exact BraidClosureLinkTypes.signedLength_powWord m _

/-- **The closure is not the unknot**, for two or more strands. -/
theorem runWord_ne_unknot (c : ℕ → Bool) (m : ℕ) :
    ¬ ReidemeisterEquiv (bc (runWord c (m + 1))) (bc ([] : List (Fin 0 × Bool))) := by
  have hq : GenericUnits (2 : ℚ) :=
    notRootOfUnity_iff_genericUnits.mp fun k hk => (one_lt_pow₀ one_lt_two hk.ne').ne'
  let q : ℚˣ := Units.mk0 2 two_ne_zero
  obtain ⟨T, -⟩ := jones_markov_trace_closure q hq
  have h2q : IsUnit ((q : ℚ) + (↑q⁻¹ : ℚ)) := by norm_num [q]
  have huq : (q : ℚ) - (↑q⁻¹ : ℚ) ∈ nonZeroDivisors ℚ :=
    (isUnit_sub_inv (q := q) hq).mem_nonZeroDivisors
  have hV : IsJones q (stateSum q) := isJones_stateSum q h2q
  have hz : (q : ℚ) ^ 3 * Ring.inverse ((q : ℚ) ^ 2 + 1) = 8 / 5 := by
    rw [Ring.inverse_eq_inv']; norm_num [q]
  -- one factor for each generator
  have step : ∀ k, ∃ r : ℚ, 0 < r ∧ r < 1 ∧
      stateSum q (bc (runWord c (k + 1))) = r * stateSum q (bc (runWord c k)) := by
    intro k
    have hqi : (q : ℚ) * (↑q⁻¹ : ℚ) = 1 := Units.mul_inv q
    have ht : T.tr (k + 1) (heckeWord (q : ℚ) (↑q⁻¹ : ℚ) (runWord c (k + 1)))
        = (8 / 5 * coefA ((q : ℚ) - ↑q⁻¹) (c k) + coefB ((q : ℚ) - ↑q⁻¹) (c k))
          * T.tr k (heckeWord (q : ℚ) (↑q⁻¹ : ℚ) (runWord c k)) := by
      rw [heckeWord_runWord_succ, ex, sigma_pow hqi, mul_add, mul_smul_comm, mul_smul_comm, mul_one,
        map_add, map_smul, map_smul, T.tr_markov, T.tr_incl, smul_eq_mul, smul_eq_mul]
      linear_combination (coefA ((q : ℚ) - ↑q⁻¹) (c k)
        * T.tr k (heckeWord (q : ℚ) (↑q⁻¹ : ℚ) (runWord c k))) * hz
    have hp : ((q ^ (-(2 * signedLength (runWord c (k + 1)))) : ℚˣ) : ℚ)
        = (1 / 4) ^ ex c k * ((q ^ (-(2 * signedLength (runWord c k))) : ℚˣ) : ℚ) := by
      rw [signedLength_runWord_succ, mul_add, neg_add, zpow_add, Units.val_mul, mul_comm]
      congr 1
      rw [Units.val_zpow_eq_zpow_val, zpow_neg, zpow_mul, zpow_natCast, one_div, inv_pow]
      norm_num [q]
    refine ⟨5 / 2 * (1 / 4) ^ ex c k
      * (8 / 5 * coefA ((q : ℚ) - ↑q⁻¹) (c k) + coefB ((q : ℚ) - ↑q⁻¹) (c k)), ?_, ?_, ?_⟩
    · cases h : c k <;> norm_num [q, ex, h, pw, coefA, coefB]
    · cases h : c k <;> norm_num [q, ex, h, pw, coefA, coefB]
    · rw [jones_eq_trace hV h2q huq T, jones_eq_trace hV h2q huq T, ht, hp,
        show (q : ℚ) + (↑q⁻¹ : ℚ) = 5 / 2 by norm_num [q], pow_succ]
      ring
  have key : ∀ k, 0 < stateSum q (bc (runWord c k)) ∧ stateSum q (bc (runWord c k)) ≤ 1 := by
    intro k
    induction k with
    | zero => rw [show runWord c 0 = [] from rfl, hV.unknot]; exact ⟨one_pos, le_rfl⟩
    | succ k ih =>
      obtain ⟨r, h0, h1, e⟩ := step k
      rw [e]
      exact ⟨mul_pos h0 ih.1, mul_le_one₀ h1.le ih.1.le ih.2⟩
  intro h
  obtain ⟨r, h0, h1, e⟩ := step m
  have h' := hV.inv h
  rw [hV.unknot, e] at h'
  nlinarith [key m]

/-! ## The summands -/

/-- `q - q⁻¹` is a unit. -/
theorem isUnit_sub_inv {R : Type*} [CommRing R] (q : Rˣ) (hq : GenericUnits (q : R)) :
    IsUnit ((q : R) - (↑q⁻¹ : R)) := by
  have h2 := hq.isUnit (m := 2) (by norm_num)
  rw [show rzpow (q : R) 2 = (q : R) ^ 2 by exact_mod_cast rzpow_natCast (q : R) 2] at h2
  have e : (q : R) - (↑q⁻¹ : R) = -((↑q⁻¹ : R) * (1 - (q : R) ^ 2)) := by
    linear_combination (-(q : R)) * Units.inv_mul q
  rw [e]
  exact ((Units.isUnit _).mul h2).neg

/-- If the components of a block with a unit weight on all the words lie in an ideal, so does the
number of standard tableaux of the block. -/
theorem card_mem_of_component {R : Type*} [CommRing R] (q : Rˣ)
    (hq : GenericUnits (q : R)) {u : R} (hu : IsUnit u) (m : ℕ)
    (ν : {ν : YoungDiagram // ν.cells.card = m + 1}) (I : Ideal R)
    (h : ∀ c : ℕ → Bool, u * (SeminormalRep.seminormalRepOf (q : R) (↑q⁻¹ : R) (Units.mul_inv q) hq
      m ν.2 (heckeWord (q : R) (↑q⁻¹ : R) (runWord c m))).trace ∈ I) :
    (Fintype.card (StandardYoungTableau ν.1) : R) ∈ I := by
  let ρ := SeminormalRep.seminormalRepOf (q : R) (↑q⁻¹ : R) (Units.mul_inv q) hq m ν.2
  let χ : Hecke R (q : R) (↑q⁻¹ : R) m →ₗ[R] R :=
    { toFun := fun x => (ρ x).trace
      map_add' := fun x y => by simp
      map_smul' := fun r x => by simp }
  have h1 : χ 1 = (Fintype.card (StandardYoungTableau ν.1) : R) := by
    show (ρ 1).trace = _
    simp
  rw [← h1]
  exact one_mem_of_runWord (Units.mul_inv q) (isUnit_sub_inv q hq) I m χ fun c =>
    (Ideal.unit_mul_mem_iff_mem I hu).1 (h c)

/-- **`prop:knot-eigenbasis-detection`.** The Markov trace is a sum over the blocks `ν` of the Hecke
algebra of `w_ν` times the character of `ν`. On `m + 2` strands let `ν` have at most two rows. The
components `w_ν χ_ν` on the words `σ₁^{e₁} ⋯ σ_{m+1}^{e_{m+1}}` with exponents `3` and `5` generate an
ideal that contains the number `f^ν` of standard tableaux of shape `ν`; so one of them is nonzero if
`f^ν ≠ 0` in `R`. The closure of every such word is a knot, one component, that is not the unknot. -/
theorem knot_eigenbasis_detection {R : Type*} [CommRing R] [Nontrivial R] (q : Rˣ)
    (hq : GenericUnits (q : R)) :
    ∃ T : HeckeCoset.MarkovTraceFamily R (q : R) (↑q⁻¹ : R)
        ((q : R) ^ 3 * Ring.inverse ((q : R) ^ 2 + 1)),
      ∃ w : ℕ → YoungDiagram → R,
        (∀ m x, T.tr m x = ∑ ν : {ν : YoungDiagram // ν.cells.card = m + 1}, w m ν.1
          * (SeminormalRep.seminormalRepOf (q : R) (↑q⁻¹ : R) (Units.mul_inv q) hq m ν.2 x).trace) ∧
        ∀ m, (∀ ν : {ν : YoungDiagram // ν.cells.card = m + 1 + 1}, ν.1.rowLen 2 = 0 →
          (Fintype.card (StandardYoungTableau ν.1) : R) ∈ Ideal.span (Set.range fun c : ℕ → Bool =>
            w (m + 1) ν.1 * (SeminormalRep.seminormalRepOf (q : R) (↑q⁻¹ : R)
              (Units.mul_inv q) hq (m + 1) ν.2
                (heckeWord (q : R) (↑q⁻¹ : R) (runWord c (m + 1)))).trace) ∧
          ((Fintype.card (StandardYoungTableau ν.1) : R) ≠ 0 →
            ∃ c : ℕ → Bool, w (m + 1) ν.1 * (SeminormalRep.seminormalRepOf (q : R) (↑q⁻¹ : R)
              (Units.mul_inv q) hq (m + 1) ν.2
                (heckeWord (q : R) (↑q⁻¹ : R) (runWord c (m + 1)))).trace ≠ 0)) ∧
          ∀ c, (∀ i j, (wordPerm (runWord c (m + 1))).SameCycle i j) ∧
            ¬ ReidemeisterEquiv (bc (runWord c (m + 1))) (bc ([] : List (Fin 0 × Bool))) := by
  obtain ⟨T, -, ht, hw, -⟩ := jones_markov_trace_closure q hq
  refine ⟨T, fun n ν => schurTwo (q : R) (↑q⁻¹ : R) ν
    * Ring.inverse (((q : R) + (↑q⁻¹ : R)) ^ (n + 1)), ht, fun m => ⟨fun ν hν => ⟨?_, fun h => ?_⟩,
    fun c => ⟨sameCycle_runWord c _, runWord_ne_unknot c m⟩⟩⟩
  · exact card_mem_of_component q hq ((hw (m + 1) ν.1).2 hν) (m + 1) ν _ fun c =>
      Ideal.subset_span ⟨c, rfl⟩
  · by_contra hne
    push_neg at hne
    exact h (Ideal.mem_bot.1 (card_mem_of_component q hq ((hw (m + 1) ν.1).2 hν) (m + 1) ν ⊥
      fun c => Ideal.mem_bot.2 (hne c)))

end QOU.SchurWeyl.KnottedClosureDetection
