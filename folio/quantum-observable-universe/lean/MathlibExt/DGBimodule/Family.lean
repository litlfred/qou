import MathlibExt.DGBimodule.FreeBi
import MathlibExt.DGBimodule.Local

/-!
# Families of maps from a free complex of graded bimodules to a complex over `A = S / (s - 1)`, `B = T / (t - 1)`

Let `P` be a complex of graded modules over `S` and `T`, and `M` a complex over `A` and `B`. A linear map from `P` at
`s = 1`, `t = 1` to `M` is the same as a family of maps `Φ k : P → M`, for integers `k`, with
`Φ k (u x) = u Φ k x` for `u` in `S`, and `Φ k (v x) = v Φ (k - q) x` for `v` in `T` of degree `q`: the map `Φ k` is
`x ↦ s^(-(g - k)) t^(-k) x` on degree `g`. So `Φ k (s x - t x) = Φ k x - Φ (k - 1) x`.

If `P` is free, a family is determined by arbitrary values on the basis.
-/

set_option autoImplicit false

open TensorProduct DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R S T A B : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring A] [Algebra R A]
  [Ring B] [Algebra R B] {𝒮 : ℤ → Submodule R S} {𝒯 : ℤ → Submodule R T} {𝒜 : Unit → Submodule R A}
  {ℬ : Unit → Submodule R B} {s : S} {t : T} {πS : S →ₐ[R] A} {πT : T →ₐ[R] B}

/-- `e` is a basis of `P` for the two actions, with `e i` of degree `(c i, γ i)`. -/
structure IsBasis (P : BiCpx 𝒮 𝒯) {I : Type} (e : I → P.X) (c γ : I → ℤ) : Prop where
  mem : ∀ i, e i ∈ P.gr (c i, γ i)
  bijective : Function.Bijective (ext (R := R) (S := S) (T := T) e)
  gr : ∀ j, ∀ x ∈ P.gr j, ∃ z ∈ freeGr 𝒮 𝒯 c γ j, ext e z = x

section Fam

variable {P : BiCpx 𝒮 𝒯} {M : BiCpx 𝒜 ℬ}

variable (πS πT) in
/-- The families of maps described above. -/
structure IsFam (Φ : ℤ → P.X →ₗ[R] M.X) : Prop where
  left : ∀ k (u : S) x, Φ k (u • x) = πS u • Φ k x
  right : ∀ k q, ∀ v ∈ 𝒯 q, ∀ x, Φ k (v • x) = πT v • Φ (k - q) x

/-- Every map raises the cohomological degree by `m`. -/
def FamDeg (Φ : ℤ → P.X →ₗ[R] M.X) (m : ℤ) : Prop := ∀ k p g, ∀ x ∈ P.gr (p, g), Φ k x ∈ M.gr (p + m, ())

/-- Zero on every element for small `k`. -/
def FamLow (Φ : ℤ → P.X →ₗ[R] M.X) : Prop := ∀ x, ∃ K : ℤ, ∀ k < K, Φ k x = 0
/-- Zero on every element for large `k`. -/
def FamHigh (Φ : ℤ → P.X →ₗ[R] M.X) : Prop := ∀ x, ∃ K : ℤ, ∀ k > K, Φ k x = 0

/-- The differential of a family of degree `m`. -/
def famD (m : ℤ) (Φ : ℤ → P.X →ₗ[R] M.X) : ℤ → P.X →ₗ[R] M.X := fun k => M.d ∘ₗ Φ k - (eps m : R) • Φ k ∘ₗ P.d

theorem famD_apply (m : ℤ) (Φ : ℤ → P.X →ₗ[R] M.X) (k : ℤ) (x : P.X) :
    famD m Φ k x = M.d (Φ k x) - (eps m : R) • Φ k (P.d x) := rfl

theorem famD_add (m : ℤ) (Φ Ψ : ℤ → P.X →ₗ[R] M.X) : famD m (Φ + Ψ) = famD m Φ + famD m Ψ := by
  funext k; refine LinearMap.ext fun x => ?_
  change M.d (Φ k x + Ψ k x) - (eps m : R) • (Φ k (P.d x) + Ψ k (P.d x)) = (M.d (Φ k x) - _) + (M.d (Ψ k x) - _)
  rw [map_add, smul_add]; exact add_sub_add_comm _ _ _ _

theorem famD_smul (m : ℤ) (r : R) (Φ : ℤ → P.X →ₗ[R] M.X) : famD m (r • Φ) = r • famD m Φ := by
  funext k; refine LinearMap.ext fun x => ?_
  change M.d (r • Φ k x) - (eps m : R) • (r • Φ k (P.d x)) = r • (M.d (Φ k x) - (eps m : R) • Φ k (P.d x))
  rw [map_smul, smul_sub, smul_comm r]

theorem famD_sub (m : ℤ) (Φ Ψ : ℤ → P.X →ₗ[R] M.X) : famD m (Φ - Ψ) = famD m Φ - famD m Ψ := by
  have h : Φ - Ψ = Φ + (-1 : R) • Ψ := by rw [neg_one_smul, sub_eq_add_neg]
  rw [h, famD_add, famD_smul, neg_one_smul, ← sub_eq_add_neg]

theorem famD_famD (m m' : ℤ) (hm : m' = m + 1) (Φ : ℤ → P.X →ₗ[R] M.X) : famD m' (famD m Φ) = 0 := by
  subst hm
  funext k; refine LinearMap.ext fun x => ?_
  rw [famD_apply, famD_apply, famD_apply, map_sub, M.d_d, P.d_d, map_zero, smul_zero, map_smul, eps_succ, neg_smul, sub_zero,
    zero_sub, sub_neg_eq_add, neg_add_cancel]; rfl

namespace IsFam

variable {Φ Ψ : ℤ → P.X →ₗ[R] M.X}

theorem add (h : IsFam πS πT Φ) (h' : IsFam πS πT Ψ) : IsFam πS πT (Φ + Ψ) where
  left k u x := by
    change Φ k (u • x) + Ψ k (u • x) = πS u • (Φ k x + Ψ k x); rw [h.left, h'.left, smul_add]
  right k q v hv x := by
    change Φ k (v • x) + Ψ k (v • x) = πT v • (Φ (k - q) x + Ψ (k - q) x); rw [h.right k q v hv, h'.right k q v hv, smul_add]

theorem smul (h : IsFam πS πT Φ) (r : R) : IsFam πS πT (r • Φ) where
  left k u x := by change r • Φ k (u • x) = πS u • r • Φ k x; rw [h.left, smul_comm]
  right k q v hv x := by change r • Φ k (v • x) = πT v • r • Φ (k - q) x; rw [h.right k q v hv, smul_comm]

theorem sub (h : IsFam πS πT Φ) (h' : IsFam πS πT Ψ) : IsFam πS πT (Φ - Ψ) := by
  have e : Φ - Ψ = Φ + (-1 : R) • Ψ := by rw [neg_one_smul, sub_eq_add_neg]
  rw [e]; exact h.add (h'.smul _)

theorem famD (h : IsFam πS πT Φ) (m : ℤ) : IsFam πS πT (famD m Φ) where
  left k u x := by
    rw [famD_apply, famD_apply, P.d_left, h.left, h.left, M.d_left, smul_sub, smul_comm (eps m : R)]
  right k q v hv x := by
    rw [famD_apply, famD_apply, P.d_right, h.right k q v hv, h.right k q v hv, M.d_right, smul_sub, smul_comm (eps m : R)]

/-- Composition with a map of `P` that commutes with both actions. -/
theorem comp (h : IsFam πS πT Φ) {η : P.X →ₗ[R] P.X} (hη : Bilin (X := P) (Y := P) η) : IsFam πS πT fun k => Φ k ∘ₗ η where
  left k u x := by rw [LinearMap.comp_apply, LinearMap.comp_apply, hη.left, h.left]
  right k q v hv x := by rw [LinearMap.comp_apply, LinearMap.comp_apply, hη.right, h.right k q v hv]

end IsFam

theorem FamDeg.add {Φ Ψ : ℤ → P.X →ₗ[R] M.X} {m : ℤ} (h : FamDeg Φ m) (h' : FamDeg Ψ m) : FamDeg (Φ + Ψ) m :=
  fun k p g x hx => add_mem (h k p g x hx) (h' k p g x hx)
theorem FamDeg.sub {Φ Ψ : ℤ → P.X →ₗ[R] M.X} {m : ℤ} (h : FamDeg Φ m) (h' : FamDeg Ψ m) : FamDeg (Φ - Ψ) m :=
  fun k p g x hx => sub_mem (h k p g x hx) (h' k p g x hx)
theorem FamDeg.smul {Φ : ℤ → P.X →ₗ[R] M.X} {m : ℤ} (h : FamDeg Φ m) (r : R) : FamDeg (r • Φ) m :=
  fun k p g x hx => Submodule.smul_mem _ r (h k p g x hx)
theorem FamDeg.famD {Φ : ℤ → P.X →ₗ[R] M.X} {m m' : ℤ} (h : FamDeg Φ m) (hm : m' = m + 1) : FamDeg (famD m Φ) m' :=
  fun k p g x hx => by
    subst hm
    rw [famD_apply, ← add_assoc]
    refine sub_mem (M.d_mem (h k p g x hx)) (Submodule.smul_mem _ _ ?_)
    have := h k (p + 1) g _ (P.d_mem hx)
    rwa [add_right_comm] at this
theorem FamDeg.comp {Φ : ℤ → P.X →ₗ[R] M.X} {m n l r : ℤ} (h : FamDeg Φ m) {η : P.X →ₗ[R] P.X}
    (hη : Bideg (X := P) (Y := P) η n r) (hl : l = m + n) : FamDeg (fun k => Φ k ∘ₗ η) l := fun k p g x hx => by
  have := h k _ _ _ (hη p g x hx)
  rwa [show p + n + m = p + l by omega] at this

theorem FamLow.add {Φ Ψ : ℤ → P.X →ₗ[R] M.X} (h : FamLow Φ) (h' : FamLow Ψ) : FamLow (Φ + Ψ) := fun x => by
  obtain ⟨K, hK⟩ := h x; obtain ⟨K', hK'⟩ := h' x
  exact ⟨min K K', fun k hk => by
    change Φ k x + Ψ k x = 0
    rw [hK k (lt_of_lt_of_le hk (min_le_left _ _)), hK' k (lt_of_lt_of_le hk (min_le_right _ _)), add_zero]⟩
theorem FamHigh.add {Φ Ψ : ℤ → P.X →ₗ[R] M.X} (h : FamHigh Φ) (h' : FamHigh Ψ) : FamHigh (Φ + Ψ) := fun x => by
  obtain ⟨K, hK⟩ := h x; obtain ⟨K', hK'⟩ := h' x
  exact ⟨max K K', fun k hk => by
    change Φ k x + Ψ k x = 0
    rw [hK k (lt_of_le_of_lt (le_max_left _ _) hk), hK' k (lt_of_le_of_lt (le_max_right _ _) hk), add_zero]⟩
theorem FamLow.smul {Φ : ℤ → P.X →ₗ[R] M.X} (h : FamLow Φ) (r : R) : FamLow (r • Φ) := fun x => by
  obtain ⟨K, hK⟩ := h x; exact ⟨K, fun k hk => (congrArg (r • ·) (hK k hk)).trans (smul_zero r)⟩
theorem FamHigh.smul {Φ : ℤ → P.X →ₗ[R] M.X} (h : FamHigh Φ) (r : R) : FamHigh (r • Φ) := fun x => by
  obtain ⟨K, hK⟩ := h x; exact ⟨K, fun k hk => (congrArg (r • ·) (hK k hk)).trans (smul_zero r)⟩
theorem FamLow.sub {Φ Ψ : ℤ → P.X →ₗ[R] M.X} (h : FamLow Φ) (h' : FamLow Ψ) : FamLow (Φ - Ψ) := by
  have e : Φ - Ψ = Φ + (-1 : R) • Ψ := by rw [neg_one_smul, sub_eq_add_neg]
  rw [e]; exact h.add (h'.smul _)
theorem FamHigh.sub {Φ Ψ : ℤ → P.X →ₗ[R] M.X} (h : FamHigh Φ) (h' : FamHigh Ψ) : FamHigh (Φ - Ψ) := by
  have e : Φ - Ψ = Φ + (-1 : R) • Ψ := by rw [neg_one_smul, sub_eq_add_neg]
  rw [e]; exact h.add (h'.smul _)
theorem FamLow.famD {Φ : ℤ → P.X →ₗ[R] M.X} (h : FamLow Φ) (m : ℤ) : FamLow (famD m Φ) := fun x => by
  obtain ⟨K, hK⟩ := h x; obtain ⟨K', hK'⟩ := h (P.d x)
  exact ⟨min K K', fun k hk => by
    rw [famD_apply, hK k (lt_of_lt_of_le hk (min_le_left _ _)), hK' k (lt_of_lt_of_le hk (min_le_right _ _)), map_zero,
      smul_zero, sub_zero]⟩
theorem FamHigh.famD {Φ : ℤ → P.X →ₗ[R] M.X} (h : FamHigh Φ) (m : ℤ) : FamHigh (famD m Φ) := fun x => by
  obtain ⟨K, hK⟩ := h x; obtain ⟨K', hK'⟩ := h (P.d x)
  exact ⟨max K K', fun k hk => by
    rw [famD_apply, hK k (lt_of_le_of_lt (le_max_left _ _) hk), hK' k (lt_of_le_of_lt (le_max_right _ _) hk), map_zero,
      smul_zero, sub_zero]⟩
theorem FamLow.comp {Φ : ℤ → P.X →ₗ[R] M.X} (h : FamLow Φ) (η : P.X →ₗ[R] P.X) : FamLow fun k => Φ k ∘ₗ η := fun x => h (η x)
theorem FamHigh.comp {Φ : ℤ → P.X →ₗ[R] M.X} (h : FamHigh Φ) (η : P.X →ₗ[R] P.X) : FamHigh fun k => Φ k ∘ₗ η :=
  fun x => h (η x)

/-- A family that does not depend on `k` and is zero for small `k` is zero. -/
theorem fam_ext_low {Φ Ψ : ℤ → P.X →ₗ[R] M.X} (h : FamLow Φ) (h' : FamLow Ψ)
    (hd : ∀ k, Φ k - Φ (k - 1) = Ψ k - Ψ (k - 1)) : Φ = Ψ := by
  funext k; refine LinearMap.ext fun x => ?_
  obtain ⟨K, hK⟩ := (h.sub h') x
  have key : ∀ (n : ℕ) (k : ℤ), k < K + n → Φ k x = Ψ k x := fun n => by
    induction n with
    | zero => exact fun k hk => sub_eq_zero.1 (hK k (by simpa using hk))
    | succ n ih =>
      intro k hk
      have h1 := LinearMap.congr_fun (hd k) x
      rw [LinearMap.sub_apply, LinearMap.sub_apply, ih (k - 1) (by push_cast at hk; omega)] at h1
      exact sub_left_injective h1
  exact key (k - K + 1).toNat k (by omega)

theorem fam_ext_high {Φ Ψ : ℤ → P.X →ₗ[R] M.X} (h : FamHigh Φ) (h' : FamHigh Ψ)
    (hd : ∀ k, Φ k - Φ (k - 1) = Ψ k - Ψ (k - 1)) : Φ = Ψ := by
  funext k; refine LinearMap.ext fun x => ?_
  obtain ⟨K, hK⟩ := (h.sub h') x
  have key : ∀ (n : ℕ) (k : ℤ), K - n < k → Φ k x = Ψ k x := fun n => by
    induction n with
    | zero => exact fun k hk => sub_eq_zero.1 (hK k (by simpa using hk))
    | succ n ih =>
      intro k hk
      have h1 := LinearMap.congr_fun (hd (k + 1)) x
      rw [LinearMap.sub_apply, LinearMap.sub_apply, ih (k + 1) (by push_cast at hk; omega), add_sub_cancel_right] at h1
      exact sub_right_injective h1
  exact key (K - k + 1).toNat k (by omega)

end Fam

section Basis

variable {P : BiCpx 𝒮 𝒯} {M : BiCpx 𝒜 ℬ} {I : Type} {e : I → P.X} {c γ : I → ℤ}

/-- An element of a free complex is a sum of terms `a b e` with `b` homogeneous. -/
theorem IsBasis.induction (he : IsBasis P e c γ) (hT : IsInternal 𝒯) {p : P.X → Prop} (h0 : p 0)
    (ha : ∀ x y, p x → p y → p (x + y)) (h : ∀ i (a : S) q, ∀ b ∈ 𝒯 q, p (a • b • e i)) (x : P.X) : p x := by
  obtain ⟨z, rfl⟩ := he.bijective.2 x
  induction z using Finsupp.induction_linear with
  | zero => rw [map_zero]; exact h0
  | add z w hz hw => rw [map_add]; exact ha _ _ hz hw
  | single i z =>
    rw [ext, Finsupp.lsum_single]
    refine fr_induction (p := fun z => p (act (e i) z)) (by simp only [map_zero]; exact h0) (fun a b => ?_)
      (fun x y hx hy => by simp only [map_add]; exact ha _ _ hx hy) z
    refine DGBimodule.induction hT (p := fun b => p (act (e i) (fr R a b))) ?_ (fun x y hx hy => ?_) (fun q b hb => ?_) b
    · simp only [act_fr, zero_smul, smul_zero]; exact h0
    · simp only [act_fr, add_smul, smul_add] at hx hy ⊢; exact ha _ _ hx hy
    · simp only [act_fr]; exact h i a q b hb

theorem IsBasis.fam_ext (he : IsBasis P e c γ) (hT : IsInternal 𝒯) {Φ Ψ : ℤ → P.X →ₗ[R] M.X} (h : IsFam πS πT Φ)
    (h' : IsFam πS πT Ψ) (hv : ∀ k i, Φ k (e i) = Ψ k (e i)) : Φ = Ψ := by
  funext k; refine LinearMap.ext fun x => ?_
  refine he.induction hT (p := fun x => Φ k x = Ψ k x) (by simp only [map_zero]) (fun x y hx hy => by
    simp only [map_add, hx, hy]) (fun i a q b hb => ?_) x
  beta_reduce
  rw [h.left, h.right k q b hb, h'.left, h'.right k q b hb, hv]

theorem IsBasis.famLow (he : IsBasis P e c γ) (hT : IsInternal 𝒯) {Φ : ℤ → P.X →ₗ[R] M.X} (h : IsFam πS πT Φ)
    (hv : ∀ i, ∃ K : ℤ, ∀ k < K, Φ k (e i) = 0) : FamLow Φ := by
  refine he.induction hT (p := fun x => ∃ K : ℤ, ∀ k < K, Φ k x = 0) ⟨0, fun k _ => map_zero _⟩ ?_ fun i a q b hb => ?_
  · rintro x y ⟨K, hK⟩ ⟨K', hK'⟩
    exact ⟨min K K', fun k hk => by
      rw [map_add, hK k (lt_of_lt_of_le hk (min_le_left _ _)), hK' k (lt_of_lt_of_le hk (min_le_right _ _)), add_zero]⟩
  · obtain ⟨K, hK⟩ := hv i
    exact ⟨K + q, fun k hk => by rw [h.left, h.right k q b hb, hK _ (by omega), smul_zero, smul_zero]⟩

theorem IsBasis.famHigh (he : IsBasis P e c γ) (hT : IsInternal 𝒯) {Φ : ℤ → P.X →ₗ[R] M.X} (h : IsFam πS πT Φ)
    (hv : ∀ i, ∃ K : ℤ, ∀ k > K, Φ k (e i) = 0) : FamHigh Φ := by
  refine he.induction hT (p := fun x => ∃ K : ℤ, ∀ k > K, Φ k x = 0) ⟨0, fun k _ => map_zero _⟩ ?_ fun i a q b hb => ?_
  · rintro x y ⟨K, hK⟩ ⟨K', hK'⟩
    exact ⟨max K K', fun k hk => by
      rw [map_add, hK k (lt_of_le_of_lt (le_max_left _ _) hk), hK' k (lt_of_le_of_lt (le_max_right _ _) hk), add_zero]⟩
  · obtain ⟨K, hK⟩ := hv i
    exact ⟨K + q, fun k hk => by rw [h.left, h.right k q b hb, hK _ (by omega), smul_zero, smul_zero]⟩

/-- **A family with given values on the basis.** -/
theorem IsBasis.exists_fam (he : IsBasis P e c γ) (hT : IsGradedAlg 𝒯) {m : ℤ} (f : I → ℤ → M.X)
    (hf : ∀ i k, f i k ∈ M.gr (c i + m, ())) (h𝒜 : ∀ a, a ∈ 𝒜 ()) (hℬ : ∀ b, b ∈ ℬ ()) :
    ∃ Φ : ℤ → P.X →ₗ[R] M.X, IsFam πS πT Φ ∧ FamDeg Φ m ∧ ∀ k i, Φ k (e i) = f i k := by
  let β : ℤ → I → T →ₗ[R] M.X := fun k i => glue hT.internal fun q =>
    ((LinearMap.toSpanSingleton B M.X (f i (k - q))).restrictScalars R) ∘ₗ πT.toLinearMap ∘ₗ (𝒯 q).subtype
  have hβ : ∀ k i q, ∀ b ∈ 𝒯 q, β k i b = πT b • f i (k - q) := fun k i q b hb => glue_apply _ _ hb
  have hβm : ∀ k i b, β k i b ∈ M.gr (c i + m, ()) := fun k i b => by
    refine DGBimodule.induction hT.internal (p := fun b => β k i b ∈ M.gr (c i + m, ())) (by simp only [map_zero]; exact zero_mem _)
      (fun x y hx hy => by simp only [map_add]; exact add_mem hx hy) (fun q b hb => ?_) b
    beta_reduce
    rw [hβ k i q b hb]; exact M.right_mem (hℬ _) (hf i _)
  have hβr : ∀ k i q, ∀ v ∈ 𝒯 q, ∀ b, β k i (v * b) = πT v • β (k - q) i b := fun k i q v hv b => by
    refine DGBimodule.induction hT.internal (p := fun b => β k i (v * b) = πT v • β (k - q) i b)
      (by simp only [mul_zero, map_zero, smul_zero])
      (fun x y hx hy => by simp only [mul_add, map_add, hx, hy, smul_add]) (fun q' b hb => ?_) b
    beta_reduce
    rw [hβ k i _ _ (hT.mul_mem hv hb), hβ _ i q' b hb, map_mul, mul_smul, sub_sub]
  let α : ℤ → I → Fr R S T →ₗ[R] M.X := fun k i =>
    TensorProduct.lift ((LinearMap.lcomp R M.X (β k i)) ∘ₗ (Algebra.lsmul R R M.X (A := A)).toLinearMap ∘ₗ πS.toLinearMap)
  have hα : ∀ k i a b, α k i (fr R a b) = πS a • β k i b := fun k i a b => by exact TensorProduct.lift.tmul (R := R) _ _
  let E := LinearEquiv.ofBijective (ext e) he.bijective
  let G : ℤ → FrI R S T I →ₗ[R] M.X := fun k => Finsupp.lsum R (α k)
  have hG : ∀ k i a b, G k (a • b • bas R S T i) = πS a • β k i b := fun k i a b => by
    rw [← single_fr, Finsupp.lsum_single, hα]
  have hEe : ∀ i (a : S) (b : T), E.symm (a • b • e i) = a • b • bas R S T i := fun i a b => by
    rw [LinearEquiv.symm_apply_eq]
    change _ = ext e _
    rw [ext_left, ext_right, ext_bas]
  let Φ : ℤ → P.X →ₗ[R] M.X := fun k => G k ∘ₗ E.symm.toLinearMap
  have hΦ : ∀ k i (a : S) (b : T), Φ k (a • b • e i) = πS a • β k i b := fun k i a b =>
    (congrArg (G k) (hEe i a b)).trans (hG k i a b)
  refine ⟨Φ, ⟨fun k u x => ?_, fun k q v hv x => ?_⟩, fun k p g x hx => ?_, fun k i => ?_⟩
  · refine he.induction hT.internal (p := fun x => Φ k (u • x) = πS u • Φ k x) (by simp only [smul_zero, map_zero])
      (fun x y hx hy => by simp only [smul_add, map_add, hx, hy]) (fun i a q b hb => ?_) x
    beta_reduce
    rw [smul_smul, hΦ, hΦ, map_mul, mul_smul]
  · refine he.induction hT.internal (p := fun x => Φ k (v • x) = πT v • Φ (k - q) x) (by simp only [smul_zero, map_zero])
      (fun x y hx hy => by simp only [smul_add, map_add, hx, hy]) (fun i a q' b hb => ?_) x
    beta_reduce
    rw [← smul_comm a v, smul_smul v, hΦ, hΦ, hβr k i q v hv, smul_comm]
  · obtain ⟨z, hz, rfl⟩ := he.gr _ x hx
    have e1 : Φ k (ext e z) = G k z := congrArg (G k) (E.symm_apply_apply z)
    rw [e1]
    change (Finsupp.lsum R (α k)) z ∈ _
    rw [Finsupp.lsum_apply]
    refine Submodule.sum_mem _ fun i _ => ?_
    have := hz i
    rw [cellGr] at this
    split_ifs at this with h
    · refine fr_induction (p := fun z => α k i z ∈ M.gr (p + m, ())) (by simp only [map_zero]; exact zero_mem _) (fun a b => ?_)
        (fun x y hx hy => by simp only [map_add]; exact add_mem hx hy) (z i)
      beta_reduce
      rw [hα]
      have h2 := M.left_mem (g := ()) (h𝒜 (πS a)) (hβm k i b)
      rw [h] at h2; exact h2
    · beta_reduce; rw [(Submodule.mem_bot R).1 this, map_zero]; exact zero_mem _
  · have h1 := hΦ k i 1 1
    rw [one_smul, one_smul, map_one, one_smul, hβ k i 0 1 hT.one_mem, map_one, one_smul, sub_zero] at h1
    exact h1

end Basis

end MathlibExt.DGBimodule
