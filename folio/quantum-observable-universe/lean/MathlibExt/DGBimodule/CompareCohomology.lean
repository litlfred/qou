import MathlibExt.DGBimodule.CompareLift

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The two comparison theorems

The setting is the one of `Compare` and `CompareLift`.

* `CompareData.exists_of_fam`: every cocycle among the families is, up to a coboundary, the family
  `x ↦ (κ n ⊗ κ' n) (ψ (η x))` of a cocycle `ψ : P → X ⊗ Y`.
* `CompareData.exists_pow_coboundary`: if the family of a cocycle `ψ` is a coboundary, then the product of `ψ` with a power
  of the inner elements of degree one is a coboundary.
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

/-- The data and hypotheses of the comparison. -/
structure CompareData (hS : IsPointOne 𝒮 s πS) (hT : IsPointOne 𝒯 t πT) (hS' : IsPointOne 𝒮' s' πS')
    (hT' : IsPointOne 𝒯' t' πT') (h𝒜 : IsInternal 𝒜) (κ : ℤ → X.X →ₗ[R] X₁.X) (κ' : ℤ → Y.X →ₗ[R] Y₁.X)
    (e : I → P.X) (c γ : I → ℤ) (ρ σ : X₁.X →ₗ[R] X₁.X) (ρ' σ' : Y₁.X →ₗ[R] Y₁.X) (η : P.X →ₗ[R] P.X) : Prop where
  left : IsNormal s t' πS πT' X X₁ κ
  right : IsNormal t s' πT πS' Y.swap Y₁.swap κ'
  flat : Module.Flat R X₁.X
  flat' : Module.Flat R Y.X
  basis : IsBasis P e c γ
  finite : ∀ p, {i | c i = p}.Finite
  bX : X.Bounded
  bY : Y.Bounded
  bX₁ : X₁.Bounded
  bY₁ : Y₁.Bounded
  twist : IsTwist κ ρ σ
  twist' : IsTwist κ' ρ' σ'
  h𝒜 : ∀ a, a ∈ 𝒜 ()
  hℬ : ∀ b, b ∈ ℬ ()
  bilin : Bilin (X := P) (Y := P) η
  deg : Bideg (X := P) (Y := P) η (-1) 1
  homotopy : ∀ x, diff P s t x = P.d (η x) + η (P.d x)
  same : ∀ (m g : ℤ) (ψ : P.X →ₗ[R] TenX X Y), Bilin (X := P) (Y := ten X Y hS.graded.internal) ψ →
    Bideg (X := P) (Y := ten X Y hS.graded.internal) ψ m g → mapD m ψ = 0 →
      ∃ χ : P.X →ₗ[R] TenX X Y, Bilin (X := P) (Y := ten X Y hS.graded.internal) χ ∧
        Bideg (X := P) (Y := ten X Y hS.graded.internal) χ (m - 1) (g + 2) ∧
        outp X Y s t 1 ∘ₗ ψ - innp X Y s' t' 1 ∘ₗ ψ = mapD (m - 1) χ

namespace CompareData

variable {hS : IsPointOne 𝒮 s πS} {hT : IsPointOne 𝒯 t πT} {hS' : IsPointOne 𝒮' s' πS'} {hT' : IsPointOne 𝒯' t' πT'}
  {h𝒜 : IsInternal 𝒜} {ρ σ : X₁.X →ₗ[R] X₁.X} {ρ' σ' : Y₁.X →ₗ[R] Y₁.X} {η : P.X →ₗ[R] P.X}
  (H : CompareData hS hT hS' hT' h𝒜 κ κ' e c γ ρ σ ρ' σ' η)

variable (X Y) in
omit H in
theorem opO (hS : IsPointOne 𝒮 s πS) (hT : IsPointOne 𝒯 t πT) (l : ℕ) :
    IsOp (ten X Y hS.graded.internal) (outp X Y s t l) (2 * (l : ℤ)) :=
  isOp_outp _ hS.central hT.central l (hS.pow_mem l) (hT.pow_mem l)

variable (X Y) in
omit H in
theorem opI (hS : IsPointOne 𝒮 s πS) (hS' : IsPointOne 𝒮' s' πS') (hT' : IsPointOne 𝒯' t' πT') (l : ℕ) :
    IsOp (ten X Y hS.graded.internal) (innp X Y s' t' l) (2 * (l : ℤ)) :=
  isOp_innp _ hT'.graded.internal l (hS'.pow_mem l) (hT'.pow_mem l)

include H

/-- The inner and outer actions agree on cocycles up to coboundaries, for all powers. -/
theorem same_pow {m g : ℤ} {ψ : P.X →ₗ[R] TenX X Y} (h1 : Bilin (X := P) (Y := ten X Y hS.graded.internal) ψ)
    (h2 : Bideg (X := P) (Y := ten X Y hS.graded.internal) ψ m g) (h3 : mapD m ψ = 0) (l : ℕ) :
    ∃ χ : P.X →ₗ[R] TenX X Y, Bilin (X := P) (Y := ten X Y hS.graded.internal) χ ∧
      Bideg (X := P) (Y := ten X Y hS.graded.internal) χ (m - 1) (g + 2 * l) ∧
        outp X Y s t l ∘ₗ ψ - innp X Y s' t' l ∘ₗ ψ = mapD (m - 1) χ := by
  induction l with
  | zero =>
    refine ⟨0, Bilin.zero, Bideg.zero _ _, LinearMap.ext fun x => ?_⟩
    have a : outp X Y s t 0 = LinearMap.id := ten_ext fun x y => by
      rw [outp_tn, pow_zero, pow_zero, one_smul, one_smul]; rfl
    have b : innp X Y s' t' 0 = LinearMap.id := ten_ext fun x y => by
      rw [innp_tn, pow_zero, pow_zero, one_smul, one_smul]; rfl
    rw [a, b, sub_self, mapD_apply, LinearMap.zero_apply, LinearMap.zero_apply, map_zero, smul_zero, sub_zero]
  | succ l ih =>
    obtain ⟨χ, a1, a2, a3⟩ := ih
    have o1 := opO X Y hS hT 1
    have i := opI X Y hS hS' hT' l
    obtain ⟨χ', b1, b2, b3⟩ := H.same m (g + 2 * l) (innp X Y s' t' l ∘ₗ ψ) (i.bilin.comp h1)
      (i.deg.comp h2 (add_zero _) rfl) (by rw [mapD_comp i, h3, LinearMap.comp_zero])
    refine ⟨outp X Y s t 1 ∘ₗ χ + χ', (o1.bilin.comp a1).add b1, ?_, ?_⟩
    · refine Bideg.add (o1.deg.comp a2 (add_zero _) (by push_cast; ring)) ?_
      have e : g + 2 * ((l + 1 : ℕ) : ℤ) = g + 2 * l + 2 := by push_cast; ring
      rw [e]; exact b2
    · rw [mapD_add, mapD_comp o1, ← a3, ← b3]
      refine LinearMap.ext fun x => ?_
      change outp X Y s t (l + 1) (ψ x) - innp X Y s' t' (l + 1) (ψ x) =
        outp X Y s t 1 (outp X Y s t l (ψ x) - innp X Y s' t' l (ψ x)) +
          (outp X Y s t 1 (innp X Y s' t' l (ψ x)) - innp X Y s' t' 1 (innp X Y s' t' l (ψ x)))
      rw [map_sub, outp_outp, innp_innp, add_comm 1 l]; abel

/-- The square of the twist and its inverse, on the tensor product. -/
theorem opW (j : ℕ) : IsOp (ten X₁ Y₁ h𝒜) (tmap (ρ ^ j) (ρ' ^ j)) 0 := (H.twist.op.pow j).tmap (H.twist'.op.pow j) h𝒜
theorem opW' (j : ℕ) : IsOp (ten X₁ Y₁ h𝒜) (tmap (σ ^ j) (σ' ^ j)) 0 := (H.twist.op'.pow j).tmap (H.twist'.op'.pow j) h𝒜

theorem W_inv (j : ℕ) (z : TenX X₁ Y₁) : tmap (σ ^ j) (σ' ^ j) (tmap (ρ ^ j) (ρ' ^ j) z) = z := by
  have a : ∀ x, (σ ^ j) ((ρ ^ j) x) = x := fun x => by
    have : σ ^ j * ρ ^ j = 1 := by
      rw [← (show Commute σ ρ from H.twist.inv'.trans H.twist.inv.symm).mul_pow, H.twist.inv', one_pow]
    exact LinearMap.congr_fun this x
  have b : ∀ x, (σ' ^ j) ((ρ' ^ j) x) = x := fun x => by
    have : σ' ^ j * ρ' ^ j = 1 := by
      rw [← (show Commute σ' ρ' from H.twist'.inv'.trans H.twist'.inv.symm).mul_pow, H.twist'.inv', one_pow]
    exact LinearMap.congr_fun this x
  exact LinearMap.congr_fun (ten_ext (f := tmap (σ ^ j) (σ' ^ j) ∘ₗ tmap (ρ ^ j) (ρ' ^ j)) (g := LinearMap.id) fun x y => by
    rw [LinearMap.comp_apply, tmap_tn, tmap_tn, a, b]; rfl) z

omit H in
theorem W_add (a b : ℕ) (z : TenX X₁ Y₁) :
    tmap (ρ ^ a) (ρ' ^ a) (tmap (ρ ^ b) (ρ' ^ b) z) = tmap (ρ ^ (a + b)) (ρ' ^ (a + b)) z :=
  LinearMap.congr_fun (ten_ext (f := tmap (ρ ^ a) (ρ' ^ a) ∘ₗ tmap (ρ ^ b) (ρ' ^ b)) (g := tmap (ρ ^ (a + b)) (ρ' ^ (a + b)))
    fun x y => by rw [LinearMap.comp_apply, tmap_tn, tmap_tn, tmap_tn, pow_add, pow_add]; rfl) z

theorem famO (χ : ℤ → R) (n : ℤ) (l : ℕ) (ψ : P.X →ₗ[R] TenX X Y) :
    famT κ κ' χ (n + l) (outp X Y s t l ∘ₗ ψ) = fun k => tmap (ρ ^ l) (ρ' ^ l) ∘ₗ famT κ κ' χ n ψ k :=
  famT_outp H.left H.right H.twist H.twist' hT.pow_mem χ n l ψ
theorem famI (χ : ℤ → R) (n : ℤ) (l : ℕ) (ψ : P.X →ₗ[R] TenX X Y) :
    famT κ κ' χ (n + l) (innp X Y s' t' l ∘ₗ ψ) = famT κ κ' χ n ψ :=
  famT_innp H.left H.right hS'.pow_mem hT'.pow_mem χ n l ψ

/-- A map whose family is zero is killed by a power of the inner and the outer elements. -/
theorem kernel (n : ℤ) {m g : ℤ} {ψ : P.X →ₗ[R] TenX X Y} (h1 : Bilin (X := P) (Y := ten X Y hS.graded.internal) ψ)
    (h2 : Bideg (X := P) (Y := ten X Y hS.graded.internal) ψ m g) (h0 : famT κ κ' (dlt R) n ψ = 0) :
    ∃ l : ℕ, outp X Y s t l ∘ₗ innp X Y s' t' l ∘ₗ ψ = 0 := by
  haveI := H.flat; haveI := H.flat'
  have e : ∀ l, stst s t' s' t X Y l = outp X Y s t l ∘ₗ innp X Y s' t' l := fun l => LinearMap.ext fun z => stst_eq l z
  obtain ⟨l, hl⟩ := exists_pow_of_famT H.left H.right hS.graded.internal H.basis hT.graded.internal H.finite H.bX H.bY
    (fun l => by rw [e]; exact (opO X Y hS hT l).bilin.comp (opI X Y hS hS' hT' l).bilin) n h1 h2 h0
  exact ⟨l, by have := hl l le_rfl; rwa [e, LinearMap.comp_assoc] at this⟩

theorem lift {m : ℤ} {Ψ : ℤ → P.X →ₗ[R] (ten X₁ Y₁ h𝒜).X}
    (h1 : IsFam (M := ten X₁ Y₁ h𝒜) πS πT Ψ) (h2 : FamDeg (M := ten X₁ Y₁ h𝒜) Ψ m) (h3 : FamLow (M := ten X₁ Y₁ h𝒜) Ψ)
    (h4 : FamHigh (M := ten X₁ Y₁ h𝒜) Ψ) :
    ∃ (j : ℕ) (N : ℤ), ∀ n ≥ N, ∃ ψ : P.X →ₗ[R] TenX X Y, Bilin (X := P) (Y := ten X Y hS.graded.internal) ψ ∧
      Bideg (X := P) (Y := ten X Y hS.graded.internal) ψ m (2 * n) ∧
      famT κ κ' (dlt R) n ψ = fun k => tmap (ρ ^ j) (ρ' ^ j) ∘ₗ Ψ k := by
  obtain ⟨j, hj⟩ := (exists_lift_fam H.left H.right hS.graded.internal h𝒜 H.basis hT.graded.internal H.finite H.bX₁ H.bY₁
    H.twist H.twist' h1 h2 h3 h4)
  obtain ⟨N, hN⟩ := hj j le_rfl
  exact ⟨j, N, hN⟩

/-- A cocycle of finite support comes from a cocycle, up to a coboundary of finite support. -/
theorem exists_cocycle {m m' : ℤ} (hm : m' = m + 1) {Ψ : ℤ → P.X →ₗ[R] (ten X₁ Y₁ h𝒜).X}
    (h1 : IsFam (M := ten X₁ Y₁ h𝒜) πS πT Ψ) (h2 : FamDeg (M := ten X₁ Y₁ h𝒜) Ψ m') (h3 : FamLow (M := ten X₁ Y₁ h𝒜) Ψ)
    (h4 : FamHigh (M := ten X₁ Y₁ h𝒜) Ψ) (h5 : famD (M := ten X₁ Y₁ h𝒜) m' Ψ = 0) :
    ∃ (n : ℤ) (ψ : P.X →ₗ[R] TenX X Y) (ζ : ℤ → P.X →ₗ[R] (ten X₁ Y₁ h𝒜).X),
      Bilin (X := P) (Y := ten X Y hS.graded.internal) ψ ∧
      Bideg (X := P) (Y := ten X Y hS.graded.internal) ψ m' (2 * n) ∧ mapD m' ψ = 0 ∧
      IsFam (M := ten X₁ Y₁ h𝒜) πS πT ζ ∧ FamDeg (M := ten X₁ Y₁ h𝒜) ζ m ∧ FamLow (M := ten X₁ Y₁ h𝒜) ζ ∧
      FamHigh (M := ten X₁ Y₁ h𝒜) ζ ∧ famT κ κ' (dlt R) n ψ = Ψ - famD (M := ten X₁ Y₁ h𝒜) m ζ := by
  obtain ⟨j, n₀, hψ⟩ := H.lift h1 h2 h3 h4
  obtain ⟨ψ₀, a1, a2, a3⟩ := hψ n₀ le_rfl
  have a4 : famT κ κ' (dlt R) n₀ (mapD m' ψ₀) = 0 := by
    rw [famT_mapD H.left H.right h𝒜, a3, famD_post (H.opW j), h5]
    funext k; exact LinearMap.comp_zero _
  have hdeg : ∀ {m : ℤ} {g : ℤ} {ψ : P.X →ₗ[R] TenX X Y}, Bilin (X := P) (Y := ten X Y hS.graded.internal) ψ →
      Bideg (X := P) (Y := ten X Y hS.graded.internal) ψ m g → Bilin (X := P) (Y := ten X Y hS.graded.internal) (mapD m ψ) ∧
        Bideg (X := P) (Y := ten X Y hS.graded.internal) (mapD m ψ) (m + 1) g := fun h h' =>
    ⟨((bilin_d (ten X Y hS.graded.internal)).comp h).sub ((h.comp (bilin_d P)).smul _),
      ((bideg_d (ten X Y hS.graded.internal)).comp h' rfl (add_zero _)).sub
        ((h'.comp (bideg_d P) (add_comm _ _) (zero_add _)).smul _)⟩
  obtain ⟨l, hl⟩ := H.kernel n₀ (hdeg a1 a2).1 (hdeg a1 a2).2 a4
  have oO := opO X Y hS hT l
  have oI := opI X Y hS hS' hT' l
  let ψ := outp X Y s t l ∘ₗ innp X Y s' t' l ∘ₗ ψ₀
  let n := n₀ + l + l
  have b1 : Bilin (X := P) (Y := ten X Y hS.graded.internal) ψ := oO.bilin.comp (oI.bilin.comp a1)
  have b2 : Bideg (X := P) (Y := ten X Y hS.graded.internal) ψ m' (2 * n) :=
    oO.deg.comp (oI.deg.comp a2 (add_zero _) rfl) (add_zero _) (by simp only [n]; ring)
  have b3 : mapD m' ψ = 0 := by rw [mapD_comp oO, mapD_comp oI, hl]
  let r := l + j
  have b4 : famT κ κ' (dlt R) n ψ = fun k => tmap (ρ ^ r) (ρ' ^ r) ∘ₗ Ψ k := by
    change famT κ κ' (dlt R) (n₀ + l + l) (outp X Y s t l ∘ₗ innp X Y s' t' l ∘ₗ ψ₀) = _
    rw [H.famO, H.famI, a3]
    funext k; exact LinearMap.ext fun x => W_add l j _
  obtain ⟨χ, c1, c2, c3⟩ := H.same_pow b1 b2 b3 r
  let F := famT κ κ' (dlt R) (n + r) χ
  have hd0 : ∀ j : ℤ, j ≠ 0 → dlt R j = 0 := fun j hj => if_neg hj
  have c4 : famD (M := ten X₁ Y₁ h𝒜) m F =
      (fun k => tmap (ρ ^ r) (ρ' ^ r) ∘ₗ famT κ κ' (dlt R) n ψ k) - famT κ κ' (dlt R) n ψ := by
    rw [← H.famO, ← H.famI (dlt R) n r ψ, ← famT_sub, c3, show m' - 1 = m by omega]
    exact (famT_mapD H.left H.right h𝒜 _ _ _ _).symm
  let W' := tmap (σ ^ r) (σ' ^ r)
  have hF1 : IsFam (M := ten X₁ Y₁ h𝒜) πS πT F := famT_isFam H.left H.right h𝒜 hS.graded.internal _ _ c1
  have hF2 : FamDeg (M := ten X₁ Y₁ h𝒜) F m := by
    have := famT_deg H.left H.right h𝒜 hS.graded.internal (dlt R) (n + r) c2
    rwa [show m' - 1 = m by omega] at this
  have hF3 : FamLow (M := ten X₁ Y₁ h𝒜) F := famT_low h𝒜 (fun j hj => hd0 j (by omega)) _ _
  have hF4 : FamHigh (M := ten X₁ Y₁ h𝒜) F := famT_high h𝒜 (fun j hj => hd0 j (by omega)) _ _
  let ζ₀ : ℤ → P.X →ₗ[R] TenX X₁ Y₁ := fun k => W' ∘ₗ F k
  let E : ℤ → P.X →ₗ[R] (ten X₁ Y₁ h𝒜).X := famT κ κ' (dlt R) n ψ
  have hζ : famD (M := ten X₁ Y₁ h𝒜) m ζ₀ = E - Ψ := by
    refine (famD_post (H.opW' r) (Φ := F) m).trans ?_
    rw [c4]
    funext k; refine LinearMap.ext fun x => ?_
    change W' (tmap (ρ ^ r) (ρ' ^ r) (famT κ κ' (dlt R) n ψ k x) - famT κ κ' (dlt R) n ψ k x) = E k x - Ψ k x
    rw [map_sub, H.W_inv]
    refine congrArg (E k x - ·) ?_
    rw [b4]; exact H.W_inv r (Ψ k x)
  refine ⟨n, ψ, (-1 : R) • ζ₀, b1, b2, b3, (hF1.post (H.opW' r)).smul _, (FamDeg.post (H.opW' r) hF2).smul _, (hF3.post W').smul _,
    (hF4.post W').smul _, ?_⟩
  rw [famD_smul, hζ, neg_one_smul]
  exact (by abel : E = Ψ - -(E - Ψ))

omit H in
/-- The weights whose families are the two partial sums. -/
theorem dlt_sum : (fun j => (if j ≤ 0 then 1 else 0 : R) - if j + 1 ≤ 0 then 1 else 0) = dlt R ∧
    (fun j => (if j ≤ 0 then 0 else -1 : R) - if j + 1 ≤ 0 then 0 else -1) = dlt R ∧
    ((fun j => (if j ≤ 0 then 1 else 0 : R)) - fun j => if j ≤ 0 then 0 else -1) = fun _ : ℤ => (1 : R) := by
  refine ⟨funext fun j => ?_, funext fun j => ?_, funext fun j => ?_⟩
  · rw [dlt]
    rcases lt_trichotomy j 0 with h | h | h
    · rw [if_pos (by omega), if_pos (by omega), if_neg (by omega), sub_self]
    · rw [if_pos (by omega), if_neg (by omega), if_pos h, sub_zero]
    · rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), sub_zero]
  · rw [dlt]
    rcases lt_trichotomy j 0 with h | h | h
    · rw [if_pos (by omega), if_pos (by omega), if_neg (by omega), sub_self]
    · rw [if_pos (by omega), if_neg (by omega), if_pos h]; ring
    · rw [if_neg (by omega), if_neg (by omega), if_neg (by omega)]; ring
  · change (if j ≤ 0 then 1 else 0 : R) - (if j ≤ 0 then 0 else -1) = 1
    split_ifs <;> ring

/-- **Every cocycle among the families comes from a cocycle `P → X ⊗ Y`**, up to a coboundary. -/
theorem exists_of_fam {m m' m'' : ℤ} (hm : m = m' + 1) (hm'' : m'' = m + 1) {Φ : ℤ → P.X →ₗ[R] (ten X₁ Y₁ h𝒜).X}
    (h1 : IsFam πS πT Φ) (h2 : FamDeg Φ m) (h3 : famD m Φ = 0) :
    ∃ (n : ℤ) (ψ : P.X →ₗ[R] TenX X Y) (Θ : ℤ → P.X →ₗ[R] (ten X₁ Y₁ h𝒜).X),
      Bilin (X := P) (Y := ten X Y hS.graded.internal) ψ ∧
      Bideg (X := P) (Y := ten X Y hS.graded.internal) ψ m'' (2 * n) ∧ mapD m'' ψ = 0 ∧ IsFam πS πT Θ ∧ FamDeg Θ m' ∧
      ∀ k x, Φ k x = famD m' Θ k x - (eps m : R) • (show (ten X₁ Y₁ h𝒜).X from normT κ κ' (fun _ => 1) n (k + n) (ψ (η x))) := by
  obtain ⟨Ψ, ⟨a1, a2, a3, a4, a5⟩, a6⟩ := H.basis.exists_connecting hT.graded H.h𝒜 H.hℬ H.left.one H.right.one hT.mem H.bilin
    H.deg H.homotopy hm hm'' h1 h2 h3
  obtain ⟨n, ψ, ζ, b1, b2, b3, b4, b5, b6, b7, b8⟩ := H.exists_cocycle hm'' a1 a2 a3 a4 a5
  obtain ⟨e1, e2, e3⟩ := dlt_sum (R := R)
  obtain ⟨Θ, c1, c2, c3⟩ := a6 ζ (famT κ κ' (fun j => if j ≤ 0 then 1 else 0) n ψ) (famT κ κ' (fun j => if j ≤ 0 then 0 else -1) n ψ)
    b4 b5 b6 b7 (famT_low h𝒜 (fun j hj => if_neg (by omega)) _ _) (famT_high h𝒜 (fun j hj => if_pos (by omega)) _ _)
    (by rw [famDiff_famT, e1]; exact b8) (by rw [famDiff_famT, e2]; exact b8)
  refine ⟨n, ψ, Θ, b1, b2, b3, c1, c2, fun k x => ?_⟩
  refine (LinearMap.congr_fun (congrFun c3 k) x).trans ?_
  refine congrArg (fun z : (ten X₁ Y₁ h𝒜).X => famD m' Θ k x - (eps m : R) • z) ?_
  rw [← e3, ← normT_sub]; rfl

/-- **If the family of a cocycle `ψ` is a coboundary, then a power of the inner elements makes `ψ` a coboundary.** -/
theorem exists_pow_coboundary {m m' m'' : ℤ} (hm : m = m' + 1) (hm'' : m' = m'' + 1) {n : ℤ} {ψ : P.X →ₗ[R] TenX X Y}
    (h1 : Bilin (X := P) (Y := ten X Y hS.graded.internal) ψ)
    (h2 : Bideg (X := P) (Y := ten X Y hS.graded.internal) ψ m (2 * n)) (h3 : mapD m ψ = 0)
    {Θ : ℤ → P.X →ₗ[R] (ten X₁ Y₁ h𝒜).X} (h4 : IsFam πS πT Θ) (h5 : FamDeg Θ m'')
    (h6 : ∀ k x, (normT κ κ' (fun _ => 1) n (k + n) (ψ (η x)) : TenX X₁ Y₁) = famD m'' Θ k x) :
    ∃ (l : ℕ) (χ : P.X →ₗ[R] TenX X Y), Bilin (X := P) (Y := ten X Y hS.graded.internal) χ ∧
      Bideg (X := P) (Y := ten X Y hS.graded.internal) χ m' (2 * n + 2 * l) ∧ innp X Y s' t' l ∘ₗ ψ = mapD m' χ := by
  obtain ⟨e1, e2, e3⟩ := dlt_sum (R := R)
  let V : ℤ → P.X →ₗ[R] (ten X₁ Y₁ h𝒜).X := famT κ κ' (fun j => if j ≤ 0 then 1 else 0) n ψ
  let W : ℤ → P.X →ₗ[R] (ten X₁ Y₁ h𝒜).X := famT κ κ' (fun j => if j ≤ 0 then 0 else -1) n ψ
  obtain ⟨ζ, a1, a2, a3, a4, a5⟩ := H.basis.exists_of_connecting (V := V) (W := W) hT.graded H.h𝒜 H.hℬ H.left.one H.right.one
    hT.mem H.bilin H.deg H.homotopy hm hm'' h4 h5 (famT_isFam H.left H.right h𝒜 hS.graded.internal _ _ h1)
    (famT_deg H.left H.right h𝒜 hS.graded.internal _ _ h2) (famT_low h𝒜 (fun j hj => if_neg (by omega)) _ _)
    (by
      refine (famT_mapD H.left H.right h𝒜 _ _ _ _).symm.trans ?_
      rw [h3]; funext k; exact LinearMap.comp_zero _)
    (famT_high h𝒜 (fun j hj => if_pos (by omega)) _ _) (by
      funext k; refine LinearMap.ext fun x => ?_
      rw [← h6, ← e3, ← normT_sub]; rfl)
  rw [show famDiff V = famT κ κ' (dlt R) n ψ by rw [← e1]; exact famDiff_famT h𝒜 _ _ _] at a5
  obtain ⟨j, N, hN⟩ := H.lift a1 a2 a3 a4
  let i : ℕ := (|N| + |n|).toNat
  obtain ⟨χ₀, b1, b2, b3⟩ := hN (n + j + i) (by
    have := le_abs_self N; have := neg_abs_le n; have := abs_nonneg N; omega)
  have oOj := opO X Y hS hT j
  have oIi := opI X Y hS hS' hT' i
  let ψ₁ := innp X Y s' t' i ∘ₗ outp X Y s t j ∘ₗ ψ
  have c1 : famT κ κ' (dlt R) (n + j + i) (ψ₁ - mapD m' χ₀) = 0 := by
    rw [famT_sub, H.famI, H.famO, famT_mapD H.left H.right h𝒜, b3]
    refine sub_eq_zero.2 ?_
    refine Eq.trans ?_ (famD_post (H.opW j) (Φ := ζ) m').symm
    rw [a5]
  have c2 : Bilin (X := P) (Y := ten X Y hS.graded.internal) (ψ₁ - mapD m' χ₀) :=
    (oIi.bilin.comp (oOj.bilin.comp h1)).sub
      (((bilin_d (ten X Y hS.graded.internal)).comp b1).sub ((b1.comp (bilin_d P)).smul _))
  have c3 : Bideg (X := P) (Y := ten X Y hS.graded.internal) (ψ₁ - mapD m' χ₀) m (2 * (n + j + i)) :=
    (oIi.deg.comp (oOj.deg.comp h2 (add_zero _) rfl) (add_zero _) (by ring)).sub
      (((bideg_d (ten X Y hS.graded.internal)).comp b2 hm.symm (add_zero _)).sub
        ((b2.comp (bideg_d P) (by omega) (zero_add _)).smul _))
  obtain ⟨l, hl⟩ := H.kernel (n + j + i) c2 c3 c1
  have oOl := opO X Y hS hT l
  have oIl := opI X Y hS hS' hT' l
  obtain ⟨χ₁, d1, d2, d3⟩ := H.same_pow h1 h2 h3 (l + j)
  have oI2 := opI X Y hS hS' hT' (l + i)
  have key : innp X Y s' t' (l + i + (l + j)) ∘ₗ ψ =
      mapD m' (outp X Y s t l ∘ₗ innp X Y s' t' l ∘ₗ χ₀ + -(innp X Y s' t' (l + i) ∘ₗ χ₁)) := by
    rw [mapD_add, mapD_neg, mapD_comp oOl, mapD_comp oIl, mapD_comp oI2, show m' = m - 1 by omega, ← d3]
    rw [show m' = m - 1 by omega] at hl
    refine LinearMap.ext fun x => ?_
    have h7 := LinearMap.congr_fun hl x
    rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.sub_apply, map_sub, map_sub, LinearMap.zero_apply,
      sub_eq_zero] at h7
    change innp X Y s' t' (l + i + (l + j)) (ψ x) = outp X Y s t l (innp X Y s' t' l (mapD (m - 1) χ₀ x)) +
      -innp X Y s' t' (l + i) (outp X Y s t (l + j) (ψ x) - innp X Y s' t' (l + j) (ψ x))
    rw [← h7]
    change _ = outp X Y s t l (innp X Y s' t' l (innp X Y s' t' i (outp X Y s t j (ψ x)))) + _
    rw [innp_innp, map_sub, innp_innp, innp_outp, outp_outp, innp_outp]; abel
  refine ⟨l + i + (l + j), _, ?_, ?_, key⟩
  · exact (oOl.bilin.comp (oIl.bilin.comp b1)).add (by
      have := (oI2.bilin.comp d1).smul (-1 : R); rwa [neg_one_smul] at this)
  · refine Bideg.add (oOl.deg.comp (oIl.deg.comp b2 (add_zero _) rfl) (add_zero _) (by push_cast; ring)) ?_
    have := (oI2.deg.comp d2 (n := m') (k := 2 * n + 2 * ((l + i + (l + j) : ℕ) : ℤ)) (by omega) (by push_cast; ring)).smul (-1 : R)
    rwa [neg_one_smul] at this

end CompareData

end MathlibExt.DGBimodule
