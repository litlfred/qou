import MathlibExt.DirichletApprox

/-!
# Reduction theory over a number field

Let `K` be a number field and `E = K ⊗ ℝ` its mixed space, a product of copies of `ℝ` and `ℂ`
over the infinite places. The infinite places are places on `E` (`mixedPlaceNorm`) and `𝓞 K` is
a lattice ring in `E` with fraction field `K` (`intPlaceLattice`), so the reduction theory proved
for a lattice ring over a commutative star ring (`MathlibExt/PlaceReduction.lean`) applies. This
file states it in the language of `K`:

* `finite_vec_le`: only finitely many vectors of `𝓞^N` have all coordinates bounded at every
  place;
* `finite_quot`: `𝓞^N / m 𝓞^N` is finite;
* `exists_siegel_cover`: every `g ∈ GL_N(E)` lies in `S · F⁻¹ · GL_N(𝓞 K)` for a Siegel set `S`
  and a finite set `F`, given unit balance (`UnitBalance`, proved from Dirichlet's unit theorem in
  `QOU/Transcendental/MathlibExt/UnitBalance.lean`).
-/

namespace NumberField.mixedEmbedding

open NumberField NumberField.InfinitePlace StarDot Finset

variable {K : Type*} [Field K] [NumberField K]

/-- Finitely many vectors of `𝓞^N` have every coordinate at most `r` at every place. -/
theorem finite_vec_le (N : ℕ) (r : ℝ) :
    {x : Fin N → 𝓞 K | ∀ i w, normAtPlace w (mixedEmbedding K (x i : K)) ≤ r}.Finite := by
  have h1 : {a : 𝓞 K | ∀ w : InfinitePlace K,
      normAtPlace w (mixedEmbedding K (a : K)) ≤ r}.Finite := by
    refine ((Embeddings.finite_of_norm_le K ℂ r).preimage
      (RingOfIntegers.coe_injective.injOn)).subset fun a ha => ⟨a.2, fun φ => ?_⟩
    have := ha (InfinitePlace.mk φ)
    rwa [normAtPlace_apply, InfinitePlace.apply] at this
  refine (Set.Finite.pi (t := fun _ : Fin N => _) fun _ => h1).subset fun x hx => ?_
  simp only [Set.mem_pi, Set.mem_univ, true_implies, Set.mem_setOf_eq]
  exact fun i w => hx i w

omit [NumberField K] in
theorem normAtPlace_sum_le {ι' : Type*} (w : InfinitePlace K) (s : Finset ι')
    (f : ι' → mixedSpace K) : normAtPlace w (∑ i ∈ s, f i) ≤ ∑ i ∈ s, normAtPlace w (f i) :=
  Finset.le_sum_of_subadditive (normAtPlace w) (map_zero _).le (normAtPlace_add_le w) s f


theorem normAtPlace_pos_of_isUnit {e : mixedSpace K} (he : IsUnit e) (w : InfinitePlace K) :
    0 < normAtPlace w e := by
  obtain ⟨u, rfl⟩ := he
  refine (normAtPlace_nonneg w _).lt_of_ne fun h => ?_
  have := congrArg (normAtPlace w) u.mul_inv
  rw [map_mul, ← h, zero_mul, map_one] at this
  exact zero_ne_one this

theorem norm_pos_of_isUnit {e : mixedSpace K} (he : IsUnit e) : 0 < mixedEmbedding.norm e :=
  (mixedEmbedding.norm_nonneg e).lt_of_ne
    (mixedEmbedding.norm_ne_zero_iff.mpr fun w => (normAtPlace_pos_of_isUnit he w).ne').symm

/-- A bound at every place by `q` times another element gives the norm bound by `q ^ d`. -/
theorem norm_le_of_forall_le {q : ℝ} (hq : 0 ≤ q) {x y : mixedSpace K}
    (h : ∀ w, normAtPlace w x ≤ q * normAtPlace w y) :
    mixedEmbedding.norm x ≤ q ^ Module.finrank ℚ K * mixedEmbedding.norm y := by
  simp only [mixedEmbedding.norm_apply]
  calc ∏ w, normAtPlace w x ^ w.mult ≤ ∏ w, (q * normAtPlace w y) ^ w.mult :=
        Finset.prod_le_prod₀ (fun w _ => pow_nonneg (normAtPlace_nonneg w x) _)
          fun w _ => pow_le_pow_left₀ (normAtPlace_nonneg w x) (h w) _
    _ = q ^ Module.finrank ℚ K * ∏ w, normAtPlace w y ^ w.mult := by
        simp only [mul_pow, Finset.prod_mul_distrib, Finset.prod_pow_eq_pow_sum, sum_mult_eq]

variable (K) in
/-- `e` is balanced up to `ρ`: at every place, `|e|_w ^ d` is within a factor `ρ` of `N(e)`,
with `d` the degree. -/
def Balanced (ρ : ℝ) (e : mixedSpace K) : Prop :=
  ∀ w : InfinitePlace K, normAtPlace w e ^ Module.finrank ℚ K ≤ ρ * mixedEmbedding.norm e ∧
    mixedEmbedding.norm e ≤ ρ * normAtPlace w e ^ Module.finrank ℚ K

variable (K) in
/-- Units balance squared lengths up to `ρ`: the multiplicative form of Dirichlet's unit
theorem used here, proved in `UnitBalance.lean`. -/
def UnitBalance (ρ : ℝ) : Prop :=
  ∀ e : mixedSpace K, mixedEmbedding.norm e ≠ 0 →
    ∃ u : (𝓞 K)ˣ, Balanced K ρ (star (mixedEmbedding K (u : K)) * mixedEmbedding K (u : K) * e)

section Frame

variable {N : ℕ}

/-- An integral vector as a vector of `K^N`. -/
def kvec (x : Fin N → 𝓞 K) : Fin N → K := fun i => (x i : K)

end Frame

/-- A frame `v` of `N` vectors of `E^N` is **Siegel** with constants `ρ, t, c`: its Gram–Schmidt
squared lengths `d_j` are units balanced up to `ρ` at every place, consecutive norms satisfy
`N(d_j) ≤ t N(d_{j+1})`, and its Gram–Schmidt coefficients are at most `c` at every place. These
are the torus coordinates `d_j` and the unipotent coordinates `coef (gs v i) (v j)`. -/
def SiegelFrame (N : ℕ) (ρ t c : ℝ) (v : ℕ → Fin N → mixedSpace K) : Prop :=
  (∀ j < N, IsUnit (dot (gs v j) (gs v j)) ∧ Balanced K ρ (dot (gs v j) (gs v j))) ∧
  (∀ j, j + 1 < N → mixedEmbedding.norm (dot (gs v j) (gs v j)) ≤
      t * mixedEmbedding.norm (dot (gs v (j + 1)) (gs v (j + 1)))) ∧
  ∀ j < N, ∀ i < j, ∀ w, normAtPlace w (coef (gs v i) (v j)) ≤ c

/-- A Siegel frame over `K` is a Siegel frame for the infinite places of `K`. -/
theorem siegelFrame_iff {N : ℕ} {ρ t c : ℝ} {v : ℕ → Fin N → mixedSpace K} :
    SiegelFrame N ρ t c v ↔ (mixedPlaceNorm K).SiegelFrame N ρ t c v := Iff.rfl

theorem siegelFrame_congr {N : ℕ} {ρ t c : ℝ} {v v' : ℕ → Fin N → mixedSpace K}
    (h : ∀ i < N, v i = v' i) (hv : SiegelFrame N ρ t c v) : SiegelFrame N ρ t c v' := by
  obtain ⟨h1, h2, h3⟩ := hv
  have hg := gs_congr h
  refine ⟨fun j hj => ?_, fun j hj => ?_, fun j hj i hi w => ?_⟩
  · rw [← hg j hj]
    exact h1 j hj
  · rw [← hg j (by omega), ← hg (j + 1) hj]
    exact h2 j hj
  · rw [← hg i (hi.trans hj), ← h j hj]
    exact h3 j hj i hi w

/-- `kvec` as an `𝓞 K`-linear map. -/
noncomputable def kvecₗ (N : ℕ) : (Fin N → 𝓞 K) →ₗ[𝓞 K] (Fin N → K) where
  toFun := kvec
  map_add' x y := by
    funext i
    simp [kvec]
  map_smul' r x := by
    funext i
    simp [kvec, Algebra.smul_def]

variable (K) in
/-- The lattice `𝓞^N` in `K^N`. -/
noncomputable def intLattice (N : ℕ) : Submodule (𝓞 K) (Fin N → K) := LinearMap.range (kvecₗ N)

theorem kvec_sum_smul {N : ℕ} (y : Fin N → 𝓞 K) (xs : ℕ → Fin N → 𝓞 K) :
    kvec (∑ j : Fin N, y j • xs j) = ∑ j : Fin N, (y j : K) • kvec (xs j) := by
  funext i
  simp [kvec, Finset.sum_apply, Algebra.smul_def]

/-- `𝓞^N / m 𝓞^N` is finite for `m ≠ 0`. -/
theorem finite_quot (N : ℕ) {m : 𝓞 K} (hm : m ≠ 0) :
    Finite (intLattice K N ⧸ LinearMap.range (LinearMap.lsmul (𝓞 K) (intLattice K N) m)) :=
  PlaceNorm.finite_quot (A := intPlaceLattice K) (L := K) (exists_approx (K := K)) N hm

/-- **Reduction theory for `GL_N` over a number field.** With `E = K ⊗ ℝ`, there are constants
`t, c` and a finite set `F` of `𝓞 K`-linear automorphisms of `K^N` such that every
`g ∈ GL_N(E)` becomes Siegel after composing with some `X' ∈ F` and some `γ ∈ GL_N(𝓞 K)`:
`g ∈ S · F⁻¹ · GL_N(𝓞 K)`. Unit balancing enters as the hypothesis `UnitBalance K ρ`. -/
theorem exists_siegel_cover {N : ℕ} {ρ : ℝ} (hρ : 0 < ρ) (hb : UnitBalance K ρ) :
    ∃ t c : ℝ, ∃ F : Set ((Fin N → K) ≃ₗ[𝓞 K] (Fin N → K)), F.Finite ∧
      ∀ g : (Fin N → mixedSpace K) ≃ₗ[mixedSpace K] (Fin N → mixedSpace K),
      ∃ X' ∈ F, ∃ γ : (Fin N → K) ≃ₗ[𝓞 K] (Fin N → K),
        (intLattice K N).map (γ : (Fin N → K) →ₗ[𝓞 K] (Fin N → K)) = intLattice K N ∧
        SiegelFrame N ρ t c (fun j => if h : j < N then
          g (fun i => mixedEmbedding K (γ (X' (Pi.single ⟨j, h⟩ 1)) i)) else 0) :=
  PlaceNorm.exists_siegel_cover (A := intPlaceLattice K) (L := K) (exists_approx (K := K)) hρ hb

end NumberField.mixedEmbedding
