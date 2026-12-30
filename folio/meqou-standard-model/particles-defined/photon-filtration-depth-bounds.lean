import QOU.StandardModel.PhotonStoppingDepth

/-!
# `prop:photon-filtration-depth-bounds` — the lower bound from Coxeter length

LaTeX label: `prop:photon-filtration-depth-bounds`

`photon_depth_lower_bound` is the abstract core: for a multiplicative, monotone filtration `C_•`
of an algebra with `1 ∈ C₀`, a submodule `F₁ ≤ C₂` and an element `x ∉ C_{N−1}`: if `F₁ᵏ`
contains `x`, then `⌈N/2⌉ ≤ k`.

`photon_length_lower_bound` is the proposition for `H_n(q)`, `n = m + 1`, over any nontrivial
commutative ring, with nothing assumed. `lengthFiltration k` is the span of the `T_w` with at
most `k` inversions. One photon raises it by two steps (`lengthFiltration_mul_photonSpace`), the
`T_w` are linearly independent, and the reversal has `n(n−1)/2` inversions.
-/

set_option autoImplicit false

namespace QOU.PhotonStoppingDepth

section Abstract

variable {R A : Type*} [CommSemiring R] [Semiring A] [Algebra R A]

theorem photon_depth_lower_bound (C : ℕ → Submodule R A) (hmono : Monotone C)
    (hmul : ∀ a b, C a * C b ≤ C (a + b)) (hone : (1 : Submodule R A) ≤ C 0)
    (F₁ : Submodule R A) (hF : F₁ ≤ C 2) {N : ℕ} {x : A} (hx : x ∉ C (N - 1)) :
    (∀ k : ℕ, x ∈ F₁ ^ k → (N + 1) / 2 ≤ k) ∧
      (∀ k : ℕ, F₁ ^ k = ⊤ → (N + 1) / 2 ≤ k) := by
  have h : ∀ k : ℕ, x ∈ F₁ ^ k → (N + 1) / 2 ≤ k := by
    intro k hk
    have := depth_lower_bound C hmono hmul hone F₁ hF hx hk
    omega
  exact ⟨h, fun k hk => h k (by rw [hk]; exact Submodule.mem_top)⟩

end Abstract

open Equiv QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeCoset

variable {K : Type*} [CommRing K] {q qi : K} {m : ℕ}

variable (K q qi m) in
/-- The span of the `T_w` with at most `k` inversions. -/
noncomputable def lengthFiltration (k : ℕ) : Submodule K (Hecke K q qi m) :=
  Submodule.span K (stdElt (K := K) (q := q) (qi := qi) m '' {w | ninv w ≤ k})

theorem stdElt_mem_lengthFiltration {w : Perm (Fin (m + 1))} {k : ℕ} (h : ninv w ≤ k) :
    stdElt m w ∈ lengthFiltration K q qi m k :=
  Submodule.subset_span ⟨w, h, rfl⟩

/-- One photon raises the length filtration by two steps. -/
theorem lengthFiltration_mul_photonSpace (k : ℕ) :
    lengthFiltration K q qi m k * photonSpace K q qi m ≤ lengthFiltration K q qi m (k + 2) := by
  rw [lengthFiltration, photonSpace, Submodule.span_mul_span, Submodule.span_le]
  rintro _ ⟨_, ⟨w, hw, rfl⟩, y, hy, rfl⟩
  have hw' : ninv w ≤ k := hw
  have h0 : stdElt m w ∈ lengthFiltration K q qi m (k + 2) :=
    stdElt_mem_lengthFiltration (by omega)
  have h1 : ∀ i, stdElt m (w * adjT i) ∈ lengthFiltration K q qi m (k + 2) := fun i =>
    stdElt_mem_lengthFiltration ((ninv_mul_adjT_le w i).trans (by omega))
  rcases hy with (rfl | ⟨i, rfl⟩) | ⟨i, j, -, rfl⟩
  · simpa using h0
  · exact stdElt_mul_σ_mem h0 (h1 i)
  · show stdElt m w * (σ K q qi m i * σInv K q qi m j) ∈ lengthFiltration K q qi m (k + 2)
    have h2 : stdElt m (w * adjT i * adjT j) ∈ lengthFiltration K q qi m (k + 2) :=
      stdElt_mem_lengthFiltration (by
        have a := ninv_mul_adjT_le w i
        have b := ninv_mul_adjT_le (w * adjT i) j
        omega)
    rw [σInv, mul_sub, mul_smul_comm, mul_one, mul_sub, mul_smul_comm, ← mul_assoc]
    exact Submodule.sub_mem _ (stdElt_mul_σ_mul_σ_mem h0 (h1 i) (h1 j) h2)
      (Submodule.smul_mem _ _ (stdElt_mul_σ_mem h0 (h1 i)))

theorem photonSpace_pow_le_lengthFiltration (k : ℕ) :
    photonSpace K q qi m ^ k ≤ lengthFiltration K q qi m (2 * k) := by
  induction k with
  | zero =>
    rw [pow_zero, Submodule.one_le, ← stdElt_one (K := K) (q := q) (qi := qi) m]
    exact stdElt_mem_lengthFiltration ninv_one.le
  | succ k ih =>
    rw [pow_succ]
    exact (mul_le_mul' ih le_rfl).trans (lengthFiltration_mul_photonSpace _)

/-- The reversal has `n(n−1)/2` inversions. -/
theorem ninv_revPerm : ninv (Fin.revPerm : Perm (Fin (m + 1))) = (m + 1) * m / 2 := by
  have h : ∀ x : Fin (m + 1), (∑ y : Fin (m + 1), if x < y ∧
      (Fin.revPerm : Perm (Fin (m + 1))) y < (Fin.revPerm : Perm (Fin (m + 1))) x
      then 1 else 0) = m + 1 - 1 - x := fun x => by
    rw [← Finset.card_filter, ← Fin.card_Ioi]
    congr 1
    ext y; simp
  rw [ninv, Finset.card_filter, Fintype.sum_prod_type, Finset.sum_congr rfl fun x _ => h x,
    Fin.sum_univ_eq_sum_range (fun j => m + 1 - 1 - j) (m + 1), Finset.sum_range_reflect
    (fun j => j) (m + 1), Finset.sum_range_id, Nat.add_sub_cancel]

/-- **`prop:photon-filtration-depth-bounds`.** If `F₁^k` contains `T_{w₀}`, in particular if
`F₁^k = H_n(q)`, then `⌈N/2⌉ ≤ k` with `N = n(n−1)/2`. -/
theorem photon_length_lower_bound [Nontrivial K] (k : ℕ) :
    (stdElt m (Fin.revPerm : Perm (Fin (m + 1))) ∈ photonSpace K q qi m ^ k →
      ((m + 1) * m / 2 + 1) / 2 ≤ k) ∧
    (photonSpace K q qi m ^ k = ⊤ → ((m + 1) * m / 2 + 1) / 2 ≤ k) := by
  have h : stdElt m (Fin.revPerm : Perm (Fin (m + 1))) ∈ photonSpace K q qi m ^ k →
      ((m + 1) * m / 2 + 1) / 2 ≤ k := fun h => by
    by_contra hlt
    refine (stdElt_linearIndependent_any (K := K) q qi m).notMem_span_image (fun hmem => ?_)
      (photonSpace_pow_le_lengthFiltration k h)
    have : ninv (Fin.revPerm : Perm (Fin (m + 1))) ≤ 2 * k := hmem
    rw [ninv_revPerm] at this
    omega
  exact ⟨h, fun hk => h (by rw [hk]; exact Submodule.mem_top)⟩
/-- There are at most `N = n(n-1)/2` inversions. -/
theorem ninv_le_choose (w : Perm (Fin (m + 1))) : ninv w ≤ (m + 1) * m / 2 := by
  rw [← ninv_revPerm, ninv, ninv]
  refine Finset.card_le_card fun p hp => ?_
  have h := (Finset.mem_filter.mp hp).2.1
  exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, h, by simpa using h⟩

/-- A standard basis element is a product of `ℓ(w)` elements of the photon space. -/
theorem stdElt_mem_photonSpace_pow_ninv (w : Perm (Fin (m + 1))) :
    stdElt m w ∈ photonSpace K q qi m ^ ninv w := by
  have h : ∀ l : List (Fin m),
      (l.map (σ K q qi m)).prod ∈ photonSpace K q qi m ^ l.length := fun l => by
    induction l with
    | nil => rw [List.map_nil, List.prod_nil, List.length_nil, pow_zero]; exact Submodule.one_le.mp le_rfl
    | cons i l ih =>
      rw [List.map_cons, List.prod_cons, List.length_cons, pow_succ']
      exact Submodule.mul_mem_mul (Submodule.subset_span (Or.inl (Or.inr ⟨i, rfl⟩))) ih
  rw [stdElt_eq_prod_word, ← stdWord_length]
  exact h _

/-- `N` products of photons give the whole algebra. -/
theorem photonSpace_pow_ninv_eq_top : photonSpace K q qi m ^ ((m + 1) * m / 2) = ⊤ := by
  rw [eq_top_iff, ← span_stdElt_eq_top' (K := K) (q := q) (qi := qi) m, Submodule.span_le]
  rintro _ ⟨w, rfl⟩
  have h1 : (1 : Hecke K q qi m) ∈ photonSpace K q qi m :=
    Submodule.subset_span (Or.inl (Or.inl rfl))
  exact pow_mono_of_one_mem h1 (ninv_le_choose w) (stdElt_mem_photonSpace_pow_ninv w)

/-- **Every item of the proposition on the photon stopping depth.** With `n = m + 1` strands and
`N = n(n-1)/2`: a power `F₁^k` that contains `T_{w₀}` has `k ≥ ⌈N/2⌉`; so has one that is the whole
algebra; each `T_w` is a product of `ℓ(w) ≤ N` elements of `F₁`; and the least `k` with
`F₁^k = H_n(q)` exists and lies between `⌈N/2⌉` and `N`. -/
theorem photon_depth_every_item [Nontrivial K] :
    (∀ k : ℕ, stdElt m (Fin.revPerm : Perm (Fin (m + 1))) ∈ photonSpace K q qi m ^ k →
      ⌈(((m + 1) * m / 2 : ℕ) : ℚ) / 2⌉₊ ≤ k) ∧
    (∀ k : ℕ, photonSpace K q qi m ^ k = ⊤ → ⌈(((m + 1) * m / 2 : ℕ) : ℚ) / 2⌉₊ ≤ k) ∧
    ninv (Fin.revPerm : Perm (Fin (m + 1))) = (m + 1) * m / 2 ∧
    (∀ w : Perm (Fin (m + 1)), ninv w ≤ (m + 1) * m / 2 ∧
      stdElt m w ∈ photonSpace K q qi m ^ ninv w) ∧
    ∃ L : ℕ, IsLeast {k | photonSpace K q qi m ^ k = ⊤} L ∧
      ⌈(((m + 1) * m / 2 : ℕ) : ℚ) / 2⌉₊ ≤ L ∧ L ≤ (m + 1) * m / 2 := by
  have hc : ⌈(((m + 1) * m / 2 : ℕ) : ℚ) / 2⌉₊ = ((m + 1) * m / 2 + 1) / 2 := by
    generalize (m + 1) * m / 2 = N
    refine le_antisymm (Nat.ceil_le.mpr ?_) ?_
    · have h : N ≤ 2 * ((N + 1) / 2) := by omega
      have h' : (N : ℚ) ≤ 2 * ((N + 1) / 2 : ℕ) := by exact_mod_cast h
      linarith
    · have h := Nat.le_ceil ((N : ℚ) / 2)
      have h' : (N : ℚ) ≤ 2 * (⌈(N : ℚ) / 2⌉₊ : ℕ) := by linarith
      have h'' : N ≤ 2 * ⌈(N : ℚ) / 2⌉₊ := by exact_mod_cast h'
      omega
  rw [hc]
  have hex : ∃ k, photonSpace K q qi m ^ k = ⊤ := ⟨_, photonSpace_pow_ninv_eq_top⟩
  refine ⟨fun k => (photon_length_lower_bound k).1, fun k => (photon_length_lower_bound k).2,
    ninv_revPerm, fun w => ⟨ninv_le_choose w, stdElt_mem_photonSpace_pow_ninv w⟩, ?_⟩
  obtain ⟨L, hL, hmin⟩ : ∃ L, photonSpace K q qi m ^ L = ⊤ ∧
      ∀ k, photonSpace K q qi m ^ k = ⊤ → L ≤ k := by
    obtain ⟨L, hL⟩ := WellFounded.has_min wellFounded_lt {k | photonSpace K q qi m ^ k = ⊤} hex
    exact ⟨L, hL.1, fun k hk => not_lt.mp (hL.2 k hk)⟩
  exact ⟨L, ⟨hL, hmin⟩, (photon_length_lower_bound L).2 hL, hmin _ photonSpace_pow_ninv_eq_top⟩


end QOU.PhotonStoppingDepth
