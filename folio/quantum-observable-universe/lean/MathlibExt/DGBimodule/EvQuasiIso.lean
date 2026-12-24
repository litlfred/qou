import MathlibExt.DGBimodule.HomAllField
import MathlibExt.DGBimodule.DualCpx
import Mathlib.LinearAlgebra.Dual.Basis
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.LinearAlgebra.TensorProduct.Basis

/-!
# Evaluation is a quasi-isomorphism

`F` is a complex of graded bimodules over a field, graded by the integers. `IsFinCoh F`: it is bounded, its cohomology is
finite-dimensional in each degree, and zero in small internal degrees.

* `exists_dual_family`: on each degree of `F^*`, composition with `π` has finite rank.
* `evTen_isQuasiIso`: for such `F` the map `F ⊗ F → Hom (F^*, F)` is a quasi-isomorphism.
-/

set_option autoImplicit false

open DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {k L : Type u} [Field k] [Ring L] [Algebra k L] {𝓛 : ℤ → Submodule k L}

/-- Bounded, with cohomology that is finite-dimensional in each degree and zero in small internal degrees. -/
structure IsFinCoh (F : Bi 𝓛) : Prop where
  bounded : F.Bounded
  finite : ∀ i, ∃ V : Submodule k F.X, Module.Finite k V ∧ ∀ z ∈ F.gr i, F.d z = 0 → ∃ v ∈ V, ∃ w, z = v + F.d w
  low : ∃ e : ℤ, ∀ (p g : ℤ), g < e → ∀ z ∈ F.gr (p, g), F.d z = 0 → ∃ w, z = F.d w

variable {F : Bi 𝓛} {hL : IsInternal 𝓛}

/-- Composition with a homogeneous linear map of degree `δ`. -/
theorem exists_dvPre (f : F.X →ₗ[k] F.X) (δ : ℤ × ℤ) (hf : ∀ i, ∀ x ∈ F.gr i, f x ∈ F.gr (i + δ)) :
    ∃ f' : (dualCpx F hL).X →ₗ[k] (dualCpx F hL).X, (∀ n x, dv (f' n) x = dv n (f x)) ∧
      ∀ i, ∀ n ∈ (dualCpx F hL).gr i, f' n ∈ (dualCpx F hL).gr (i + δ) := by
  have h : ∀ i, ∀ n ∈ (dualCpx F hL).gr i, (LinearMap.lcomp k k f (dv n) : DX F) ∈ dxGr F (i + δ) := fun i n hn j hj x hx =>
    dv_eq_zero hn (fun e => hj (by rw [neg_add, ← e]; abel)) (hf j x hx)
  refine ⟨(show (dualCpx F hL).X →ₗ[k] DX F from LinearMap.lcomp k k f ∘ₗ dv).codRestrict _ fun n => ?_, fun n x => rfl, h⟩
  refine induction (dualCpx F hL).internal (p := fun n => (LinearMap.lcomp k k f (dv n) : DX F) ∈ ⨆ i, dxGr F i) ?_ ?_
    (fun i n hn => Submodule.mem_iSup_of_mem _ (h i n hn)) n
  · simp only [map_zero]; exact zero_mem _
  · intro x y hx hy; simp only [map_add]; exact add_mem hx hy

variable {s : F.X →ₗ[k] F.X}

/-- The homotopy of `F^*` given by a homotopy of `F`. -/
theorem exists_dual_homotopy (hs : ∀ (p : ℤ) (g : ℤ), ∀ x ∈ F.gr (p, g), s x ∈ F.gr (p - 1, g)) :
    ∃ s' : (dualCpx F hL).X →ₗ[k] (dualCpx F hL).X,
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

/-- **Composition with `π` has finite rank** on each degree of `F^*`. -/
theorem exists_dual_family (hs : ∀ (p : ℤ) (g : ℤ), ∀ x ∈ F.gr (p, g), s x ∈ F.gr (p - 1, g))
    (hfin : ∀ i, ∃ W : Submodule k F.X, Module.Finite k W ∧ ∀ x ∈ F.gr i, hpi F s x ∈ W) (j : ℤ × ℤ) :
    ∃ (r : ℕ) (w : Fin r → F.X) (ω : Fin r → (dualCpx F hL).X), (∀ t, w t ∈ F.gr (-j)) ∧
      (∀ t, ∃ y, w t = hpi F s y) ∧ (∀ t, ω t ∈ (dualCpx F hL).gr j) ∧
        ∀ n ∈ (dualCpx F hL).gr j, ∀ x, dv n (hpi F s x) = ∑ t, dv n (w t) * dv (ω t) x := by
  obtain ⟨W₀, h0, h1⟩ := hfin (-j)
  let W : Submodule k F.X := (F.gr (-j)).map (hpi F s)
  have hW : W ≤ W₀ := by rintro _ ⟨x, hx, rfl⟩; exact h1 x hx
  haveI : Module.Finite k W := Submodule.finiteDimensional_of_le hW
  let b := Module.finBasis k W
  let P : F.X →ₗ[k] W := (hpi F s ∘ₗ proj F.internal (-j)).codRestrict W fun x => ⟨_, proj_mem F.internal (-j) x, rfl⟩
  have hP0 : ∀ i, i ≠ -j → ∀ x ∈ F.gr i, P x = 0 := fun i hi x hx => Subtype.ext (by
    change hpi F s (proj F.internal (-j) x) = 0
    rw [proj_ne _ hi hx, map_zero])
  have hb : ∀ t, (b t).1 ∈ F.gr (-j) := fun t => by
    obtain ⟨y, hy, e⟩ := (b t).2
    rw [← e]; exact hpi_mem hs hy
  refine ⟨_, fun t => (b t).1, fun t => dvMk hL j (b.coord t ∘ₗ P) (fun i hi x hx => by
    rw [LinearMap.comp_apply, hP0 i hi x hx, map_zero]), hb, fun t => ?_, fun t => dvMk_mem _ _ _, fun n hn x => ?_⟩
  · obtain ⟨y, hy, e⟩ := (b t).2; exact ⟨y, e.symm⟩
  · refine LinearMap.congr_fun (hom_ext F.internal (f := dv n ∘ₗ hpi F s)
      (g := ∑ t, (dv n (b t).1) • (b.coord t ∘ₗ P)) fun i x hx => ?_) x |>.trans (by
        rw [LinearMap.sum_apply]; rfl)
    rw [LinearMap.sum_apply]
    by_cases hi : i = -j
    · have e : hpi F s x = (P x).1 := by
        change _ = hpi F s (proj F.internal (-j) x)
        rw [proj_same _ (hi ▸ hx)]
      have e2 : (P x).1 = ∑ t, b.coord t (P x) • (b t).1 := by
        have := congrArg Subtype.val (b.sum_repr (P x)).symm
        rw [AddSubmonoidClass.coe_finset_sum] at this; exact this
      rw [LinearMap.comp_apply, e, e2, map_sum]
      refine Finset.sum_congr rfl fun t _ => ?_
      rw [map_smul]; exact mul_comm _ _
    · rw [LinearMap.comp_apply, dv_eq_zero hn hi (hpi_mem hs hx)]
      refine (Finset.sum_eq_zero fun t _ => ?_).symm
      rw [LinearMap.smul_apply, LinearMap.comp_apply, hP0 i hi x hx, map_zero, smul_zero]

/-- A splitting of a complex with finite cohomology. -/
theorem IsFinCoh.exists_contraction (hF : IsFinCoh F) : ∃ s : F.X →ₗ[k] F.X,
    (∀ (p : ℤ) (g : ℤ), ∀ x ∈ F.gr (p, g), s x ∈ F.gr (p - 1, g)) ∧ (∀ x, F.d (hpi F s x) = 0) ∧
      (∀ x, hpi F s (F.d x) = 0) ∧ (∀ i, ∃ W : Submodule k F.X, Module.Finite k W ∧ ∀ x ∈ F.gr i, hpi F s x ∈ W) ∧
        ∃ e : ℤ, ∀ (p g : ℤ), g < e → ∀ x ∈ F.gr (p, g), hpi F s x = 0 := by
  obtain ⟨s, q, h1, h2, h3, h4⟩ := DGBimodule.exists_contraction F
  obtain ⟨e, he⟩ := hF.low
  refine ⟨s, h1, h2, h3, fun i => ?_, e, fun p g hg x hx => ?_⟩
  · obtain ⟨V, hV, h⟩ := hF.finite i
    exact ⟨V.map q, inferInstance, h4 i V h⟩
  · have := h4 (p, g) ⊥ (fun z hz hd => by
      obtain ⟨w, hw⟩ := he p g hg z hz hd
      exact ⟨0, zero_mem _, w, by rw [zero_add]; exact hw⟩) x hx
    rwa [Submodule.map_bot, Submodule.mem_bot] at this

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

/-- The complex `F ⊗ F` contracts onto the image of `π ⊗ π`. -/
theorem ten_contract (hs : ∀ (p : ℤ) (g : ℤ), ∀ x ∈ F.gr (p, g), s x ∈ F.gr (p - 1, g)) (h1 : ∀ x, F.d (hpi F s x) = 0)
    (h2 : ∀ x, hpi F s (F.d x) = 0) : ∃ H : TenX F F →ₗ[k] TenX F F,
      ∀ z, z = tmap (X' := F) (Y' := F) (hpi F s) (hpi F s) z + (tenD F F (H z) + H (tenD F F z)) := by
  refine ⟨tmap (X' := F) (Y' := F) s LinearMap.id + tmap (X' := F) (Y' := F) (hpi F s ∘ₗ F.sgn) s, fun z => ?_⟩
  refine LinearMap.congr_fun (ten_ext (f := LinearMap.id) (g := tmap (X' := F) (Y' := F) (hpi F s) (hpi F s) + (tenD F F ∘ₗ
    (tmap (X' := F) (Y' := F) s LinearMap.id + tmap (X' := F) (Y' := F) (hpi F s ∘ₗ F.sgn) s) +
    (tmap (X' := F) (Y' := F) s LinearMap.id + tmap (X' := F) (Y' := F) (hpi F s ∘ₗ F.sgn) s) ∘ₗ tenD F F)) fun x y => ?_) z
  change (tn x y : TenX F F) = tn (hpi F s x) (hpi F s y) + (tenD F F (tn (s x) y + tn (hpi F s (F.sgn x)) (s y)) +
    (tmap (X' := F) (Y' := F) s LinearMap.id + tmap (X' := F) (Y' := F) (hpi F s ∘ₗ F.sgn) s) (tn (F.d x) y + tn (F.sgn x) (F.d y)))
  rw [map_add, map_add, tenD_tn, tenD_tn]
  change _ = _ + (_ + (tn (s (F.d x)) y + tn (hpi F s (F.sgn (F.d x))) (s y) + (tn (s (F.sgn x)) (F.d y) +
    tn (hpi F s (F.sgn (F.sgn x))) (s (F.d y)))))
  rw [h1, zero_tn, hpi_sgn hs, F.sgn_sgn, hpi_sgn hs (F.d x), h2, map_zero, zero_tn, F.sgn_sgn, homotopy_sgn hs, neg_tn]
  have e1 : (tn x y : TenX F F) = tn (hpi F s x) y + (tn (F.d (s x)) y + tn (s (F.d x)) y) := by
    rw [← add_tn, ← add_tn, ← eq_hpi]
  have e2 : (tn (hpi F s x) y : TenX F F) = tn (hpi F s x) (hpi F s y) + (tn (hpi F s x) (F.d (s y)) + tn (hpi F s x) (s (F.d y))) := by
    rw [← tn_add, ← tn_add, ← eq_hpi]
  rw [e1, e2]; abel

/-- An element of `F ⊗ F` is determined by its evaluations. -/
theorem evFun_injective {z : TenX F F} (h : ∀ n : (dualCpx F hL).X, evFun F hL z n = 0) : z = 0 := by
  let b := F.internal.collectedBasis fun i => Module.Basis.ofVectorSpace k (F.gr i)
  letI := Classical.decEq ((i : ℤ × ℤ) × ↑(Module.Basis.ofVectorSpaceIndex k (F.gr i)))
  let e := TensorProduct.equivFinsuppOfBasisRight (M := F.X) b
  refine e.injective ((Finsupp.ext fun i => ?_).trans (map_zero e).symm)
  have h0 : ∀ j, j ≠ - -i.1 → ∀ x ∈ F.gr j, b.coord i x = 0 := fun j hj x hx => by
    rw [neg_neg] at hj
    exact F.internal.collectedBasis_repr_of_mem_ne _ hj hx
  have key : ∀ z, e z i = evFun F hL z (dvMk hL (-i.1) (b.coord i) h0) := fun z => LinearMap.congr_fun (ten_ext
    (f := Finsupp.lapply i ∘ₗ e.toLinearMap) (g := LinearMap.applyₗ (dvMk hL (-i.1) (b.coord i) h0) ∘ₗ evFun F hL)
    fun x y => TensorProduct.equivFinsuppOfBasisRight_apply_tmul_apply _ _ _ _) z
  rw [key, h]; rfl

theorem evTen_inj (hF : IsFinCoh F) {i : ℤ × ℤ} {z : (ten F F hL).X} (hd : (ten F F hL).d z = 0)
    (hz : ∃ w, (evTen F hL).f z = (homAll (dualCpx F hL) F hL).d w) (hi : z ∈ (ten F F hL).gr i) :
    ∃ w, z = (ten F F hL).d w := by
  obtain ⟨s, hs, h1, h2, -⟩ := hF.exists_contraction
  obtain ⟨H, hH⟩ := ten_contract hs h1 h2
  obtain ⟨s', -, -, h3⟩ := exists_dual_homotopy (hL := hL) hs
  obtain ⟨χ, c1, c2⟩ := (ha_coboundary (m := i.1) (g := i.2) hL ((evTen F hL).mem hi)).1 hz
  have h4 : ∀ n, (dualCpx F hL).d (hpi (dualCpx F hL) s' n) = 0 := fun n => dv_injective (LinearMap.ext fun x => by
    rw [dv_d, h3, hpi_sgn hs, h2, map_zero, map_zero, map_zero]; rfl)
  have h5 : tmap (X' := F) (Y' := F) (hpi F s) (hpi F s) z = 0 := evFun_injective (hL := hL) fun n => by
    have e : ∀ z, evFun F hL (tmap (X' := F) (Y' := F) (hpi F s) (hpi F s) z) n =
        hpi F s (evFun F hL z (hpi (dualCpx F hL) s' n)) := fun z => LinearMap.congr_fun (ten_ext
      (f := LinearMap.applyₗ n ∘ₗ evFun F hL ∘ₗ tmap (X' := F) (Y' := F) (hpi F s) (hpi F s))
      (g := hpi F s ∘ₗ LinearMap.applyₗ (hpi (dualCpx F hL) s' n) ∘ₗ evFun F hL) fun x y => by
        change dv n (hpi F s y) • hpi F s x = hpi F s (dv (hpi (dualCpx F hL) s' n) y • x)
        rw [h3, map_smul]) z
    have e2 : evFun F hL z (hpi (dualCpx F hL) s' n) = _ := c2 (hpi (dualCpx F hL) s' n)
    rw [e, e2, h4, map_zero, smul_zero, add_zero, h2]
  have h6 := hH z
  have hd : tenD F F z = 0 := hd
  rw [h5, hd, map_zero, add_zero, zero_add] at h6
  exact ⟨H z, h6⟩

/-- A homogeneous map `F^* → F` composed with `π` on both sides is the evaluation of an element of `F ⊗ F`. -/
theorem exists_kernel (hF : F.Bounded) (hs : ∀ (p : ℤ) (g : ℤ), ∀ x ∈ F.gr (p, g), s x ∈ F.gr (p - 1, g))
    (h1 : ∀ x, F.d (hpi F s x) = 0) (hfin : ∀ i, ∃ W : Submodule k F.X, Module.Finite k W ∧ ∀ x ∈ F.gr i, hpi F s x ∈ W)
    (hlow : ∃ e : ℤ, ∀ (p g : ℤ), g < e → ∀ x ∈ F.gr (p, g), hpi F s x = 0)
    {s' : (dualCpx F hL).X →ₗ[k] (dualCpx F hL).X} (hs' : ∀ (p : ℤ) (g : ℤ), ∀ x ∈ (dualCpx F hL).gr (p, g), s' x ∈ (dualCpx F hL).gr (p - 1, g))
    (h3 : ∀ n x, dv (hpi (dualCpx F hL) s' n) x = dv n (hpi F s x)) {i : ℤ × ℤ} {φ : (dualCpx F hL).X →ₗ[k] F.X} (hφ : Bideg (X := dualCpx F hL) (Y := F) φ i.1 i.2) :
    ∃ z ∈ tenGr F F i, tenD F F z = 0 ∧ ∀ n, evFun F hL z n = hpi F s (φ (hpi (dualCpx F hL) s' n)) := by
  obtain ⟨N, hN⟩ := hF
  obtain ⟨e, he⟩ := hlow
  choose r w ω a1 a2 a3 a4 using exists_dual_family (hL := hL) hs hfin
  let J : Finset (ℤ × ℤ) := Finset.Icc (-N) N ×ˢ Finset.Icc (e - i.2) (-e)
  let z : TenX F F := ∑ j ∈ J, ∑ t, tn (hpi F s (φ (ω j t))) (w j t)
  refine ⟨z, Submodule.sum_mem _ fun j _ => Submodule.sum_mem _ fun t _ => ?_, ?_, fun n => ?_⟩
  · exact tn_mem (i := (j.1 + i.1, j.2 + i.2)) (j := -j)
      (Prod.ext (by change j.1 + i.1 + -j.1 = i.1; ring) (by change j.2 + i.2 + -j.2 = i.2; ring))
      (hpi_mem hs (hφ j.1 j.2 _ (a3 j t))) (a1 j t)
  · rw [map_sum]
    refine Finset.sum_eq_zero fun j _ => ?_
    rw [map_sum]
    refine Finset.sum_eq_zero fun t _ => ?_
    obtain ⟨y, hy⟩ := a2 j t
    rw [tenD_tn, h1, zero_tn, hy, h1, tn_zero, add_zero]
  refine LinearMap.congr_fun (hom_ext (dualCpx F hL).internal (f := evFun F hL z)
    (g := hpi F s ∘ₗ φ ∘ₗ hpi (dualCpx F hL) s') fun j n hn => ?_) n
  have e1 : ∀ j', j' ≠ j → ∑ t, dv n (w j' t) • hpi F s (φ (ω j' t)) = 0 := fun j' hj =>
    Finset.sum_eq_zero fun t _ => by
      rw [dv_eq_zero hn (fun h => hj (neg_injective h)) (a1 j' t), zero_smul]
  have e2 : hpi (dualCpx F hL) s' n = ∑ t, dv n (w j t) • ω j t := dv_injective (LinearMap.ext fun x => by
    rw [h3, a4 j n hn x, map_sum, LinearMap.sum_apply]
    exact Finset.sum_congr rfl fun t _ => (LinearMap.congr_fun (map_smul dv (dv n (w j t)) (ω j t)) x).symm)
  have e3 : hpi F s (φ (hpi (dualCpx F hL) s' n)) = ∑ t, dv n (w j t) • hpi F s (φ (ω j t)) := by
    rw [e2, map_sum, map_sum]
    exact Finset.sum_congr rfl fun t _ => by rw [map_smul, map_smul]
  have e4 : evFun F hL z n = ∑ j' ∈ J, ∑ t, dv n (w j' t) • hpi F s (φ (ω j' t)) := by
    rw [map_sum, LinearMap.sum_apply]
    refine Finset.sum_congr rfl fun j' _ => ?_
    rw [map_sum, LinearMap.sum_apply]; rfl
  change evFun F hL z n = hpi F s (φ (hpi (dualCpx F hL) s' n))
  by_cases hj : j ∈ J
  · rw [e4, e3]
    exact Finset.sum_eq_single j (fun j' _ h => e1 j' h) fun h => (h hj).elim
  · rw [e4, Finset.sum_eq_zero fun j' h => e1 j' fun h' => hj (h' ▸ h)]
    symm
    by_cases hj2 : j.2 < e - i.2
    · have hφn := hφ j.1 j.2 _ (hpi_mem (X := dualCpx F hL) (s := s') (i := j) hs' hn)
      exact he _ _ (by omega) _ hφn
    · have : hpi (dualCpx F hL) s' n = 0 := dv_injective (LinearMap.ext fun x => by
        rw [h3]
        refine (LinearMap.congr_fun (hom_ext F.internal (f := dv n ∘ₗ hpi F s) (g := 0) fun l x hx => ?_) x).trans
          (LinearMap.congr_fun (map_zero dv) x).symm
        rw [LinearMap.comp_apply, LinearMap.zero_apply]
        by_cases hl : l = -j
        · by_cases hl2 : l.2 < e
          · rw [he l.1 l.2 hl2 x hx, map_zero]
          · have hx' : x ∈ F.gr (l.1, l.2) := hx
            rw [hN l.1 l.2 ?_, Submodule.mem_bot] at hx'
            · rw [hx', map_zero, map_zero]
            · have h7 : l.1 = -j.1 := congrArg Prod.fst hl
              have h8 : l.2 = -j.2 := congrArg Prod.snd hl
              by_contra h9
              rw [not_lt, abs_le] at h9
              exact hj (Finset.mem_product.2 ⟨Finset.mem_Icc.2 ⟨by omega, by omega⟩, Finset.mem_Icc.2 ⟨by omega, by omega⟩⟩)
        · exact dv_eq_zero hn hl (hpi_mem hs hx))
      rw [this, map_zero, map_zero]

/-- **`F ⊗ F → Hom (F^*, F)` is a quasi-isomorphism** if the cohomology of `F` is finite. -/
theorem evTen_isQuasiIso (hF : IsFinCoh F) : (evTen F hL).IsQuasiIso := by
  refine BiCpx.Hom.isQuasiIso_of_homogeneous _ (fun i φ hφ hd => ?_) fun i z hi hd hz => evTen_inj hF hd hz hi
  obtain ⟨s, hs, h1, h2, h5, h6⟩ := hF.exists_contraction
  obtain ⟨s', hs', -, h3⟩ := exists_dual_homotopy (hL := hL) hs
  have hφ' := haVal_bideg hL hφ
  have hc := (ha_cocycle (m := i.1) (g := i.2) hL hφ).1 hd
  obtain ⟨z, z1, z2, z3⟩ := exists_kernel hF.bounded hs h1 h5 h6 hs' h3 hφ'
  obtain ⟨χ, c1, c2⟩ := ha_pi hs' hφ' hc
  have h4 : ∀ n, (dualCpx F hL).d (hpi (dualCpx F hL) s' n) = 0 := fun n => dv_injective (LinearMap.ext fun x => by
    rw [dv_d, h3, hpi_sgn hs, h2, map_zero, map_zero, map_zero]; rfl)
  have h7 : ∀ n, hpi (dualCpx F hL) s' ((dualCpx F hL).d n) = 0 := fun n => dv_injective (LinearMap.ext fun x => by
    rw [h3, dv_d, h1, map_zero, map_zero, map_zero]; rfl)
  refine ⟨z, z2, ?_⟩
  obtain ⟨w, hw⟩ := (ha_coboundary (m := i.1) (g := i.2) hL (sub_mem hφ ((evTen F hL).mem z1))).2
    ⟨χ + s ∘ₗ haVal φ ∘ₗ hpi (dualCpx F hL) s', Bideg.add c1 fun p l n hn => by
      have := hs _ _ _ (hφ' _ _ _ (hpi_mem hs' hn))
      rwa [show p + i.1 - 1 = p + (i.1 - 1) by ring] at this, fun n => by
      have e1 : haVal ((evTen F hL).f z) n = hpi F s (haVal φ (hpi (dualCpx F hL) s' n)) := z3 n
      rw [map_sub, LinearMap.sub_apply, e1]
      change haVal φ n - _ = F.d (χ n + s (haVal φ (hpi (dualCpx F hL) s' n))) +
        (eps i.1 : k) • (χ ((dualCpx F hL).d n) + s (haVal φ (hpi (dualCpx F hL) s' ((dualCpx F hL).d n))))
      have e2 := eq_hpi F s (haVal φ (hpi (dualCpx F hL) s' n))
      rw [hc, h4, map_zero, smul_zero, map_zero, add_zero] at e2
      rw [h7, map_zero, map_zero, add_zero, map_add, sub_eq_iff_eq_add', add_comm (F.d (χ n)), add_assoc, ← add_assoc, ← e2]
      exact c2 n⟩
  exact ⟨w, sub_eq_iff_eq_add'.1 hw⟩

end MathlibExt.DGBimodule
