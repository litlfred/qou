import MathlibExt.DGBimodule.TensorFamily

/-!
# Maps out of a complex at `s = 1`, `t = 1`

* `exists_descend`: the families of maps `P → M` are the maps from `P` at `s = 1`, `t = 1` to `M`.
* `qiso_of_map`: a map `C : Y → Z` that has the formal properties of the passage to `s = 1`, `t = 1`, and is bijective on
  cohomology up to powers of `s t`, makes `Z` isomorphic to `Y` at `s = 1`, `t = 1`, with a shift.
-/

set_option autoImplicit false

open TensorProduct DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R S T A B : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring A] [Algebra R A]
  [Ring B] [Algebra R B] {𝒮 : ℤ → Submodule R S} {𝒯 : ℤ → Submodule R T} {𝒜 : Unit → Submodule R A}
  {ℬ : Unit → Submodule R B} {s : S} {t : T} {πS : S →ₐ[R] A} {πT : T →ₐ[R] B}
  (hS : IsPointOne 𝒮 s πS) (hT : IsPointOne 𝒯 t πT)

section Descend

variable {P : BiCpx 𝒮 𝒯} {M : BiCpx 𝒜 ℬ}

/-- The map `x ↦ s^(-(g - k)) t^(-k) x`, for `x` of degree `g`, to the complex at `s = 1`, `t = 1`. -/
abbrev kp (𝒜 : Unit → Submodule R A) (ℬ : Unit → Submodule R B) (P : BiCpx 𝒮 𝒯) (hS : IsPointOne 𝒮 s πS)
    (hT : IsPointOne 𝒯 t πT) (k : ℤ) : P.X →ₗ[R] (dehom (𝒜 := 𝒜) (ℬ := ℬ) P hS hT).X :=
  IsDehom.kap s t (dcls 𝒜 ℬ hS hT) (2 * k)

theorem kp_even {p k : ℤ} {x : P.X} (hx : x ∈ P.gr (p, 2 * k)) : kp 𝒜 ℬ P hS hT k x = dcls 𝒜 ℬ hS hT x := by
  rw [kp, (isDehom_dehom hS hT P).kap_eq hx (a := 0) (b := 0) (by simp), pow_zero, pow_zero, one_smul, one_smul]

theorem kp_induction {p : (dehom (𝒜 := 𝒜) (ℬ := ℬ) P hS hT).X → Prop} (h0 : p 0) (ha : ∀ x y, p x → p y → p (x + y))
    (h : ∀ q k, ∀ x ∈ P.gr (q, 2 * k), p (kp 𝒜 ℬ P hS hT k x)) (z : (dehom (𝒜 := 𝒜) (ℬ := ℬ) P hS hT).X) : p z := by
  obtain ⟨x, rfl⟩ := dcls_surjective hS hT z
  refine induction P.internal (p := fun x => p (dcls 𝒜 ℬ hS hT x)) (by simp only [map_zero]; exact h0)
    (fun x y hx hy => by simp only [map_add]; exact ha _ _ hx hy) (fun i x hx => ?_) x
  beta_reduce
  obtain ⟨m, hm | hm⟩ : ∃ m, i.2 = 2 * m ∨ i.2 = 2 * m + 1 := ⟨i.2 / 2, by omega⟩
  · have hx' : x ∈ P.gr (i.1, 2 * m) := by rw [← hm]; exact hx
    rw [← kp_even hS hT hx']; exact h _ _ _ hx'
  · have hx' : x ∈ P.gr (i.1, 2 * m + 1) := by rw [← hm]; exact hx
    have : dcls 𝒜 ℬ hS hT x = 0 := Dehom.cls_eq_zero.2 (Dehom.odd_mem_rel hx')
    rw [this]; exact h0

theorem kp_ext {N : Type*} [AddCommGroup N] [Module R N] {f g : (dehom (𝒜 := 𝒜) (ℬ := ℬ) P hS hT).X →ₗ[R] N}
    (h : ∀ q k, ∀ x ∈ P.gr (q, 2 * k), f (kp 𝒜 ℬ P hS hT k x) = g (kp 𝒜 ℬ P hS hT k x)) : f = g :=
  LinearMap.ext <| kp_induction hS hT (by rw [map_zero, map_zero]) (fun x y hx hy => by rw [map_add, map_add, hx, hy]) h

/-- **A family of maps is a map from the complex at `s = 1`, `t = 1`.** -/
theorem exists_descend {Φ : ℤ → P.X →ₗ[R] M.X} (h : IsFam πS πT Φ) :
    ∃ φ : (dehom (𝒜 := 𝒜) (ℬ := ℬ) P hS hT).X →ₗ[R] M.X, ∀ k x, φ (kp 𝒜 ℬ P hS hT k x) = Φ k x := by
  have h1 : πS s = 1 := IsPointOne.map_one (hS := hS)
  have h2 : πT t = 1 := IsPointOne.map_one (hS := hT)
  let f : P.X →ₗ[R] M.X := glue P.internal fun i => if i.2 % 2 = 0 then Φ (i.2 / 2) ∘ₗ (P.gr i).subtype else 0
  have hf : ∀ p m, ∀ x ∈ P.gr (p, 2 * m), f x = Φ m x := fun p m x hx => by
    refine (glue_apply P.internal _ hx).trans ?_
    rw [if_pos (by change 2 * m % 2 = 0; omega), show (p, 2 * m).2 / 2 = m by change 2 * m / 2 = m; omega]; rfl
  have hf' : ∀ p m, ∀ x ∈ P.gr (p, 2 * m + 1), f x = 0 := fun p m x hx => by
    refine (glue_apply P.internal _ hx).trans ?_
    rw [if_neg (by change ¬ (2 * m + 1) % 2 = 0; omega)]; rfl
  have hs : ∀ k (a : ℕ) x, Φ k (s ^ a • x) = Φ k x := fun k a x => by rw [h.left, map_pow, h1, one_pow, one_smul]
  have ht : ∀ k (b : ℕ) x, Φ k (t ^ b • x) = Φ (k - b) x := fun k b x => by
    rw [h.right k b _ (hT.pow_mem b), map_pow, h2, one_pow, one_smul]
  have hrel : Dehom.rel P s t ≤ LinearMap.ker f := Dehom.rel_le (fun x => ?_) fun p n x hx => hf' p n x hx
  · let φ : (dehom (𝒜 := 𝒜) (ℬ := ℬ) P hS hT).X →ₗ[R] M.X := (Dehom.rel P s t).liftQ f hrel
    have hφ : ∀ x, φ (dcls 𝒜 ℬ hS hT x) = f x := fun x => rfl
    refine ⟨φ, fun k x => LinearMap.congr_fun (hom_ext P.internal (f := φ ∘ₗ kp 𝒜 ℬ P hS hT k) (g := Φ k) fun i x hx => ?_) x⟩
    let a := (2 * k - i.2).toNat
    let b := (i.2 - 2 * k).toNat
    have hab : (b : ℤ) - a = i.2 - 2 * k := by omega
    have hm := P.left_mem (hS.pow_mem a) (P.right_mem (hT.pow_mem b) hx)
    rw [show (a : ℤ) + (b + i.2) = 2 * (k + b) by omega] at hm
    rw [LinearMap.comp_apply, kp, (isDehom_dehom hS hT P).kap_eq hx hab, hφ, hf _ _ _ hm, hs, ht, add_sub_cancel_right]
  · rw [LinearMap.mem_ker, map_sub, sub_eq_zero]
    refine LinearMap.congr_fun (hom_ext P.internal (f := f ∘ₗ Dehom.st P s t) (g := f) fun i x hx => ?_) x
    have h3 : Dehom.st P s t x ∈ P.gr (i.1, i.2 + 2) := Dehom.st_mem hS.mem hT.mem hx
    rw [LinearMap.comp_apply]
    obtain ⟨m, hm | hm⟩ : ∃ m, i.2 = 2 * m ∨ i.2 = 2 * m + 1 := ⟨i.2 / 2, by omega⟩
    · rw [hf i.1 (m + 1) _ (by rwa [show 2 * (m + 1) = i.2 + 2 by omega]), hf i.1 m x (by rw [← hm]; exact hx),
        Dehom.st_apply, ← pow_one s, hs, ← pow_one t, ht]
      rw [Nat.cast_one, add_sub_cancel_right]
    · rw [hf' i.1 (m + 1) _ (by rwa [show 2 * (m + 1) + 1 = i.2 + 2 by omega]), hf' i.1 m x (by rw [← hm]; exact hx)]

/-- The map from the complex at `s = 1`, `t = 1` is linear for both actions. -/
theorem descend_left {Φ : ℤ → P.X →ₗ[R] M.X} (h : IsFam πS πT Φ) {φ : (dehom (𝒜 := 𝒜) (ℬ := ℬ) P hS hT).X →ₗ[R] M.X}
    (hφ : ∀ k x, φ (kp 𝒜 ℬ P hS hT k x) = Φ k x) : Bilin (X := dehom (𝒜 := 𝒜) (ℬ := ℬ) P hS hT) (Y := M) φ := by
  have hD := isDehom_dehom (𝒜 := 𝒜) (ℬ := ℬ) hS hT P
  refine ⟨fun a z => ?_, fun a z => ?_⟩
  · obtain ⟨u, rfl⟩ := hS.surjective a
    refine kp_induction hS hT (p := fun z => φ (πS u • z) = πS u • φ z) (by simp only [smul_zero, map_zero])
      (fun x y hx hy => by simp only [smul_add, map_add, hx, hy]) (fun q k x _ => ?_) z
    beta_reduce
    rw [kp, ← hD.kap_left, hφ, hφ, h.left]
  · obtain ⟨u, rfl⟩ := hT.surjective a
    refine Dehom.hom_induction hT (p := fun u => φ (πT u • z) = πT u • φ z) (by simp only [map_zero, zero_smul])
      (fun a b ha hb => by simp only [map_add, add_smul, ha, hb]) (fun n u hu => ?_) u
    refine kp_induction hS hT (p := fun z => φ (πT u • z) = πT u • φ z) (by simp only [smul_zero, map_zero])
      (fun x y hx hy => by simp only [smul_add, map_add, hx, hy]) (fun q k x _ => ?_) z
    beta_reduce
    have := hD.kap_right (2 * (k + n)) hu x
    rw [show 2 * (k + n) - 2 * (n : ℤ) = 2 * k by ring] at this
    rw [kp, ← this, hφ, hφ, h.right (k + n) n u hu, add_sub_cancel_right]

theorem descend_deg {Φ : ℤ → P.X →ₗ[R] M.X} {m : ℤ} (h : FamDeg Φ m) {φ : (dehom (𝒜 := 𝒜) (ℬ := ℬ) P hS hT).X →ₗ[R] M.X}
    (hφ : ∀ k x, φ (kp 𝒜 ℬ P hS hT k x) = Φ k x) :
    ∀ p, ∀ z ∈ (dehom (𝒜 := 𝒜) (ℬ := ℬ) P hS hT).gr (p, ()), φ z ∈ M.gr (p + m, ()) := fun p z hz => by
  obtain ⟨N, hN⟩ := exists_dcls hS hT hz
  obtain ⟨x, hx, rfl⟩ := hN N le_rfl
  rw [← kp_even hS hT hx, hφ]; exact h _ _ _ x hx

/-- The family of a map from the complex at `s = 1`, `t = 1`. -/
theorem isFam_kp {φ : (dehom (𝒜 := 𝒜) (ℬ := ℬ) P hS hT).X →ₗ[R] M.X}
    (h : Bilin (X := dehom (𝒜 := 𝒜) (ℬ := ℬ) P hS hT) (Y := M) φ) : IsFam πS πT fun k => φ ∘ₗ kp 𝒜 ℬ P hS hT k := by
  have hD := isDehom_dehom (𝒜 := 𝒜) (ℬ := ℬ) hS hT P
  refine ⟨fun k u x => ?_, fun k q v hv x => ?_⟩
  · rw [LinearMap.comp_apply, LinearMap.comp_apply, kp, hD.kap_left, h.left]
  · obtain ⟨n, rfl⟩ | hq := (le_or_gt 0 q).imp_left Int.eq_ofNat_of_zero_le
    · rw [LinearMap.comp_apply, LinearMap.comp_apply, kp, hD.kap_right _ hv, h.right, kp, mul_sub]
    · rw [hT.nonneg q hq, Submodule.mem_bot] at hv
      rw [hv, zero_smul, map_zero, map_zero, zero_smul]

theorem famDeg_kp {φ : (dehom (𝒜 := 𝒜) (ℬ := ℬ) P hS hT).X →ₗ[R] M.X} {m : ℤ}
    (h : ∀ p, ∀ z ∈ (dehom (𝒜 := 𝒜) (ℬ := ℬ) P hS hT).gr (p, ()), φ z ∈ M.gr (p + m, ())) :
    FamDeg (M := M) (fun k => φ ∘ₗ kp 𝒜 ℬ P hS hT k) m := fun k p g x hx => by
  have h1 : kp 𝒜 ℬ P hS hT k x ∈ (dehom (𝒜 := 𝒜) (ℬ := ℬ) P hS hT).gr (p, ()) :=
    (isDehom_dehom (𝒜 := 𝒜) (ℬ := ℬ) hS hT P).kap_mem (i := (p, g)) hx
  exact h p _ h1

end Descend

/-- **A criterion for an isomorphism with the complex at `s = 1`, `t = 1`**, in the derived category. -/
theorem qiso_of_map {Y : BiCpx 𝒮 𝒯} {Z : BiCpx 𝒜 ℬ} (r : ℤ) (C : Y.X →ₗ[R] Z.X)
    (hl : ∀ n : ℕ, ∀ u ∈ 𝒮 n, ∀ x, C (u • t ^ n • x) = πS u • C x)
    (hr : ∀ n : ℕ, ∀ v ∈ 𝒯 n, ∀ x, C (v • s ^ n • x) = πT v • C x)
    (h0 : ∀ p n, ∀ x ∈ Y.gr (p, 2 * n + 1), C x = 0) (hd : ∀ x, C (Y.d x) = (eps r : R) • Z.d (C x))
    (hm : ∀ p g, ∀ x ∈ Y.gr (p + r, g), C x ∈ Z.gr (p, ()))
    (hs : ∀ p, ∀ z ∈ Z.gr (p, ()), Z.d z = 0 → ∃ x, Y.d x = 0 ∧ ∃ w, z = C x + Z.d w)
    (hi : ∀ p n, ∀ x ∈ Y.gr (p, 2 * n), Y.d x = 0 → (∃ w, C x = Z.d w) → ∃ k : ℕ, ∃ w, (Dehom.st Y s t ^ k) x = Y.d w) :
    BiCpx.QIso ((dehom (𝒜 := 𝒜) (ℬ := ℬ) Y hS hT).shift r) Z := by
  have h1 : πS s = 1 := IsPointOne.map_one (hS := hS)
  have hst : ∀ x, C (s • t • x) = C x := fun x => by
    have := hl 1 s hS.mem x
    rwa [pow_one, h1, one_smul] at this
  have hrel : Dehom.rel Y s t ≤ LinearMap.ker C := Dehom.rel_le (fun x => by
    rw [LinearMap.mem_ker, map_sub, hst, sub_self]) fun p n x hx => h0 p n x hx
  let f : (dehom (𝒜 := 𝒜) (ℬ := ℬ) Y hS hT).X →ₗ[R] Z.X := (Dehom.rel Y s t).liftQ C hrel
  have hf : ∀ x, f (dcls 𝒜 ℬ hS hT x) = C x := fun x => rfl
  have hD := isDehom_dehom (𝒜 := 𝒜) (ℬ := ℬ) hS hT Y
  let F : BiCpx.Hom ((dehom (𝒜 := 𝒜) (ℬ := ℬ) Y hS hT).shift r) Z :=
    { f := f
      left := fun a z => by
        obtain ⟨x, rfl⟩ := dcls_surjective (𝒜 := 𝒜) (ℬ := ℬ) hS hT z
        obtain ⟨u, rfl⟩ := hS.surjective a
        refine Dehom.hom_induction hS (p := fun u => f (πS u • dcls 𝒜 ℬ hS hT x) = πS u • f (dcls 𝒜 ℬ hS hT x))
          (by simp only [map_zero, zero_smul]) (fun a b ha hb => by simp only [map_add, add_smul, ha, hb])
          (fun n u hu => ?_) u
        beta_reduce; rw [hD.left n u hu, hf, hf, hl n u hu]
      right := fun a z => by
        obtain ⟨x, rfl⟩ := dcls_surjective (𝒜 := 𝒜) (ℬ := ℬ) hS hT z
        obtain ⟨u, rfl⟩ := hT.surjective a
        refine Dehom.hom_induction hT (p := fun u => f (πT u • dcls 𝒜 ℬ hS hT x) = πT u • f (dcls 𝒜 ℬ hS hT x))
          (by simp only [map_zero, zero_smul]) (fun a b ha hb => by simp only [map_add, add_smul, ha, hb])
          (fun n u hu => ?_) u
        beta_reduce; rw [hD.right n u hu, hf, hf, hr n u hu]
      mem := fun {i z} hz => by
        obtain ⟨N, hN⟩ := exists_dcls (𝒜 := 𝒜) (ℬ := ℬ) (i := (i.1 + r, ())) hS hT hz
        obtain ⟨x, hx, rfl⟩ := hN N le_rfl
        exact hm _ _ x hx
      comm := fun z => by
        obtain ⟨x, rfl⟩ := dcls_surjective (𝒜 := 𝒜) (ℬ := ℬ) hS hT z
        change f ((eps r : R) • dcls 𝒜 ℬ hS hT (Y.d x)) = Z.d (C x)
        rw [map_smul, hf, hd, eps_sq] }
  refine .of_quasiIso F (F.isQuasiIso_of_homogeneous (fun i z hz hz0 => ?_) fun i z hz hz0 hw => ?_)
  · obtain ⟨x, hx, w, hw⟩ := hs i.1 z hz hz0
    exact ⟨dcls 𝒜 ℬ hS hT x, (BiCpx.shift_d_eq_zero r _).2 (by rw [dcls_d, hx, map_zero]), w, hw⟩
  · obtain ⟨N, hN⟩ := exists_dcls_cocycle (𝒜 := 𝒜) (ℬ := ℬ) (i := (i.1 + r, ())) hS hT hz ((BiCpx.shift_d_eq_zero r _).1 hz0)
    obtain ⟨x, hx, hxd, rfl⟩ := hN N le_rfl
    obtain ⟨k, w, hk⟩ := hi _ _ x hx hxd hw
    refine (BiCpx.shift_coboundary r _).2 ⟨dcls 𝒜 ℬ hS hT w, ?_⟩
    rw [dcls_d, ← hk, dcls_st_pow]

end MathlibExt.DGBimodule
