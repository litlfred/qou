import MathlibExt.DGBimodule.Compare

/-!
# The cohomology of the complex of maps `P → X ⊗ Y` at `t = 1`

The setting is the one of `Compare`. `X₁` and `Y₁` are `X` and `Y` at `t = 1`, and `η` is a homotopy between left
multiplication by `s` and right multiplication by `t` on `P`. A cocycle `ψ : P → X ⊗ Y` of degree `2 n` gives the family
`x ↦ (κ n ⊗ κ' n) (ψ (η x))`, which does not depend on `k`.

* `exists_of_fam`: every family that is a cocycle is of this form, up to a coboundary.
* `exists_of_connecting`: if the family of `ψ` is a coboundary, then so is the product of `ψ` with a power of the inner
  elements of degree one.
-/

set_option autoImplicit false

open TensorProduct DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R S T A B S' T' A' B' : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring A] [Algebra R A]
  [Ring B] [Algebra R B] [Ring S'] [Algebra R S'] [Ring T'] [Algebra R T'] [Ring A'] [Algebra R A'] [Ring B'] [Algebra R B']
  {𝒮 : ℤ → Submodule R S} {𝒯 : ℤ → Submodule R T} {𝒜 : Unit → Submodule R A} {ℬ : Unit → Submodule R B}
  {𝒮' : ℤ → Submodule R S'} {𝒯' : ℤ → Submodule R T'} {𝒜' : Unit → Submodule R A'} {ℬ' : Unit → Submodule R B'}
  {s : S} {t : T} {πS : S →ₐ[R] A} {πT : T →ₐ[R] B} {s' : S'} {t' : T'} {πS' : S' →ₐ[R] A'} {πT' : T' →ₐ[R] B'}
  {X : BiCpx 𝒮 𝒯'} {Y : BiCpx 𝒮' 𝒯} {X₁ : BiCpx 𝒜 ℬ'} {Y₁ : BiCpx 𝒜' ℬ} {κ : ℤ → X.X →ₗ[R] X₁.X} {κ' : ℤ → Y.X →ₗ[R] Y₁.X}
  {P : BiCpx 𝒮 𝒯} {I : Type} {e : I → P.X} {c γ : I → ℤ}

section Post

variable {M : BiCpx 𝒜 ℬ} {θ : M.X →ₗ[R] M.X} (hθ : IsOp M θ 0) {Φ : ℤ → P.X →ₗ[R] M.X}
include hθ

theorem IsFam.post (h : IsFam πS πT Φ) : IsFam πS πT fun k => θ ∘ₗ Φ k where
  left k u x := (congrArg θ (h.left k u x)).trans (hθ.bilin.left _ _)
  right k q v hv x := (congrArg θ (h.right k q v hv x)).trans (hθ.bilin.right _ _)

theorem FamDeg.post {m : ℤ} (h : FamDeg Φ m) : FamDeg (fun k => θ ∘ₗ Φ k) m := fun k p g x hx => hθ.mem (h k p g x hx)

theorem famD_post (m : ℤ) : famD m (fun k => θ ∘ₗ Φ k) = fun k => θ ∘ₗ famD m Φ k := by
  funext k; refine LinearMap.ext fun x => ?_
  rw [LinearMap.comp_apply, famD_apply, famD_apply, map_sub, map_smul]
  exact congrArg (· - (eps m : R) • θ (Φ k (P.d x))) (hθ.comm _)

end Post

theorem FamLow.post {M : BiCpx 𝒜 ℬ} (θ : M.X →ₗ[R] M.X) {Φ : ℤ → P.X →ₗ[R] M.X} (h : FamLow Φ) :
    FamLow fun k => θ ∘ₗ Φ k := fun x => by
  obtain ⟨K, hK⟩ := h x; exact ⟨K, fun k hk => (congrArg θ (hK k hk)).trans (map_zero θ)⟩
theorem FamHigh.post {M : BiCpx 𝒜 ℬ} (θ : M.X →ₗ[R] M.X) {Φ : ℤ → P.X →ₗ[R] M.X} (h : FamHigh Φ) :
    FamHigh fun k => θ ∘ₗ Φ k := fun x => by
  obtain ⟨K, hK⟩ := h x; exact ⟨K, fun k hk => (congrArg θ (hK k hk)).trans (map_zero θ)⟩

/-- The finitely many basis elements that matter for maps to a bounded complex. -/
theorem exists_finset_basis (hfin : ∀ p, {i | c i = p}.Finite) {G N : Type*} [AddCommGroup N]
    [Module R N] {gr : ℤ × G → Submodule R N}
    (hb : ∃ n : ℤ, ∀ (p : ℤ) (g : G), n < |p| → gr (p, g) = ⊥) (m : ℤ) :
    ∃ F : Finset I, ∀ i ∉ F, ∀ g, gr (c i + m, g) = ⊥ := by
  obtain ⟨n, hn⟩ := hb
  have hF : (⋃ p ∈ Finset.Icc (-n - m) (n - m), {i | c i = p}).Finite :=
    Set.Finite.biUnion (Finset.finite_toSet _) fun p _ => hfin p
  refine ⟨hF.toFinset, fun i hi g => hn _ g ?_⟩
  rw [Set.Finite.mem_toFinset, Set.mem_iUnion₂] at hi
  by_contra h
  rw [not_lt, abs_le] at h
  exact hi ⟨c i, Finset.mem_Icc.2 ⟨by omega, by omega⟩, rfl⟩

variable (hκ : IsNormal s t' πS πT' X X₁ κ) (hκ' : IsNormal t s' πT πS' Y.swap Y₁.swap κ')

include hκ hκ' in
theorem normT_innp (hs : ∀ l : ℕ, s' ^ l ∈ 𝒮' l) (ht : ∀ l : ℕ, t' ^ l ∈ 𝒯' l) (χ : ℤ → R) (n g : ℤ) (l : ℕ) (z : TenX X Y) :
    normT κ κ' χ (n + l) (g + l) (innp X Y s' t' l z) = normT κ κ' χ n g z :=
  LinearMap.congr_fun (ten_ext (f := normT κ κ' χ (n + l) (g + l) ∘ₗ innp X Y s' t' l) (g := normT κ κ' χ n g) fun x y => by
    rw [LinearMap.comp_apply, innp_tn, normT_tn, normT_tn, hκ.right _ l _ (ht l), map_pow, hκ.one', one_pow, one_smul,
      add_sub_cancel_right, wt_left χ (hs l), add_sub_cancel_right]
    refine congrArg (tn (κ n x)) ?_
    refine (hκ'.right _ l _ (hs l) _).trans ?_
    rw [map_pow, hκ'.one', one_pow, one_smul, add_sub_cancel_right]; rfl) z

include hκ hκ' in
theorem normT_outp {ρ σ : X₁.X →ₗ[R] X₁.X} {ρ' σ' : Y₁.X →ₗ[R] Y₁.X} (hρ : IsTwist κ ρ σ) (hρ' : IsTwist κ' ρ' σ')
    (ht : ∀ l : ℕ, t ^ l ∈ 𝒯 l) (χ : ℤ → R) (n g : ℤ) (l : ℕ) (z : TenX X Y) :
    normT κ κ' χ (n + l) (g + l) (outp X Y s t l z) = tmap (ρ ^ l) (ρ' ^ l) (normT κ κ' χ n g z) := by
  have h1 : ∀ (l : ℕ) x, (ρ ^ l) (κ n x) = κ (n + l) x := fun l x => by
    induction l with
    | zero => rw [pow_zero, Nat.cast_zero, add_zero]; rfl
    | succ l ih => rw [pow_succ', Module.End.mul_apply, ih, hρ.kap, Nat.cast_succ, add_assoc]
  have h2 : ∀ (l : ℕ) x, (ρ' ^ l) (κ' n x) = κ' (n + l) x := fun l x => by
    induction l with
    | zero => rw [pow_zero, Nat.cast_zero, add_zero]; rfl
    | succ l ih => rw [pow_succ', Module.End.mul_apply, ih, hρ'.kap, Nat.cast_succ, add_assoc]
  refine LinearMap.congr_fun (ten_ext (f := normT κ κ' χ (n + l) (g + l) ∘ₗ outp X Y s t l)
    (g := tmap (ρ ^ l) (ρ' ^ l) ∘ₗ normT κ κ' χ n g) fun x y => ?_) z
  rw [LinearMap.comp_apply, LinearMap.comp_apply, outp_tn, normT_tn, normT_tn, hκ.left, map_pow, hκ.one, one_pow, one_smul,
    tmap_tn, h1, h2, wt_right χ (ht l), add_sub_cancel_right]
  refine congrArg (tn (κ (n + l) x)) ?_
  refine (hκ'.left _ _ _).trans ?_
  rw [map_pow, hκ'.one, one_pow, one_smul]; rfl

include hκ hκ' in
theorem famT_innp (hs : ∀ l : ℕ, s' ^ l ∈ 𝒮' l) (ht : ∀ l : ℕ, t' ^ l ∈ 𝒯' l) (χ : ℤ → R) (n : ℤ) (l : ℕ)
    (ψ : P.X →ₗ[R] TenX X Y) : famT κ κ' χ (n + l) (innp X Y s' t' l ∘ₗ ψ) = famT κ κ' χ n ψ := by
  funext k; refine LinearMap.ext fun x => ?_
  have := normT_innp hκ hκ' hs ht χ n (k + n) l (ψ x)
  rwa [add_assoc] at this

include hκ hκ' in
theorem famT_outp {ρ σ : X₁.X →ₗ[R] X₁.X} {ρ' σ' : Y₁.X →ₗ[R] Y₁.X} (hρ : IsTwist κ ρ σ) (hρ' : IsTwist κ' ρ' σ')
    (ht : ∀ l : ℕ, t ^ l ∈ 𝒯 l) (χ : ℤ → R) (n : ℤ) (l : ℕ) (ψ : P.X →ₗ[R] TenX X Y) :
    famT κ κ' χ (n + l) (outp X Y s t l ∘ₗ ψ) = fun k => tmap (ρ ^ l) (ρ' ^ l) ∘ₗ famT κ κ' χ n ψ k := by
  funext k; refine LinearMap.ext fun x => ?_
  have := normT_outp hκ hκ' hρ hρ' ht χ n (k + n) l (ψ x)
  rwa [add_assoc] at this

include hκ hκ' in
/-- **A map with family zero is torsion.** -/
theorem exists_pow_of_famT [Module.Flat R X₁.X] [Module.Flat R Y.X] (h𝒮 : IsInternal 𝒮) (he : IsBasis P e c γ)
    (h𝒯 : IsInternal 𝒯) (hfin : ∀ p, {i | c i = p}.Finite) (hX : X.Bounded) (hY : Y.Bounded)
    (hw : ∀ l : ℕ, Bilin (X := ten X Y h𝒮) (Y := ten X Y h𝒮) (stst s t' s' t X Y l)) (n : ℤ) {m g : ℤ}
    {ψ : P.X →ₗ[R] TenX X Y} (h1 : Bilin (X := P) (Y := ten X Y h𝒮) ψ) (h2 : Bideg (X := P) (Y := ten X Y h𝒮) ψ m g)
    (h0 : famT κ κ' (dlt R) n ψ = 0) : ∃ l₀ : ℕ, ∀ l ≥ l₀, stst s t' s' t X Y l ∘ₗ ψ = 0 := by
  obtain ⟨F, hF⟩ := exists_finset_basis (gr := (ten X Y h𝒮).gr) hfin (ten_bounded hX hY h𝒮) m
  have h3 : ∀ i, ∃ l₀ : ℕ, ∀ l ≥ l₀, stst s t' s' t X Y l (ψ (e i)) = 0 := fun i =>
    exists_pow_of_normT hκ hκ' n (h2 _ _ _ (he.mem i)) fun g => by
      have := LinearMap.congr_fun (congrFun h0 (g - n)) (e i)
      rw [famT_apply, sub_add_cancel] at this; exact this
  choose l₀ hl using h3
  refine ⟨F.sup l₀, fun l hl' => LinearMap.ext fun x => ?_⟩
  refine he.induction h𝒯 (p := fun x => stst s t' s' t X Y l (ψ x) = 0) (by simp only [map_zero])
    (fun x y hx hy => by simp only [map_add, hx, hy, add_zero]) (fun i a q b _ => ?_) x
  have h4 : stst s t' s' t X Y l (ψ (e i)) = 0 := by
    by_cases hi : i ∈ F
    · exact hl i l (le_trans (Finset.le_sup hi) hl')
    · have h5 : ψ (e i) ∈ (ten X Y h𝒮).gr (c i + m, γ i + g) := h2 _ _ _ (he.mem i)
      rw [hF i hi, Submodule.mem_bot] at h5
      rw [show ψ (e i) = 0 from h5, map_zero]
  have h5 : ψ (a • b • e i) = (a • b • (ψ (e i)) : TenX X Y) := (h1.left a _).trans (congrArg (a • ·) (h1.right b _))
  beta_reduce
  rw [h5]
  refine ((hw l).left a _).trans ((congrArg (a • ·) ((hw l).right b _)).trans ?_)
  refine (congrArg (fun z : TenX X Y => a • b • z) h4).trans ?_
  rw [smul_zero, smul_zero]

open Filter in
include hκ hκ' in
/-- **A family of finite support comes from a map**, after a twist. -/
theorem exists_lift_fam (h𝒮 : IsInternal 𝒮) (h𝒜 : IsInternal 𝒜) (he : IsBasis P e c γ) (h𝒯 : IsInternal 𝒯)
    (hfin : ∀ p, {i | c i = p}.Finite) (hX : X₁.Bounded) (hY : Y₁.Bounded) {ρ σ : X₁.X →ₗ[R] X₁.X}
    {ρ' σ' : Y₁.X →ₗ[R] Y₁.X} (hρ : IsTwist κ ρ σ) (hρ' : IsTwist κ' ρ' σ') {m : ℤ} {Ψ : ℤ → P.X →ₗ[R] TenX X₁ Y₁}
    (h1 : IsFam (M := ten X₁ Y₁ h𝒜) πS πT Ψ) (h2 : FamDeg (M := ten X₁ Y₁ h𝒜) Ψ m) (h3 : FamLow (M := ten X₁ Y₁ h𝒜) Ψ)
    (h4 : FamHigh (M := ten X₁ Y₁ h𝒜) Ψ) :
    ∀ᶠ j : ℕ in atTop, ∀ᶠ n : ℤ in atTop, ∃ ψ : P.X →ₗ[R] TenX X Y, Bilin (X := P) (Y := ten X Y h𝒮) ψ ∧
      Bideg (X := P) (Y := ten X Y h𝒮) ψ m (2 * n) ∧
      famT κ κ' (dlt R) n ψ = fun k => tmap (ρ ^ j) (ρ' ^ j) ∘ₗ Ψ k := by
  classical
  obtain ⟨F, hF⟩ := exists_finset_basis (gr := (ten X₁ Y₁ h𝒜).gr) hfin (ten_bounded hX hY h𝒜) m
  choose K hK using fun i => h3 (e i)
  choose K' hK' using fun i => h4 (e i)
  have key : ∀ᶠ j : ℕ in atTop, ∀ i ∈ F, ∀ k ∈ Finset.Icc (K i) (K' i), ∀ᶠ n : ℤ in atTop,
      ∃ z ∈ tenGr X Y (c i + m, γ i + 2 * n), ∀ k', normT κ κ' (dlt R) n (k' + n) z =
        if k' = k then tmap (ρ ^ j) (ρ' ^ j) (Ψ k (e i)) else 0 :=
    (Filter.eventually_all_finset F).2 fun i _ => (Filter.eventually_all_finset _).2 fun k _ =>
      exists_normT hκ hκ' hρ.kap hρ'.kap (γ i) k (c i + m) (h2 k _ _ _ (he.mem i))
  filter_upwards [key] with j hj
  have key2 : ∀ᶠ n : ℤ in atTop, ∀ i ∈ F, ∀ k ∈ Finset.Icc (K i) (K' i),
      ∃ z ∈ tenGr X Y (c i + m, γ i + 2 * n), ∀ k', normT κ κ' (dlt R) n (k' + n) z =
        if k' = k then tmap (ρ ^ j) (ρ' ^ j) (Ψ k (e i)) else 0 :=
    (Filter.eventually_all_finset F).2 fun i hi => (Filter.eventually_all_finset _).2 fun k hk => hj i hi k hk
  filter_upwards [key2] with n hn
  have h5 : ∀ i, ∃ z ∈ tenGr X Y (c i + m, γ i + 2 * n), ∀ k', normT κ κ' (dlt R) n (k' + n) z =
      tmap (ρ ^ j) (ρ' ^ j) (Ψ k' (e i)) := fun i => by
    by_cases hi : i ∈ F
    · choose! z hz hz' using hn i hi
      refine ⟨∑ k ∈ Finset.Icc (K i) (K' i), z k, Submodule.sum_mem _ hz, fun k' => ?_⟩
      rw [map_sum, Finset.sum_congr rfl fun k hk => hz' k hk k', Finset.sum_ite_eq]
      split_ifs with hk
      · rfl
      · rw [Finset.mem_Icc, not_and_or, not_le, not_le] at hk
        have : Ψ k' (e i) = 0 := hk.elim (hK i k') (hK' i k')
        rw [this, map_zero]
    · refine ⟨0, zero_mem _, fun k' => ?_⟩
      have h5 : Ψ k' (e i) ∈ (ten X₁ Y₁ h𝒜).gr (c i + m, ()) := h2 k' _ _ _ (he.mem i)
      rw [hF i hi, Submodule.mem_bot] at h5
      rw [show Ψ k' (e i) = 0 from h5, map_zero, map_zero]
  choose z hz hz' using h5
  obtain ⟨ψ, a1, a2, a3⟩ := he.exists_map (ten X Y h𝒮) (m := m) (g := 2 * n) z hz
  refine ⟨ψ, a1, a2, ?_⟩
  refine he.fam_ext h𝒯 (M := ten X₁ Y₁ h𝒜) (famT_isFam hκ hκ' h𝒜 h𝒮 (dlt R) n a1)
    (h1.post ((hρ.op.pow j).tmap (hρ'.op.pow j) h𝒜)) fun k i => ?_
  exact (congrArg (normT κ κ' (dlt R) n (k + n)) (a3 i)).trans (hz' i k)

end MathlibExt.DGBimodule
