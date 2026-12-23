import MathlibExt.NumberFieldReduction
import MathlibExt.PlaceSiegelFinite

/-!
# The finiteness property of Siegel sets over a number field

The ring of integers `𝓞 K` of a number field `K` is a lattice ring in the mixed space
`E = K ⊗ ℝ` for the infinite places (`intPlaceLattice`), so the finiteness property for lattice
rings over a commutative star ring (`MathlibExt/PlaceSiegelFinite.lean`) applies:

* `finite_siegel_equiv`: only finitely many `γ ∈ GL_N(𝓞 K)` move a Siegel frame `g e_j` of
  `GL_N(E)` to a Siegel frame `g γ e_j`;
* `finite_siegel_equiv_denom`: for `m ≠ 0` in `𝓞 K`, the same for the `K`-linear `δ` with
  `m δ` and `m δ⁻¹` integral, which covers every group commensurable with `GL_N(𝓞 K)`.

Reference: A. Borel, *Introduction aux groupes arithmétiques*, §4 and §15.
-/

namespace NumberField.mixedEmbedding

open NumberField NumberField.InfinitePlace StarDot Finset

variable {K : Type*} [Field K] [NumberField K]

/-! ## The ring of integers as a lattice ring -/

/-- A nonzero integer of `K` has norm at least one. -/
theorem one_le_norm_int {z : 𝓞 K} (hz : z ≠ 0) :
    1 ≤ mixedEmbedding.norm (mixedEmbedding K (z : K)) := by
  rw [norm_eq_norm, ← Algebra.coe_norm_int]
  have := Int.one_le_abs (Algebra.norm_ne_zero_iff.mpr hz)
  have h2 : (1 : ℚ) ≤ |((Algebra.norm ℤ z : ℤ) : ℚ)| := by exact_mod_cast this
  exact_mod_cast h2

variable (K) in
/-- The ring of integers of `K` is a lattice ring in the mixed space. -/
noncomputable def intPlaceLattice : PlaceLattice (mixedPlaceNorm K) (𝓞 K) where
  σ := (mixedEmbedding K).comp (algebraMap (𝓞 K) K)
  one_le_norm _ hz := one_le_norm_int hz
  finite_le r := finite_int_le r

/-- The image of a nonzero integer is a unit of `E`. -/
theorem isUnit_of_ne {m : 𝓞 K} (hm : m ≠ 0) : IsUnit (mixedEmbedding K (m : K)) :=
  (isUnit_iff_ne_zero.mpr (by exact_mod_cast hm : (m : K) ≠ 0)).map (mixedEmbedding K)

theorem intLattice_eq (N : ℕ) : intLattice K N = PlaceNorm.intLattice (𝓞 K) K N := rfl

/-! ## The group form -/

theorem exists_smul_mem_intLattice {N : ℕ} (x : Fin N → K) :
    ∃ m : 𝓞 K, m ≠ 0 ∧ m • x ∈ intLattice K N := by
  have h : ∀ i, ∃ p : 𝓞 K × nonZeroDivisors (𝓞 K), x i * algebraMap (𝓞 K) K p.2 =
      algebraMap (𝓞 K) K p.1 := fun i => IsLocalization.surj _ (x i)
  choose p hp using h
  refine ⟨∏ i, (p i).2, Finset.prod_ne_zero_iff.mpr fun i _ => nonZeroDivisors.ne_zero (p i).2.2,
    ?_⟩
  refine ⟨fun i => (p i).1 * ∏ j ∈ Finset.univ.erase i, ((p j).2 : 𝓞 K), ?_⟩
  funext i
  simp only [kvecₗ, LinearMap.coe_mk, AddHom.coe_mk, kvec, Pi.smul_apply, Algebra.smul_def,
    map_mul, map_prod]
  rw [← Finset.mul_prod_erase Finset.univ (fun j => algebraMap (𝓞 K) K ((p j).2 : 𝓞 K))
    (Finset.mem_univ i), ← hp i]
  push_cast
  ring

theorem kvec_eq_sum {N : ℕ} (y : Fin N → 𝓞 K) :
    kvec y = ∑ j : Fin N, y j • (Pi.single j (1 : K) : Fin N → K) := by
  funext i
  simp [kvec, Finset.sum_apply, Pi.single_apply, Algebra.smul_def]

theorem linearEquiv_ext_single {N : ℕ} {γ₁ γ₂ : (Fin N → K) ≃ₗ[𝓞 K] (Fin N → K)}
    (h : ∀ j : Fin N, γ₁ (Pi.single j 1) = γ₂ (Pi.single j 1)) : γ₁ = γ₂ := by
  have hL : ∀ y : Fin N → 𝓞 K, γ₁ (kvec y) = γ₂ (kvec y) := by
    intro y
    rw [kvec_eq_sum, map_sum, map_sum]
    exact Finset.sum_congr rfl fun j _ => by rw [map_smul, map_smul, h j]
  refine LinearEquiv.ext fun x => ?_
  obtain ⟨m, hm, y, hy⟩ := exists_smul_mem_intLattice x
  have hm' : (m : K) ≠ 0 := by exact_mod_cast hm
  have e : m • γ₁ x = m • γ₂ x := by
    rw [← map_smul, ← map_smul]
    exact (congrArg γ₁ hy).symm.trans ((hL y).trans (congrArg γ₂ hy))
  funext i
  have := congrFun e i
  simp only [Pi.smul_apply, Algebra.smul_def] at this
  exact mul_left_cancel₀ hm' this

theorem ev_sum_smul {N : ℕ} (y : Fin N → 𝓞 K) (x : Fin N → Fin N → K) :
    (fun i => mixedEmbedding K ((∑ l, y l • x l) i)) =
      ∑ l, mixedEmbedding K (y l : K) • fun i => mixedEmbedding K (x l i) := by
  funext i
  simp [Finset.sum_apply, Algebra.smul_def, map_sum, map_mul]

theorem sum_range_eq_fin {N : ℕ} (a : ℕ → mixedSpace K) (u : ℕ → Fin N → mixedSpace K) :
    ∑ l ∈ range N, a l • u l = ∑ l : Fin N, a l • u l :=
  (Fin.sum_univ_eq_sum_range (fun l => a l • u l) N).symm

/-- **Finiteness property, group form.** Only finitely many `γ ∈ GL_N(𝓞 K)` move a Siegel
frame `g e_j` of `GL_N(K ⊗ ℝ)` to a Siegel frame `g γ e_j`. -/
theorem finite_siegel_equiv (N : ℕ) {ρ t c : ℝ} (hρ : 0 < ρ) (ht : 0 ≤ t) (hc : 0 ≤ c) :
    {γ : (Fin N → K) ≃ₗ[𝓞 K] (Fin N → K) |
      (intLattice K N).map (γ : (Fin N → K) →ₗ[𝓞 K] (Fin N → K)) = intLattice K N ∧
      ∃ g : (Fin N → mixedSpace K) ≃ₗ[mixedSpace K] (Fin N → mixedSpace K),
        SiegelFrame N ρ t c (fun j => if h : j < N then
          g (fun i => mixedEmbedding K ((Pi.single ⟨j, h⟩ 1 : Fin N → K) i)) else 0) ∧
        SiegelFrame N ρ t c (fun j => if h : j < N then
          g (fun i => mixedEmbedding K (γ (Pi.single ⟨j, h⟩ 1) i)) else 0)}.Finite := by
  set S := {γ : (Fin N → K) ≃ₗ[𝓞 K] (Fin N → K) |
      (intLattice K N).map (γ : (Fin N → K) →ₗ[𝓞 K] (Fin N → K)) = intLattice K N ∧
      ∃ g : (Fin N → mixedSpace K) ≃ₗ[mixedSpace K] (Fin N → mixedSpace K),
        SiegelFrame N ρ t c (fun j => if h : j < N then
          g (fun i => mixedEmbedding K ((Pi.single ⟨j, h⟩ 1 : Fin N → K) i)) else 0) ∧
        SiegelFrame N ρ t c (fun j => if h : j < N then
          g (fun i => mixedEmbedding K (γ (Pi.single ⟨j, h⟩ 1) i)) else 0)}
  have hsingle : ∀ j : Fin N, (Pi.single j (1 : K) : Fin N → K) ∈ intLattice K N :=
    fun j => ⟨Pi.single j 1, by funext i; simp [kvecₗ, kvec, Pi.single_apply]⟩
  have hmem : ∀ γ : S, ∀ j : Fin N, ∃ y : Fin N → 𝓞 K, kvec y = γ.1 (Pi.single j 1) := by
    intro γ j
    have : γ.1 (Pi.single j 1) ∈ intLattice K N := by
      rw [← γ.2.1]
      exact ⟨_, hsingle j, rfl⟩
    obtain ⟨y, hy⟩ := this
    exact ⟨y, hy⟩
  have hmem' : ∀ γ : S, ∀ j : Fin N, ∃ y : Fin N → 𝓞 K,
      kvec y = γ.1.symm (Pi.single j 1) := by
    intro γ j
    have hsymm : (intLattice K N).map (γ.1.symm : (Fin N → K) →ₗ[𝓞 K] (Fin N → K)) =
        intLattice K N := by
      conv_lhs => rw [← γ.2.1]
      rw [← Submodule.map_comp]
      have : (γ.1.symm : (Fin N → K) →ₗ[𝓞 K] (Fin N → K)).comp
          (γ.1 : (Fin N → K) →ₗ[𝓞 K] (Fin N → K)) = LinearMap.id := by
        ext x : 1
        simp
      rw [this, Submodule.map_id]
    have : γ.1.symm (Pi.single j 1) ∈ intLattice K N := by
      rw [← hsymm]
      exact ⟨_, hsingle j, rfl⟩
    obtain ⟨y, hy⟩ := this
    exact ⟨y, hy⟩
  choose F hF using hmem
  choose F' hF' using hmem'
  have hfin := PlaceNorm.finite_siegel_coords (intPlaceLattice K) N hρ ht hc (m := 1)
    (by simp only [map_one]; exact isUnit_one)
  haveI := hfin.to_subtype
  refine Set.finite_coe_iff.mp (Finite.of_injective
    (fun γ : S => (⟨fun i j => F γ j i, ?_⟩ : PlaceNorm.siegelCoords (intPlaceLattice K) N ρ t c 1)) ?_)
  · obtain ⟨-, g, h1, h2⟩ := γ.2
    refine ⟨_, _, fun l k => if h : l < N ∧ k < N then F γ ⟨k, h.2⟩ ⟨l, h.1⟩ else 0,
      fun l p => if h : l < N ∧ p < N then F' γ ⟨p, h.2⟩ ⟨l, h.1⟩ else 0, h1, h2, ?_, ?_, ?_⟩
    · intro k hk
      rw [map_one, one_smul]
      rw [sum_range_eq_fin, dif_pos hk, ← hF γ ⟨k, hk⟩, kvec_eq_sum, ev_sum_smul, map_sum]
      refine Finset.sum_congr rfl fun l _ => ?_
      simp only [dif_pos (show (l : ℕ) < N ∧ k < N from ⟨l.2, hk⟩), dif_pos l.2, Fin.eta, map_smul]
      rfl
    · intro p hp
      have e : (Pi.single ⟨p, hp⟩ (1 : K) : Fin N → K) =
          ∑ l : Fin N, F' γ ⟨p, hp⟩ l • γ.1 (Pi.single l 1) := by
        rw [← γ.1.apply_symm_apply (Pi.single ⟨p, hp⟩ 1), ← hF' γ ⟨p, hp⟩, kvec_eq_sum, map_sum]
        exact Finset.sum_congr rfl fun l _ => map_smul _ _ _
      rw [map_one, one_smul]
      rw [sum_range_eq_fin, dif_pos hp, e, ev_sum_smul, map_sum]
      refine Finset.sum_congr rfl fun l _ => ?_
      simp only [dif_pos (show (l : ℕ) < N ∧ p < N from ⟨l.2, hp⟩), dif_pos l.2, Fin.eta, map_smul]
      rfl
    · intro i j
      simp [i.2, j.2]
  · intro γ₁ γ₂ heq
    have hG := congrArg Subtype.val heq
    simp only at hG
    refine Subtype.ext (linearEquiv_ext_single fun j => ?_)
    rw [← hF γ₁ j, ← hF γ₂ j]
    congr 1
    funext i
    exact congrFun (congrFun hG i) j

/-- **Finiteness property with denominators.** For a nonzero integer `m`, only finitely many
`K`-linear automorphisms `δ` of `K^N` with `m δ` and `m δ⁻¹` integral move a Siegel frame
`g e_j` of `GL_N(K ⊗ ℝ)` to a Siegel frame `g δ e_j`. This covers every subgroup of `GL_N(K)`
commensurable with `GL_N(𝓞 K)`. -/
theorem finite_siegel_equiv_denom (N : ℕ) {ρ t c : ℝ} (hρ : 0 < ρ) (ht : 0 ≤ t) (hc : 0 ≤ c)
    {m : 𝓞 K} (hm : m ≠ 0) :
    {δ : (Fin N → K) ≃ₗ[K] (Fin N → K) |
      (∀ x ∈ intLattice K N, (m : K) • δ x ∈ intLattice K N) ∧
      (∀ x ∈ intLattice K N, (m : K) • δ.symm x ∈ intLattice K N) ∧
      ∃ g : (Fin N → mixedSpace K) ≃ₗ[mixedSpace K] (Fin N → mixedSpace K),
        SiegelFrame N ρ t c (fun j => if h : j < N then
          g (fun i => mixedEmbedding K ((Pi.single ⟨j, h⟩ 1 : Fin N → K) i)) else 0) ∧
        SiegelFrame N ρ t c (fun j => if h : j < N then
          g (fun i => mixedEmbedding K (δ (Pi.single ⟨j, h⟩ 1) i)) else 0)}.Finite := by
  have h := PlaceNorm.finite_siegel_equiv_denom (intPlaceLattice K) (mixedEmbedding K)
    (fun _ => rfl) N hρ ht hc (m := m) (isUnit_of_ne hm)
    (isUnit_iff_ne_zero.mpr (by exact_mod_cast hm : (m : K) ≠ 0))
  exact h

end NumberField.mixedEmbedding
