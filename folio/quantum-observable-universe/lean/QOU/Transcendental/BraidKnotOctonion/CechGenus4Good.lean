import QOU.Transcendental.BraidKnotOctonion.CechSubdivMesh
import QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison
import QOU.Transcendental.BraidKnotOctonion.CechKummerSurface

/-!
# The star cover of a triangulated surface computes `Ȟ²` (route R3, steps S3–S4)

`CechGenus4Cover` computes `H²` of the open-star cover `S.openStar` of the realised
surface `S.Surf` of a valid `S : TriSurface` as the coefficient group `G`. This
file shows that this cover computes the colimit `Ȟ²(S.Surf, G)` over **all**
open covers (S3). It then builds `KummerSurfaceData` on `S.Surf` with no
hypothesis (S4), in the same way as `kummerSurfaceData_sphere'` for `S²`. The
genus-4 surface (`Genus4.genus4`) and Bring's 24-vertex surface
(`Bring.bring`) are both instances.

The proof does not use Leray's theorem. `S.Surf` is a linear triangulation of
itself (`base`). Longest-edge bisection (`CechSubdivMesh.exists_fine`) produces
star covers with arbitrarily small stars, and each of them is reached from
`S.openStar` by a bijection on `H²` (`CechSubdivCover.reach_subdiv`). By the Lebesgue
number lemma such a star cover refines any open cover, which gives the good
refinements that `toCech_bijective_of_good` needs.

## Results (all sorry-free)

* `base`: the identity linear triangulation of `S.Surf`, with `base_fam : S.base.T.fam = S.openStar`.
* `hasGoodRefinement`: every open cover of `S.Surf` has a good refinement
  relative to `S.openStar`.
* `toCech_bijective` (**S3**): `H²(S.openStar) → Ȟ²(S.Surf, G)` is a bijection.
* `cechEquiv`, `cechEquiv_eq_one_iff`, `cechEquiv_map`: `Ȟ²(S.Surf, G) ≃ G`,
  detecting the trivial class, natural in `G`.
* `kummerSurfaceData` (**S4**): `KummerSurfaceData S.Surf n` over all open
  covers, with no hypothesis.
* `kummer_trivial_iff`: `bring_kummer_trivial_iff` on `S.Surf`, with only the
  degree formula `hχ` left as a hypothesis (`CechGenus4PoincareHopf` proves it
  for the tangent cocycle).

## What this does NOT do

It does not identify `Bring.bring.Surf` with Bring's curve. That the 24-vertex
triangulation is Bring's curve topologically is a citation, not a theorem here.

-- Ref: [leitner2026] lifting-and-descent, route R3, surface step S3/S4
-/

open CategoryTheory TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe

/-- Pushing a cochain forward changes its nerve values by the homomorphism. -/
theorem nval_map {X : Type} [TopologicalSpace X] {G H : Type} [TopologicalSpace G] [CommGroup G]
    [IsTopologicalGroup G] [TopologicalSpace H] [CommGroup H] [IsTopologicalGroup H]
    {ι : Type} {U : ι → Opens X} (φ : G →* H) (hφ : Continuous φ)
    (c : TwoCocycle U (contPresheaf X G)) (i j k : ι) :
    nval (c.map (postcomp X φ hφ)).toTwoCochain i j k = φ (nval c.toTwoCochain i j k) := by
  unfold nval
  split_ifs
  · rfl
  · exact (map_one φ).symm

namespace TriSurface

variable {nV nE nF : ℕ} (S : TriSurface nV nE nF)


/-! ### `Surf` as a linear triangulation of itself -/

/-- The faces of the genus-4 triangulation, as a finset of faces. -/
def F0 : Finset (Finset (Fin nV)) := Finset.univ.image S.face

theorem real4_eq : PL.Real4 S.F0 = Genus4.Real4 S.face := by
  ext p
  simp only [PL.Real4, Genus4.Real4, F0, Finset.mem_image, Finset.mem_univ, true_and, Set.mem_setOf_eq]
  constructor
  · rintro ⟨h0, h1, f, ⟨g, rfl⟩, hf⟩; exact ⟨h0, h1, g, hf⟩
  · rintro ⟨h0, h1, g, hf⟩; exact ⟨h0, h1, _, ⟨g, rfl⟩, hf⟩

/-- The realisation of `F0` is `Surf`. -/
def H0 : PL.PSpace S.F0 ≃ₜ S.Surf := Homeomorph.setCongr S.real4_eq

/-- The identity triangulation of `Surf`, with vertex `w` at the basis vector `e_w`. -/
def base : PL.GTri (Genus4.Real4 S.face) where
  T := ⟨Fin nV, S.F0, S.H0⟩
  P w := Pi.single w 1
  hP q := by
    funext i
    change q.1 i = _
    simp [Pi.single_apply]

theorem base_fam : S.base.T.fam = S.openStar := by
  funext v; ext x; rfl

theorem single_sub_sq_le (x y i : Fin nV) :
    ((Pi.single x 1 : Fin nV → ℝ) i - (Pi.single y 1 : Fin nV → ℝ) i) ^ 2 ≤
      (Pi.single x 1 : Fin nV → ℝ) i + (Pi.single y 1 : Fin nV → ℝ) i := by
  by_cases hx : i = x <;> by_cases hy : i = y
  · subst hx; subst hy; simp
  · subst hx; simp [hy]
  · subst hy; simp [hx]
  · simp [hx, hy]

theorem base_bounded : S.base.Bounded 2 := by
  intro f _ x _ y _
  calc ∑ i : Fin nV, ((Pi.single x 1 : Fin nV → ℝ) i - (Pi.single y 1 : Fin nV → ℝ) i) ^ 2
        ≤ ∑ i : Fin nV, ((Pi.single x 1 : Fin nV → ℝ) i + (Pi.single y 1 : Fin nV → ℝ) i) :=
        Finset.sum_le_sum fun i _ => single_sub_sq_le x y i
    _ = 2 := by
        rw [Finset.sum_add_distrib]
        simp [Pi.single_apply]; norm_num

instance : CompactSpace S.Surf := S.H0.compactSpace

variable [NeZero nF] [S.Valid]

/-- A point of `Surf`. -/
noncomputable def pt : S.Surf :=
  S.H0 ⟨PL.unif (S.face 0), PL.unif_mem S.F0 ⟨S.fA 0, (S.mem_face 0).1⟩
    (Finset.mem_image_of_mem _ (Finset.mem_univ 0)) (Finset.Subset.refl _)⟩

/-- The star cover as a cover of `⊤`. -/
def cover : Cover.{0} (⊤ : Opens S.Surf) := ⟨Fin nV, S.openStar, fun _ => homOfLE le_top⟩

omit [NeZero nF] [S.Valid] in
theorem cover_isOpenCover : SupForm.IsOpenCover S.cover := by
  intro x _
  obtain ⟨v, hv⟩ := S.U_covers x
  exact Opens.mem_iSup.2 ⟨v, hv⟩

variable (G : Type) [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]

omit [NeZero nF] [S.Valid] in
theorem reach_base : PL.Reach G S.openStar S.base.T.fam := by
  refine PL.reach_congr S.base_fam.symm ⟨Equiv.refl (Fin nV), fun j => (rfl : S.openStar j = S.openStar j).le, ?_⟩
  exact reindex_pull_bijective (Equiv.refl _) (fun _ => rfl) S.connFamily_star

omit [S.Valid] in
/-- **Every open cover of `Surf` has a good refinement** relative to the star cover. -/
theorem hasGoodRefinement (𝒱 : Cover.{0} (⊤ : Opens S.Surf)) (h𝒱 : SupForm.IsOpenCover 𝒱) :
    HasGoodRefinement (SupForm.IsOpenCover (X := S.Surf)) S.cover (contPresheaf S.Surf G) 𝒱 := by
  have hcov : (Set.univ : Set S.Surf) ⊆ ⋃ i, ((𝒱.obj i : Opens S.Surf) : Set S.Surf) := by
    intro x _
    obtain ⟨i, hi⟩ := Opens.mem_iSup.1 (h𝒱 (Set.mem_univ x))
    exact Set.mem_iUnion.2 ⟨i, hi⟩
  obtain ⟨δ, hδ, hleb⟩ := lebesgue_number_lemma_of_metric isCompact_univ
    (fun i => (𝒱.obj i).isOpen) hcov
  have hne : Nonempty 𝒱.ι := by
    obtain ⟨i, -⟩ := Set.mem_iUnion.1 (hcov (Set.mem_univ S.pt))
    exact ⟨i⟩
  obtain ⟨M, hB, r, hr, hbij⟩ :=
    S.base.exists_fine (G := G) 2 S.base_bounded (S.reach_base G) (show 0 < (δ / 4) ^ 2 by positivity)
  have hδ' : 2 * (δ / 4) < δ := by linarith
  have hsub : ∀ j, ∃ i, M.T.fam j ≤ 𝒱.obj i := by
    intro j
    by_cases hj : ∃ p, p ∈ M.T.fam j
    · obtain ⟨p, hp⟩ := hj
      obtain ⟨i, hi⟩ := hleb p (Set.mem_univ p)
      refine ⟨i, fun q hq => hi ?_⟩
      rw [Metric.mem_ball]
      exact M.dist_lt_of_mem_fam (by positivity) hB hδ' hq hp
    · push_neg at hj
      exact ⟨hne.some, fun q hq => absurd hq (hj q)⟩
  choose ρ hρ using hsub
  let W : Cover.{0} (⊤ : Opens S.Surf) := ⟨M.T.V, M.T.fam, fun _ => homOfLE le_top⟩
  have hW : SupForm.IsOpenCover W := by
    intro x _
    obtain ⟨j, hj⟩ := M.T.fam_covers x
    exact Opens.mem_iSup.2 ⟨j, hj⟩
  exact ⟨W, hW, ⟨⟨ρ, fun j => homOfLE (hρ j), fun _ => Subsingleton.elim _ _⟩⟩,
    ⟨r, fun j => homOfLE (hr j), fun _ => Subsingleton.elim _ _⟩, hbij⟩

/-- **S3: the star cover computes `Ȟ²(Surf, G)`.** -/
theorem toCech_bijective :
    Function.Bijective (H2.toCech (Cov := SupForm.IsOpenCover (X := S.Surf)) S.cover S.cover_isOpenCover :
      H2 S.cover.obj (contPresheaf S.Surf G) → CechH2 (contPresheaf S.Surf G) (SupForm.IsOpenCover (X := S.Surf))) :=
  toCech_bijective_of_good (contPresheaf_comm (X := S.Surf)) isCoverDirected_isOpenCover
    S.cover S.cover_isOpenCover (S.hasGoodRefinement G)

variable {G}

/-- `Ȟ²(Surf, G) ≃ G`. -/
noncomputable def cechEquiv : CechH2 (contPresheaf S.Surf G) (SupForm.IsOpenCover (X := S.Surf)) ≃ G :=
  (Equiv.ofBijective _ (S.toCech_bijective G)).symm.trans S.h2Equiv

theorem cechEquiv_cechClass (c : TwoCocycle S.openStar (contPresheaf S.Surf G)) :
    S.cechEquiv (cechClass (Cov := SupForm.IsOpenCover (X := S.Surf)) S.cover S.cover_isOpenCover c) =
      S.degS c.toTwoCochain := by
  have : cechClass (Cov := SupForm.IsOpenCover (X := S.Surf)) S.cover S.cover_isOpenCover c =
      H2.toCech S.cover S.cover_isOpenCover c.class := rfl
  rw [this]
  simp only [cechEquiv, Equiv.trans_apply]
  rw [Equiv.ofBijective_symm_apply_apply]
  rfl

theorem cechEquiv_eq_one_iff (𝒰 : Cover.{0} (⊤ : Opens S.Surf)) (h𝒰 : SupForm.IsOpenCover 𝒰)
    (x : CechH2 (contPresheaf S.Surf G) (SupForm.IsOpenCover (X := S.Surf))) :
    S.cechEquiv x = 1 ↔ x = cechClass 𝒰 h𝒰 TwoCocycle.one := by
  rw [cechClass_one_eq 𝒰 S.cover h𝒰 S.cover_isOpenCover]
  have h1 : S.cechEquiv (cechClass (Cov := SupForm.IsOpenCover (X := S.Surf)) S.cover
      S.cover_isOpenCover (TwoCocycle.one : TwoCocycle S.openStar (contPresheaf S.Surf G))) = 1 := by
    rw [cechEquiv_cechClass]; exact S.degS_one
  rw [← h1]
  exact S.cechEquiv.injective.eq_iff

variable {H : Type} [TopologicalSpace H] [CommGroup H] [IsTopologicalGroup H] [DiscreteTopology H]

omit [DiscreteTopology G] [DiscreteTopology H] [NeZero nF] [S.Valid] in
theorem degS_map (φ : G →* H) (hφ : Continuous φ) (c : TwoCocycle S.openStar (contPresheaf S.Surf G)) :
    S.degS (c.map (postcomp S.Surf φ hφ)).toTwoCochain = φ (S.degS c.toTwoCochain) := by
  have e : S.vals (c.map (postcomp S.Surf φ hφ)).toTwoCochain =
      fun i j k => (MonoidHom.toAdditive φ) (S.vals c.toTwoCochain i j k) := by
    funext i j k
    simp only [vals, nval_map]
    rfl
  rw [degS, e, deg_map]
  rfl

theorem cechEquiv_map (φ : G →* H) (hφ : Continuous φ)
    (x : CechH2 (contPresheaf S.Surf G) (SupForm.IsOpenCover (X := S.Surf))) :
    S.cechEquiv (CechH2.map (postcomp S.Surf φ hφ) x) = φ (S.cechEquiv x) := by
  obtain ⟨z, rfl⟩ := (S.toCech_bijective G).2 x
  induction z using Quot.ind with
  | mk c =>
    change S.cechEquiv (CechH2.map (postcomp S.Surf φ hφ)
      (cechClass (Cov := SupForm.IsOpenCover (X := S.Surf)) S.cover S.cover_isOpenCover c)) =
      φ (S.cechEquiv (cechClass (Cov := SupForm.IsOpenCover (X := S.Surf)) S.cover S.cover_isOpenCover c))
    rw [CechH2.map_cechClass, S.cechEquiv_cechClass, S.cechEquiv_cechClass, S.degS_map]

/-- **S4.** The genus-4 surface carries `KummerSurfaceData` over all open covers,
with no hypothesis. -/
noncomputable def kummerSurfaceData (n : ℕ) [NeZero n] :
    KummerSurfaceData S.Surf n (SupForm.IsOpenCover (X := S.Surf)) where
  deg x := Multiplicative.toAdd (S.cechEquiv x)
  degN x := ((Multiplicative.toAdd (kappaSection n (S.cechEquiv x)) : ℤ) : ZMod n)
  degN_eq_zero_iff 𝒰 h𝒰 x := by
    rw [ZMod.intCast_zmod_eq_zero_iff_dvd, ← kappa_eq_one_iff, kappa_kappaSection,
      S.cechEquiv_eq_one_iff]
  degN_map x := by
    rw [S.cechEquiv_map (kappa n) (continuous_kappa n)]
    set d := S.cechEquiv x
    rw [ZMod.intCast_eq_intCast_iff_dvd_sub]
    have h1 : kappa n (d * (kappaSection n (kappa n d))⁻¹) = 1 := by
      rw [map_mul, map_inv, kappa_kappaSection, mul_inv_cancel]
    rw [kappa_eq_one_iff] at h1
    simpa [toAdd_mul, toAdd_inv, sub_eq_add_neg] using h1

/-- **R3 on `Surf`, with only the degree formula as hypothesis.** With the
Kummer data of `kummerSurfaceData`, if `c₁(γ)` has degree `−6` (for `γ`
the tangent cocycle this is Poincaré–Hopf, not proved here), the Kummer class
of `γ` is trivial iff `n ∣ 6`. -/
theorem kummer_trivial_iff (n : ℕ) [NeZero n] (𝒰 : Cover.{0} (⊤ : Opens S.Surf))
    (h𝒰 : SupForm.IsOpenCover 𝒰)
    (γ : PresheafOfGroups.OneCocycle (contPresheaf S.Surf Circle) 𝒰.obj)
    (ξ : PresheafOfGroups.OneCochain (contPresheaf S.Surf (Multiplicative ℝ)) 𝒰.obj)
    (hξ : IsRealLift γ ξ)
    (hχ : (S.kummerSurfaceData n).deg (cechClass 𝒰 h𝒰 (chernTwoCocycle γ ξ hξ)) = -6) :
    (kummerExtension n S.Surf).cechObstruction 𝒰 h𝒰 γ (localRoot n ξ)
        (localRoot_lift n γ ξ hξ) = cechClass 𝒰 h𝒰 TwoCocycle.one ↔ n ∣ 6 :=
  bring_kummer_trivial_iff (D := S.kummerSurfaceData n) n 𝒰 h𝒰 γ ξ hξ hχ

end TriSurface

end CentralExtension.Cech
