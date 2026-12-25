import QOU.Transcendental.MathlibExt.PathGeneration.ContinuousShrink

/-!
# PathGeneration: `unitInterval.contractibleSpace`

* `unitInterval.contractibleSpace`
* `unitInterval.contractibleSpace_square`
-/

open unitInterval Topology

universe u

instance unitInterval.contractibleSpace : ContractibleSpace I :=
  (contractible_iff_id_nullhomotopic _).mpr ⟨0, ⟨{
    toFun := fun w => σ w.1 * w.2
    continuous_toFun := continuous_shrink continuous_fst continuous_snd
    map_zero_left := fun t => by simp
    map_one_left := fun t => by simp }⟩⟩

instance unitInterval.contractibleSpace_square : ContractibleSpace (I × I) :=
  (contractible_iff_id_nullhomotopic _).mpr ⟨(0, 0), ⟨{
    toFun := fun w => (σ w.1 * w.2.1, σ w.1 * w.2.2)
    continuous_toFun := (continuous_shrink continuous_fst (continuous_fst.comp continuous_snd)).prodMk
      (continuous_shrink continuous_fst (continuous_snd.comp continuous_snd))
    map_zero_left := fun t => by simp
    map_one_left := fun t => by simp }⟩⟩
