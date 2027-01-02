import BraidKnotOctonion.HeckeColimitMarkovTrace
import HeckeTemperleyLieb.HeckeTowerWitness
import BraidKnotOctonion.HeckeTowerWitnessStrict
import BraidKnotOctonion.HeckeColimitFaithful

/-!
# The Ocneanu trace on the presented Hecke tower

Bean `qou-301d` (owner card 2026-12-07, "Do both"). The corpus has two carriers of the
infinite Iwahori–Hecke tower:

* the **presented** tower `HeckeTower ℝ h` (`HeckeTowerWitness`): the free algebra on `ℕ`
  modulo the quadratic, braid and far-commutation relations, with `h = q − q⁻¹`;
* the **colimit** `HeckeLim ℝ q q⁻¹` of the finite Hecke algebras, which carries the Ocneanu
  trace as an `OcneanuTrace.MarkovTrace` (`heckeColimitMarkovTrace`).

The only `MarkovTrace` on the presented tower so far, `heckeTowerMarkovTrace`, factors through
the rank-2 quotient and is not faithful. This file supplies the genuine one, by pulling the
colimit trace back along `towerToColimit : HeckeTower → HeckeLim`, `σ_m ↦ σ_m`, already
constructed in `HeckeTowerWitnessStrict` (where it separates the levels of the filtration).

## Results

* `MarkovTrace.comap`: a Markov trace pulls back along any algebra map that carries a
  filtration into the target filtration and generators to generators. Generic, no Hecke input.
* `toLim` (the existing `towerToColimit` of `HeckeTowerWitnessStrict`), `toLim_twGenInv`,
  `twH_le_comap`: the map and its compatibility with the filtrations.
* `presentedMarkovTrace`: the Ocneanu trace on the presented tower, `z = q³/(q²+1)`.
* `braidedTower_presented`, `towerSpan_presented`, `disjointBlock_presented`: the tower results
  proved from the braid relations hold for it.

* `toLim_injective`: at a generic parameter the presented tower embeds in the colimit, via
  the finite levels `toTower` and the injectivity of `ofLimₐ` (`HeckeColimitFaithful`).

What this does not do: it does not identify any physical amplitude with this trace; that
identification is a definition, as bean `qou-301d` records. No empirical value enters.
-/

namespace QOU.SchurWeyl.PresentedHeckeMarkovTrace

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.HeckeSandwichReduces
open QOU.MathlibExt.TowerSpanReduction QOU.MathlibExt.DisjointBlockTrace
open QOU.MathlibExt.HeckeTowerWitness
open QOU.SchurWeyl.HeckeColimit QOU.SchurWeyl.HeckeColimitMarkovTrace QOU.SchurWeyl.HeckeTowerWitnessStrict

section Comap

variable {R : Type*} [CommRing R] {A B : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B]

/-- **Pull-back of a Markov trace** along an algebra map compatible with the towers. -/
def MarkovTrace.comap (T : MarkovTrace R B) (φ : A →ₐ[R] B)
    (H' : ℕ → Subalgebra R A) (hmono : Monotone H') (g' ginv' : ℕ → A)
    (g'_mem : ∀ n, g' n ∈ H' (n + 1)) (ginv'_mem : ∀ n, ginv' n ∈ H' (n + 1))
    (ginv'_mul : ∀ n, ginv' n * g' n = 1) (mul_ginv' : ∀ n, g' n * ginv' n = 1)
    (hH : ∀ n, H' n ≤ (T.H n).comap φ) (hg : ∀ n, φ (g' n) = T.g n)
    (hginv : ∀ n, φ (ginv' n) = T.ginv n) : MarkovTrace R A where
  H := H'
  H_mono := hmono
  g := g'
  g_mem := g'_mem
  ginv := ginv'
  ginv_mem := ginv'_mem
  ginv_mul := ginv'_mul
  mul_ginv := mul_ginv'
  tr := T.tr.comp φ.toLinearMap
  tr_mul_comm a b := by
    simp only [LinearMap.coe_comp, Function.comp_apply, AlgHom.toLinearMap_apply, map_mul]
    exact T.tr_mul_comm _ _
  tr_one := by
    simp only [LinearMap.coe_comp, Function.comp_apply, AlgHom.toLinearMap_apply, map_one]
    exact T.tr_one
  z := T.z
  zinv := T.zinv
  markov n a ha := by
    simp only [LinearMap.coe_comp, Function.comp_apply, AlgHom.toLinearMap_apply, map_mul, hg]
    exact T.markov n (φ a) (hH n ha)
  markov_inv n a ha := by
    simp only [LinearMap.coe_comp, Function.comp_apply, AlgHom.toLinearMap_apply, map_mul, hginv]
    exact T.markov_inv n (φ a) (hH n ha)

end Comap

variable (q : ℝ) (hq0 : q ≠ 0)
include hq0

/-- The algebra map from the presented tower to the colimit, `σ_m ↦ σ_m`: the existing
`towerToColimit` of `HeckeTowerWitnessStrict`, at `K = ℝ`. -/
noncomputable abbrev toLim : QOU.MathlibExt.HeckeTowerWitness.HeckeTower ℝ (q - q⁻¹) →ₐ[ℝ] HeckeLim ℝ q q⁻¹ :=
  towerToColimit q q⁻¹ (mul_inv_cancel₀ hq0)

theorem toLim_twGen (m : ℕ) : toLim q hq0 (twGen (q - q⁻¹) m) = gLim ℝ q q⁻¹ m :=
  towerToColimit_twGen q q⁻¹ (mul_inv_cancel₀ hq0) m

theorem toLim_twGenInv (m : ℕ) :
    toLim q hq0 (twGenInv (q - q⁻¹) m) = ginvLim ℝ q q⁻¹ m := by
  have h1 : toLim q hq0 (twGenInv (q - q⁻¹) m) * gLim ℝ q q⁻¹ m = 1 := by
    rw [← toLim_twGen q hq0, ← map_mul, twGenInv_mul, map_one]
  have h2 : gLim ℝ q q⁻¹ m * ginvLim ℝ q q⁻¹ m = 1 :=
    gLim_mul_ginvLim ℝ q q⁻¹ (mul_inv_cancel₀ hq0) m
  calc toLim q hq0 (twGenInv (q - q⁻¹) m)
      = toLim q hq0 (twGenInv (q - q⁻¹) m) * (gLim ℝ q q⁻¹ m * ginvLim ℝ q q⁻¹ m) := by
        rw [h2, mul_one]
    _ = ginvLim ℝ q q⁻¹ m := by rw [← mul_assoc, h1, one_mul]

theorem twH_le_comap (n : ℕ) : twH (q - q⁻¹) n ≤ (H ℝ q q⁻¹ n).comap (toLim q hq0) := by
  refine Algebra.adjoin_le ?_
  rintro _ ⟨m, hm, rfl⟩
  show toLim q hq0 (twGen (q - q⁻¹) m) ∈ H ℝ q q⁻¹ n
  rw [toLim_twGen]
  exact H_mono ℝ q q⁻¹ (Nat.succ_le_of_lt hm) (gLim_mem ℝ q q⁻¹ m)

/-! ## The presented tower is the colimit

Each finite Hecke algebra maps into the presented tower (`toTower`, by its universal
property), and composing with `toLim` gives the colimit inclusion `ofLimₐ`. Every element of
the presented tower lies in some finite level `twH N` (`exists_mem_twH`), and `twH N` is the
image of `toTower N` (`mem_range_toTower`). Since `ofLimₐ` is injective at a generic parameter
(`HeckeColimitFaithful.ofLimₐ_injective`), so is `toLim`. -/

/-- The finite Hecke algebra `H_n(q)` mapped into the presented tower, `σ_i ↦ σ_i`. -/
noncomputable def toTower (n : ℕ) :
    Hecke ℝ q q⁻¹ n →ₐ[ℝ] QOU.MathlibExt.HeckeTowerWitness.HeckeTower ℝ (q - q⁻¹) :=
  Hecke.lift ℝ q q⁻¹ n (fun i => twGen (q - q⁻¹) i)
    (fun i => by rw [mul_inv_cancel₀ hq0, one_smul]; exact twGen_quad _ i)
    (fun i _ => (twGen_braid _ i).symm)
    (fun i j h => twGen_far _ i j (by omega))

theorem toLim_comp_toTower (n : ℕ) :
    (toLim q hq0).comp (toTower q hq0 n) = ofLimₐ ℝ q q⁻¹ n := by
  apply Hecke.hom_ext
  intro i
  rw [AlgHom.comp_apply, toTower, Hecke.lift_σ, toLim_twGen, gLim_eq ℝ q q⁻¹ i.val n i.isLt]

theorem mem_range_toTower (n : ℕ) {x : QOU.MathlibExt.HeckeTowerWitness.HeckeTower ℝ (q - q⁻¹)}
    (hx : x ∈ twH (q - q⁻¹) n) : ∃ y, toTower q hq0 n y = x := by
  have hle : twH (q - q⁻¹) n ≤ (toTower q hq0 n).range := by
    refine Algebra.adjoin_le ?_
    rintro _ ⟨m, hm, rfl⟩
    exact ⟨Hecke.σ ℝ q q⁻¹ n ⟨m, hm⟩, by
      show toTower q hq0 n (Hecke.σ ℝ q q⁻¹ n ⟨m, hm⟩) = _
      rw [toTower, Hecke.lift_σ]⟩
  exact hle hx

omit hq0 in
theorem exists_mem_twH (x : QOU.MathlibExt.HeckeTowerWitness.HeckeTower ℝ (q - q⁻¹)) :
    ∃ N, x ∈ twH (q - q⁻¹) N := by
  obtain ⟨f, rfl⟩ := RingQuot.mkAlgHom_surjective ℝ
    (QOU.MathlibExt.HeckeTowerWitness.HeckeRel (q - q⁻¹)) x
  induction f using FreeAlgebra.induction with
  | grade0 r => exact ⟨0, by rw [AlgHom.commutes]; exact Subalgebra.algebraMap_mem _ r⟩
  | grade1 m => exact ⟨m + 1, twGen_mem _ m⟩
  | add a b ha hb =>
      obtain ⟨N, hN⟩ := ha; obtain ⟨M, hM⟩ := hb
      refine ⟨max N M, ?_⟩
      rw [map_add]
      exact Subalgebra.add_mem _ (twH_mono _ (le_max_left N M) hN)
        (twH_mono _ (le_max_right N M) hM)
  | mul a b ha hb =>
      obtain ⟨N, hN⟩ := ha; obtain ⟨M, hM⟩ := hb
      refine ⟨max N M, ?_⟩
      rw [map_mul]
      exact Subalgebra.mul_mem _ (twH_mono _ (le_max_left N M) hN)
        (twH_mono _ (le_max_right N M) hM)

/-- **The presented tower embeds in the colimit** at a generic parameter: `toLim` is
injective, so the presented tower is (isomorphic to) the colimit of the finite Hecke
algebras, and `presentedMarkovTrace` is the Ocneanu trace on the genuine tower. -/
theorem toLim_injective (hq2 : GenericParameter.NotRootOfUnity q) :
    Function.Injective (toLim q hq0) := by
  rw [injective_iff_map_eq_zero]
  intro x hx
  obtain ⟨N, hN⟩ := exists_mem_twH q x
  obtain ⟨y, rfl⟩ := mem_range_toTower q hq0 N hN
  have h0 : ofLimₐ ℝ q q⁻¹ N y = 0 := by
    rw [← toLim_comp_toTower q hq0 N, AlgHom.comp_apply, hx]
  have hy : y = 0 := ofLimₐ_injective q q⁻¹ N (by rw [h0, map_zero])
  rw [hy, map_zero]

variable (hq2 : GenericParameter.NotRootOfUnity q)
  (hq21 : q ^ 2 + 1 ≠ 0) (hgen : ∀ i : ℕ, 0 < i → (q ^ 2 : ℝ) ^ i ≠ 1)

/-- **The Ocneanu trace on the presented tower**, `z = q³/(q²+1)`. -/
noncomputable def presentedMarkovTrace : MarkovTrace ℝ (QOU.MathlibExt.HeckeTowerWitness.HeckeTower ℝ (q - q⁻¹)) :=
  MarkovTrace.comap (heckeColimitMarkovTrace q hq0 hq2 hq21 hgen) (toLim q hq0)
    (twH (q - q⁻¹)) (twH_mono _) (twGen (q - q⁻¹)) (twGenInv (q - q⁻¹))
    (twGen_mem _) (twGenInv_mem _) (twGenInv_mul _) (mul_twGenInv _)
    (twH_le_comap q hq0) (toLim_twGen q hq0) (toLim_twGenInv q hq0)

theorem presentedMarkovTrace_z :
    (presentedMarkovTrace q hq0 hq2 hq21 hgen).z = q ^ 3 / (q ^ 2 + 1) := rfl

/-- The presented tower with this trace is a braided tower. -/
instance braidedTower_presented :
    BraidedTower (presentedMarkovTrace q hq0 hq2 hq21 hgen) where
  quad m := ⟨q - q⁻¹, twGen_quad _ m⟩
  far m k hk := twGen_far _ m k hk
  braid m := twGen_braid _ m

/-- **`TowerSpan` on the presented tower, with the Ocneanu trace.** -/
theorem towerSpan_presented : TowerSpan (presentedMarkovTrace q hq0 hq2 hq21 hgen) :=
  towerSpan_of_braided _

/-- **The disjoint-block trace law on the presented tower, with the Ocneanu trace.** -/
theorem disjointBlock_presented :
    DisjointBlockMultiplicative (presentedMarkovTrace q hq0 hq2 hq21 hgen) :=
  disjointBlock_of_braided _

end QOU.SchurWeyl.PresentedHeckeMarkovTrace
