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

variable {R S A : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring A] [Algebra R A] {𝒮 : ℤ → Submodule R S} {s : S}
  {πS : S →ₐ[R] A}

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

variable (hS : IsPointOne 𝒮 s πS) (hf : ∀ n, Module.Finite R (𝒮 n)) {C : GrMod 𝒮} (hC : ∀ n < 0, C.gr n = ⊥) (hs : ∀ c : C.X, s • c = 0 → c = 0)

/-- Multiplication by `s`, from `C_n` to `C_(n+1)`. -/
def GrMod.mulGr (hS : IsPointOne 𝒮 s πS) (C : GrMod 𝒮) (n : ℕ) : C.gr n →ₗ[R] C.gr (n + 1 : ℕ) :=
  (Algebra.lsmul R R C.X s).restrict fun x hx => by
    have := C.smul_mem hS.mem hx
    rwa [show 1 + (n : ℤ) = ((n + 1 : ℕ) : ℤ) by push_cast; ring] at this

include hs in
theorem GrMod.mulGr_injective (n : ℕ) : Function.Injective (C.mulGr hS n) :=
  (injective_iff_map_eq_zero _).2 fun x hx => Subtype.ext (hs x.1 (congrArg Subtype.val hx))

include hS hs in
theorem lengthGr_mono : Monotone fun n : ℕ => Module.length R (C.gr n) := monotone_nat_of_le_succ fun n =>
  Module.length_le_of_injective _ (GrMod.mulGr_injective hS hs n)

include hS hs in
theorem length_upTo_le (n : ℕ) : Module.length R (upTo C.gr n) ≤ (n + 1 : ℕ) * Module.length R (C.gr n) := by
  induction n with
  | zero => rw [zero_add, Nat.cast_one, one_mul]; exact le_rfl
  | succ n ih =>
    refine (length_sup_le _ _).trans ?_
    rw [Nat.cast_succ (n + 1), add_mul, one_mul]
    exact add_le_add_right (ih.trans (mul_le_mul_left' (lengthGr_mono hS hs (Nat.le_succ n)) _)) _

include hS hs in
theorem le_length_upTo (n j : ℕ) : (j : ℕ∞) * Module.length R (C.gr n) ≤ Module.length R (upTo C.gr (n + j)) := by
  induction j with
  | zero => rw [Nat.cast_zero, zero_mul]; exact zero_le _
  | succ j ih =>
    rw [Nat.cast_succ, add_mul, one_mul]
    exact (add_le_add ih (lengthGr_mono hS hs (by omega : n ≤ n + j + 1))).trans (le_length_sup (upTo_inf C.internal (n + j)))

include hS hC in
theorem coker_neg : ∀ n < 0, (C.coker hS).gr n = ⊥ := fun n hn => by
  change (C.gr n).map _ = ⊥
  rw [hC n hn, Submodule.map_bot]

include hS hs in
theorem length_upTo_coker (n : ℕ) :
    Module.length R (upTo (C.coker hS).gr n) ≤ Module.length R (C.gr n) := by
  induction n with
  | zero => exact length_map_le _ _
  | succ n ih =>
    refine (length_sup_le _ _).trans ((add_le_add_right ih _).trans ?_)
    let p : C.X →ₗ[R] C.X ⧸ LinearMap.range (C.mulS hS) := (LinearMap.range (C.mulS hS)).mkQ.restrictScalars R
    exact length_add_le (g := p.submoduleMap (C.gr (n + 1 : ℕ))) (GrMod.mulGr_injective hS hs n)
      (p.submoduleMap_surjective _) fun x => Subtype.ext ((Submodule.Quotient.mk_eq_zero _).2 ⟨x.1, rfl⟩)

include hS hf hC hs in
/-- **`GKdim C`** is at least one, and the lengths of the parts of `C` have rate `GKdim C - 1`. -/
theorem rates_of_hasGKdim [IsNoetherianRing S] [Module.Finite S C.X] [Nontrivial C.X] {D : ℕ} (hD : HasGKdim R S C.X D) : ∃ d, D = d + 1 ∧
    UpperRate (fun n : ℕ => Module.length R (C.gr n)) d ∧ LowerRate (fun n : ℕ => Module.length R (C.gr n)) d := by
  obtain ⟨hu, hl⟩ := (C.hasGKdim_iff hS.graded hS.nonneg hf hC D).1 hD
  have h2 : ∀ n : ℕ, (n : ℕ∞) * Module.length R (C.gr n) ≤ Module.length R (upTo C.gr (2 * n)) := fun n => by
    rw [two_mul]; exact le_length_upTo hS hs n n
  obtain ⟨n₀, hn₀⟩ : ∃ n : ℕ, Module.length R (C.gr n) ≠ 0 := by
    by_contra hcon
    push_neg at hcon
    obtain ⟨x, hx⟩ := exists_ne (0 : C.X)
    refine hx (induction C.internal (p := fun x => x = 0) rfl (fun x y hx hy => by simp only [hx, hy, add_zero])
      (fun i x hx => ?_) x)
    obtain hi | hi := lt_or_ge i 0
    · rwa [hC i hi, Submodule.mem_bot] at hx
    · obtain ⟨d, rfl⟩ := Int.eq_ofNat_of_zero_le hi
      haveI := Module.length_eq_zero_iff.1 (hcon d)
      exact congrArg Subtype.val (Subsingleton.elim (⟨x, hx⟩ : C.gr d) 0)
  have h3 : LowerRate (fun n => Module.length R (upTo C.gr n)) 1 := by
    refine LowerRate.of_le (g := fun n => (n : ℕ∞)) 0 1 2 (by omega) (fun m N => ⟨N + 1, Nat.le_succ N, ?_⟩) n₀ fun n hn => ?_
    · rw [add_zero, one_mul]
      change ((((N + 1) ^ m : ℕ)) : ℕ∞) ≤ ((N + 1 : ℕ) : ℕ∞) * ((N + 1 : ℕ) : ℕ∞) ^ m
      exact_mod_cast Nat.le_mul_of_pos_left ((N + 1) ^ m) (Nat.succ_pos N)
    · rw [pow_zero, Nat.cast_one, one_mul, one_mul]
      refine le_trans ?_ (h2 n)
      refine le_mul_of_one_le_right (zero_le _) (Order.one_le_iff_pos.2 (pos_iff_ne_zero.2 fun e => hn₀ ?_))
      exact le_antisymm (e ▸ lengthGr_mono hS hs hn) (zero_le _)
  obtain ⟨d, rfl⟩ : ∃ d, D = d + 1 := ⟨D - 1, by have := le_of_rates hu h3; omega⟩
  refine ⟨d, rfl, hu.of_le 1 1 2 (by omega) 0 fun n _ => ?_, hl.of_le 1 2 1 (by omega) 1 fun n hn => ?_⟩
  · rw [pow_one, Nat.cast_one, one_mul]; exact h2 n
  · rw [pow_one, one_mul]
    refine (length_upTo_le hS hs n).trans (mul_le_mul_right' ?_ _)
    exact_mod_cast (by omega : n + 1 ≤ 2 * n)

include hS hf hC hs in
/-- **`GKdim (C / s C)`** is at most the rate of the lengths of the parts of `C`. -/
theorem le_of_hasGKdim_coker [IsNoetherianRing S] [Module.Finite S C.X] {d d' : ℕ} (hd : UpperRate (fun n : ℕ => Module.length R (C.gr n)) d)
    (hd' : HasGKdim R S (C.coker hS).X d') : d' ≤ d := by
  obtain ⟨-, hl⟩ := ((C.coker hS).hasGKdim_iff hS.graded hS.nonneg hf (coker_neg hS hC) d').1 hd'
  exact le_of_rates hd (hl.of_le 0 1 1 one_pos 0 fun n _ => by
    rw [pow_zero, Nat.cast_one, one_mul, one_mul, one_mul]; exact length_upTo_coker hS hs n)

include hS hf hC in
/-- **`GKdim M`** is the rate of the lengths of the parts of `C`. -/
theorem hasGKdim_pointOne [IsNoetherianRing S] [Module.Finite S C.X] {M : Type u} [AddCommGroup M] [Module R M] [Module A M] [IsScalarTower R A M] {π : C.X →ₗ[R] M}
    (hπ : Function.Surjective π) (hl : ∀ (u : S) c, π (u • c) = πS u • π c)
    (h0 : ∀ g, ∀ c ∈ C.gr g, π c = 0 → c = 0) (d : ℕ) : HasGKdim R A M d ↔
      UpperRate (fun n : ℕ => Module.length R (C.gr n)) d ∧ LowerRate (fun n : ℕ => Module.length R (C.gr n)) d := by
  let F : ℕ → Submodule R M := fun n => (C.gr n).map π
  have hFg : ∀ n : ℕ, Module.length R (C.gr n) = Module.length R (F n) := fun n => by
    refine le_antisymm ?_ (length_map_le _ _)
    exact Module.length_le_of_injective (π.restrict (p := C.gr n) (q := F n) fun x hx =>
      Submodule.mem_map_of_mem hx) ((injective_iff_map_eq_zero _).2 fun x hx => Subtype.ext (h0 _ x.1 x.2
        (congrArg Subtype.val hx)))
  have hup : ∀ {a b : ℕ}, a ≤ b → ∀ c ∈ C.gr a, ∃ c' ∈ C.gr b, π c' = π c := fun {a b} hab c hc => by
    have := C.smul_mem (hS.pow_mem (b - a)) hc
    rw [show ((b - a : ℕ) : ℤ) + a = b by omega] at this
    exact ⟨_, this, by rw [hl, map_pow, hS.map_eq, one_pow, one_smul]⟩
  have hFm : Monotone F := fun a b hab => by
    rintro _ ⟨c, hc, rfl⟩
    exact hup hab c hc
  rw [show (fun n : ℕ => Module.length R (C.gr n)) = fun n => Module.length R (F n) from funext hFg]
  -- the steps `π (S_n)` of the filtration of `A`
  have hAm : ∀ {a b : ℕ}, a ≤ b → ∀ u ∈ 𝒮 a, ∃ u' ∈ 𝒮 b, πS u' = πS u := fun {a b} hab u hu => by
    have := hS.graded.mul_mem (hS.pow_mem (b - a)) hu
    rw [show ((b - a : ℕ) : ℤ) + a = b by omega] at this
    exact ⟨_, this, by rw [map_mul, map_pow, hS.map_eq, one_pow, one_mul]⟩
  obtain ⟨V, h1, h2, h3⟩ := exists_generating hS.graded hS.nonneg hf
  obtain ⟨W, h4, h5⟩ := C.exists_generating hS.graded hS.nonneg h1 h3 hC
  haveI := h2; haveI := h4
  refine hasGKdim_iff hFm (fun V W hV hW => ?_) (V₀ := V.map πS.toLinearMap) (W₀ := W.map π) ⟨1, h1, map_one πS⟩
    ((Module.Finite.iff_fg.1 h2).map _) ((Module.Finite.iff_fg.1 h4).map _) (fun n => ?_) d
  · have h1 : ∃ a, V ≤ (𝒮 (a : ℕ)).map πS.toLinearMap := by
      obtain ⟨E, rfl⟩ := hV
      choose n u hu he using hS.exists_homogeneous
      refine ⟨∑ x ∈ E, n x, Submodule.span_le.2 fun x hx => ?_⟩
      obtain ⟨u', h1, h2⟩ := hAm (Finset.single_le_sum (f := n) (fun _ _ => Nat.zero_le _) hx) _ (hu x)
      exact ⟨u', h1, h2.trans (he x)⟩
    have h2 : ∃ b, W ≤ F b := by
      obtain ⟨E, rfl⟩ := hW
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
  · rintro _ ⟨c, hc, rfl⟩
    have h6 : span₂ (V ^ (n + 1)) W ≤ (span₂ ((V.map πS.toLinearMap) ^ (n + 1)) (W.map π)).comap π :=
      Submodule.map₂_le.2 fun x hx y hy => by
        have h7 : πS x ∈ (V.map πS.toLinearMap) ^ (n + 1) := by
          rw [← Submodule.map_pow]; exact Submodule.mem_map_of_mem (f := πS.toLinearMap) hx
        change π (x • y) ∈ span₂ ((V.map πS.toLinearMap) ^ (n + 1)) (W.map π)
        rw [hl]
        exact Submodule.apply_mem_map₂ _ h7 (Submodule.mem_map_of_mem hy)
    exact h6 (h5 n hc)

end MathlibExt.DGBimodule
