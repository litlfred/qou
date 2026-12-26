import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.RateDerivative.HasStrictDerivAtLob

/-!
# The derivative of the growth rate: `hasStrictFDerivAt_rate`

A step of `RateDerivative.lean`.

Archimedean step: T3 hasStrictFDerivAt_rate
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real Filter Topology BlochWignerLobachevsky

/-- The strict derivative of the growth rate in the eight angles. -/
theorem hasStrictFDerivAt_rate {a b : Fin 4 → ℝ × ℝ → ℝ} {a' b' : Fin 4 → ℝ × ℝ →L[ℝ] ℝ}
    {p : ℝ × ℝ} (h : Split (fun i => a i p) (fun j => b j p))
    (ha : ∀ i, HasStrictFDerivAt (a i) (a' i) p) (hb : ∀ j, HasStrictFDerivAt (b j) (b' j) p) :
    HasStrictFDerivAt (fun q => rate (fun i => a i q) (fun j => b j q))
      ((2 : ℝ) • (∑ i, (-(log 2 + ls (a i p))) • a' i + ∑ j, (-(log 2 + ls (b j p))) • b' j) -
        ∑ i, ∑ j, (-(log 2 + ls (a i p + b j p))) • (a' i + b' j)) p := by
  unfold rate
  have h1 : ∀ i, HasStrictFDerivAt (fun q => Lob (a i q)) ((-(log 2 + ls (a i p))) • a' i) p :=
    fun i => (hasStrictDerivAt_Lob (h.1 i) (by
      have h3 := h.2.1 0; have h4 := h.2.2.1 i 0; simp only at h3 h4; linarith)).comp_hasStrictFDerivAt p (ha i)
  have h2 : ∀ i, HasStrictFDerivAt (fun q => Lob (b i q)) ((-(log 2 + ls (b i p))) • b' i) p :=
    fun i => (hasStrictDerivAt_Lob (h.2.1 i) (by
      have h3 := h.1 0; have h4 := h.2.2.1 0 i; simp only at h3 h4; linarith)).comp_hasStrictFDerivAt p (hb i)
  have h3 : ∀ i j, HasStrictFDerivAt (fun q => Lob (a i q + b j q))
      ((-(log 2 + ls (a i p + b j p))) • (a' i + b' j)) p :=
    fun i j => HasStrictDerivAt.comp_hasStrictFDerivAt (f := fun q => a i q + b j q) p
      (hasStrictDerivAt_Lob (add_pos (h.1 i) (h.2.1 j)) (h.2.2.1 i j)) ((ha i).add (hb j))
  exact (((HasStrictFDerivAt.fun_sum fun i (_ : i ∈ Finset.univ) => h1 i).add
    (HasStrictFDerivAt.fun_sum fun i (_ : i ∈ Finset.univ) => h2 i)).const_mul 2).sub
      (HasStrictFDerivAt.fun_sum fun i (_ : i ∈ Finset.univ) =>
        HasStrictFDerivAt.fun_sum fun j (_ : j ∈ Finset.univ) => h3 i j)

end QOU.HyperbolicVolume.TruncatedTetrahedron
