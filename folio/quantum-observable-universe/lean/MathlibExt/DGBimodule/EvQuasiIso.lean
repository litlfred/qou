import MathlibExt.DGBimodule.HomAllPost
import MathlibExt.DGBimodule.DualCpx
import Mathlib.RingTheory.Finiteness.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Evaluation is a quasi-isomorphism

`F` is a complex of graded bimodules over a commutative ring `R`, graded by the integers. `IsPerfect F`: it is bounded, zero in
small internal degrees, its parts are projective `R`-modules, and the identity is homotopic to a map `π = 1 - d s - s d` whose
image on each part lies in a finitely generated submodule.

* `exists_dual_family`: on each part of `F` the map `π` is a finite sum of products of a form and an element.
* `evTen_isQuasiIso`: for such `F` the map `F ⊗ F → Hom (F^*, F)` is a quasi-isomorphism.
* `IsPerfect.homAllPost`: `Hom (F^*, -)` preserves quasi-isomorphisms.
-/

set_option autoImplicit false

open DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R L : Type u} [CommRing R] [Ring L] [Algebra R L] {𝓛 : ℤ → Submodule R L}

/-- Bounded, zero in small internal degrees, with projective parts, and with a homotopy from the identity to a map whose image
on each part lies in a finitely generated submodule. In each internal degree such a complex is homotopy equivalent to a bounded
complex of finitely generated projective modules. -/
structure IsPerfect (F : Bi 𝓛) : Prop where
  bounded : F.Bounded
  low : ∃ e : ℤ, ∀ (p g : ℤ), g < e → F.gr (p, g) = ⊥
  projective : ∀ i, Module.Projective R (F.gr i)
  homotopy : ∃ s : F.X →ₗ[R] F.X, (∀ (p : ℤ) (g : ℤ), ∀ x ∈ F.gr (p, g), s x ∈ F.gr (p - 1, g)) ∧
    ∀ i, ∃ W : Submodule R F.X, Module.Finite R W ∧ ∀ x ∈ F.gr i, hpi F s x ∈ W

variable {F : Bi 𝓛} {hL : IsInternal 𝓛}

/-- Composition with a homogeneous linear map of degree `δ`. -/
theorem exists_dvPre (f : F.X →ₗ[R] F.X) (δ : ℤ × ℤ) (hf : ∀ i, ∀ x ∈ F.gr i, f x ∈ F.gr (i + δ)) :
    ∃ f' : (dualCpx F hL).X →ₗ[R] (dualCpx F hL).X, (∀ n x, dv (f' n) x = dv n (f x)) ∧
      ∀ i, ∀ n ∈ (dualCpx F hL).gr i, f' n ∈ (dualCpx F hL).gr (i + δ) := by
  have h : ∀ i, ∀ n ∈ (dualCpx F hL).gr i, (LinearMap.lcomp R R f (dv n) : DX F) ∈ dxGr F (i + δ) := fun i n hn j hj x hx =>
    dv_eq_zero hn (fun e => hj (by rw [neg_add, ← e]; abel)) (hf j x hx)
  refine ⟨(show (dualCpx F hL).X →ₗ[R] DX F from LinearMap.lcomp R R f ∘ₗ dv).codRestrict _ fun n => ?_, fun n x => rfl, h⟩
  refine induction (dualCpx F hL).internal (p := fun n => (LinearMap.lcomp R R f (dv n) : DX F) ∈ ⨆ i, dxGr F i) ?_ ?_
    (fun i n hn => Submodule.mem_iSup_of_mem _ (h i n hn)) n
  · simp only [map_zero]; exact zero_mem _
  · intro x y hx hy; simp only [map_add]; exact add_mem hx hy

variable {s : F.X →ₗ[R] F.X}

/-- The homotopy of `F^*` given by a homotopy of `F`. -/
theorem exists_dual_homotopy (hs : ∀ (p : ℤ) (g : ℤ), ∀ x ∈ F.gr (p, g), s x ∈ F.gr (p - 1, g)) :
    ∃ s' : (dualCpx F hL).X →ₗ[R] (dualCpx F hL).X,
      (∀ (p : ℤ) (g : ℤ), ∀ x ∈ (dualCpx F hL).gr (p, g), s' x ∈ (dualCpx F hL).gr (p - 1, g)) ∧
        (∀ n x, dv (s' n) x = dv n (s (F.sgn x))) ∧ ∀ n x, dv (hpi (dualCpx F hL) s' n) x = dv n (hpi F s x) := by
  obtain ⟨s', h1, h2⟩ := exists_dvPre (hL := hL) (s ∘ₗ F.sgn) (-1, 0) fun i x hx => by
    have := hs i.1 i.2 _ (F.sgn_mem hx)
    rwa [show (i.1 - 1, i.2) = i + (-1, 0) from Prod.ext (by change i.1 - 1 = i.1 + -1; ring) (add_zero _).symm] at this
  have hsg : ∀ x, s (F.sgn x) = -F.sgn (s x) := fun x => LinearMap.congr_fun (hom_ext F.internal (f := s ∘ₗ F.sgn)
    (g := -(F.sgn ∘ₗ s)) fun i x hx => by
      have := hs i.1 i.2 x hx
      rw [LinearMap.comp_apply, LinearMap.neg_apply, LinearMap.comp_apply, F.sgn_apply hx, map_smul, F.sgn_apply this,
        eps_pred, neg_smul, neg_neg]) x
  have h1 : ∀ n x, dv (s' n) x = dv n (s (F.sgn x)) := h1
  refine ⟨s', fun p g n hn => ?_, h1, fun n x => ?_⟩
  · have := h2 _ n hn
    rwa [show ((p, g) : ℤ × ℤ) + (-1, 0) = (p - 1, g) from Prod.ext (by change p + -1 = p - 1; ring) (add_zero _)] at this
  · have e1 : F.sgn (F.d (s (F.sgn x))) = F.d (s x) := by rw [hsg, map_neg, map_neg, F.sgn_d, F.sgn_sgn, neg_neg]
    rw [hpi_apply, hpi_apply, map_sub, map_add, LinearMap.sub_apply, LinearMap.add_apply, dv_d, h1, h1, dv_d, map_sub, map_add,
      F.sgn_sgn, e1, add_comm (dv n (s (F.d x)))]

/-- **Coordinates.** A complex with projective parts embeds in a free module, with a retraction `r`, such that each coordinate
is a form on one part. -/
theorem exists_coordinates (hF : ∀ i, Module.Projective R (F.gr i)) :
    ∃ (E : F.X →ₗ[R] ((ℤ × ℤ) × F.X) →₀ R) (r : (((ℤ × ℤ) × F.X) →₀ R) →ₗ[R] F.X), (∀ x, r (E x) = x) ∧
      (∀ i a c, r (Finsupp.single (i, a) c) ∈ F.gr i) ∧ ∀ i j a, j ≠ i → ∀ x ∈ F.gr j, E x (i, a) = 0 := by
  have h : ∀ i, ∃ σ : F.gr i →ₗ[R] F.gr i →₀ R, ∀ x, Finsupp.linearCombination R id (σ x) = x := fun i =>
    (hF i).out
  choose σ hσ using h
  let r : (((ℤ × ℤ) × F.X) →₀ R) →ₗ[R] F.X := Finsupp.linearCombination R fun t => proj F.internal t.1 t.2
  let E : F.X →ₗ[R] ((ℤ × ℤ) × F.X) →₀ R :=
    glue F.internal fun i => Finsupp.lmapDomain R R (fun a : F.gr i => (i, a.1)) ∘ₗ σ i
  have hE : ∀ i, ∀ x, ∀ hx : x ∈ F.gr i, E x = Finsupp.mapDomain (fun a : F.gr i => (i, a.1)) (σ i ⟨x, hx⟩) := fun i x hx =>
    glue_apply F.internal _ hx
  refine ⟨E, r, fun x => ?_, fun i a c => ?_, fun i j a hj x hx => ?_⟩
  · refine LinearMap.congr_fun (hom_ext F.internal (f := r ∘ₗ E) (g := LinearMap.id) fun i x hx => ?_) x
    rw [LinearMap.comp_apply, hE i x hx, LinearMap.id_apply]
    refine (Finsupp.linearCombination_mapDomain R _ _).trans ?_
    have h1 := congrArg (F.gr i).subtype (hσ i ⟨x, hx⟩)
    rw [Finsupp.apply_linearCombination] at h1
    refine Eq.trans ?_ h1
    refine congrArg (fun f => Finsupp.linearCombination R f (σ i ⟨x, hx⟩)) (funext fun a => ?_)
    exact proj_same F.internal a.2
  · rw [Finsupp.linearCombination_single]
    exact Submodule.smul_mem _ _ (proj_mem _ _ _)
  · rw [hE j x hx]
    refine Finsupp.mapDomain_notin_range _ _ ?_
    rintro ⟨b, hb⟩
    exact hj (congrArg Prod.fst hb)

/-- An element is the sum of its coordinates, over any large finite set. -/
theorem sum_coordinates {ι M : Type*} [AddCommGroup M] [Module R M] (r : (ι →₀ R) →ₗ[R] M) {f : ι →₀ R} {C : Finset ι}
    (hC : f.support ⊆ C) : r f = ∑ t ∈ C, f t • r (Finsupp.single t 1) := by
  conv_lhs => rw [← Finsupp.sum_single f]
  rw [Finsupp.sum_of_support_subset f hC _ fun _ _ => Finsupp.single_zero _, map_sum]
  exact Finset.sum_congr rfl fun t _ => by rw [← map_smul, Finsupp.smul_single, smul_eq_mul, mul_one]

/-- The forms of the graded dual separate the elements. -/
theorem eq_zero_of_dv (hF : ∀ i, Module.Projective R (F.gr i)) {x : F.X} (h : ∀ n : (dualCpx F hL).X, dv n x = 0) : x = 0 := by
  obtain ⟨E, r, h1, -, h3⟩ := exists_coordinates hF
  have : E x = 0 := Finsupp.ext fun t => h (dvMk hL (-t.1) (Finsupp.lapply t ∘ₗ E) fun j hj y hy =>
    h3 t.1 j t.2 (by rwa [neg_neg] at hj) y hy)
  rw [← h1 x, this, map_zero]

/-- **On each part of `F` the map `π` is a finite sum** of products of a form and an element. -/
theorem exists_dual_family (hF : ∀ i, Module.Projective R (F.gr i))
    (hs : ∀ (p : ℤ) (g : ℤ), ∀ x ∈ F.gr (p, g), s x ∈ F.gr (p - 1, g))
    (hfin : ∀ i, ∃ W : Submodule R F.X, Module.Finite R W ∧ ∀ x ∈ F.gr i, hpi F s x ∈ W) (j : ℤ × ℤ) :
    ∃ (A : Type u) (_ : Fintype A) (w : A → F.X) (ω : A → (dualCpx F hL).X), (∀ t, w t ∈ F.gr (-j)) ∧
      (∀ t, ω t ∈ (dualCpx F hL).gr j) ∧ ∀ x ∈ F.gr (-j), hpi F s x = ∑ t, dv (ω t) x • w t := by
  obtain ⟨W, hW, h1⟩ := hfin (-j)
  obtain ⟨E, r, e1, e2, e3⟩ := exists_coordinates hF
  let P : F.X →ₗ[R] F.X := hpi F s ∘ₗ proj F.internal (-j)
  have hP0 : ∀ i, i ≠ -j → ∀ x ∈ F.gr i, P x = 0 := fun i hi x hx => by
    change hpi F s (proj F.internal (-j) x) = 0
    rw [proj_ne _ hi hx, map_zero]
  -- the coordinates that are not zero on `W`
  obtain ⟨C, hC⟩ : ∃ C : Finset ((ℤ × ℤ) × F.X), ∀ x ∈ W, (E x).support ⊆ C := by
    refine Submodule.fg_induction
      (motive := fun W _ => ∃ C : Finset ((ℤ × ℤ) × F.X), ∀ x ∈ W, (E x).support ⊆ C)
      (fun y => ⟨(E y).support, fun x hx => ?_⟩) (fun U V _ _ => ?_) W (Module.Finite.iff_fg.1 hW)
    · obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.1 hx
      rw [map_smul]; exact Finsupp.support_smul
    · rintro ⟨C, hC⟩ ⟨D, hD⟩
      obtain ⟨K, h1, h2⟩ := exists_finset_superset C D
      refine ⟨K, fun x hx t ht => ?_⟩
      obtain ⟨u, hu, v, hv, rfl⟩ := Submodule.mem_sup.1 hx
      by_contra hne
      have h3 : E u t = 0 := Finsupp.notMem_support_iff.1 fun h => hne (h1 (hC u hu h))
      have h4 : E v t = 0 := Finsupp.notMem_support_iff.1 fun h => hne (h2 (hD v hv h))
      rw [Finsupp.mem_support_iff, map_add, Finsupp.add_apply, h3, h4, add_zero] at ht
      exact ht rfl
  refine ⟨C, inferInstance, fun t => if t.1.1 = -j then r (Finsupp.single t.1 1) else 0, fun t =>
    dvMk hL j (Finsupp.lapply t.1 ∘ₗ E ∘ₗ P) fun i hi x hx => by
      rw [LinearMap.comp_apply, LinearMap.comp_apply, hP0 i hi x hx, map_zero, map_zero], fun t => ?_,
    fun t => dvMk_mem _ _ _, fun x hx => ?_⟩
  · beta_reduce
    split_ifs with h
    · rw [← h]; exact e2 _ _ _
    · exact zero_mem _
  · refine (e1 _).symm.trans ((sum_coordinates r (hC _ (h1 x hx))).trans ((Finset.sum_coe_sort C fun t =>
      E (hpi F s x) t • r (Finsupp.single t 1)).symm.trans (Finset.sum_congr rfl fun t _ => ?_)))
    have h6 : dv (dvMk hL j (Finsupp.lapply t.1 ∘ₗ E ∘ₗ P) fun i hi x hx => by
      rw [LinearMap.comp_apply, LinearMap.comp_apply, hP0 i hi x hx, map_zero, map_zero]) x = E (hpi F s x) t.1 := by
      change E (hpi F s (proj F.internal (-j) x)) t.1 = _
      rw [proj_same _ hx]
    rw [h6]
    beta_reduce
    split_ifs with h
    · rfl
    · rw [smul_zero, show E (hpi F s x) t.1 = 0 from e3 t.1.1 (-j) t.1.2 (Ne.symm h) _ (hpi_mem hs hx), zero_smul]

/-- The map `n ↦ n ∘ π` on one part of `F^*`. -/
theorem dual_hpi (hs : ∀ (p : ℤ) (g : ℤ), ∀ x ∈ F.gr (p, g), s x ∈ F.gr (p - 1, g))
    {s' : (dualCpx F hL).X →ₗ[R] (dualCpx F hL).X} (h3 : ∀ n x, dv (hpi (dualCpx F hL) s' n) x = dv n (hpi F s x))
    {j : ℤ × ℤ} {A : Type u} [Fintype A] {w : A → F.X} {ω : A → (dualCpx F hL).X} (a2 : ∀ t, ω t ∈ (dualCpx F hL).gr j)
    (a3 : ∀ x ∈ F.gr (-j), hpi F s x = ∑ t, dv (ω t) x • w t) {n : (dualCpx F hL).X} (hn : n ∈ (dualCpx F hL).gr j) :
    hpi (dualCpx F hL) s' n = ∑ t, dv n (w t) • ω t := by
  refine dv_injective (hom_ext F.internal fun i x hx => ?_)
  have e : dv (∑ t, dv n (w t) • ω t) x = ∑ t, dv n (w t) * dv (ω t) x := by
    rw [map_sum, LinearMap.sum_apply]
    exact Finset.sum_congr rfl fun t _ => LinearMap.congr_fun (map_smul dv (dv n (w t)) (ω t)) x
  rw [h3, e]
  by_cases hi : i = -j
  · subst hi
    rw [a3 x hx, map_sum]
    exact Finset.sum_congr rfl fun t _ => by rw [map_smul]; exact mul_comm _ _
  · rw [dv_eq_zero hn hi (hpi_mem hs hx)]
    exact (Finset.sum_eq_zero fun t _ => by rw [dv_eq_zero (a2 t) hi hx, mul_zero]).symm

theorem dualCpx_bounded (hb : F.Bounded) : (dualCpx F hL).Bounded := by
  obtain ⟨N, hN⟩ := hb
  refine ⟨N, fun p g hp => ?_⟩
  rw [eq_bot_iff]
  intro n hn
  refine (Submodule.mem_bot R).2 (dv_injective ((hom_ext F.internal fun j x hx => ?_).trans (map_zero dv).symm))
  rw [LinearMap.zero_apply]
  by_cases hj : j = -(p, g)
  · have hx : x ∈ F.gr (j.1, j.2) := hx
    rw [hN j.1 j.2 (by rw [hj]; change N < |(-p : ℤ)|; rwa [abs_neg]), Submodule.mem_bot] at hx
    rw [hx, map_zero]
  · exact dv_eq_zero hn hj hx

/-- **`Hom (F^*, -)` preserves quasi-isomorphisms.** -/
theorem IsPerfect.homAllPost (hF : IsPerfect F) {Y Y' : Bi 𝓛} {f : BiCpx.Hom Y Y'} (hf : f.IsQuasiIso) :
    (DGBimodule.homAllPost hL (dualCpx F hL) f).IsQuasiIso := by
  obtain ⟨s, hs, hfin⟩ := hF.homotopy
  obtain ⟨s', hs', -, h3⟩ := exists_dual_homotopy (hL := hL) hs
  refine homAllPost_isQuasiIso hL hs' (dualCpx_bounded hF.bounded) (fun j => ?_) hf
  obtain ⟨A, _, w, ω, a1, a2, a3⟩ := exists_dual_family (hL := hL) hF.projective hs hfin j
  refine ⟨A → R, inferInstance, inferInstance, LinearMap.pi fun t => LinearMap.applyₗ (w t) ∘ₗ dv,
    ∑ t, (LinearMap.toSpanSingleton R _ (ω t)) ∘ₗ LinearMap.proj t, inferInstance, fun q => ?_, fun n hn => ?_⟩
  · rw [LinearMap.sum_apply]
    exact Submodule.sum_mem _ fun t _ => Submodule.smul_mem _ _ (a2 _)
  · rw [dual_hpi hs h3 a2 a3 hn, LinearMap.sum_apply]; rfl

theorem hpi_sgn (hs : ∀ (p : ℤ) (g : ℤ), ∀ x ∈ F.gr (p, g), s x ∈ F.gr (p - 1, g)) (x : F.X) :
    hpi F s (F.sgn x) = F.sgn (hpi F s x) :=
  LinearMap.congr_fun (hom_ext F.internal (f := hpi F s ∘ₗ F.sgn) (g := F.sgn ∘ₗ hpi F s) fun i x hx => by
    rw [LinearMap.comp_apply, LinearMap.comp_apply, F.sgn_apply hx, map_smul, F.sgn_apply (hpi_mem hs hx)]) x

theorem homotopy_sgn (hs : ∀ (p : ℤ) (g : ℤ), ∀ x ∈ F.gr (p, g), s x ∈ F.gr (p - 1, g)) (x : F.X) :
    s (F.sgn x) = -F.sgn (s x) :=
  LinearMap.congr_fun (hom_ext F.internal (f := s ∘ₗ F.sgn) (g := -(F.sgn ∘ₗ s)) fun i x hx => by
    have := hs i.1 i.2 x hx
    rw [LinearMap.comp_apply, LinearMap.neg_apply, LinearMap.comp_apply, F.sgn_apply hx, map_smul, F.sgn_apply this,
      eps_pred, neg_smul, neg_neg]) x

/-- The complex `F ⊗ F` contracts onto the image of `1 ⊗ π`. -/
theorem ten_contract (s : F.X →ₗ[R] F.X) : ∃ H : TenX F F →ₗ[R] TenX F F,
    ∀ z, z = tmap (X' := F) (Y' := F) LinearMap.id (hpi F s) z + (tenD F F (H z) + H (tenD F F z)) := by
  refine ⟨tmap (X' := F) (Y' := F) F.sgn s, fun z => ?_⟩
  refine LinearMap.congr_fun (ten_ext (f := LinearMap.id) (g := tmap (X' := F) (Y' := F) LinearMap.id (hpi F s) + (tenD F F ∘ₗ
    tmap (X' := F) (Y' := F) F.sgn s + tmap (X' := F) (Y' := F) F.sgn s ∘ₗ tenD F F)) fun x y => ?_) z
  change (tn x y : TenX F F) = tn x (hpi F s y) + (tenD F F (tn (F.sgn x) (s y)) +
    tmap (X' := F) (Y' := F) F.sgn s (tn (F.d x) y + tn (F.sgn x) (F.d y)))
  rw [map_add, tenD_tn]
  change _ = _ + (_ + (tn (F.sgn (F.d x)) (s y) + tn (F.sgn (F.sgn x)) (s (F.d y))))
  rw [F.sgn_sgn, F.sgn_d, neg_tn]
  have e2 : (tn x y : TenX F F) = tn x (hpi F s y) + (tn x (F.d (s y)) + tn x (s (F.d y))) := by
    rw [← tn_add, ← tn_add, ← eq_hpi]
  rw [e2]; abel

/-- An element of `F ⊗ F` is determined by its evaluations. -/
theorem evFun_injective (hF : ∀ i, Module.Projective R (F.gr i)) {z : TenX F F}
    (h : ∀ n : (dualCpx F hL).X, evFun F hL z n = 0) : z = 0 := by
  obtain ⟨E, r, h1, -, h3⟩ := exists_coordinates hF
  let ν : ((ℤ × ℤ) × F.X) → (dualCpx F hL).X := fun t => dvMk hL (-t.1) (Finsupp.lapply t ∘ₗ E) fun j hj x hx =>
    h3 t.1 j t.2 (by rwa [neg_neg] at hj) x hx
  have key : ∀ z : TenX F F, ∃ C : Finset ((ℤ × ℤ) × F.X), ∀ C', C ⊆ C' →
      z = ∑ t ∈ C', tn (evFun F hL z (ν t)) (r (Finsupp.single t 1)) := fun z => by
    refine TensorProduct.induction_on (motive := fun z => ∃ C : Finset ((ℤ × ℤ) × F.X), ∀ C', C ⊆ C' →
      z = ∑ t ∈ C', tn (evFun F hL z (ν t)) (r (Finsupp.single t 1))) z ⟨∅, fun C' _ => ?_⟩ (fun x y => ⟨(E y).support, fun C' hC => ?_⟩) fun z w hz hw => ?_
    · refine (Finset.sum_eq_zero fun t _ => ?_).symm
      exact (congrArg (fun y => tn y _) (LinearMap.congr_fun (map_zero (evFun F hL)) (ν t))).trans (zero_tn _)
    · change (tn x y : TenX F F) = ∑ t ∈ C', tn (E y t • x) (r (Finsupp.single t 1))
      conv_lhs => rw [← h1 y, sum_coordinates r hC]
      refine (map_sum (TensorProduct.mk R F.X F.X x) _ C').trans ?_
      exact Finset.sum_congr rfl fun t _ => (TensorProduct.smul_tmul _ _ _).symm
    · obtain ⟨C, hC⟩ := hz
      obtain ⟨D, hD⟩ := hw
      obtain ⟨K, k1, k2⟩ := exists_finset_superset C D
      refine ⟨K, fun C' hK => ?_⟩
      refine (congrArg₂ (· + ·) (hC C' (k1.trans hK)) (hD C' (k2.trans hK))).trans ?_
      erw [← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun t _ => ?_
      rw [← add_tn]
      exact congrArg (fun y => tn y _) (LinearMap.congr_fun (map_add (evFun F hL) z w) (ν t)).symm
  obtain ⟨C, hC⟩ := key z
  rw [hC C subset_rfl]
  exact Finset.sum_eq_zero fun t _ => by rw [h, zero_tn]

/-- A homogeneous map `F^* → F` composed with `π` is the evaluation of an element of `F ⊗ F`. -/
theorem exists_kernel (hF : IsPerfect F) (hs : ∀ (p : ℤ) (g : ℤ), ∀ x ∈ F.gr (p, g), s x ∈ F.gr (p - 1, g))
    (hfin : ∀ i, ∃ W : Submodule R F.X, Module.Finite R W ∧ ∀ x ∈ F.gr i, hpi F s x ∈ W)
    {s' : (dualCpx F hL).X →ₗ[R] (dualCpx F hL).X}
    (h3 : ∀ n x, dv (hpi (dualCpx F hL) s' n) x = dv n (hpi F s x)) {i : ℤ × ℤ} {φ : (dualCpx F hL).X →ₗ[R] F.X}
    (hφ : Bideg (X := dualCpx F hL) (Y := F) φ i.1 i.2) :
    ∃ z ∈ tenGr F F i, ∀ n, evFun F hL z n = φ (hpi (dualCpx F hL) s' n) := by
  obtain ⟨N, hN⟩ := hF.bounded
  obtain ⟨e, he⟩ := hF.low
  choose A iA w ω a1 a2 a3 using exists_dual_family (hL := hL) hF.projective hs hfin
  let J : Finset (ℤ × ℤ) := Finset.Icc (-N) N ×ˢ Finset.Icc (e - i.2) (-e)
  let z : TenX F F := ∑ j ∈ J, ∑ t : A j, tn (φ (ω j t)) (w j t)
  refine ⟨z, Submodule.sum_mem _ fun j _ => Submodule.sum_mem _ fun t _ => ?_, fun n => ?_⟩
  · exact tn_mem (i := (j.1 + i.1, j.2 + i.2)) (j := -j)
      (Prod.ext (by change j.1 + i.1 + -j.1 = i.1; ring) (by change j.2 + i.2 + -j.2 = i.2; ring))
      (hφ j.1 j.2 _ (a2 j t)) (a1 j t)
  refine LinearMap.congr_fun (hom_ext (dualCpx F hL).internal (f := evFun F hL z)
    (g := φ ∘ₗ hpi (dualCpx F hL) s') fun j n hn => ?_) n
  have e1 : ∀ j', j' ≠ j → ∑ t : A j', dv n (w j' t) • φ (ω j' t) = 0 := fun j' hj =>
    Finset.sum_eq_zero fun t _ => by
      rw [dv_eq_zero hn (fun h => hj (neg_injective h)) (a1 j' t), zero_smul]
  have e3 : φ (hpi (dualCpx F hL) s' n) = ∑ t : A j, dv n (w j t) • φ (ω j t) := by
    rw [dual_hpi hs h3 (a2 j) (a3 j) hn, map_sum]
    exact Finset.sum_congr rfl fun t _ => by rw [map_smul]
  have e4 : evFun F hL z n = ∑ j' ∈ J, ∑ t : A j', dv n (w j' t) • φ (ω j' t) := by
    rw [map_sum, LinearMap.sum_apply]
    refine Finset.sum_congr rfl fun j' _ => ?_
    rw [map_sum, LinearMap.sum_apply]; rfl
  change evFun F hL z n = φ (hpi (dualCpx F hL) s' n)
  by_cases hj : j ∈ J
  · rw [e4, e3]
    exact Finset.sum_eq_single j (fun j' _ h => e1 j' h) fun h => (h hj).elim
  · rw [e4, Finset.sum_eq_zero fun j' h => e1 j' fun h' => hj (h' ▸ h), e3]
    refine (Finset.sum_eq_zero fun t _ => ?_).symm
    by_cases hj2 : j.2 < e - i.2
    · have hφn := hφ j.1 j.2 _ (a2 j t)
      rw [he _ _ (by omega), Submodule.mem_bot] at hφn
      rw [hφn, smul_zero]
    · have ht' : w j t ∈ F.gr (-j.1, -j.2) := a1 j t
      have : F.gr (-j.1, -j.2) = ⊥ := by
        by_cases hl2 : -j.2 < e
        · exact he _ _ hl2
        · refine hN _ _ ?_
          rw [abs_neg]
          by_contra h9
          rw [not_lt, abs_le] at h9
          exact hj (Finset.mem_product.2 ⟨Finset.mem_Icc.2 ⟨by omega, by omega⟩, Finset.mem_Icc.2 ⟨by omega, by omega⟩⟩)
      rw [this, Submodule.mem_bot] at ht'
      rw [ht', map_zero, zero_smul]

/-- `π` is a map of complexes. -/
theorem hpi_d (F : Bi 𝓛) (s : F.X →ₗ[R] F.X) (x : F.X) : hpi F s (F.d x) = F.d (hpi F s x) := by
  rw [hpi_apply, hpi_apply, map_sub, map_add, F.d_d, F.d_d, map_zero, add_zero, zero_add]

/-- **`F ⊗ F → Hom (F^*, F)` is a quasi-isomorphism.** -/
theorem evTen_isQuasiIso (hF : IsPerfect F) : (evTen F hL).IsQuasiIso := by
  obtain ⟨s, hs, hfin⟩ := hF.homotopy
  obtain ⟨s', hs', -, h3⟩ := exists_dual_homotopy (hL := hL) hs
  have hinj : ∀ z w : TenX F F, (∀ n, evFun F hL z n = evFun F hL w n) → z = w := fun z w h =>
    sub_eq_zero.1 (evFun_injective (hL := hL) hF.projective fun n => by
      rw [map_sub, LinearMap.sub_apply, h, sub_self])
  refine BiCpx.Hom.isQuasiIso_of_homogeneous _ (fun i φ hφ hd => ?_) fun i z hi hd hz => ?_
  · have hφ' := haVal_bideg hL hφ
    have hc := (ha_cocycle (m := i.1) (g := i.2) hL hφ).1 hd
    obtain ⟨z, z1, z3⟩ := exists_kernel hF hs hfin h3 hφ'
    obtain ⟨χ, c1, c2⟩ := ha_pi hs' hφ' hc
    have hz := (evTen F hL).mem z1
    refine ⟨z, hinj _ _ fun n => ?_, ?_⟩
    · have h4 : (homAll (dualCpx F hL) F hL).d ((evTen F hL).f z) = 0 :=
        (ha_cocycle (m := i.1) (g := i.2) hL hz).2 fun n => by
          change F.d (evFun F hL z n) = (eps i.1 : R) • evFun F hL z ((dualCpx F hL).d n)
          rw [z3, z3, hc, hpi_d]
      erw [map_zero, LinearMap.zero_apply]
      exact LinearMap.congr_fun (congrArg haVal (((evTen F hL).comm z).trans h4)) n
    · obtain ⟨w, hw⟩ := (ha_coboundary (m := i.1) (g := i.2) hL (sub_mem hφ hz)).2 ⟨χ, c1, fun n => by
        have e1 : haVal ((evTen F hL).f z) n = haVal φ (hpi (dualCpx F hL) s' n) := z3 n
        rw [map_sub, LinearMap.sub_apply, e1]
        exact sub_eq_of_eq_add' (c2 n)⟩
      exact ⟨w, sub_eq_iff_eq_add'.1 hw⟩
  · obtain ⟨χ, c1, c2⟩ := (ha_coboundary (m := i.1) (g := i.2) hL ((evTen F hL).mem hi)).1 hz
    obtain ⟨w, w1, w2⟩ := exists_kernel hF hs hfin h3 (i := (i.1 - 1, i.2)) c1
    obtain ⟨H, hH⟩ := ten_contract s
    have h5 : tmap (X' := F) (Y' := F) LinearMap.id (hpi F s) z = tenD F F w := hinj _ _ fun n => by
      have e : evFun F hL (tmap (X' := F) (Y' := F) LinearMap.id (hpi F s) z) n = evFun F hL z (hpi (dualCpx F hL) s' n) :=
        LinearMap.congr_fun (ten_ext (f := LinearMap.applyₗ n ∘ₗ evFun F hL ∘ₗ tmap (X' := F) (Y' := F) LinearMap.id (hpi F s))
          (g := LinearMap.applyₗ (hpi (dualCpx F hL) s' n) ∘ₗ evFun F hL) fun x y => by
          change dv n (hpi F s y) • x = dv (hpi (dualCpx F hL) s' n) y • x
          rw [h3]) z
      have e2 : evFun F hL z (hpi (dualCpx F hL) s' n) = _ := c2 (hpi (dualCpx F hL) s' n)
      rw [e, e2, evFun_d, hlD_deg (evFun_bideg w1), w2, w2, hpi_d, eps_pred, neg_smul, sub_neg_eq_add]
    have h6 := hH z
    have hd : tenD F F z = 0 := hd
    rw [h5, hd, map_zero, add_zero, ← map_add] at h6
    exact ⟨w + H z, h6⟩

end MathlibExt.DGBimodule
