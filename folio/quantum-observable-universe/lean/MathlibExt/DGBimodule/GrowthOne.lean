import MathlibExt.DGBimodule.GradedGrowth

/-!
# Growth at `s = 1`

`C` is a finitely generated graded `S`-module on which `s` acts injectively, and `M = C / (s - 1) C`. Then
`GKdim C = GKdim M + 1`, and `GKdim (C / s C) ≤ GKdim M`.
-/

set_option autoImplicit false

open DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {k S A : Type u} [Field k] [Ring S] [Algebra k S] [Ring A] [Algebra k A] {𝒮 : ℤ → Submodule k S} {s : S}
  {πS : S →ₐ[k] A}

/-- Multiplication by the central element `s`. -/
def GrMod.mulS (hS : IsPointOne 𝒮 s πS) (C : GrMod 𝒮) : C.X →ₗ[S] C.X where
  toFun c := s • c
  map_add' := smul_add s
  map_smul' a c := by rw [RingHom.id_apply, smul_smul, smul_smul, hS.central]

theorem GrMod.proj_mulS (hS : IsPointOne 𝒮 s πS) (C : GrMod 𝒮) (g : ℤ) (x : C.X) :
    proj C.internal g (s • x) = s • proj C.internal (g - 1) x := by
  have := C.proj_smul hS.mem (g - 1) x
  rwa [add_sub_cancel] at this

/-- The graded module `C / s C`. -/
def GrMod.coker (hS : IsPointOne 𝒮 s πS) (C : GrMod 𝒮) : GrMod 𝒮 :=
  C.quot (LinearMap.range (C.mulS hS)) (by
    rintro g _ ⟨x, rfl⟩
    exact ⟨proj C.internal (g - 1) x, (C.proj_mulS hS g x).symm⟩)

instance (hS : IsPointOne 𝒮 s πS) (C : GrMod 𝒮) [Module.Finite S C.X] : Module.Finite S (C.coker hS).X :=
  inferInstanceAs (Module.Finite S (C.X ⧸ LinearMap.range (C.mulS hS)))

variable (hS : IsPointOne 𝒮 s πS) (hf : ∀ n, Module.Finite k (𝒮 n)) [IsNoetherianRing S] {C : GrMod 𝒮}
  [Module.Finite S C.X] (hC : ∀ n < 0, C.gr n = ⊥) (hs : ∀ c : C.X, s • c = 0 → c = 0)
include hS hf hC hs

theorem finrank_mono_of_injective : Monotone fun n : ℕ => Module.finrank k (C.gr n) := monotone_nat_of_le_succ fun n => by
  haveI := C.finite_gr hS.graded hS.nonneg hf hC (n + 1 : ℕ)
  let f : C.gr n →ₗ[k] C.gr (n + 1 : ℕ) := (Algebra.lsmul k k C.X s).restrict fun x hx => by
    have := C.smul_mem hS.mem hx
    rwa [show 1 + (n : ℤ) = ((n + 1 : ℕ) : ℤ) by push_cast; ring] at this
  refine LinearMap.finrank_le_finrank_of_injective (f := f) ((injective_iff_map_eq_zero f).2 fun x hx => Subtype.ext ?_)
  exact hs x.1 (congrArg Subtype.val hx)

/-- **`GKdim C` in terms of the dimensions of the parts.** -/
theorem GKdim_le_add_one : GKdim k S C.X ≤ (rate fun n => Module.finrank k (C.gr n)) + 1 := by
  rw [C.GKdim_eq hS.graded hS.nonneg hf hC]
  refine rate_sum_le fun n => ?_
  rw [finrank_upTo C.internal (C.finite_gr hS.graded hS.nonneg hf hC)]
  refine (Finset.sum_le_card_nsmul _ _ _ fun i hi => finrank_mono_of_injective hS hf hC hs
    (Nat.lt_succ_iff.1 (Finset.mem_range.1 hi))).trans ?_
  rw [Finset.card_range, smul_eq_mul]

theorem rate_le_of_GKdim [Nontrivial C.X] {r : ℝ} (hr : GKdim k S C.X ≤ r) :
    (rate fun n => Module.finrank k (C.gr n)) ≤ ((r - 1 : ℝ) : EReal) := by
  rw [C.GKdim_eq hS.graded hS.nonneg hf hC] at hr
  have hfin := C.finite_gr hS.graded hS.nonneg hf hC
  have hmono := finrank_mono_of_injective hS hf hC hs
  refine rate_le_sub (fun n => ?_) ?_ hr
  · rw [finrank_upTo C.internal hfin]
    have h1 : ∑ i ∈ Finset.Ico n (2 * n), Module.finrank k (C.gr n) ≤ ∑ i ∈ Finset.Ico n (2 * n), Module.finrank k (C.gr (i : ℕ)) :=
      Finset.sum_le_sum fun i hi => hmono (Finset.mem_Ico.1 hi).1
    rw [Finset.sum_const, Nat.card_Ico, smul_eq_mul, show 2 * n - n = n by omega] at h1
    exact h1.trans (Finset.sum_le_sum_of_subset fun i hi => by
      rw [Finset.mem_Ico] at hi; rw [Finset.mem_range]; omega)
  · obtain ⟨n, hn⟩ : ∃ n : ℕ, Module.finrank k (C.gr n) ≠ 0 := by
      by_contra hcon
      push_neg at hcon
      obtain ⟨x, hx⟩ := exists_ne (0 : C.X)
      refine hx (induction C.internal (p := fun x => x = 0) rfl (fun x y hx hy => by simp only [hx, hy, add_zero])
        (fun i x hx => ?_) x)
      obtain hi | hi := lt_or_ge i 0
      · rwa [hC i hi, Submodule.mem_bot] at hx
      · obtain ⟨d, rfl⟩ := Int.eq_ofNat_of_zero_le hi
        haveI := hfin d
        have := Submodule.finrank_eq_zero.1 (hcon d)
        change x ∈ C.gr d at hx
        rwa [this, Submodule.mem_bot] at hx
    filter_upwards [Filter.eventually_ge_atTop n] with m hm h0
    exact hn (Nat.le_zero.1 (h0 ▸ hmono hm))

omit hf hs [IsNoetherianRing S] [Module.Finite S C.X] in
theorem coker_neg : ∀ n < 0, (C.coker hS).gr n = ⊥ := fun n hn => by
  change (C.gr n).map _ = ⊥
  rw [hC n hn, Submodule.map_bot]

/-- **`GKdim (C / s C)`** is at most the rate of the dimensions of the parts of `C`. -/
theorem GKdim_coker_le : GKdim k S (C.coker hS).X ≤ rate fun n => Module.finrank k (C.gr n) := by
  have hfin := C.finite_gr hS.graded hS.nonneg hf hC
  have hneg := coker_neg hS hC
  have hfin' := (C.coker hS).finite_gr hS.graded hS.nonneg hf hneg
  refine ((C.coker hS).GKdim_le hS.graded hS.nonneg hneg hfin').trans ?_
  refine rate_le_rate (finrank_mono_of_injective hS hf hC hs) (a := 1) (b := 0) fun n => ?_
  rw [one_mul, add_zero, finrank_upTo (C.coker hS).internal hfin']
  induction n with
  | zero =>
    rw [Finset.sum_range_one]
    haveI := hfin (0 : ℕ)
    exact Submodule.finrank_map_le _ _
  | succ n ih =>
    rw [Finset.sum_range_succ]
    haveI := hfin (n + 1 : ℕ); haveI := hfin n
    let f : C.gr (n + 1 : ℕ) →ₗ[k] C.X ⧸ LinearMap.range (C.mulS hS) :=
      ((LinearMap.range (C.mulS hS)).mkQ.restrictScalars k) ∘ₗ (C.gr (n + 1 : ℕ)).subtype
    have h1 := f.finrank_range_add_finrank_ker
    have h2 : LinearMap.range f = (C.coker hS).gr (n + 1 : ℕ) := by
      rw [LinearMap.range_comp, Submodule.range_subtype]; rfl
    let e : C.gr n →ₗ[k] LinearMap.ker f := LinearMap.codRestrict _ ((Algebra.lsmul k k C.X s).restrict fun x hx => by
      have := C.smul_mem hS.mem hx
      rwa [show 1 + (n : ℤ) = ((n + 1 : ℕ) : ℤ) by push_cast; ring] at this) fun x =>
        (Submodule.Quotient.mk_eq_zero _).2 ⟨x.1, rfl⟩
    have h3 := LinearMap.finrank_le_finrank_of_injective (f := e) ((injective_iff_map_eq_zero e).2 fun x hx =>
      Subtype.ext (hs x.1 (congrArg (fun y => y.1.1) hx)))
    have h4 : Module.finrank k (LinearMap.range f) = Module.finrank k ((C.coker hS).gr (n + 1 : ℕ)) := by rw [h2]; rfl
    rw [h4] at h1
    omega

omit hs in
/-- **`GKdim M`** is the rate of the dimensions of the parts of `C`. -/
theorem GKdim_pointOne {M : Type u} [AddCommGroup M] [Module k M] [Module A M] [IsScalarTower k A M] {π : C.X →ₗ[k] M}
    (hπ : Function.Surjective π) (hl : ∀ (u : S) c, π (u • c) = πS u • π c)
    (h0 : ∀ g, ∀ c ∈ C.gr g, π c = 0 → c = 0) :
    GKdim k A M = rate fun n => Module.finrank k (C.gr n) := by
  have hfin := C.finite_gr hS.graded hS.nonneg hf hC
  let F : ℕ → Submodule k M := fun n => (C.gr n).map π
  have hFf : ∀ n, Module.Finite k (F n) := fun n => by haveI := hfin n; infer_instance
  have hFg : ∀ n, Module.finrank k (F n) = Module.finrank k (C.gr n) := fun n => by
    refine le_antisymm (by haveI := hfin n; exact Submodule.finrank_map_le _ _) ?_
    haveI := hFf n
    refine LinearMap.finrank_le_finrank_of_injective (f := π.restrict (p := C.gr n) (q := F n) fun x hx =>
      Submodule.mem_map_of_mem hx) ((injective_iff_map_eq_zero _).2 fun x hx => Subtype.ext (h0 _ x.1 x.2
        (congrArg Subtype.val hx)))
  have hup : ∀ {a b : ℕ}, a ≤ b → ∀ c ∈ C.gr a, ∃ c' ∈ C.gr b, π c' = π c := fun {a b} hab c hc => by
    have := C.smul_mem (hS.pow_mem (b - a)) hc
    rw [show ((b - a : ℕ) : ℤ) + a = b by omega] at this
    exact ⟨_, this, by rw [hl, map_pow, hS.map_eq, one_pow, one_smul]⟩
  have hFm : Monotone F := fun a b hab => by
    rintro _ ⟨c, hc, rfl⟩
    exact hup hab c hc
  have hF : (fun n => Module.finrank k (C.gr (n : ℕ))) = fun n => Module.finrank k (F n) := funext fun n => (hFg n).symm
  rw [hF]
  -- the steps `π (S_n)` of the filtration of `A`
  have hAm : ∀ {a b : ℕ}, a ≤ b → ∀ u ∈ 𝒮 a, ∃ u' ∈ 𝒮 b, πS u' = πS u := fun {a b} hab u hu => by
    have := hS.graded.mul_mem (hS.pow_mem (b - a)) hu
    rw [show ((b - a : ℕ) : ℤ) + a = b by omega] at this
    exact ⟨_, this, by rw [map_mul, map_pow, hS.map_eq, one_pow, one_mul]⟩
  refine le_antisymm (GKdim_le_rate hFm hFf fun V W hV hW => ?_) ?_
  · have h1 : ∃ a, V ≤ (𝒮 (a : ℕ)).map πS.toLinearMap := by
      obtain ⟨E, rfl⟩ := Module.Finite.iff_fg.1 hV
      choose n u hu he using hS.exists_homogeneous
      refine ⟨∑ x ∈ E, n x, Submodule.span_le.2 fun x hx => ?_⟩
      obtain ⟨u', h1, h2⟩ := hAm (Finset.single_le_sum (f := n) (fun _ _ => Nat.zero_le _) hx) _ (hu x)
      exact ⟨u', h1, h2.trans (he x)⟩
    have h2 : ∃ b, W ≤ F b := by
      obtain ⟨E, rfl⟩ := Module.Finite.iff_fg.1 hW
      have : ∀ m : M, ∃ b, m ∈ F b := fun m => by
        obtain ⟨c, rfl⟩ := hπ m
        refine induction C.internal (p := fun c => ∃ b, π c ∈ F b) ⟨0, by rw [map_zero]; exact zero_mem _⟩ ?_
          (fun i x hx => ?_) c
        · rintro x y ⟨a, ha⟩ ⟨b, hb⟩
          exact ⟨max a b, by rw [map_add]; exact add_mem (hFm (le_max_left _ _) ha) (hFm (le_max_right _ _) hb)⟩
        · obtain hi | hi := lt_or_ge i 0
          · rw [hC i hi, Submodule.mem_bot] at hx
            exact ⟨0, by rw [hx, map_zero]; exact zero_mem _⟩
          · obtain ⟨d, rfl⟩ := Int.eq_ofNat_of_zero_le hi
            exact ⟨d, x, hx, rfl⟩
      choose n hn using this
      exact ⟨∑ x ∈ E, n x, Submodule.span_le.2 fun x hx =>
        hFm (Finset.single_le_sum (f := n) (fun _ _ => Nat.zero_le _) hx) (hn x)⟩
    obtain ⟨a, ha⟩ := h1
    obtain ⟨b, hb⟩ := h2
    refine ⟨a, b, fun n => ?_⟩
    have h3 : V ^ n ≤ (𝒮 (a * n : ℕ)).map πS.toLinearMap := by
      induction n with
      | zero => rw [pow_zero]; exact Submodule.one_le.2 ⟨1, hS.graded.one_mem, map_one πS⟩
      | succ n ih =>
        rw [pow_succ]
        refine Submodule.mul_le.2 fun x hx y hy => ?_
        obtain ⟨x, hx', rfl⟩ := ih hx
        obtain ⟨y, hy', rfl⟩ := ha hy
        exact ⟨x * y, by have := hS.graded.mul_mem hx' hy'; rwa [← Nat.cast_add] at this, map_mul πS x y⟩
    refine Submodule.map₂_le.2 fun x hx y hy => ?_
    obtain ⟨x, hx', rfl⟩ := h3 hx
    obtain ⟨y, hy', rfl⟩ := hb hy
    exact ⟨x • y, by have := C.smul_mem hx' hy'; rwa [← Nat.cast_add] at this, hl x y⟩
  · obtain ⟨V, h1, h2, h3⟩ := exists_generating hS.graded hS.nonneg hf
    obtain ⟨W, h4, h5⟩ := C.exists_generating hS.graded hS.nonneg h1 h3 hC
    haveI := h2; haveI := h4
    refine rate_le_GKdim (V := V.map πS.toLinearMap) (W := W.map π) ⟨1, h1, map_one πS⟩ inferInstance inferInstance fun n => ?_
    rintro _ ⟨c, hc, rfl⟩
    have h6 : span₂ (V ^ (n + 1)) W ≤ (span₂ ((V.map πS.toLinearMap) ^ (n + 1)) (W.map π)).comap π :=
      Submodule.map₂_le.2 fun x hx y hy => by
        have h7 : πS x ∈ (V.map πS.toLinearMap) ^ (n + 1) := by
          rw [← Submodule.map_pow]; exact Submodule.mem_map_of_mem (f := πS.toLinearMap) hx
        change π (x • y) ∈ span₂ ((V.map πS.toLinearMap) ^ (n + 1)) (W.map π)
        rw [hl]
        exact Submodule.apply_mem_map₂ _ h7 (Submodule.mem_map_of_mem hy)
    exact h6 (h5 n hc)

end MathlibExt.DGBimodule
