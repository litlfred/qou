import MathlibExt.DGBimodule.TensorLift

/-!
# The twist

`ρ` is the automorphism of `X` at `s = 1`, `t = 1` that compares two normalisations of the degree: multiplication by `s`
and by `t^(-1)`. It is linear for both actions and commutes with the differential. `exists_twist` constructs it.
-/

set_option autoImplicit false

open TensorProduct DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u

section Op

variable {R S T : Type u} {G : Type*} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [AddCommGroup G]
  [DecidableEq G] {𝒮 : G → Submodule R S} {𝒯 : G → Submodule R T}

theorem IsOp.one (Y : BiCpx 𝒮 𝒯) : IsOp Y 1 0 :=
  ⟨⟨fun _ _ => rfl, fun _ _ => rfl⟩, fun p h x hx => by rw [add_zero, add_zero]; exact hx, fun _ => rfl⟩

theorem IsOp.mul {Y : BiCpx 𝒮 𝒯} {v w : Y.X →ₗ[R] Y.X} (hv : IsOp Y v 0) (hw : IsOp Y w 0) : IsOp Y (v * w) 0 :=
  ⟨hv.bilin.comp hw.bilin, hv.deg.comp hw.deg (add_zero 0) (add_zero 0), fun y =>
    (hv.comm _).trans (congrArg v (hw.comm y))⟩

theorem IsOp.pow {Y : BiCpx 𝒮 𝒯} {w : Y.X →ₗ[R] Y.X} (hw : IsOp Y w 0) (n : ℕ) : IsOp Y (w ^ n) 0 := by
  induction n with
  | zero => rw [pow_zero]; exact .one Y
  | succ n ih => rw [pow_succ]; exact ih.mul hw

theorem IsOp.mem {Y : BiCpx 𝒮 𝒯} {w : Y.X →ₗ[R] Y.X} (hw : IsOp Y w 0) {i : ℤ × G} {y : Y.X} (hy : y ∈ Y.gr i) :
    w y ∈ Y.gr i := by
  have := hw.deg i.1 i.2 y hy
  rwa [add_zero, add_zero] at this

theorem IsOp.sgn {Y : BiCpx 𝒮 𝒯} {w : Y.X →ₗ[R] Y.X} (hw : IsOp Y w 0) (y : Y.X) : w (Y.sgn y) = Y.sgn (w y) :=
  LinearMap.congr_fun (hom_ext Y.internal (f := w ∘ₗ Y.sgn) (g := Y.sgn ∘ₗ w) fun i y hy => by
    rw [LinearMap.comp_apply, LinearMap.comp_apply, Y.sgn_apply hy, map_smul, Y.sgn_apply (hw.mem hy)]) y

variable {S' T' : Type u} [Ring S'] [Algebra R S'] [Ring T'] [Algebra R T'] {𝒮' : G → Submodule R S'}
  {𝒯' : G → Submodule R T'}

/-- The tensor product of two operators. -/
theorem IsOp.tmap {X : BiCpx 𝒮 𝒯'} {Y : BiCpx 𝒮' 𝒯} {v : X.X →ₗ[R] X.X} {w : Y.X →ₗ[R] Y.X} (hv : IsOp X v 0)
    (hw : IsOp Y w 0) (h : IsInternal 𝒮) : IsOp (ten X Y h) (tmap v w) 0 where
  bilin := ⟨fun a z => LinearMap.congr_fun (ten_ext (f := DGBimodule.tmap v w ∘ₗ Algebra.lsmul R R (TenX X Y) a)
      (g := Algebra.lsmul R R (TenX X Y) a ∘ₗ DGBimodule.tmap v w) fun x y => congrArg (tn · (w y)) (hv.bilin.left a x)) z,
    fun a z => LinearMap.congr_fun (ten_ext (f := DGBimodule.tmap v w ∘ₗ Algebra.lsmul R R (TenX X Y) a)
      (g := Algebra.lsmul R R (TenX X Y) a ∘ₗ DGBimodule.tmap v w) fun x y => congrArg (tn (v x)) (hw.bilin.right a y)) z⟩
  deg p k z hz := by
    rw [add_zero, add_zero]
    exact tenGr_induction (f := DGBimodule.tmap v w) (fun i j hij x hx y hy => tn_mem hij (hv.mem hx) (hw.mem hy)) hz
  comm z := LinearMap.congr_fun (ten_ext (f := tenD X Y ∘ₗ DGBimodule.tmap v w) (g := DGBimodule.tmap v w ∘ₗ tenD X Y)
    fun x y => by
      rw [LinearMap.comp_apply, LinearMap.comp_apply, tmap_tn, tenD_tn, tenD_tn, map_add, tmap_tn, tmap_tn, hv.comm, hw.comm,
        hv.sgn]) z

/-- A bounded tensor product. -/
theorem ten_bounded {X : BiCpx 𝒮 𝒯'} {Y : BiCpx 𝒮' 𝒯} (hX : X.Bounded) (hY : Y.Bounded) (h : IsInternal 𝒮) : (ten X Y h).Bounded := by
  obtain ⟨a, ha⟩ := hX
  obtain ⟨b, hb⟩ := hY
  refine ⟨a + b, fun p g hp => ?_⟩
  refine (Submodule.eq_bot_iff _).2 fun z hz => (Submodule.mem_bot R).1
    (tenGr_induction (f := LinearMap.id) (K := ⊥) (fun i j hij x hx y hy => ?_) hz)
  have hij' : i.1 + j.1 = p := (Prod.ext_iff.1 hij).1
  rw [LinearMap.id_apply, Submodule.mem_bot]
  by_cases hi : a < |i.1|
  · have hx : x ∈ X.gr (i.1, i.2) := hx
    rw [ha i.1 i.2 hi, Submodule.mem_bot] at hx; rw [hx, zero_tn]
  · have hy : y ∈ Y.gr (j.1, j.2) := hy
    have : b < |j.1| := by have := abs_add_le i.1 j.1; rw [hij'] at this; omega
    rw [hb j.1 j.2 this, Submodule.mem_bot] at hy; rw [hy, tn_zero]

end Op

variable {R S T A B : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring A] [Algebra R A]
  [Ring B] [Algebra R B] {𝒮 : ℤ → Submodule R S} {𝒯 : ℤ → Submodule R T} {𝒜 : Unit → Submodule R A}
  {ℬ : Unit → Submodule R B} {s : S} {t : T} {πS : S →ₐ[R] A} {πT : T →ₐ[R] B}

/-- `ρ` compares `κ n` with `κ (n + 1)`, and `σ` is its inverse. -/
structure IsTwist {X : BiCpx 𝒮 𝒯} {X₁ : BiCpx 𝒜 ℬ} (κ : ℤ → X.X →ₗ[R] X₁.X) (ρ σ : X₁.X →ₗ[R] X₁.X) : Prop where
  op : IsOp X₁ ρ 0
  op' : IsOp X₁ σ 0
  kap : ∀ n x, ρ (κ n x) = κ (n + 1) x
  inv : ρ * σ = 1
  inv' : σ * ρ = 1

theorem exists_twist (hS : IsPointOne 𝒮 s πS) (hT : IsPointOne 𝒯 t πT) (X : BiCpx 𝒮 𝒯) :
    ∃ ρ σ, IsTwist (X := X) (X₁ := dehom (𝒜 := 𝒜) (ℬ := ℬ) X hS hT)
      (fun n => IsDehom.kap s t (dcls 𝒜 ℬ hS hT) (2 * n)) ρ σ := by
  have h := isDehom_dehom (𝒜 := 𝒜) (ℬ := ℬ) hS hT X
  let m : ℕ → ℕ → X.X →ₗ[R] X.X := fun i j => Algebra.lsmul R R X.X (s ^ i) ∘ₗ Algebra.lsmul R R X.X (t ^ j)
  have hrel : ∀ i j, i + j = 2 → Dehom.rel X s t ≤ (Dehom.rel X s t).comap (m i j) := fun i j hij => by
    refine Dehom.rel_le (fun x => ?_) fun p n x hx => ?_
    · rw [Submodule.mem_comap, map_sub]
      have : m i j (s • t • x) = s • t • m i j x := by
        change s ^ i • t ^ j • s • t • x = s • t • s ^ i • t ^ j • x
        rw [← smul_comm s (t ^ j), smul_smul (s ^ i), smul_smul (t ^ j), ← smul_comm (s ^ i) t, smul_smul s, smul_smul t,
          ← pow_succ, ← pow_succ', ← pow_succ, ← pow_succ']
      rw [this]; exact Dehom.sub_mem_rel _
    · have := X.left_mem (hS.pow_mem i) (X.right_mem (hT.pow_mem j) hx)
      rw [show (i : ℤ) + (j + (2 * n + 1)) = 2 * (n + 1) + 1 by omega] at this
      exact Dehom.odd_mem_rel this
  let Y := dehom (𝒜 := 𝒜) (ℬ := ℬ) X hS hT
  let δ := dcls 𝒜 ℬ (X := X) hS hT
  have hop : ∀ i j (hij : i + j = 2), ∃ ρ : Y.X →ₗ[R] Y.X, IsOp Y ρ 0 ∧ ∀ x, ρ (δ x) = δ (s ^ i • t ^ j • x) :=
    fun i j hij => by
      let ρ : Y.X →ₗ[R] Y.X := Dehom.onCls (m i j) (hrel i j hij)
      have hρ : ∀ x, ρ (δ x) = δ (s ^ i • t ^ j • x) := fun x => rfl
      refine ⟨ρ, ⟨⟨fun a z => ?_, fun a z => ?_⟩, fun p g z hz => ?_, fun z => ?_⟩, hρ⟩
      · obtain ⟨x, rfl⟩ := dcls_surjective hS hT z
        obtain ⟨u, rfl⟩ := hS.surjective a
        refine Dehom.hom_induction hS (p := fun u => ρ (πS u • δ x) = πS u • ρ (δ x)) (by simp only [map_zero, zero_smul])
          (fun a b ha hb => by simp only [map_add, add_smul, ha, hb]) (fun n u hu => ?_) u
        beta_reduce
        rw [h.left n u hu, hρ, hρ, h.left n u hu, ← smul_comm u (t ^ j), smul_smul, hS.pow_central, mul_smul,
          smul_smul (t ^ j), ← pow_add, ← smul_comm (s ^ i) (t ^ n), smul_smul (t ^ n), ← pow_add, add_comm j n]
      · obtain ⟨x, rfl⟩ := dcls_surjective hS hT z
        obtain ⟨u, rfl⟩ := hT.surjective a
        refine Dehom.hom_induction hT (p := fun u => ρ (πT u • δ x) = πT u • ρ (δ x)) (by simp only [map_zero, zero_smul])
          (fun a b ha hb => by simp only [map_add, add_smul, ha, hb]) (fun n u hu => ?_) u
        beta_reduce
        rw [h.right n u hu, hρ, hρ, h.right n u hu, smul_smul (t ^ j), hT.pow_central, mul_smul, smul_comm (s ^ i) u,
          ← smul_comm (s ^ n) (t ^ j), smul_smul (s ^ i), smul_smul (s ^ n), ← pow_add, ← pow_add, add_comm i n]
      · rw [add_zero, add_zero]
        obtain ⟨N, hN⟩ := h.rep p z hz
        obtain ⟨x, hx, rfl⟩ := hN N le_rfl
        rw [hρ]
        exact h.mem _ _ _ (X.left_mem (hS.pow_mem i) (X.right_mem (hT.pow_mem j) hx))
      · obtain ⟨x, rfl⟩ := dcls_surjective hS hT z
        rw [hρ, h.d, h.d, hρ, X.d_left, X.d_right]
  obtain ⟨ρ, h1, h2⟩ := hop 2 0 rfl
  obtain ⟨σ, h3, h4⟩ := hop 0 2 rfl
  have h5 : ∀ x, δ (s ^ 2 • t ^ 2 • x) = δ x := fun x => by
    have := h.st_pow 0 0 2 x
    simpa using this
  refine ⟨ρ, σ, h1, h3, fun n x => ?_, LinearMap.ext fun z => ?_, LinearMap.ext fun z => ?_⟩
  · refine LinearMap.congr_fun (hom_ext X.internal (f := ρ ∘ₗ IsDehom.kap s t δ (2 * n))
      (g := IsDehom.kap s t δ (2 * (n + 1))) fun i x hx => ?_) x
    rw [LinearMap.comp_apply, h.kap_eq hx (a := (2 * n - i.2).toNat) (b := (i.2 - 2 * n).toNat) (by omega), h2,
      h.kap_eq hx (a := 2 + (2 * n - i.2).toNat) (b := (i.2 - 2 * n).toNat) (by push_cast; omega), pow_zero, one_smul,
      smul_smul, ← pow_add]
  · obtain ⟨x, rfl⟩ := dcls_surjective hS hT z
    change ρ (σ (δ x)) = δ x
    rw [h4, h2, pow_zero, pow_zero, one_smul, one_smul, h5]
  · obtain ⟨x, rfl⟩ := dcls_surjective hS hT z
    change σ (ρ (δ x)) = δ x
    rw [h2, h4, pow_zero, pow_zero, one_smul, one_smul, ← smul_comm, h5]

end MathlibExt.DGBimodule
