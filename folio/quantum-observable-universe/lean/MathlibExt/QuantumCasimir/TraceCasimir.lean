import MathlibExt.QuantumCasimir.RootSpaces
import Mathlib.Algebra.Algebra.Rat

/-!
# The Casimir element of the trace form at `q = 1`

Let `𝓔` be a weight module of `𝔤` over a field `k` of characteristic `0`, with a positive trace `τ`
(`PosTrace`), and let the Cartan matrix be of finite type. The spaces `X_β` and `Y_β` of
`MathlibExt/QuantumCasimir/RootSpaces.lean` are dual to one another by the trace (`nondeg`). Take dual
bases `x_j`, `y_j`, and put

  `C = ∑_β ∑_j x_j y_j`.

**Theorem** (`tcas_E`, `tcas_F`). With `τ_i = τ(E_i F_i)`:

  `τ_i [E_i, C] = H_i E_i`,  `τ_i [C, F_i] = F_i H_i`.

*Proof.* `[E_i, x_j] y_j + x_j [E_i, y_j]` is summed over `j` and `β`. By invariance of the trace
`∑_j [E_i, x_j] y_j` over `X_β` is `−∑_j x_j [E_i, y_j]` over `X_{β − α_i}`, for `β ≠ α_i`. So the sum
telescopes to the term `β = α_i`, which is `H_i E_i / τ_i`. The relation for `F_i` is that for `E_i` in the
opposite algebra. ∎

-- Ref: [humphreys1972introduction] Humphreys, "Introduction to Lie Algebras", §6.2, §22.1
-/

namespace QuantumWeight

variable {I : Type*} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ}

namespace QPre

section Nondeg

variable {k : Type*} [CommRing k] [Algebra ℚ k] {𝓔 : Type*} [Ring 𝓔] [Algebra k 𝓔]
  (ρ : QPre (1 : kˣ) a d 𝓔) {τ : 𝓔 →ₗ[k] k} (hτ : ρ.PosTrace τ)
  (ha : ∀ i, a i i = 2) (hinj : ∀ u w : List I, rt a u = rt a w → u.Perm w)
  (hfin : ∀ w : List I, w ≠ [] → ∃ i, 0 < rt a w i)
  {N : ℕ} (hE : ∀ i, ρ.E i ^ N = 0) (hF : ∀ i, ρ.F i ^ N = 0)
include hτ ha hinj hfin hE hF

/-- **`X_β` and `Y_β` are paired without radical by the trace.** -/
theorem nondeg {β : I → ℤ} {x : 𝓔} (hx : x ∈ ρ.nm β)
    (h0 : ∀ y ∈ ρ.flip.nm β, τ (x * y) = 0) : x = 0 := by
  have hU : ∀ i (m : ℤ), m ≠ 0 → IsUnit (qIntZ (A := k) ((1 : kˣ) ^ d i) m) := fun i m hm => by
    rw [one_pow, qIntZ_one]
    simpa using (Int.cast_ne_zero (α := ℚ).mpr hm).isUnit.map (algebraMap ℚ k)
  suffices H : ∀ (n : ℕ) (w : List I), w.length = n → ∀ x ∈ ρ.nm (rt a w),
      (∀ y ∈ ρ.flip.nm (rt a w), τ (x * y) = 0) → x = 0 by
    by_cases hβ : ∃ w, rt a w = β
    · obtain ⟨w, rfl⟩ := hβ
      exact H _ w rfl x hx h0
    · have h1 : ρ.nm β = ⊥ := by
        rw [nm, Submodule.span_eq_bot]
        rintro _ ⟨w, hw, rfl⟩
        exact absurd ⟨w, hw⟩ hβ
      rw [h1] at hx
      exact (Submodule.mem_bot k).mp hx
  intro n
  induction n with
  | zero =>
    intro w hw x hx _
    rw [List.length_eq_zero_iff.mp hw, rt_nil, ρ.nm_zero hinj] at hx
    exact (Submodule.mem_bot k).mp hx
  | succ n ih =>
    intro w hw x hx h0
    by_cases hr : ∃ i, rt a w = root a i
    · obtain ⟨i, hi⟩ := hr
      rw [hi] at hx h0
      obtain ⟨c, rfl⟩ := ρ.nm_root hinj i hx
      obtain ⟨m, hm, hm0⟩ := hτ.EF ha i
      have h1 := h0 _ (ρ.flip.F_mem i)
      change τ (c • ρ.F i * ρ.E i) = 0 at h1
      rw [smul_mul_assoc, map_smul, hτ.comm, smul_eq_mul] at h1
      by_cases hm1 : m = 0
      · rw [hm0 hm1, smul_zero]
      · have h2 : c * (m : k) = 0 := by rw [← hm]; linear_combination 2 * h1
        have h3 : IsUnit (m : k) := by
          simpa using (Nat.cast_ne_zero (R := ℚ).mpr hm1).isUnit.map (algebraMap ℚ k)
        rw [h3.mul_left_eq_zero.mp h2, zero_smul]
    · push_neg at hr
      obtain ⟨i₀, hi₀⟩ := hfin w (by rintro rfl; simp at hw)
      refine ρ.eq_zero_of_comm ha hU (hE i₀) (hF i₀) hi₀ (ρ.nm_P hx) ?_
      have h1 : ad k (ρ.E i₀) x = 0 := by
        have h2 := ρ.ad_E_mem i₀ (hr i₀) hx
        by_cases hw' : i₀ ∈ w
        · have h3 : rt a w - root a i₀ = rt a (w.erase i₀) := by
            rw [rt_perm a (List.perm_cons_erase hw'), rt_cons, add_sub_cancel_left]
          rw [h3] at h2
          refine ih _ (by rw [List.length_erase_of_mem hw', hw]; rfl) _ h2 fun y hy => ?_
          rw [hτ.ad]
          have h4 := ρ.flip.ad_F_mem i₀ hy
          rw [← h3, sub_add_cancel] at h4
          rw [show τ (x * ad k (ρ.E i₀) y) = 0 from h0 _ h4, neg_zero]
        · have h3 : ρ.nm (rt a w - root a i₀) = ⊥ := by
            rw [nm, Submodule.span_eq_bot]
            rintro _ ⟨u, hu, rfl⟩
            have h4 : rt a (i₀ :: u) = rt a w := by
              rw [rt_cons, show rt a u = _ from hu, add_sub_cancel]
            exact absurd ((hinj _ _ h4).mem_iff.mp (List.mem_cons_self)) hw'
          rw [h3] at h2
          exact (Submodule.mem_bot k).mp h2
      rw [ad_apply, sub_eq_zero] at h1
      exact h1.symm

end Nondeg

/-- Dual bases of `X_β` and `Y_β` for every `β`. -/
structure DualBases {A : Type*} [CommRing A] {𝓔 : Type*} [Ring 𝓔] [Algebra A 𝓔]
    (ρ : QPre (1 : Aˣ) a d 𝓔) (τ : 𝓔 →ₗ[A] A) where
  n : (I → ℤ) → ℕ
  x : ∀ β, Fin (n β) → 𝓔
  y : ∀ β, Fin (n β) → 𝓔
  x_mem : ∀ β j, x β j ∈ ρ.nm β
  y_mem : ∀ β j, y β j ∈ ρ.flip.nm β
  rep_x : ∀ β, ∀ z ∈ ρ.nm β, z = ∑ j, τ (z * y β j) • x β j
  rep_y : ∀ β, ∀ z ∈ ρ.flip.nm β, z = ∑ j, τ (x β j * z) • y β j

section Casimir

variable {A : Type*} [CommRing A] {𝓔 : Type*} [Ring 𝓔] [Algebra A 𝓔]
  {ρ : QPre (1 : Aˣ) a d 𝓔} {τ : 𝓔 →ₗ[A] A} (hτ : ρ.PosTrace τ) (D : ρ.DualBases τ)

/-- `∑_j x_j y_j` over `X_β`. -/
def DualBases.lay (β : I → ℤ) : 𝓔 := ∑ j, D.x β j * D.y β j

/-- The Casimir element `C = ∑_β ∑_j x_j y_j`. -/
noncomputable def DualBases.tcas : 𝓔 := ∑ᶠ β, D.lay β

variable (hinj : ∀ u w : List I, rt a u = rt a w → u.Perm w)
include hτ

/-- `[E_i, ·]` moves across the pairing of `X_β` with `Y_{β − α_i}`. -/
lemma DualBases.shift (i : I) {β : I → ℤ} (hβ : β ≠ root a i) :
    ∑ j, ad A (ρ.E i) (D.x β j) * D.y β j
      = -∑ j, D.x (β - root a i) j * ad A (ρ.E i) (D.y (β - root a i) j) := by
  have e1 : ∀ j, ad A (ρ.E i) (D.x β j) * D.y β j
      = ∑ l, -(D.x (β - root a i) l *
          (τ (D.x β j * ad A (ρ.E i) (D.y (β - root a i) l)) • D.y β j)) := fun j => by
    rw [D.rep_x _ _ (ρ.ad_E_mem i hβ (D.x_mem β j)), Finset.sum_mul]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [hτ.ad, neg_smul, neg_mul, smul_mul_assoc, mul_smul_comm]
  rw [Finset.sum_congr rfl fun j _ => e1 j, Finset.sum_comm, ← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun l _ => ?_
  rw [Finset.sum_neg_distrib, ← Finset.mul_sum, ← D.rep_y β]
  have h := ρ.flip.ad_F_mem i (D.y_mem (β - root a i) l)
  rwa [sub_add_cancel] at h

include hinj in
/-- The term `β = α_i`. -/
lemma DualBases.shift_root (i : I) : τ (ρ.E i * ρ.F i) •
    ∑ j, ad A (ρ.E i) (D.x (root a i) j) * D.y (root a i) j = ρ.hh i * ρ.E i := by
  choose c hc using fun j => ρ.nm_root hinj i (D.x_mem (root a i) j)
  have h1 := D.rep_y _ _ (ρ.flip.F_mem i)
  change ρ.E i = ∑ j, τ (D.x (root a i) j * ρ.E i) • D.y (root a i) j at h1
  conv_rhs => rw [h1]
  rw [Finset.smul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [hc j, map_smul, smul_mul_assoc, smul_mul_assoc, map_smul, hτ.comm (ρ.F i), mul_smul_comm,
    smul_smul, smul_eq_mul, mul_comm (c j)]
  rfl

variable {T : Finset (I → ℤ)} (hT : ∀ β, β ∉ T → ∀ x ∈ ρ.nm β, x = 0)
include hinj hT

/-- **`τ_i [E_i, C] = H_i E_i`.** -/
theorem DualBases.tcas_E (i : I) :
    τ (ρ.E i * ρ.F i) • (ρ.E i * D.tcas - D.tcas * ρ.E i) = ρ.hh i * ρ.E i := by
  let U : (I → ℤ) → 𝓔 := fun β => ∑ j, ad A (ρ.E i) (D.x β j) * D.y β j
  let W : (I → ℤ) → 𝓔 := fun β => ∑ j, D.x β j * ad A (ρ.E i) (D.y β j)
  have hx0 : ∀ β, β ∉ T → ∀ j, D.x β j = 0 := fun β hβ j => hT β hβ _ (D.x_mem β j)
  have hsub : ∀ (f : (I → ℤ) → 𝓔), (∀ β, β ∉ T → f β = 0) → f.support ⊆ T := fun f hf β hβ => by
    by_contra h; exact hβ (hf β h)
  have sL := hsub D.lay fun β hβ => Finset.sum_eq_zero fun j _ => by rw [hx0 β hβ, zero_mul]
  have sU := hsub U fun β hβ => Finset.sum_eq_zero fun j _ => by rw [hx0 β hβ, map_zero, zero_mul]
  have sW := hsub W fun β hβ => Finset.sum_eq_zero fun j _ => by rw [hx0 β hβ, zero_mul]
  have fin : ∀ {f : (I → ℤ) → 𝓔}, f.support ⊆ T → f.support.Finite := fun h =>
    T.finite_toSet.subset h
  have h1 : ρ.E i * D.tcas - D.tcas * ρ.E i = ∑ᶠ β, U β + ∑ᶠ β, W β := by
    rw [DualBases.tcas, finsum_eq_sum_of_support_subset _ sL, finsum_eq_sum_of_support_subset _ sU,
      finsum_eq_sum_of_support_subset _ sW, Finset.mul_sum, Finset.sum_mul,
      ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun β _ => ?_
    simp only [DualBases.lay, U, W]
    rw [Finset.mul_sum, Finset.sum_mul, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [ad_apply, ad_apply]; noncomm_ring
  have h2 : ∑ᶠ β, W β = ∑ᶠ β, W (β - root a i) :=
    (finsum_comp_equiv (Equiv.subRight (root a i)) (f := W)).symm
  have sW' : (fun β => W (β - root a i)).support.Finite := by
    refine Set.Finite.subset ((fin sW).image (· + root a i)) fun β hβ => ?_
    exact ⟨β - root a i, hβ, sub_add_cancel _ _⟩
  rw [h1, h2, ← finsum_add_distrib (fin sU) sW', finsum_eq_single _ (root a i)]
  · have h3 : W (root a i - root a i) = 0 := Finset.sum_eq_zero fun j _ => by
      have h4 : ρ.nm (root a i - root a i) = ⊥ := by rw [sub_self, ρ.nm_zero hinj]
      have h5 := D.x_mem (root a i - root a i) j
      rw [h4] at h5
      rw [(Submodule.mem_bot A).mp h5, zero_mul]
    rw [h3, add_zero]
    exact D.shift_root hτ hinj i
  · intro β hβ
    simp only [U, W]
    rw [D.shift hτ i hβ, neg_add_cancel]

end Casimir

section Op

variable {A : Type*} [CommRing A] {𝓔 : Type*} [Ring 𝓔] [Algebra A 𝓔]

lemma fb_op (σ : QPre (1 : Aˣ) a d 𝓔) (σ' : QPre (1 : Aˣ) a d 𝓔ᵐᵒᵖ)
    (h : ∀ i, σ'.F i = MulOpposite.op (σ.F i)) (w : List I) :
    ∃ s : Aˣ, σ'.fb w = (s : A) • MulOpposite.op (σ.fb w) := by
  induction w with
  | nil => exact ⟨1, by simp [fb]⟩
  | cons i w ih =>
    cases w with
    | nil => exact ⟨1, by simp [fb, h]⟩
    | cons j w =>
      obtain ⟨s, hs⟩ := ih
      refine ⟨-s, ?_⟩
      rw [fb, fb, hs, h, map_smul, ad_apply, ad_apply, Units.val_neg, neg_smul, ← smul_neg]
      rw [← MulOpposite.op_mul, ← MulOpposite.op_mul, ← MulOpposite.op_sub, ← MulOpposite.op_neg,
        neg_sub]

/-- The root spaces in the opposite algebra. -/
lemma op_mem_nm (σ : QPre (1 : Aˣ) a d 𝓔) (σ' : QPre (1 : Aˣ) a d 𝓔ᵐᵒᵖ)
    (h : ∀ i, σ'.F i = MulOpposite.op (σ.F i)) {β : I → ℤ} {x : 𝓔} :
    MulOpposite.op x ∈ σ'.nm β ↔ x ∈ σ.nm β := by
  have h1 : σ'.nm β = (σ.nm β).map (MulOpposite.opLinearEquiv A).toLinearMap := by
    rw [nm, nm, Submodule.map_span]
    refine le_antisymm (Submodule.span_le.mpr ?_) (Submodule.span_le.mpr ?_)
    · rintro _ ⟨w, hw, rfl⟩
      obtain ⟨s, hs⟩ := fb_op σ σ' h w
      rw [hs]
      exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, ⟨w, hw, rfl⟩, rfl⟩)
    · rintro _ ⟨_, ⟨w, hw, rfl⟩, rfl⟩
      obtain ⟨s, hs⟩ := fb_op σ σ' h w
      have h2 : (MulOpposite.opLinearEquiv A).toLinearMap (σ.fb w)
          = ((s⁻¹ : Aˣ) : A) • σ'.fb w := by
        rw [hs, smul_smul, Units.inv_mul, one_smul]; rfl
      rw [SetLike.mem_coe, h2]
      exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨w, hw, rfl⟩)
  rw [h1]
  constructor
  · rintro ⟨y, hy, hxy⟩
    rwa [← MulOpposite.op_injective hxy]
  · exact fun hx => ⟨x, hx, rfl⟩

variable {ρ : QPre (1 : Aˣ) a d 𝓔} {τ : 𝓔 →ₗ[A] A}

/-- The trace on the opposite algebra. -/
def opTr (τ : 𝓔 →ₗ[A] A) : 𝓔ᵐᵒᵖ →ₗ[A] A := τ ∘ₗ (MulOpposite.opLinearEquiv A).symm.toLinearMap

lemma opTr_apply (x : 𝓔ᵐᵒᵖ) : opTr τ x = τ (MulOpposite.unop x) := rfl

lemma PosTrace.op (hτ : ρ.PosTrace τ) : ρ.op.PosTrace (opTr τ) where
  comm x y := hτ.comm _ _
  pos μ := by
    obtain ⟨n, hn, h0⟩ := hτ.pos μ
    exact ⟨n, hn, fun h => by
      change MulOpposite.op (ρ.P μ) = 0
      rw [h0 h, MulOpposite.op_zero]⟩

/-- The dual bases in the opposite algebra. -/
def DualBases.op (D : ρ.DualBases τ) : ρ.op.DualBases (opTr τ) where
  n := D.n
  x β j := MulOpposite.op (D.y β j)
  y β j := MulOpposite.op (D.x β j)
  x_mem β j := (op_mem_nm ρ.flip ρ.op fun _ => rfl).mpr (D.y_mem β j)
  y_mem β j := (op_mem_nm ρ ρ.op.flip fun _ => rfl).mpr (D.x_mem β j)
  rep_x β z hz := by
    have h1 := D.rep_y β (MulOpposite.unop z)
      ((op_mem_nm ρ.flip ρ.op fun _ => rfl).mp (by rwa [MulOpposite.op_unop]))
    have h2 := congrArg MulOpposite.op h1
    rw [MulOpposite.op_unop, Finset.op_sum] at h2
    exact h2
  rep_y β z hz := by
    have h1 := D.rep_x β (MulOpposite.unop z)
      ((op_mem_nm ρ ρ.op.flip fun _ => rfl).mp (by rwa [MulOpposite.op_unop]))
    have h2 := congrArg MulOpposite.op h1
    rw [MulOpposite.op_unop, Finset.op_sum] at h2
    exact h2

lemma DualBases.op_tcas (D : ρ.DualBases τ) {T : Finset (I → ℤ)}
    (hT : ∀ β, β ∉ T → ∀ x ∈ ρ.nm β, x = 0) :
    D.op.tcas = MulOpposite.op D.tcas := by
  have h1 : ∀ β, D.op.lay β = MulOpposite.op (D.lay β) := fun β => by
    rw [DualBases.lay, DualBases.lay, Finset.op_sum]; rfl
  have h2 : D.lay.support ⊆ T := fun β hβ => by
    by_contra h
    exact hβ (Finset.sum_eq_zero fun j _ => by rw [hT β h _ (D.x_mem β j), zero_mul])
  have h3 : D.op.lay.support ⊆ T := fun β hβ => h2 fun h => hβ (by rw [h1, h, MulOpposite.op_zero])
  rw [DualBases.tcas, DualBases.tcas, finsum_eq_sum_of_support_subset _ h2,
    finsum_eq_sum_of_support_subset _ h3, Finset.op_sum]
  exact Finset.sum_congr rfl fun β _ => h1 β

/-- **`τ_i [C, F_i] = F_i H_i`.** -/
theorem DualBases.tcas_F (hτ : ρ.PosTrace τ) (D : ρ.DualBases τ)
    (hinj : ∀ u w : List I, rt a u = rt a w → u.Perm w) {T : Finset (I → ℤ)}
    (hT : ∀ β, β ∉ T → ∀ x ∈ ρ.nm β, x = 0)
    (hT' : ∀ β, β ∉ T → ∀ y ∈ ρ.flip.nm β, y = 0) (i : I) :
    τ (ρ.E i * ρ.F i) • (D.tcas * ρ.F i - ρ.F i * D.tcas) = ρ.F i * ρ.hh i := by
  have h := D.op.tcas_E hτ.op hinj (T := T) (fun β hβ x hx => by
    have h1 := hT' β hβ (MulOpposite.unop x)
      ((op_mem_nm ρ.flip ρ.op fun _ => rfl).mp (by rwa [MulOpposite.op_unop]))
    rw [← MulOpposite.op_unop x, h1, MulOpposite.op_zero]) i
  rw [D.op_tcas hT] at h
  exact MulOpposite.op_injective h

end Op

end QPre

end QuantumWeight
