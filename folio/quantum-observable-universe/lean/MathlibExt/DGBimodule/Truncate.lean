import MathlibExt.DGBimodule.EvQuasiIso
import MathlibExt.DGBimodule.FiniteSub
import MathlibExt.DGBimodule.Balanced

/-!
# Truncation in small internal degrees

`L` is an algebra over a commutative ring, graded in degrees `≥ 0`.

* `trunc I e`: the subcomplex of the complex of bimodules `I` of internal degrees at least `e`.
* `truncHom_isQuasiIso`: the inclusion is a quasi-isomorphism if the cohomology of `I` is zero in internal degrees below `e`.
* `IsFinCoh.of_fgLeft`: a bounded complex with finitely generated cohomology has finite cohomology in each degree, if the
  parts of `L` are finitely generated.
* `IsFinCoh.isPerfect`: over a semisimple base ring, for example a field, such a complex is perfect in each degree.
-/

set_option autoImplicit false

open DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R L : Type u} [CommRing R] [Ring L] [Algebra R L] {𝓛 : ℤ → Submodule R L}

/-- The part of degree `i` of the truncation. -/
def truncGr (I : Bi 𝓛) (e : ℤ) (i : ℤ × ℤ) : Submodule R I.X := if e ≤ i.2 then I.gr i else ⊥

theorem truncGr_le (I : Bi 𝓛) (e : ℤ) (i : ℤ × ℤ) : truncGr I e i ≤ I.gr i := by
  rw [truncGr]; split_ifs
  · exact le_rfl
  · exact bot_le

theorem mem_truncGr {I : Bi 𝓛} {e : ℤ} {i : ℤ × ℤ} (h : e ≤ i.2) {x : I.X} (hx : x ∈ I.gr i) : x ∈ truncGr I e i := by
  rw [truncGr, if_pos h]; exact hx

theorem truncGr_zero {I : Bi 𝓛} {e : ℤ} {i : ℤ × ℤ} (h : ¬ e ≤ i.2) {x : I.X} (hx : x ∈ truncGr I e i) : x = 0 := by
  rw [truncGr, if_neg h] at hx; exact (Submodule.mem_bot R).1 hx

/-- **The subcomplex of internal degrees at least `e`.** -/
def trunc (hL : IsInternal 𝓛) (hn : ∀ n < 0, 𝓛 n = ⊥) (I : Bi 𝓛) (e : ℤ) : Bi 𝓛 :=
  ofFamily (V := I.X) hL (opGr_internal hL) (truncGr I e) (proj I.internal)
    (fun i x hx => proj_same _ (truncGr_le I e i hx)) (fun i j hij x hx => proj_ne _ hij (truncGr_le I e j hx))
    (fun {p g h a x} ha hx => by
      by_cases he : e ≤ h
      · obtain hg | hg := lt_or_ge g 0
        · rw [hn g hg, Submodule.mem_bot] at ha
          rw [ha, zero_smul]; exact zero_mem _
        · exact mem_truncGr (i := (p, g + h)) (by change e ≤ g + h; omega) (I.left_mem ha (truncGr_le I e _ hx))
      · rw [truncGr_zero (i := (p, h)) he hx, smul_zero]; exact zero_mem _)
    (fun {p g h a x} ha hx => by
      by_cases he : e ≤ h
      · obtain hg | hg := lt_or_ge g 0
        · rw [mem_opGr, hn g hg, Submodule.mem_bot] at ha
          rw [show a = 0 from unop_injective ha, zero_smul]; exact zero_mem _
        · exact mem_truncGr (i := (p, g + h)) (by change e ≤ g + h; omega) (I.right_mem ha (truncGr_le I e _ hx))
      · rw [truncGr_zero (i := (p, h)) he hx, smul_zero]; exact zero_mem _)
    I.d I.d_left I.d_right
    (fun {p g x} hx => by
      by_cases he : e ≤ g
      · exact mem_truncGr (i := (p + 1, g)) he (I.d_mem (truncGr_le I e _ hx))
      · rw [truncGr_zero (i := (p, g)) he hx, map_zero]; exact zero_mem _)
    I.d_d

variable {hL : IsInternal 𝓛} {hn : ∀ n < 0, 𝓛 n = ⊥} {I : Bi 𝓛} {e : ℤ}

/-- The inclusion of the truncation. -/
def truncHom (hL : IsInternal 𝓛) (hn : ∀ n < 0, 𝓛 n = ⊥) (I : Bi 𝓛) (e : ℤ) : BiCpx.Hom (trunc hL hn I e) I where
  f := (⨆ i, truncGr I e i).subtype
  left _ _ := rfl
  right _ _ := rfl
  mem {i _} hx := truncGr_le I e i hx
  comm _ := rfl

theorem trunc_low {p g : ℤ} (hg : g < e) {x : (trunc hL hn I e).X} (hx : x ∈ (trunc hL hn I e).gr (p, g)) : x = 0 :=
  Subtype.ext (truncGr_zero (i := (p, g)) (by change ¬ e ≤ g; omega) hx)

theorem trunc_bounded (hb : I.Bounded) : (trunc hL hn I e).Bounded := by
  obtain ⟨n, hn⟩ := hb
  refine ⟨n, fun p g hp => ?_⟩
  rw [eq_bot_iff]
  intro x hx
  have h1 := truncGr_le I e (p, g) hx
  rw [hn p g hp, Submodule.mem_bot] at h1
  exact (Submodule.mem_bot R).2 (Subtype.ext h1)

theorem truncHom_isQuasiIso (h : ∀ (p g : ℤ), g < e → ∀ z ∈ I.gr (p, g), I.d z = 0 → ∃ w, z = I.d w) :
    (truncHom hL hn I e).IsQuasiIso := by
  refine BiCpx.Hom.isQuasiIso_of_homogeneous _ (fun i y hy hd => ?_) fun i x hx hd ⟨z, hz⟩ => ?_
  · by_cases he : e ≤ i.2
    · exact ⟨⟨y, Submodule.mem_iSup_of_mem i (mem_truncGr he hy)⟩, Subtype.ext hd, 0, by rw [map_zero, add_zero]; rfl⟩
    · obtain ⟨w, hw⟩ := h i.1 i.2 (by omega) y hy hd
      exact ⟨0, map_zero _, w, by rw [map_zero, zero_add]; exact hw⟩
  · by_cases he : e ≤ i.2
    · obtain ⟨w, hw, e1⟩ := BiCpx.exists_homogeneous (X := I) (p := i.1) (g := i.2) (truncGr_le I e i hx) ⟨z, hz⟩
      exact ⟨⟨w, Submodule.mem_iSup_of_mem (i.1 - 1, i.2) (mem_truncGr (i := (i.1 - 1, i.2)) he hw)⟩, Subtype.ext e1⟩
    · exact ⟨0, by rw [map_zero]; exact trunc_low (p := i.1) (g := i.2) (by omega) hx⟩

/-- Every element of the graded dual of a complex that is zero in small internal degrees is torsion. -/
theorem dual_torsion {F : Bi 𝓛} (he : ∀ (p g : ℤ), g < e → F.gr (p, g) = ⊥) (n : (dualCpx F hL).X) :
    n ∈ torsion 𝓛 (dualCpx F hL).X := by
  refine induction (dualCpx F hL).internal (p := fun n => n ∈ torsion 𝓛 (dualCpx F hL).X)
    (zero_mem _) (fun x y hx hy => add_mem hx hy) (fun i n hi => ?_) n
  refine ⟨-e - i.2 + 1, fun m hm a ha => ?_⟩
  have h1 := (dualCpx F hL).left_mem (p := i.1) (h := i.2) ha hi
  refine dv_injective ((hom_ext F.internal fun j x hx => ?_).trans (map_zero dv).symm)
  rw [LinearMap.zero_apply]
  by_cases hj : j = -(i.1, m + i.2)
  · have hx : x ∈ F.gr (j.1, j.2) := hx
    have : j.2 = -(m + i.2) := congrArg Prod.snd hj
    rw [he _ _ (by omega), Submodule.mem_bot] at hx
    rw [hx, map_zero]
  · exact dv_eq_zero h1 hj hx

/-- Bounded, with cohomology that is finitely generated over the base ring in each degree and zero in small internal degrees. -/
structure IsFinCoh (F : Bi 𝓛) : Prop where
  bounded : F.Bounded
  finite : ∀ i, ∃ V : Submodule R F.X, Module.Finite R V ∧ ∀ z ∈ F.gr i, F.d z = 0 → ∃ v ∈ V, ∃ w, z = v + F.d w
  low : ∃ e : ℤ, ∀ (p g : ℤ), g < e → ∀ z ∈ F.gr (p, g), F.d z = 0 → ∃ w, z = F.d w

/-- **Over a semisimple ring** a complex with finite cohomology, zero in small internal degrees, is perfect in each degree. -/
theorem IsFinCoh.isPerfect [IsSemisimpleRing R] {F : Bi 𝓛} (hF : IsFinCoh F)
    (he : ∃ e : ℤ, ∀ (p g : ℤ), g < e → F.gr (p, g) = ⊥) : IsPerfect F := by
  obtain ⟨s, q, h1, -, -, h4⟩ := exists_contraction F
  refine ⟨hF.bounded, he, fun i => projective_of_semisimple _, s, h1, fun i => ?_⟩
  obtain ⟨V, hV, h⟩ := hF.finite i
  exact ⟨V.map q, inferInstance, h4 i V h⟩

/-- **Finitely generated cohomology is finite in each degree.** -/
theorem IsFinCoh.of_fgLeft (h : IsGradedAlg 𝓛) (hn : ∀ n < 0, 𝓛 n = ⊥) (hf : ∀ n, Module.Finite R (𝓛 n)) {X : Bi 𝓛}
    (hb : X.Bounded) (hX : X.FGLeft) : IsFinCoh X := by
  obtain ⟨s, hs, hX⟩ := hX
  obtain ⟨E, hE1, hE2⟩ := exists_parts X s
  have hE : ∀ c : E, ∃ i, c.1 ∈ X.gr i := fun c => by
    obtain ⟨x, -, i, e⟩ := hE1 c.1 c.2; exact ⟨i, e ▸ proj_mem _ _ _⟩
  choose deg hdeg using hE
  let ev : E → L →ₗ[R] X.X := fun c => (Algebra.lsmul R R X.X (A := L)).toLinearMap.flip c.1
  let V : ℤ → Submodule R X.X := fun g => ⨆ c : E, (𝓛 (g - (deg c).2)).map (ev c)
  have h1 : ∀ (i : ℤ × ℤ) (c : E) (a : L), proj X.internal i (a • c.1) ∈ V i.2 := fun i c a => by
    refine induction h.internal (p := fun a => proj X.internal i (a • c.1) ∈ V i.2) ?_ ?_ (fun g a ha => ?_) a
    · simp only [zero_smul, map_zero]; exact zero_mem _
    · intro a b ha hb; simp only [add_smul, map_add]; exact add_mem ha hb
    · have h2 := X.left_mem (p := (deg c).1) (h := (deg c).2) ha (hdeg c)
      by_cases hi : ((deg c).1, g + (deg c).2) = i
      · subst hi
        beta_reduce
        rw [proj_same _ h2]
        exact Submodule.mem_iSup_of_mem c ⟨a, by rwa [add_sub_cancel_right], rfl⟩
      · beta_reduce
        rw [proj_ne _ hi h2]; exact zero_mem _
  have h2 : ∀ i, ∀ y ∈ Submodule.span L (E : Set X.X), proj X.internal i y ∈ V i.2 := fun i y hy => by
    refine Submodule.span_induction (p := fun y _ => ∀ a : L, proj X.internal i (a • y) ∈ V i.2) (fun c hc a => h1 i ⟨c, hc⟩ a)
      (fun a => by rw [smul_zero, map_zero]; exact zero_mem _) (fun x y _ _ hx hy a => by
        rw [smul_add, map_add]; exact add_mem (hx a) (hy a)) (fun b x _ hx a => by rw [smul_smul]; exact hx _) hy 1 |> fun h => by
        rwa [one_smul] at h
  have h3 : ∀ i, ∀ z ∈ X.gr i, X.d z = 0 → ∃ v ∈ V i.2, ∃ w, z = v + X.d w := fun i z hz hd => by
    obtain ⟨y, hy, w, e⟩ := hX z hd
    refine ⟨_, h2 i y ((Submodule.span_le.2 fun x hx => hE2 x hx) hy), proj X.internal (i.1 - 1, i.2) w, ?_⟩
    rw [← BiCpx.proj_d (p := i.1) (g := i.2), ← map_add, ← e, proj_same _ hz]
  refine ⟨hb, fun i => ⟨V i.2, Module.Finite.iff_fg.2 (Submodule.fg_iSup _ fun c => by
    haveI := hf (i.2 - (deg c).2)
    exact (Module.Finite.iff_fg.1 this).map _), h3 i⟩, ?_⟩
  obtain ⟨e, he⟩ : ∃ e : ℤ, ∀ c : E, e ≤ (deg c).2 := by
    obtain ⟨e, he⟩ := (Finset.univ.image fun c : E => -(deg c).2).exists_le
    exact ⟨-e, fun c => by have := he _ (Finset.mem_image_of_mem _ (Finset.mem_univ c)); omega⟩
  refine ⟨e, fun p g hg z hz hd => ?_⟩
  obtain ⟨v, hv, w, e1⟩ := h3 (p, g) z hz hd
  have h4 : V g = ⊥ := by
    refine iSup_eq_bot.2 fun c => ?_
    rw [hn _ (by have := he c; omega), Submodule.map_bot]
  have hv : v ∈ V g := hv
  rw [h4, Submodule.mem_bot] at hv
  exact ⟨w, by rw [e1, hv, zero_add]⟩

end MathlibExt.DGBimodule
