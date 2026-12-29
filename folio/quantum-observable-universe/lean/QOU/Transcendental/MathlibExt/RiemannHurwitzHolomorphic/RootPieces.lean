import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.LocallyConvex.Separation
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# The preimage of a convex set under `z ↦ zᵉ`

Let `C` be a nonempty open convex set in the complex plane and `e ≥ 1`. The set of `z` with `zᵉ ∈ C` is
a disjoint union of `n` contractible open sets, where `n = 1` if `0 ∈ C` and `n = e` if not
(`pow_preimage_pieces`).

**Why.** If `0 ∈ C`, the preimage is star-shaped about `0`. If not, `C` lies in an open half plane, where
there is a continuous `e`-th root `s`, and the pieces are `ζ s(C)` for the `e`-th roots of unity `ζ`.

Archimedean step: T3 pow_preimage_pieces
-/

set_option autoImplicit false

namespace MathlibExt.RiemannHurwitzHolomorphic

open Set Topology

/-- **The preimage of an open convex set under `z ↦ zᵉ`** is a disjoint union of contractible open
sets: one if `0 ∈ C`, and `e` otherwise. -/
theorem pow_preimage_pieces {C : Set ℂ} (hC : Convex ℝ C) (hCo : IsOpen C) (hne : C.Nonempty) {e : ℕ}
    (he : e ≠ 0) : ∃ (κ : Type) (_ : Fintype κ) (O : κ → Set ℂ), (∀ i, IsOpen (O i)) ∧
      Pairwise (Function.onFun Disjoint O) ∧ (∀ i, ContractibleSpace (O i)) ∧
      ⋃ i, O i = {z | z ^ e ∈ C} ∧ (0 ∈ C → Fintype.card κ = 1) ∧ (0 ∉ C → Fintype.card κ = e) := by
  have hDo : IsOpen {z : ℂ | z ^ e ∈ C} := hCo.preimage (continuous_pow e)
  by_cases h0 : (0 : ℂ) ∈ C
  · refine ⟨Unit, inferInstance, fun _ => {z | z ^ e ∈ C}, fun _ => hDo,
      fun i j h => absurd (Subsingleton.elim i j) h, fun _ => ?_, iUnion_const _, fun _ => rfl,
      fun h => absurd h0 h⟩
    have hs : StarConvex ℝ 0 {z : ℂ | z ^ e ∈ C} := by
      rw [starConvex_zero_iff]
      intro z hz t ht0 ht1
      have : (t • z) ^ e = t ^ e • z ^ e := smul_pow t z e
      rw [mem_setOf_eq, this]
      exact (hC.starConvex h0).smul_mem hz (by positivity) (pow_le_one₀ ht0 ht1)
    exact hs.contractibleSpace ⟨0, by rwa [mem_setOf_eq, zero_pow he]⟩
  -- a half plane containing `C`
  obtain ⟨f, hf⟩ := geometric_hahn_banach_point_open hC hCo h0
  simp only [map_zero] at hf
  -- a rotation taking it into the right half plane
  obtain ⟨a, ha0, ha⟩ : ∃ a : ℂ, a ≠ 0 ∧ ∀ c ∈ C, 0 < (a * c).re := by
    have hfc : ∀ c : ℂ, f c = c.re * f 1 + c.im * f Complex.I := fun c => by
      conv_lhs => rw [← Complex.re_add_im c]
      rw [map_add, show (c.re : ℂ) = c.re • (1 : ℂ) by simp,
        show (c.im : ℂ) * Complex.I = c.im • Complex.I by simp, map_smul, map_smul]
      rfl
    refine ⟨⟨f 1, -f Complex.I⟩, fun h => ?_, fun c hc => ?_⟩
    · obtain ⟨c, hc⟩ := hne
      have := hf c hc
      rw [hfc, show f 1 = 0 from congrArg Complex.re h,
        neg_eq_zero.1 (show -f Complex.I = 0 from congrArg Complex.im h)] at this
      simp at this
    · have := hf c hc
      rw [hfc] at this
      simp only [Complex.mul_re]
      linarith
  obtain ⟨b, hb⟩ : ∃ b : ℂ, b ^ e = a⁻¹ := ⟨a⁻¹ ^ (e⁻¹ : ℂ), Complex.cpow_nat_inv_pow _ he⟩
  have hb0 : b ≠ 0 := by rintro rfl; rw [zero_pow he] at hb; exact inv_ne_zero ha0 hb.symm
  let s : ℂ → ℂ := fun c => b * (a * c) ^ (e⁻¹ : ℂ)
  have hs : ∀ c, s c ^ e = c := fun c => by
    simp only [s]
    rw [mul_pow, hb, Complex.cpow_nat_inv_pow _ he, inv_mul_cancel_left₀ ha0]
  have hs0 : ∀ c ∈ C, s c ≠ 0 := fun c hc h => by
    have := hs c
    rw [h, zero_pow he] at this
    exact h0 (this ▸ hc)
  have hsc : ContinuousOn s C := by
    refine continuousOn_const.mul ?_
    exact (continuousOn_const.mul continuousOn_id).cpow_const fun c hc => Or.inl (ha c hc)
  haveI : NeZero e := ⟨he⟩
  let κ := rootsOfUnity e ℂ
  -- the quotient `z / s (zᵉ)` is a root of unity
  have hq : ContinuousOn (fun z : ℂ => z / s (z ^ e)) {z | z ^ e ∈ C} :=
    continuousOn_id.div (hsc.comp (continuous_pow e).continuousOn fun z hz => hz)
      fun z hz => hs0 _ hz
  have hq1 : ∀ z, z ^ e ∈ C → (z / s (z ^ e)) ^ e = 1 := fun z hz => by
    rw [div_pow, hs, div_self]
    rintro h
    exact h0 (h ▸ hz)
  let O : κ → Set ℂ := fun ζ => {z | z ^ e ∈ C ∧ z / s (z ^ e) = ((ζ : ℂˣ) : ℂ)}
  have hfin : ({w : ℂ | w ^ e = 1}).Finite := by
    refine (Polynomial.nthRootsFinset e (1 : ℂ)).finite_toSet.subset fun w hw => ?_
    simpa [Polynomial.mem_nthRootsFinset (Nat.pos_of_ne_zero he)] using hw
  refine ⟨κ, Fintype.ofFinite _, O, fun ζ => ?_, fun ζ ζ' h => ?_, fun ζ => ?_, ?_, fun h => absurd h h0,
    fun _ => by rw [Fintype.card_eq_nat_card]; exact Complex.card_rootsOfUnity e⟩
  · -- open, because the other values form a finite set
    have hcl : IsClosed ({w : ℂ | w ^ e = 1} \ {((ζ : ℂˣ) : ℂ)}) := (hfin.subset diff_subset).isClosed
    have := hq.isOpen_inter_preimage hDo hcl.isOpen_compl
    convert this using 1
    ext z
    simp only [O, mem_setOf_eq, mem_inter_iff, mem_preimage, mem_compl_iff, mem_diff,
      mem_singleton_iff, not_and, not_not]
    exact and_congr_right fun hz => ⟨fun h _ => h, fun h => h (hq1 z hz)⟩
  · refine Set.disjoint_left.2 fun z hz hz' => h ?_
    exact Subtype.ext (Units.ext (hz.2.symm.trans hz'.2))
  · have hζ : ((ζ : ℂˣ) : ℂ) ^ e = 1 := by
      have := ζ.2
      rw [mem_rootsOfUnity] at this
      rw [← Units.val_pow_eq_pow_val, this, Units.val_one]
    haveI : ContractibleSpace C := hC.contractibleSpace hne
    have hO : ∀ c ∈ C, ((ζ : ℂˣ) : ℂ) * s c ∈ O ζ := fun c hc => by
      have : (((ζ : ℂˣ) : ℂ) * s c) ^ e = c := by rw [mul_pow, hζ, hs, one_mul]
      refine ⟨by rwa [this], ?_⟩
      rw [this, mul_div_cancel_right₀ _ (hs0 c hc)]
    let φ : O ζ ≃ₜ C :=
      { toFun := fun z => ⟨z.1 ^ e, z.2.1⟩
        invFun := fun c => ⟨((ζ : ℂˣ) : ℂ) * s c.1, hO c.1 c.2⟩
        left_inv := fun z => Subtype.ext (by
          show ((ζ : ℂˣ) : ℂ) * s (z.1 ^ e) = z.1
          rw [← z.2.2, div_mul_cancel₀ _ (hs0 _ z.2.1)])
        right_inv := fun c => Subtype.ext (by
          show (((ζ : ℂˣ) : ℂ) * s c.1) ^ e = c.1
          rw [mul_pow, hζ, hs, one_mul])
        continuous_toFun := by fun_prop
        continuous_invFun := by
          refine Continuous.subtype_mk (continuous_const.mul ?_) _
          exact continuousOn_iff_continuous_restrict.1 hsc }
    exact φ.contractibleSpace
  · ext z
    simp only [O, mem_iUnion, mem_setOf_eq]
    refine ⟨fun ⟨_, h, _⟩ => h, fun hz => ?_⟩
    have h1 := hq1 z hz
    refine ⟨⟨Units.mk0 (z / s (z ^ e)) fun h => ?_, ?_⟩, hz, rfl⟩
    · rw [h, zero_pow he] at h1; exact zero_ne_one h1
    · rw [mem_rootsOfUnity]
      exact Units.ext (by simpa using h1)

end MathlibExt.RiemannHurwitzHolomorphic
