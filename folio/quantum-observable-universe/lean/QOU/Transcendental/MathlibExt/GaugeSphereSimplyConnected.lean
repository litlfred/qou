import QOU.Transcendental.MathlibExt.GaugeSphereContractible
import QOU.Transcendental.MathlibExt.SimplyConnectedCover
import Mathlib.Analysis.Normed.Module.Connected

/-!
# A sphere of dimension at least two is simply connected

Let `F` be a real topological vector space of dimension at least `3`, and let `n` be a continuous
function on `F` that is positive outside `0` and satisfies `n (t x) = t (n x)` for `t > 0`. Then the
unit sphere `n = 1` is simply connected (`Gauge.simplyConnectedSpace`). The function `n` can be a
norm, or the square root of a positive quadratic form.

The complements of the two points on a line through `0` are contractible, and the intersection of
the two complements is the image of the complement of a line of `F`, which is path connected.

Archimedean step: T3 `Gauge.simplyConnectedSpace`
-/

namespace Gauge

variable {F : Type*} [AddCommGroup F] [Module ℝ F] [TopologicalSpace F]
  [IsTopologicalAddGroup F] [ContinuousSMul ℝ F] {n : F → ℝ}

/-- **The unit sphere of a gauge is simply connected** in dimension at least `3`. -/
theorem simplyConnectedSpace [T1Space F] (h : Gauge n) (hn : Continuous n)
    (hd : 2 < Module.rank ℝ F) :
    SimplyConnectedSpace {x : F // n x = 1} := by
  have : Nontrivial F := rank_pos_iff_nontrivial.mp (lt_trans two_pos hd)
  obtain ⟨p, hp⟩ := exists_ne (0 : F)
  let a := h.proj p hp
  have ha := h.ne_zero a
  let b := h.opp a
  have hr : 1 < Module.rank ℝ (F ⧸ Submodule.span ℝ {a.1}) := by
    have h1 := Submodule.rank_quotient_add_rank (Submodule.span ℝ {a.1})
    have h2 := rank_span_le (R := ℝ) ({a.1} : Set F)
    rw [Cardinal.mk_singleton] at h2
    by_contra h3
    have h4 := add_le_add (not_lt.mp h3) h2
    rw [h1, one_add_one_eq_two] at h4
    exact absurd hd (not_lt.mpr h4)
  have hL := isPathConnected_compl_of_one_lt_codim hr
  have im (x : F) (hx : x ∉ Submodule.span ℝ {a.1}) (hx0 : x ≠ 0) :
      h.proj x hx0 ≠ a ∧ h.proj x hx0 ≠ b := by
    have key {s c : ℝ} (hs : 0 < s) (e : s • x = c • a.1) : False := hx <| by
      have e1 : x = (s⁻¹ * c) • a.1 := by rw [mul_smul, ← e, smul_smul, inv_mul_cancel₀ hs.ne',
        one_smul]
      rw [e1]; exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _)
    have hs := inv_pos.mpr (h.pos x hx0)
    refine ⟨fun e => key (c := 1) hs ?_, fun e => key (c := -(n (-a.1))⁻¹) hs ?_⟩
    · rw [one_smul]; exact congrArg Subtype.val e
    · rw [neg_smul, ← smul_neg]; exact congrArg Subtype.val e
  have hz (x : F) (hx : x ∉ Submodule.span ℝ {a.1}) : x ≠ 0 := fun e =>
    hx (e ▸ Submodule.zero_mem _)
  have hpc : IsPathConnected ({x | x ≠ b} ∩ {x | x ≠ a} : Set {x : F // n x = 1}) := by
    have := isPathConnected_iff_pathConnectedSpace.mp hL
    have e : ({x | x ≠ b} ∩ {x | x ≠ a} : Set {x : F // n x = 1}) =
        Set.range fun x : ((Submodule.span ℝ {a.1} : Set F)ᶜ : Set F) =>
          h.proj x.1 (hz x.1 x.2) := by
      ext x
      constructor
      · rintro ⟨h1, h2⟩
        refine ⟨⟨x.1, fun hx => ?_⟩, h.proj_self x _⟩
        obtain ⟨c, hc⟩ := Submodule.mem_span_singleton.mp hx
        exact (h.eq_or_opp hc.symm).elim h2 h1
      · rintro ⟨x, rfl⟩
        exact (im x.1 x.2 _).symm
    rw [e]
    exact isPathConnected_range ((((hn.comp continuous_subtype_val).inv₀ fun x =>
      (h.pos _ (hz x.1 x.2)).ne').smul continuous_subtype_val).subtype_mk _)
  let c : Bool → Set {x : F // n x = 1} := fun i => {x | x ≠ bif i then a else b}
  have cT : ContractibleSpace (c true) := by
    have k := h.contractible_compl hn b
    rwa [h.opp_opp] at k
  have cF : ContractibleSpace (c false) := h.contractible_compl hn a
  have hab : a ≠ b := h.ne_opp a
  obtain ⟨o, ho, -⟩ := id hpc
  refine simplyConnectedSpace_of_cover c (fun i => isOpen_ne) (Set.eq_univ_of_forall fun x => ?_)
    (o := o) (fun i => ?_) (fun i => ?_) fun i j => ?_
  · by_cases hx : x = a
    · exact Set.mem_iUnion.mpr ⟨false, hx ▸ hab⟩
    · exact Set.mem_iUnion.mpr ⟨true, hx⟩
  · cases i
    exacts [ho.1, ho.2]
  · cases i <;> infer_instance
  · cases i <;> cases j
    · rw [Set.inter_self]; exact isPathConnected_iff_pathConnectedSpace.mpr inferInstance
    · exact hpc
    · rw [Set.inter_comm]; exact hpc
    · rw [Set.inter_self]; exact isPathConnected_iff_pathConnectedSpace.mpr inferInstance

end Gauge
