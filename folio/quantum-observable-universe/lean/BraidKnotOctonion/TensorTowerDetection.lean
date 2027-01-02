import BraidKnotOctonion.TensorTowerDecomposition
import HeckeTemperleyLieb.OcneanuWeightWenzl
import Mathlib.Algebra.Colimit.Module

/-!
# Detection and spanning for the tensor tower, over any field of characteristic `0`

`V = K²`, `n = m + 1`, `q ≠ 0` not a root of unity. `TensorTowerDecomposition` gives
`V^{⊗n} ≅ ⊕_λ V_λ ⊗ S_λ`. This file adds the two remaining statements of knot eigenbasis
completeness, which `brings-surface/descartes-knot-eigenbasis.lean` proves over `ℝ`:

* **Detection.** The Markov trace is the quantum trace of `V^{⊗n}` divided by `(1 + q²)^n`
  (`wtrace_eq_qtr`), and its `λ`-component at the identity braid is nonzero exactly when `λ` has
  at most two rows (`wtraceSummand_one_ne_zero_iff`).
* **Spanning.** Every element of the algebraic direct limit of the `V^{⊗n}`, for any linear
  transition maps, is the image of a sum of vectors from the two-row components at one level
  (`directLimit_eq_sum_isoComp`).

`knot_eigenbasis_general` collects these with the decomposition, simplicity over `U_q(gl₂)` and
`U_q(sl₂)`, and the highest weights.

## Characteristic

The component at the identity braid is `W_λ · dim S_λ`. In characteristic `p` the integer
`dim S_λ` can be divisible by `p` (for `λ = (2,1)` it is `2`), and then that component is zero
although `V_λ ≠ 0`. So the detection statement at the identity braid needs characteristic `0`.

LaTeX label: `prop:descartes-knot-eigenbasis-general-q`
-/

namespace QOU.SchurWeyl.QuantumGL

open QOU.SchurWeyl.JimboGL QOU.Mathlib QOU.SchurWeyl.SeminormalRep
open QOU.SchurWeyl.QuantumGLRing (sl2GensEnd)

variable {K : Type*} [Field K] (q : K) (hq : q ≠ 0)
  (hq2 : GenericParameter.NotRootOfUnity q) (m : ℕ)

include hq2 in
theorem sq_zpow_ne_one : ∀ k : ℤ, k ≠ 0 → (q ^ 2 : K) ^ k ≠ 1 := by
  intro k hk h
  rcases k with n | n
  · have hn : 0 < n := Nat.pos_of_ne_zero fun h0 => hk (by simp [h0])
    rw [Int.ofNat_eq_coe, zpow_natCast, ← pow_mul] at h
    exact hq2 (2 * n) (by omega) h
  · rw [zpow_negSucc, inv_eq_one, ← pow_mul] at h
    exact hq2 (2 * (n + 1)) (by omega) h

include hq2 in
theorem sq_add_one_ne_zero : q ^ 2 + 1 ≠ 0 := by
  intro h
  refine hq2 4 (by omega) ?_
  linear_combination (q ^ 2 - 1) * h

/-! ### Detection -/

/-- **The Markov trace is the normalised quantum trace of `V^{⊗n}`.** -/
theorem wtrace_eq_qtr (x : Hecke K q q⁻¹ m) :
    wtrace q hq hq2 m x
      = ((1 + q ^ 2) ^ (m + 1))⁻¹ * JimboGL.qtr q (JimboGL.jimbo 2 q hq m x) := by
  have h2 : levelBracket 2 (q ^ 2) = 1 + q ^ 2 := by
    simp [levelBracket, Finset.sum_range_succ]
  have h := JimboGL.jimboTrace_eq_wenzl (d := 2) q hq hq2 m x
  rw [JimboGL.jimboTrace_apply, wtraceW_apply, h2] at h
  rw [h, wtrace_apply]
  refine Finset.sum_congr rfl fun ν _ => ?_
  have hbr := ocneanuWeight_conventionD_eq_schurPrincipal q hq.isUnit
    (sq_add_one_ne_zero q hq2).isUnit ν.1
  simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv] at hbr
  rw [hbr, wenzlWeight, Ring.inverse_eq_inv', ← div_eq_mul_inv, h2, add_comm (q ^ 2) 1]

/-- The `ν`-component of the Markov trace, `W_ν · χ_ν(x)`. -/
noncomputable def wtraceSummand (ν : {ν : YoungDiagram // ν.cells.card = m + 1})
    (x : Hecke K q q⁻¹ m) : K :=
  ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) ν.1 * (seminormalRep q hq hq2 m ν.2 x).trace

theorem wtrace_eq_sum_summand (x : Hecke K q q⁻¹ m) :
    wtrace q hq hq2 m x = ∑ ν, wtraceSummand q hq hq2 m ν x :=
  wtrace_apply q hq hq2 m x

/-- **Detection at the identity braid**, whose closure is the `n`-component unlink. -/
theorem wtraceSummand_one_ne_zero_iff [CharZero K]
    (ν : {ν : YoungDiagram // ν.cells.card = m + 1}) :
    wtraceSummand q hq hq2 m ν 1 ≠ 0 ↔ ν.1.colLen 0 ≤ 2 := by
  have : (Fintype.card (StandardYoungTableau ν.1) : K) ≠ 0 :=
    Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  have hiff := ocneanuWeight_conventionD_eq_zero_iff q hq.isUnit
    (sq_add_one_ne_zero q hq2).isUnit
    (fun k hk => by rw [QOU.QInteger.ringZpow_eq_zpow]; exact sq_zpow_ne_one q hq2 k hk)
    (fun i hi => (sub_ne_zero.mpr (by
      intro hc; rw [← pow_mul] at hc; exact hq2 (2 * i) (by omega) hc.symm)).isUnit) ν.1
  simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv] at hiff
  rw [wtraceSummand, map_one, Ne, mul_eq_zero, not_or, hiff]
  simp [this]

/-! ### Spanning -/

/-- The `λ`-component `V_λ ⊗ S_λ` of `V^{⊗(m+1)}`. -/
noncomputable def isoComp (lam : Nat.Partition (m + 1)) : Submodule K (TensorSpace K 2 m) :=
  LinearMap.range ((isotypicDecomp 2 q hq hq2 m).toLinearMap
    ∘ₗ LinearMap.single K (fun lam : Nat.Partition (m + 1) =>
      StandardYoungTableau (partitionShape lam) → mult 2 q hq hq2 m lam) lam)

/-- Every vector of `V^{⊗(m+1)}` is a sum of vectors from the two-row components. -/
theorem eq_sum_isoComp (v : TensorSpace K 2 m) :
    ∃ w : Nat.Partition (m + 1) → TensorSpace K 2 m,
      v = ∑ lam, w lam ∧ (∀ lam, w lam ∈ isoComp q hq hq2 m lam) ∧
      ∀ lam, 2 < (partitionShape lam).colLen 0 → w lam = 0 := by
  set Φ := isotypicDecomp 2 q hq hq2 m
  refine ⟨fun lam => Φ (Pi.single lam (Φ.symm v lam)), ?_, fun lam => ⟨_, rfl⟩, ?_⟩
  · rw [← map_sum, Finset.univ_sum_single, LinearEquiv.apply_symm_apply]
  · intro lam hlam
    have hbot : mult 2 q hq hq2 m lam = ⊥ := (mult_eq_bot_iff_notRoot q hq hq2 m lam).2 hlam
    have h0 : Φ.symm v lam = 0 := by
      funext k
      apply Subtype.ext
      have hx : ((Φ.symm v lam k : mult 2 q hq hq2 m lam) : TensorSpace K 2 m)
          ∈ (⊥ : Submodule K (TensorSpace K 2 m)) := by
        rw [← hbot]; exact (Φ.symm v lam k).2
      rw [Submodule.mem_bot] at hx
      simp [hx]
    simp [h0]

/-- **Spanning of the algebraic direct limit**, for any linear transition maps. -/
theorem directLimit_eq_sum_isoComp
    (f : ∀ i j : ℕ, i ≤ j → TensorSpace K 2 i →ₗ[K] TensorSpace K 2 j)
    (z : Module.DirectLimit (fun i => TensorSpace K 2 i) f) :
    ∃ (k : ℕ) (w : Nat.Partition (k + 1) → TensorSpace K 2 k),
      z = ∑ lam, Module.DirectLimit.of K ℕ (fun i => TensorSpace K 2 i) f k (w lam) ∧
      (∀ lam, w lam ∈ isoComp q hq hq2 k lam) ∧
      ∀ lam, 2 < (partitionShape lam).colLen 0 → w lam = 0 := by
  obtain ⟨k, v, rfl⟩ := Module.DirectLimit.exists_of z
  obtain ⟨w, hv, hw, h0⟩ := eq_sum_isoComp q hq hq2 k v
  exact ⟨k, w, by rw [hv, map_sum], hw, h0⟩

/-- **Knot eigenbasis completeness at a general parameter**: `V = K²`, `K` a field of
characteristic `0`, `q ≠ 0` not a root of unity, `n = m + 1`. -/
-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252
theorem knot_eigenbasis_general [CharZero K] :
    -- `H_n(q)` acts on `⊕ V_λ ⊗ S_λ ≅ V^{⊗n}` through the second factor
    (∀ (x : Hecke K q q⁻¹ m) f, rho 2 q hq m x (isotypicDecomp 2 q hq hq2 m f)
      = isotypicDecomp 2 q hq hq2 m (fun lam k =>
          ∑ l, seminormalRep q hq hq2 m (partitionShape_card_succ lam) x k l • f lam l)) ∧
    -- only partitions with at most two rows occur
    (∀ lam, mult 2 q hq hq2 m lam = ⊥ ↔ 2 < (partitionShape lam).colLen 0) ∧
    -- `U_q(gl₂)` and `U_q(sl₂)` have the same image
    Algebra.adjoin K (sl2GensEnd q q⁻¹ m) = uqImage 2 q m ∧
    -- over that image the nonzero `V_λ` are simple and pairwise non-isomorphic
    (∀ lam (x y : mult 2 q hq hq2 m lam), x ≠ 0 →
      ∃ u ∈ Algebra.adjoin K (sl2GensEnd q q⁻¹ m), u x = y ∧
        ∀ mu, mu ≠ lam → ∀ z ∈ mult 2 q hq hq2 m mu, u z = 0) ∧
    -- `V_λ` has highest weight `λ₁ − λ₂`
    (∀ lam : Nat.Partition (m + 1), (partitionShape lam).colLen 0 ≤ 2 →
      ∃ v ∈ mult 2 q hq hq2 m lam, v ≠ 0 ∧ QuantumGLRing.raiseEnd q q⁻¹ (m + 1) 0 1 v = 0 ∧
        QuantumGLRing.cartanEnd (QuantumGLRing.kSl2 q⁻¹ q) v
          = q ^ ((partitionShape lam).rowLen 0 - (partitionShape lam).rowLen 1) • v) ∧
    -- the Markov trace is the normalised quantum trace, and sums its components
    (∀ x, wtrace q hq hq2 m x
        = ((1 + q ^ 2) ^ (m + 1))⁻¹ * JimboGL.qtr q (JimboGL.jimbo 2 q hq m x) ∧
      wtrace q hq hq2 m x = ∑ ν, wtraceSummand q hq hq2 m ν x) ∧
    -- the summands that occur are the ones detected at the identity braid
    (∀ ν, wtraceSummand q hq hq2 m ν 1 ≠ 0 ↔ ν.1.colLen 0 ≤ 2) ∧
    -- the two-row components span the direct limit
    ∀ (f : ∀ i j : ℕ, i ≤ j → TensorSpace K 2 i →ₗ[K] TensorSpace K 2 j)
      (z : Module.DirectLimit (fun i => TensorSpace K 2 i) f),
      ∃ (k : ℕ) (w : Nat.Partition (k + 1) → TensorSpace K 2 k),
        z = ∑ lam, Module.DirectLimit.of K ℕ (fun i => TensorSpace K 2 i) f k (w lam) ∧
        (∀ lam, w lam ∈ isoComp q hq hq2 k lam) ∧
        ∀ lam, 2 < (partitionShape lam).colLen 0 → w lam = 0 := by
  obtain ⟨-, h0, h1⟩ := quantum_schur_weyl_duality_sl2 q hq hq2 m
  exact ⟨rho_isotypicDecomp 2 q hq hq2 m, h0, adjoin_sl2GensEnd_eq_uqImage q hq hq2 m, h1,
    fun lam h => mult_spin q hq hq2 m lam h,
    fun x => ⟨wtrace_eq_qtr q hq hq2 m x, wtrace_eq_sum_summand q hq hq2 m x⟩,
    wtraceSummand_one_ne_zero_iff q hq hq2 m, directLimit_eq_sum_isoComp q hq hq2⟩

end QOU.SchurWeyl.QuantumGL
