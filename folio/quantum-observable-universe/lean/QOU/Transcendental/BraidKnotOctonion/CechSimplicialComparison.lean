/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.BraidKnotOctonion.CechSubdivMesh
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison
import Mathlib.GroupTheory.QuotientGroup.Basic
import QOU.Core.Cech.SimplicialCohomology

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Čech–Simplicial $\check{H}^2 \cong H^2_{\mathrm{simp}}$ Comparison on Linear Triangulations

Generalizes `toCech_bijective_genus4` (`BraidKnotOctonion.CechGenus4Good`) from the 19-vertex
genus-4 triangulation to **any** nonempty linearly triangulated space `S₀ : PL.GTri Ω`
(`Ω : Set (Fin m → ℝ)`) and any discrete commutative topological group `G` (`0 sorry`, `0` custom
axioms, `0` transcendental-boundary tokens):

1. **Automatic mesh bound & compactness (`gtriBound`, `gtri_bounded`):**
   - Every `S₀ : PL.GTri Ω` has `CompactSpace Ω` (via `S₀.T.H : PSpace S₀.T.F ≃ₜ Ω`) and an
     explicit finite edge-squared-length bound `gtriBound S₀` with `S₀.Bounded (gtriBound S₀)`.
2. **Star-cover colimit comparison (`toCech_bijective_gtri`):**
   - Longest-edge bisection (`PL.GTri.exists_fine`) + Lebesgue number lemma prove
     `hasGoodRefinement_gtri` for every open cover of `Ω`, whence
     `H2 S₀.T.fam (contPresheaf Ω G) → CechH2 (contPresheaf Ω G) (SupForm.IsOpenCover (X := Ω))` is
     bijective (`toCech_bijective_gtri`).
3. **Simplicial cochain complex & `cechH2EquivSimplicialH2`:**
   - Defines `IsSimplex F`, `Simp1 F`, `Simp2 F`, `Simp3 F`, differentials `simpD1` and `simpD2`
     with `simpD2_comp_simpD1 : (simpD2 F G).comp (simpD1 F G) = 1`, cocycles `SimplicialZ2 F G`,
     coboundaries `SimplicialB2 F G`, and quotient group `SimplicialH2 F G`.
   - Proves `starH2EquivSimplicialH2 : H2 T.fam (contPresheaf X G) ≃ SimplicialH2 T.F G` for any
     `T : PL.Tri X` (since nonempty star intersections match `IsSimplex T.F` and star overlaps are
     preconnected via `T.connFamily_fam`).
   - Composes both halves to obtain
     `cechH2EquivSimplicialH2 : CechH2 (contPresheaf Ω G) (SupForm.IsOpenCover (X := Ω)) ≃ SimplicialH2 S₀.T.F G`,
     together with trivial-class detection `cechH2EquivSimplicialH2_eq_one_iff` and coefficient
     naturality `cechH2EquivSimplicialH2_map`.

The combinatorial §1 (`IsSimplex`, `simpD1`, `simpD2`, `SimplicialZ2`, `SimplicialB2`,
`SimplicialH2`, `SimplicialH2.map`) is finite group theory and now lives in
`QOU.Core.Cech.SimplicialCohomology` (same names; strangler bean `qou-tnz4`).

Archimedean step: T3 cechH2EquivSimplicialH2 (Čech ≅ simplicial on the star cover
of a linear triangulation, through the Lebesgue-number refinement).

-- Ref: [yekutieli2010] A. Yekutieli, Central Extensions of Gerbes, Adv. Math. 225 (2010), arXiv:0801.0083.
-- Ref: [leitner2026] lifting-and-descent, route R3, surface step S3 (bean qou-bvxd)
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe

/-! ## §2. Nerve Comparison `H2 T.fam (contPresheaf X G) ≃ SimplicialH2 T.F G` on Any `PL.Tri X` -/

private instance decIsSimplexLocal {V : Type} [DecidableEq V] (F : Finset (Finset V))
    (S : Finset V) : Decidable (IsSimplex F S) := by
  unfold IsSimplex; infer_instance

section TriComparison

variable {X : Type} [TopologicalSpace X] (T : PL.Tri X)
variable {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]

/-- Three open stars of `T` meet iff the three vertices form a 2-simplex of `T.F`. -/
theorem tri_star3_nonempty_iff (i j k : T.V) :
    ((T.fam i ⊓ T.fam j ⊓ T.fam k : Opens X) : Set X).Nonempty ↔ IsSimplex T.F {i, j, k} := by
  have heq : (T.fam i ⊓ T.fam j ⊓ T.fam k : Opens X) =
      PL.tr T.H (PL.star T.F i ⊓ PL.star T.F j ⊓ PL.star T.F k) := rfl
  rw [heq, PL.tr_nonempty, PL.star_inter3]
  exact PL.inter_nonempty_iff T.F (by simp)

/-- Four open stars of `T` meet iff the four vertices form a 3-simplex of `T.F`. -/
theorem tri_star4_nonempty_iff (i j k l : T.V) :
    ((T.fam i ⊓ T.fam j ⊓ T.fam k ⊓ T.fam l : Opens X) : Set X).Nonempty ↔
      IsSimplex T.F {i, j, k, l} := by
  have heq : (T.fam i ⊓ T.fam j ⊓ T.fam k ⊓ T.fam l : Opens X) =
      PL.tr T.H (PL.star T.F i ⊓ PL.star T.F j ⊓ PL.star T.F k ⊓ PL.star T.F l) := rfl
  rw [heq, PL.tr_nonempty, PL.star_inter4]
  exact PL.inter_nonempty_iff T.F (by simp)

/-- Nerve values of a Čech 2-cocycle on `T.fam` form a simplicial 2-cocycle in `SimplicialZ2 T.F G`. -/
noncomputable def twoCocycleToSimplicialZ2 (c : TwoCocycle T.fam (contPresheaf X G)) :
    SimplicialZ2 T.F G :=
  ⟨fun t => nval c.toTwoCochain t.1.1 t.1.2.1 t.1.2.2, by
    rw [mem_simplicialZ2_iff]
    intro q
    exact nval_cocycle T.connFamily_fam c q.1.1 q.1.2.1 q.1.2.2.1 q.1.2.2.2
      ((tri_star4_nonempty_iff T _ _ _ _).mpr q.2)⟩

/-- Extend a simplicial 2-cocycle `z : SimplicialZ2 T.F G` by `1` off `Simp2 T.F` to build a Čech
`TwoCocycle` on `T.fam`. -/
noncomputable def simplicialZ2ToTwoCocycle (z : SimplicialZ2 T.F G) :
    TwoCocycle T.fam (contPresheaf X G) := by
  refine ofNval (fun i j k => if h : IsSimplex T.F {i, j, k} then z.1 ⟨(i, j, k), h⟩ else 1) ?_
  intro i j k l hne
  have h4 : IsSimplex T.F {i, j, k, l} := (tri_star4_nonempty_iff T i j k l).mp hne
  let q : Simp3 T.F := ⟨(i, j, k, l), h4⟩
  try dsimp only
  rw [dif_pos (simp3_face123 q), dif_pos (simp3_face134 q), dif_pos (simp3_face234 q),
    dif_pos (simp3_face124 q)]
  exact (mem_simplicialZ2_iff T.F G).mp z.2 q

/-- **Star-cover Čech `H²` equals simplicial `H²` (`starH2EquivSimplicialH2`):**
for any triangulation `T : PL.Tri X` and discrete commutative topological group `G`,
`H2 T.fam (contPresheaf X G) ≃ SimplicialH2 T.F G`. -/
noncomputable def starH2EquivSimplicialH2 :
    H2 T.fam (contPresheaf X G) ≃ SimplicialH2 T.F G where
  toFun := Quot.lift
    (fun c => simplicialH2Mk T.F G (twoCocycleToSimplicialZ2 T c))
    (by
      intro c₁ c₂ hrel
      rw [simplicialH2Mk_eq_iff]
      obtain ⟨w, hw⟩ := (rel_iff_nval T.connFamily_fam c₁ c₂).mp hrel
      refine ⟨fun p => w p.1.1 p.1.2, fun t => ?_⟩
      exact hw t.1.1 t.1.2.1 t.1.2.2 ((tri_star3_nonempty_iff T _ _ _).mpr t.2))
  invFun := Quotient.lift
    (fun z => (simplicialZ2ToTwoCocycle T z).class)
    (by
      intro z₁ z₂ hrel
      have hmem : z₁⁻¹ * z₂ ∈ SimplicialB2 T.F G := QuotientGroup.leftRel_apply.mp hrel
      obtain ⟨w, hw⟩ := hmem
      apply (TwoCocycle.class_eq_iff (contPresheaf_comm (X := X)) _ _).mpr
      rw [rel_iff_nval T.connFamily_fam]
      refine ⟨fun i j => if h : IsSimplex T.F {i, j} then w ⟨(i, j), h⟩ else 1,
        fun i j k hne => ?_⟩
      have h3 : IsSimplex T.F {i, j, k} := (tri_star3_nonempty_iff T i j k).mp hne
      let t : Simp2 T.F := ⟨(i, j, k), h3⟩
      have h12 : IsSimplex T.F {i, j} := simp2_face12 t
      have h23 : IsSimplex T.F {j, k} := simp2_face23 t
      have h13 : IsSimplex T.F {i, k} := simp2_face13 t
      simp only [simplicialZ2ToTwoCocycle]
      rw [nval_ofNval _ _ i j k hne, nval_ofNval _ _ i j k hne]
      simp only [dif_pos h3, dif_pos h12, dif_pos h23, dif_pos h13]
      have ht := congrFun (congrArg Subtype.val hw) t
      change simpD1 T.F G w t = (z₁.1 t)⁻¹ * z₂.1 t at ht
      change z₂.1 t = z₁.1 t * simpD1 T.F G w t
      rw [ht]
      group)
  left_inv := Quot.ind fun c => by
    change (simplicialZ2ToTwoCocycle T (twoCocycleToSimplicialZ2 T c)).class = c.class
    apply (TwoCocycle.class_eq_iff (contPresheaf_comm (X := X)) _ _).mpr
    rw [rel_iff_nval T.connFamily_fam]
    refine ⟨fun _ _ => 1, fun i j k hne => ?_⟩
    have h3 : IsSimplex T.F {i, j, k} := (tri_star3_nonempty_iff T i j k).mp hne
    simp only [simplicialZ2ToTwoCocycle, twoCocycleToSimplicialZ2, mul_one, inv_one]
    rw [nval_ofNval _ _ i j k hne, dif_pos h3]
  right_inv := fun q => Quotient.inductionOn q fun z => by
    change simplicialH2Mk T.F G (twoCocycleToSimplicialZ2 T (simplicialZ2ToTwoCocycle T z)) =
      simplicialH2Mk T.F G z
    apply congrArg (simplicialH2Mk T.F G)
    ext t
    have hne : ((T.fam t.1.1 ⊓ T.fam t.1.2.1 ⊓ T.fam t.1.2.2 : Opens X) : Set X).Nonempty :=
      (tri_star3_nonempty_iff T _ _ _).mpr t.2
    change nval (simplicialZ2ToTwoCocycle T z).toTwoCochain t.1.1 t.1.2.1 t.1.2.2 = z.1 t
    simp only [simplicialZ2ToTwoCocycle]
    rw [nval_ofNval _ _ _ _ _ hne, dif_pos t.2]

theorem starH2EquivSimplicialH2_one :
    starH2EquivSimplicialH2 T (1 : H2 T.fam (contPresheaf X G)) = 1 := by
  change simplicialH2Mk T.F G (twoCocycleToSimplicialZ2 T TwoCocycle.one) = 1
  have h1 : twoCocycleToSimplicialZ2 T (TwoCocycle.one : TwoCocycle T.fam (contPresheaf X G)) = 1 := by
    ext t
    change nval (TwoCocycle.one : TwoCocycle T.fam (contPresheaf X G)).toTwoCochain _ _ _ = 1
    unfold nval
    split_ifs <;> rfl
  rw [h1, map_one]

end TriComparison

/-! ## §3. Colimit Comparison `cechH2EquivSimplicialH2` on Any Linear Triangulation `PL.GTri Ω` -/

section GTriComparison

variable {m : ℕ} {Ω : Set (Fin m → ℝ)} (S₀ : PL.GTri Ω)

/-- Open-star cover of `S₀.T` packaged as a `Cover.{0} (⊤ : Opens Ω)`. -/
def starCover (T : PL.Tri Ω) : Cover.{0} (⊤ : Opens Ω) :=
  ⟨T.V, T.fam, fun _ => homOfLE le_top⟩

theorem starCover_isOpenCover (T : PL.Tri Ω) : SupForm.IsOpenCover (starCover T) := by
  intro x _
  obtain ⟨v, hv⟩ := T.fam_covers x
  exact Opens.mem_iSup.2 ⟨v, hv⟩

/-- Automatic finite upper bound on squared edge lengths of any `S₀ : PL.GTri Ω`. -/
noncomputable def gtriBound : ℝ :=
  ∑ uv : S₀.T.V × S₀.T.V, PL.e2 (S₀.P uv.1 - S₀.P uv.2)

theorem gtri_bounded : S₀.Bounded (gtriBound S₀) := by
  intro f _ x _ y _
  exact Finset.single_le_sum (f := fun uv : S₀.T.V × S₀.T.V => PL.e2 (S₀.P uv.1 - S₀.P uv.2))
    (fun uv _ => PL.e2_nonneg _) (Finset.mem_univ (x, y))

variable (G : Type) [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]

theorem reach_self_gtri : PL.Reach G S₀.T.fam S₀.T.fam :=
  ⟨Equiv.refl S₀.T.V, fun _ => le_rfl,
    reindex_pull_bijective (Equiv.refl S₀.T.V) (fun _ => rfl) S₀.T.connFamily_fam⟩

variable [Nonempty Ω]

/-- **Every open cover of `Ω` admits a good refinement relative to the star cover `starCover S₀.T`.** -/
theorem hasGoodRefinement_gtri (𝒱 : Cover.{0} (⊤ : Opens Ω)) (h𝒱 : SupForm.IsOpenCover 𝒱) :
    HasGoodRefinement (SupForm.IsOpenCover (X := Ω)) (starCover S₀.T) (contPresheaf Ω G) 𝒱 := by
  letI : CompactSpace Ω := S₀.T.H.compactSpace
  have hcov : (Set.univ : Set Ω) ⊆ ⋃ i, ((𝒱.obj i : Opens Ω) : Set Ω) := by
    intro x _
    obtain ⟨i, hi⟩ := Opens.mem_iSup.1 (h𝒱 (Set.mem_univ x))
    exact Set.mem_iUnion.2 ⟨i, hi⟩
  obtain ⟨δ, hδ, hleb⟩ := lebesgue_number_lemma_of_metric isCompact_univ
    (fun i => (𝒱.obj i).isOpen) hcov
  have hne : Nonempty 𝒱.ι := by
    obtain ⟨x₀⟩ := ‹Nonempty Ω›
    obtain ⟨i, -⟩ := Set.mem_iUnion.1 (hcov (Set.mem_univ x₀))
    exact ⟨i⟩
  obtain ⟨S, hB, r, hr, hbij⟩ :=
    S₀.exists_fine (G := G) (gtriBound S₀) (gtri_bounded S₀) (reach_self_gtri S₀ G)
      (show 0 < (δ / 4) ^ 2 by positivity)
  have hsub : ∀ j, ∃ i, S.T.fam j ≤ 𝒱.obj i := by
    intro j
    by_cases hj : ∃ p, p ∈ S.T.fam j
    · obtain ⟨p, hp⟩ := hj
      obtain ⟨i, hi⟩ := hleb p (Set.mem_univ p)
      refine ⟨i, fun q hq => hi ?_⟩
      rw [Metric.mem_ball]
      exact S.dist_lt_of_mem_fam (by positivity) hB (by linarith) hq hp
    · push_neg at hj
      exact ⟨hne.some, fun q hq => absurd hq (hj q)⟩
  choose ρ hρ using hsub
  let W : Cover.{0} (⊤ : Opens Ω) := starCover S.T
  have hW : SupForm.IsOpenCover W := starCover_isOpenCover S.T
  exact ⟨W, hW, ⟨⟨ρ, fun j => homOfLE (hρ j), fun _ => Subsingleton.elim _ _⟩⟩,
    ⟨r, fun j => homOfLE (hr j), fun _ => Subsingleton.elim _ _⟩, hbij⟩

/-- **General star-cover colimit theorem (`toCech_bijective_gtri`):**
on any nonempty linearly triangulated space `S₀ : PL.GTri Ω`, the star cover `starCover S₀.T`
computes the full open-cover Čech colimit `Ȟ²(Ω; G)`. -/
theorem toCech_bijective_gtri :
    Function.Bijective (H2.toCech (Cov := SupForm.IsOpenCover (X := Ω)) (starCover S₀.T)
      (starCover_isOpenCover S₀.T) :
      H2 S₀.T.fam (contPresheaf Ω G) → CechH2 (contPresheaf Ω G) (SupForm.IsOpenCover (X := Ω))) :=
  toCech_bijective_of_good (contPresheaf_comm (X := Ω)) isCoverDirected_isOpenCover
    (starCover S₀.T) (starCover_isOpenCover S₀.T) (hasGoodRefinement_gtri S₀ G)

variable {G}

/-- **Čech–Simplicial $\check{H}^2$ Comparison (`cechH2EquivSimplicialH2`, Bean `qou-bvxd`):**
for any nonempty linearly triangulated space `S₀ : PL.GTri Ω` and any discrete commutative
topological group `G`, the open-cover colimit `Ȟ²(Ω; C(-, G))` is in canonical bijection with
the simplicial cohomology group `SimplicialH2 S₀.T.F G`. -/
noncomputable def cechH2EquivSimplicialH2 :
    CechH2 (contPresheaf Ω G) (SupForm.IsOpenCover (X := Ω)) ≃ SimplicialH2 S₀.T.F G :=
  (Equiv.ofBijective _ (toCech_bijective_gtri S₀ G)).symm.trans (starH2EquivSimplicialH2 S₀.T)

theorem cechH2EquivSimplicialH2_cechClass (c : TwoCocycle S₀.T.fam (contPresheaf Ω G)) :
    cechH2EquivSimplicialH2 S₀
        (cechClass (Cov := SupForm.IsOpenCover (X := Ω)) (starCover S₀.T) (starCover_isOpenCover S₀.T) c) =
      simplicialH2Mk S₀.T.F G (twoCocycleToSimplicialZ2 S₀.T c) := by
  have heq : cechClass (Cov := SupForm.IsOpenCover (X := Ω)) (starCover S₀.T)
      (starCover_isOpenCover S₀.T) c =
      H2.toCech (starCover S₀.T) (starCover_isOpenCover S₀.T) c.class := rfl
  rw [heq]
  simp only [cechH2EquivSimplicialH2]
  rw [Equiv.trans_apply, Equiv.ofBijective_symm_apply_apply]
  rfl

theorem cechH2EquivSimplicialH2_eq_one_iff (𝒰 : Cover.{0} (⊤ : Opens Ω)) (h𝒰 : SupForm.IsOpenCover 𝒰)
    (x : CechH2 (contPresheaf Ω G) (SupForm.IsOpenCover (X := Ω))) :
    cechH2EquivSimplicialH2 S₀ x = 1 ↔ x = cechClass 𝒰 h𝒰 TwoCocycle.one := by
  rw [cechClass_one_eq 𝒰 (starCover S₀.T) h𝒰 (starCover_isOpenCover S₀.T)]
  have h1 : cechH2EquivSimplicialH2 S₀
      (cechClass (Cov := SupForm.IsOpenCover (X := Ω)) (starCover S₀.T) (starCover_isOpenCover S₀.T)
        (TwoCocycle.one : TwoCocycle S₀.T.fam (contPresheaf Ω G))) = 1 := by
    rw [cechH2EquivSimplicialH2_cechClass]
    exact starH2EquivSimplicialH2_one S₀.T
  rw [← h1]
  exact (cechH2EquivSimplicialH2 S₀).injective.eq_iff

theorem cechH2EquivSimplicialH2_map {H : Type} [TopologicalSpace H] [CommGroup H]
    [IsTopologicalGroup H] [DiscreteTopology H] (φ : G →* H)
    (x : CechH2 (contPresheaf Ω G) (SupForm.IsOpenCover (X := Ω))) :
    cechH2EquivSimplicialH2 S₀ (CechH2.map (postcomp Ω φ continuous_of_discreteTopology) x) =
      SimplicialH2.map S₀.T.F G φ (cechH2EquivSimplicialH2 S₀ x) := by
  obtain ⟨z, rfl⟩ := (toCech_bijective_gtri S₀ G).2 x
  induction z using Quot.ind with
  | mk c =>
    change cechH2EquivSimplicialH2 S₀
        (CechH2.map (postcomp Ω φ continuous_of_discreteTopology)
          (cechClass (Cov := SupForm.IsOpenCover (X := Ω)) (starCover S₀.T) (starCover_isOpenCover S₀.T) c)) =
      SimplicialH2.map S₀.T.F G φ
        (cechH2EquivSimplicialH2 S₀
          (cechClass (Cov := SupForm.IsOpenCover (X := Ω)) (starCover S₀.T) (starCover_isOpenCover S₀.T) c))
    rw [CechH2.map_cechClass, cechH2EquivSimplicialH2_cechClass, cechH2EquivSimplicialH2_cechClass]
    change simplicialH2Mk S₀.T.F H _ = simplicialH2Mk S₀.T.F H _
    apply congrArg (simplicialH2Mk S₀.T.F H)
    ext t
    change nval (c.map (postcomp Ω φ continuous_of_discreteTopology)).toTwoCochain
        t.1.1 t.1.2.1 t.1.2.2 =
      φ (nval c.toTwoCochain t.1.1 t.1.2.1 t.1.2.2)
    unfold nval
    split_ifs
    · rfl
    · exact (map_one φ).symm

end GTriComparison

end CentralExtension.Cech
