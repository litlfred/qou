import Mathlib.Algebra.Algebra.Hom
import Mathlib.Algebra.BigOperators.GroupWithZero.Action
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.LinearAlgebra.Pi
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.RingTheory.FiniteType
import Mathlib.RingTheory.OrzechProperty
import Mathlib.Tactic.Abel

/-!
# An intertwiner between two representations with the same kernel

Let `θ, ρ : F → A` be two representations of an algebra and `w_i`, `w'_i` elements of `F` whose
images under `θ` are dual bases of `θ(F)` for a linear functional `τ`. If `ker θ ⊆ ker ρ`, then

`U = Σ_i ρ(w_i) θ(w'_i)`   satisfies   `ρ(x) U = U θ(x)`   for all `x` (`intertwine`).

No trace property of `τ` is used.

For a representation `θ` near a given one the dual family has to be corrected: if the Gram operator
`gram` of the pairing `τ(θ(w'_i w_j))` is invertible, `dual` is the corrected family and `conjElt`
the corresponding `U` (`conjElt_intertwine`). It is enough that the image of `θ` lies in the span
of as many elements as there are `w_i`; this replaces a dimension count and holds over any
commutative ring.
-/

namespace QOU.KohnoBCD.Intertwiner

section Algebra

variable {K F A : Type*} [CommRing K] [Ring F] [Algebra K F] [Ring A] [Algebra K A]
  {ι : Type*} [Fintype ι]

/-- `U = Σ_i ρ(w_i) θ(w'_i)`. -/
def twist (θ ρ : F →ₐ[K] A) (w w' : ι → F) : A := ∑ i, ρ (w i) * θ (w' i)

/-- **The intertwiner.** `θ(w_i)` and `θ(w'_i)` are dual bases of the image of `θ` for the
functional `τ`, and the kernel of `θ` is contained in that of `ρ`. -/
theorem intertwine (θ ρ : F →ₐ[K] A) (w w' : ι → F) (τ : A →ₗ[K] K)
    (hker : ∀ x, θ x = 0 → ρ x = 0)
    (hw : ∀ x, θ x = ∑ k, τ (θ (w' k * x)) • θ (w k))
    (hw' : ∀ x, θ x = ∑ k, τ (θ (x * w k)) • θ (w' k)) (x : F) :
    ρ x * twist θ ρ w w' = twist θ ρ w w' * θ x := by
  have hρ (y : F) : ρ y = ∑ k, τ (θ (w' k * y)) • ρ (w k) := by
    have h := hker (y - ∑ k, τ (θ (w' k * y)) • w k) (by
      simp only [map_sub, map_sum, map_smul, ← hw, sub_self])
    simpa only [map_sub, map_sum, map_smul, sub_eq_zero] using h
  calc ρ x * twist θ ρ w w' = ∑ i, ρ (x * w i) * θ (w' i) := by
        rw [twist, Finset.mul_sum]
        exact Finset.sum_congr rfl fun i _ => by rw [map_mul, mul_assoc]
    _ = ∑ i, ∑ k, τ (θ (w' k * (x * w i))) • (ρ (w k) * θ (w' i)) :=
        Finset.sum_congr rfl fun i _ => by
          rw [hρ (x * w i), Finset.sum_mul]
          exact Finset.sum_congr rfl fun k _ => smul_mul_assoc _ _ _
    _ = ∑ k, ρ (w k) * θ (w' k * x) := by
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl fun k _ => ?_
        rw [hw' (w' k * x), Finset.mul_sum]
        exact Finset.sum_congr rfl fun i _ => by rw [mul_smul_comm, mul_assoc]
    _ = twist θ ρ w w' * θ x := by
        rw [twist, Finset.sum_mul]
        exact Finset.sum_congr rfl fun k _ => by rw [map_mul, mul_assoc]

/-- An intertwining relation on generators holds everywhere. -/
lemma intertwine_of_adjoin {θ ρ : F →ₐ[K] A} {s : Set F} (hs : Algebra.adjoin K s = ⊤) {U : A}
    (h : ∀ x ∈ s, ρ x * U = U * θ x) (x : F) : ρ x * U = U * θ x := by
  refine Algebra.adjoin_induction (p := fun x _ => ρ x * U = U * θ x) h (fun c => ?_)
    (fun x y _ _ hx hy => ?_) (fun x y _ _ hx hy => ?_) (hs ▸ Algebra.mem_top : x ∈ _)
  · simp only [AlgHom.commutes, Algebra.commutes]
  · simp only [map_add, add_mul, mul_add, hx, hy]
  · simp only [map_mul]
    rw [mul_assoc, hy, ← mul_assoc, hx, mul_assoc]

variable [DecidableEq ι]

/-- The Gram operator `c ↦ (Σ_j τ(θ(w'_i w_j)) c_j)_i`. -/
def gram (τ : A →ₗ[K] K) (θ : F →ₐ[K] A) (w w' : ι → F) : Module.End K (ι → K) :=
  ∑ i, ∑ j, τ (θ (w' i * w j)) • (LinearMap.proj (R := K) (φ := fun _ : ι => K) j).smulRight
    (Pi.single i 1 : ι → K)

lemma gram_apply (τ : A →ₗ[K] K) (θ : F →ₐ[K] A) (w w' : ι → F) (c : ι → K) (i : ι) :
    gram τ θ w w' c i = ∑ j, τ (θ (w' i * w j)) * c j := by
  simp only [gram, LinearMap.sum_apply, LinearMap.smul_apply, LinearMap.smulRight_apply,
    LinearMap.proj_apply, Finset.sum_apply, Pi.smul_apply, Pi.single_apply, smul_eq_mul, mul_ite,
    mul_one, mul_zero]
  rw [Finset.sum_eq_single i (fun k _ hk => Finset.sum_eq_zero fun j _ => if_neg hk.symm)
    fun h => absurd (Finset.mem_univ _) h]
  simp only [if_true]

lemma gram_eq_one {τ : A →ₗ[K] K} {θ : F →ₐ[K] A} {w w' : ι → F}
    (h : ∀ i j, τ (θ (w' i * w j)) = if i = j then 1 else 0) : gram τ θ w w' = 1 :=
  LinearMap.ext fun c => funext fun i => by
    rw [gram_apply]
    simp only [h, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, if_true,
      Module.End.one_apply]

/-- The entries of the inverse of the Gram operator. -/
noncomputable def coeff (τ : A →ₗ[K] K) (θ : F →ₐ[K] A) (w w' : ι → F) (i j : ι) : K :=
  Ring.inverse (gram τ θ w w') (Pi.single j 1) i

/-- The dual family `Σ_j h_{ij} w'_j`. -/
noncomputable def dual (τ : A →ₗ[K] K) (θ : F →ₐ[K] A) (w w' : ι → F) (i : ι) : F :=
  ∑ j, coeff τ θ w w' i j • w' j

/-- `U = Σ_i ρ(w_i) θ(Σ_j h_{ij} w'_j)`. -/
noncomputable def conjElt (τ : A →ₗ[K] K) (θ ρ : F →ₐ[K] A) (w w' : ι → F) : A :=
  twist θ ρ w (dual τ θ w w')

lemma conjElt_of_gram_eq_one {τ : A →ₗ[K] K} {θ ρ : F →ₐ[K] A} {w w' : ι → F}
    (h : gram τ θ w w' = 1) : conjElt τ θ ρ w w' = ∑ i, ρ (w i) * θ (w' i) := by
  have hc (i j) : coeff τ θ w w' i j = if i = j then 1 else 0 := by
    rw [coeff, h, Ring.inverse_one, Module.End.one_apply, Pi.single_apply]
  simp only [conjElt, twist, dual, hc, ite_smul, one_smul, zero_smul, Finset.sum_ite_eq,
    Finset.mem_univ, if_true]

lemma dual_pairing {τ : A →ₗ[K] K} {θ : F →ₐ[K] A} {w w' : ι → F} (h : IsUnit (gram τ θ w w'))
    (i k : ι) : τ (θ (dual τ θ w w' i * w k)) = if i = k then 1 else 0 := by
  have h1 := congrFun (LinearMap.congr_fun (Ring.inverse_mul_cancel _ h) (Pi.single k 1)) i
  have h2 : gram τ θ w w' (Pi.single k 1) =
      ∑ j, τ (θ (w' j * w k)) • (Pi.single j (1 : K) : ι → K) := by
    ext l
    rw [gram_apply]
    simp only [Pi.single_apply, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ,
      if_true, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_ite_eq]
  simp only [Module.End.mul_apply, h2, map_sum, map_smul, Finset.sum_apply, Pi.smul_apply,
    smul_eq_mul, Module.End.one_apply, Pi.single_apply] at h1
  rw [← h1, dual, Finset.sum_mul]
  simp only [smul_mul_assoc, map_sum, map_smul, smul_eq_mul]
  exact Finset.sum_congr rfl fun j _ => mul_comm _ _

/-- If `v_i` lie in the span of `σ_i` and functionals `f_i` satisfy `f_i(v_k) = δ_{ik}`, then every
`σ_i` lies in the span of the `v_i`. -/
lemma mem_span_of_pairing {σ v : ι → A} {f : ι → A →ₗ[K] K}
    (hv : ∀ i, v i ∈ Submodule.span K (Set.range σ))
    (hf : ∀ i k, f i (v k) = if i = k then 1 else 0) (k : ι) :
    σ k ∈ Submodule.span K (Set.range v) := by
  choose M hM using fun i => (Submodule.mem_span_range_iff_exists_fun K).mp (hv i)
  let m : Module.End K (ι → K) := Fintype.linearCombination K M
  let p : Module.End K (ι → K) := LinearMap.pi fun i => f i ∘ₗ Fintype.linearCombination K σ
  have hpm : p * m = 1 := LinearMap.pi_ext' fun k => LinearMap.ext_ring <| funext fun i => by
    change f i (Fintype.linearCombination K σ (Fintype.linearCombination K M (Pi.single k 1))) =
      (Pi.single k 1 : ι → K) i
    rw [Fintype.linearCombination_apply_single, one_smul, Fintype.linearCombination_apply, hM, hf,
      Pi.single_apply]
  have hinj : Function.Injective p := OrzechProperty.injective_of_surjective_endomorphism p
    fun c => ⟨m c, LinearMap.congr_fun hpm c⟩
  have hmp : m * p = 1 := LinearMap.ext fun c => hinj (LinearMap.congr_fun hpm (p c))
  refine (Submodule.mem_span_range_iff_exists_fun K).mpr ⟨p (Pi.single k 1), ?_⟩
  calc ∑ i, p (Pi.single k 1) i • v i
      = Fintype.linearCombination K σ (m (p (Pi.single k 1))) := by
        change _ = Fintype.linearCombination K σ (Fintype.linearCombination K M _)
        rw [Fintype.linearCombination_apply K M, map_sum]
        exact Finset.sum_congr rfl fun i _ => by
          rw [map_smul, Fintype.linearCombination_apply, hM]
    _ = σ k := by
        rw [← Module.End.mul_apply, hmp, Module.End.one_apply,
          Fintype.linearCombination_apply_single, one_smul]

/-- **The intertwining relation** for a representation with invertible Gram operator whose image
lies in the span of as many elements as there are `w_i`. -/
theorem conjElt_intertwine {τ : A →ₗ[K] K} {θ ρ : F →ₐ[K] A} {w w' : ι → F}
    (h : IsUnit (gram τ θ w w')) (σ : ι → A) (hθ : ∀ x, θ x ∈ Submodule.span K (Set.range σ))
    (hker : ∀ x, θ x = 0 → ρ x = 0) (x : F) :
    ρ x * conjElt τ θ ρ w w' = conjElt τ θ ρ w w' * θ x := by
  have hd := dual_pairing h
  have span {v : ι → F} {f : ι → A →ₗ[K] K}
      (hf : ∀ i k, f i (θ (v k)) = if i = k then 1 else 0) (x : F) :
      θ x = ∑ i, f i (θ x) • θ (v i) := by
    have h1 : θ x ∈ Submodule.span K (Set.range fun i => θ (v i)) := by
      refine Submodule.span_le.mpr ?_ (hθ x)
      rintro _ ⟨k, rfl⟩
      exact mem_span_of_pairing (fun i => hθ (v i)) hf k
    obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun K).mp h1
    rw [← hc]
    simp only [map_sum, map_smul, hf, smul_eq_mul, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq,
      Finset.mem_univ, if_true]
  refine intertwine θ ρ w _ τ hker (fun x => ?_) (fun x => ?_) x
  · simp only [map_mul]
    exact span (f := fun i => τ ∘ₗ LinearMap.mulLeft K (θ (dual τ θ w w' i)))
      (fun i k => by
        rw [LinearMap.comp_apply, LinearMap.mulLeft_apply, ← map_mul, hd]) x
  · simp only [map_mul]
    exact span (v := dual τ θ w w') (f := fun i => τ ∘ₗ LinearMap.mulRight K (θ (w i)))
      (fun i k => by
        rw [LinearMap.comp_apply, LinearMap.mulRight_apply, ← map_mul, hd]
        simp only [eq_comm]) x

end Algebra

end QOU.KohnoBCD.Intertwiner
