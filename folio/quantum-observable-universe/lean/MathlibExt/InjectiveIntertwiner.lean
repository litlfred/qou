import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
# An injective intertwiner in a large space of intertwiners

Let `a_i` be operators on `V` such that every subspace stable under all `a_i` is the image of a projection that commutes with them, and `b_i` operators on `W`. Let
`C` be the algebra of the operators that commute with all `a_i`, and `L` a space of maps `f : V → W` with `f a_i = b_i f` and `L C ⊂ L`.

**`exists_injective`**: if `dim (L c) ≥ dim (C c)` for every projection `c ∈ C`, then `L` contains an injective map.

*Proof.* Choose `y ∈ L` with the smallest kernel `K`, and let `c ∈ C` be a projection onto `K`. If every `f ∈ L` maps `K` into the image of `y`, then
`f ↦ y⁻¹ f` embeds `L c` into the space of `d ∈ C c` with `c d = 0`. It does not contain `c`, so `K = 0`. Otherwise `y (1 − c) + f c` has a smaller kernel. ∎

Base ring: a field.
-/

set_option autoImplicit false

namespace SaturatedReduction

variable {k V W I : Type*} [Field k] [AddCommGroup V] [Module k V] [FiniteDimensional k V] [AddCommGroup W] [Module k W] [FiniteDimensional k W]
  (a : I → Module.End k V) (b : I → Module.End k W)

/-- The operators that commute with all `a_i`. -/
def commutant : Submodule k (Module.End k V) where
  carrier := {c | ∀ i, c ∘ₗ a i = a i ∘ₗ c}
  zero_mem' i := by rw [LinearMap.zero_comp, LinearMap.comp_zero]
  add_mem' h h' i := by rw [LinearMap.add_comp, LinearMap.comp_add, h i, h' i]
  smul_mem' t c h i := by rw [LinearMap.smul_comp, LinearMap.comp_smul, h i]

/-- The maps in `L` with `f c = f`. -/
def cutBy {U : Type*} [AddCommGroup U] [Module k U] (L : Submodule k (V →ₗ[k] U)) (c : Module.End k V) : Submodule k (V →ₗ[k] U) where
  carrier := {f | f ∈ L ∧ f ∘ₗ c = f}
  zero_mem' := ⟨L.zero_mem, LinearMap.zero_comp _⟩
  add_mem' h h' := ⟨L.add_mem h.1 h'.1, by rw [LinearMap.add_comp, h.2, h'.2]⟩
  smul_mem' t f h := ⟨L.smul_mem t h.1, by rw [LinearMap.smul_comp, h.2]⟩

variable {a b}

omit [FiniteDimensional k W] in
theorem exists_injective (hss : ∀ K : Submodule k V, (∀ i, ∀ v ∈ K, a i v ∈ K) → ∃ c ∈ commutant a, (∀ v, c v ∈ K) ∧ ∀ v ∈ K, c v = v)
    (L : Submodule k (V →ₗ[k] W)) (hL : ∀ f ∈ L, ∀ i, f ∘ₗ a i = b i ∘ₗ f) (hC : ∀ f ∈ L, ∀ c ∈ commutant a, f ∘ₗ c ∈ L)
    (hdim : ∀ c ∈ commutant a, c ∘ₗ c = c → Module.finrank k (cutBy (commutant a) c) ≤ Module.finrank k (cutBy L c)) :
    ∃ f ∈ L, Function.Injective f := by
  obtain ⟨⟨y, hy⟩, hmin⟩ := exists_minimalFor_of_wellFoundedLT (fun _ : L => True) (fun f : L => Module.finrank k (LinearMap.ker (f : V →ₗ[k] W))) ⟨0, trivial⟩
  refine ⟨y, hy, ?_⟩
  by_contra hinj
  set K := LinearMap.ker y with hK
  have hK0 : K ≠ ⊥ := fun h => hinj (LinearMap.ker_eq_bot.1 h)
  obtain ⟨c, hc, hc1, hc2⟩ := hss K fun i v hv => by
    rw [hK, LinearMap.mem_ker] at hv ⊢
    have := LinearMap.congr_fun (hL y hy i) v
    rw [LinearMap.comp_apply, LinearMap.comp_apply, hv, map_zero] at this
    exact this
  have hcc : c ∘ₗ c = c := LinearMap.ext fun v => hc2 _ (hc1 v)
  have hyc : ∀ v, y (c v) = 0 := fun v => hc1 v
  by_cases hall : ∀ f ∈ L, ∀ v ∈ K, f v ∈ LinearMap.range y
  · -- `L c` embeds into the operators `d` with `d c = d`, `c d = 0`
    let D : Submodule k (Module.End k V) := cutBy (commutant a) c ⊓ LinearMap.ker (LinearMap.llcomp k V V V c)
    have hD : D < cutBy (commutant a) c := by
      refine lt_of_le_of_ne inf_le_left fun h => ?_
      have h1 : c ∈ D := h ▸ (⟨hc, hcc⟩ : c ∈ cutBy (commutant a) c)
      have h2 : c ∘ₗ c = 0 := h1.2
      rw [hcc] at h2
      refine hK0 ((Submodule.eq_bot_iff _).2 fun v hv => ?_)
      rw [← hc2 v hv, h2]; rfl
    have hex : ∀ f ∈ cutBy L c, ∃ d ∈ D, y ∘ₗ d = f := fun f hf => by
      have h1 : ∀ v, f v ∈ LinearMap.range y := fun v => by
        rw [← hf.2]; exact hall f hf.1 _ (hc1 v)
      obtain ⟨g, hg⟩ := y.rangeRestrict.exists_rightInverse_of_surjective y.range_rangeRestrict
      have hg' : ∀ w, y (g w) = w := fun w => congrArg Subtype.val (LinearMap.congr_fun hg w)
      -- two vectors with equal images and with `c = 0` are equal
      have huniq : ∀ u v, c u = 0 → c v = 0 → y u = y v → u = v := fun u v hu hv h => by
        have h2 : u - v ∈ K := by rw [hK, LinearMap.mem_ker, map_sub, h, sub_self]
        have h3 := hc2 _ h2
        rw [map_sub, hu, hv, sub_zero] at h3
        exact sub_eq_zero.1 h3.symm
      obtain ⟨d, hd, hcd⟩ : ∃ d : Module.End k V, (∀ v, y (d v) = f v) ∧ ∀ v, c (d v) = 0 := by
        refine ⟨(LinearMap.id - c) ∘ₗ g ∘ₗ f.codRestrict _ h1, fun v => ?_, fun v => ?_⟩
        · change y (g ⟨f v, h1 v⟩ - c (g ⟨f v, h1 v⟩)) = f v
          rw [map_sub, hyc, sub_zero, hg']
        · change c (g ⟨f v, h1 v⟩ - c (g ⟨f v, h1 v⟩)) = 0
          rw [map_sub, ← LinearMap.comp_apply c c, hcc, sub_self]
      refine ⟨d, ⟨⟨fun i => LinearMap.ext fun v => huniq _ _ (hcd _) ?_ ?_, LinearMap.ext fun v => huniq _ _ (hcd _) (hcd _) ?_⟩, LinearMap.ext hcd⟩,
        LinearMap.ext hd⟩
      · have := LinearMap.congr_fun (hc i) (d v)
        rw [LinearMap.comp_apply, LinearMap.comp_apply, hcd, map_zero] at this
        exact this
      · rw [LinearMap.comp_apply, LinearMap.comp_apply, hd]
        have h2 := LinearMap.congr_fun (hL y hy i) (d v)
        have h3 := LinearMap.congr_fun (hL f hf.1 i) v
        rw [LinearMap.comp_apply, LinearMap.comp_apply] at h2 h3
        rw [h2, h3, hd]
      · rw [LinearMap.comp_apply, hd, hd]; exact LinearMap.congr_fun hf.2 v
    choose! δ hδ1 hδ2 using hex
    have hle : cutBy L c ≤ D.map (LinearMap.llcomp k V V W y) := fun f hf => ⟨δ f, hδ1 f hf, hδ2 f hf⟩
    have h1 := (Submodule.finrank_mono hle).trans (Submodule.finrank_map_le _ _)
    exact absurd (hdim c hc hcc) (not_le.2 (h1.trans_lt (Submodule.finrank_lt_finrank_of_lt hD)))
  · push_neg at hall
    obtain ⟨f, hf, v, hv, hfv⟩ := hall
    have h1 : y ∘ₗ (LinearMap.id - c) + f ∘ₗ c ∈ L := by
      refine L.add_mem ?_ (hC f hf c hc)
      rw [LinearMap.comp_sub, LinearMap.comp_id]; exact L.sub_mem hy (hC y hy c hc)
    have hmin2 := hmin.2
    have h2 := @hmin2 ⟨_, h1⟩ trivial
    set z := y ∘ₗ (LinearMap.id - c) + f ∘ₗ c with hz
    have hzv : ∀ u, z u = y u + f (c u) := fun u => by
      rw [hz, LinearMap.add_apply, LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.sub_apply, map_sub, hyc, sub_zero]; rfl
    -- `c` embeds the kernel of the new map into a proper subspace of `K`
    have h3 : (LinearMap.ker z).map c < K := by
      refine lt_of_le_of_ne (by rintro _ ⟨u, -, rfl⟩; exact hc1 u) fun h => hfv ?_
      obtain ⟨u, hu, rfl⟩ := h.ge hv
      have h4 := hzv u
      rw [LinearMap.mem_ker.1 hu] at h4
      exact ⟨-u, by rw [map_neg]; exact (eq_neg_of_add_eq_zero_right h4.symm).symm⟩
    have h5 : Function.Injective (c.domRestrict (LinearMap.ker z)) := (injective_iff_map_eq_zero _).2 fun u hu => Subtype.ext (by
      have hu' : c (u : V) = 0 := hu
      have h6 := hzv u
      rw [hu', map_zero, add_zero, LinearMap.mem_ker.1 u.2] at h6
      have h7 : (u : V) ∈ K := h6.symm
      rw [← hc2 _ h7, hu']; rfl)
    have h8 := Submodule.finrank_lt_finrank_of_lt h3
    have h9 : Module.finrank k ((LinearMap.ker z).map c) = Module.finrank k (LinearMap.ker z) := by
      rw [← LinearMap.finrank_range_of_inj h5, LinearMap.range_domRestrict]
    rw [h9] at h8
    exact absurd (h2 h8.le) (not_le.2 h8)

end SaturatedReduction
