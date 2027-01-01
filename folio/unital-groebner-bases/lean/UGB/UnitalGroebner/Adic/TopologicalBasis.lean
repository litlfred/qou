import Mathlib.RingTheory.AdicCompletion.Functoriality

/-!
# Topological bases of adically complete modules

Step 1 of the `h`-adic unital Gröbner basis theorem (bean `qou-mcgr`). Everything here holds
for an arbitrary commutative ring `R` and an arbitrary ideal `J`; no Noetherian, finiteness or
regularity hypothesis is used, except in the principal-ideal criterion at the end, which needs
only that `h` is a non-zero-divisor on the target.

* `AdicCompletion.of_bijective_of_isAdicComplete`: a `J`-adically complete and separated module is its own
  completion.
* `AdicCompletion.map_bijective_of_forall`: a linear map that is bijective modulo every `J ^ n`
  induces a bijection of completions.
* `AdicCompletion.equivOfForallBijective`: if `φ : F → M` is bijective modulo every `J ^ n` and
  `M` is `J`-adically complete and separated, then `M` is the completion of `F`, via the
  completion of `φ`. With `F = ι →₀ R` this says: a family whose image is a basis of
  `M / Jⁿ M` over `R / Jⁿ` for every `n` is a topological basis of `M`.
* `UGB.Adic.forall_bijective_of_principal`: for `J = (h)`, being bijective modulo `h` and `h`
  being a non-zero-divisor on `M` give bijectivity modulo every `hⁿ`.
-/

open Submodule

namespace UGB.Adic

variable {R : Type*} [CommRing R] (J : Ideal R)
variable {F M : Type*} [AddCommGroup F] [Module R F] [AddCommGroup M] [Module R M]

/-- The reduction of `φ` modulo `J • ⊤` is surjective exactly when every element of `M` is
`φ` of something up to `J • ⊤`. -/
theorem reduceModIdeal_surjective_iff (φ : F →ₗ[R] M) :
    Function.Surjective (φ.reduceModIdeal J) ↔ ∀ m : M, ∃ x : F, m - φ x ∈ (J • ⊤ : Submodule R M) := by
  constructor
  · intro hs m
    obtain ⟨y, hy⟩ := hs (Submodule.Quotient.mk m)
    induction y using Submodule.Quotient.induction_on with
    | H x =>
      refine ⟨x, ?_⟩
      rw [LinearMap.reduceModIdeal_apply, Submodule.Quotient.eq] at hy
      rw [← neg_mem_iff, neg_sub]; exact hy
  · intro h y
    induction y using Submodule.Quotient.induction_on with
    | H m =>
      obtain ⟨x, hx⟩ := h m
      refine ⟨Submodule.Quotient.mk x, ?_⟩
      rw [LinearMap.reduceModIdeal_apply, Submodule.Quotient.eq, ← neg_mem_iff, neg_sub]
      exact hx

/-- The reduction of `φ` modulo `J • ⊤` is injective exactly when `φ x ∈ J • ⊤` forces
`x ∈ J • ⊤`. -/
theorem reduceModIdeal_injective_iff (φ : F →ₗ[R] M) :
    Function.Injective (φ.reduceModIdeal J) ↔
      ∀ x : F, φ x ∈ (J • ⊤ : Submodule R M) → x ∈ (J • ⊤ : Submodule R F) := by
  rw [← LinearMap.ker_eq_bot (f := φ.reduceModIdeal J), LinearMap.ker_eq_bot']
  constructor
  · intro h x hx
    have := h (Submodule.Quotient.mk x) (by
      rw [LinearMap.reduceModIdeal_apply, Submodule.Quotient.mk_eq_zero]; exact hx)
    rwa [Submodule.Quotient.mk_eq_zero] at this
  · intro h y hy
    induction y using Submodule.Quotient.induction_on with
    | H x =>
      rw [LinearMap.reduceModIdeal_apply, Submodule.Quotient.mk_eq_zero] at hy
      rw [Submodule.Quotient.mk_eq_zero]; exact h x hy

end UGB.Adic

namespace AdicCompletion

variable {R : Type*} [CommRing R] (J : Ideal R)
variable {F M : Type*} [AddCommGroup F] [Module R F] [AddCommGroup M] [Module R M]

/-- A `J`-adically complete and separated module is its own completion: `of J M` is a
bijection. -/
theorem of_bijective_of_isAdicComplete [IsAdicComplete J M] : Function.Bijective (of J M) := by
  constructor
  · rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro x hx
    apply IsHausdorff.haus (I := J) inferInstance x
    intro n
    have := congrArg (fun y : AdicCompletion J M => y.val n) hx
    simp only [of_apply, val_zero_apply] at this
    rw [SModEq.zero]
    exact (Submodule.Quotient.mk_eq_zero _).mp this
  · intro y
    choose f hf using fun n => Submodule.Quotient.mk_surjective _ (y.val n)
    obtain ⟨L, hL⟩ := IsPrecomplete.prec (I := J) inferInstance (f := f) (by
      intro m n hmn
      have h1 := y.property hmn
      rw [← hf n, ← hf m] at h1
      simpa [transitionMap, SModEq] using h1.symm)
    refine ⟨L, ?_⟩
    ext n
    rw [of_apply, ← hf n]
    exact (hL n).symm

/-- A linear map that is bijective modulo every `J ^ n` induces a bijection of `J`-adic
completions. -/
theorem map_bijective_of_forall (φ : F →ₗ[R] M)
    (h : ∀ n : ℕ, Function.Bijective (φ.reduceModIdeal (J ^ n))) :
    Function.Bijective (map J φ) := by
  constructor
  · intro x y hxy
    ext n
    have := congrArg (fun z : AdicCompletion J M => z.val n) hxy
    simp only [map_val_apply] at this
    exact (h n).1 this
  · intro y
    let g : ∀ n, F ⧸ (J ^ n • ⊤ : Submodule R F) := fun n =>
      Function.surjInv (h n).2 (y.val n)
    have hg : ∀ n, φ.reduceModIdeal (J ^ n) (g n) = y.val n := fun n =>
      Function.surjInv_eq (h n).2 _
    refine ⟨⟨g, ?_⟩, ?_⟩
    · intro m n hmn
      apply (h m).1
      rw [hg m, ← y.property hmn, ← hg n]
      induction g n using Submodule.Quotient.induction_on with
      | H x => rfl
    · ext n
      exact hg n

/-- **Step 1.** If `φ : F → M` is bijective modulo every `J ^ n` and `M` is `J`-adically
complete and separated, then `M` is the `J`-adic completion of `F`: the completion of `φ`,
followed by the inverse of `of J M`, is a linear equivalence. -/
noncomputable def equivOfForallBijective [IsAdicComplete J M] (φ : F →ₗ[R] M)
    (h : ∀ n : ℕ, Function.Bijective (φ.reduceModIdeal (J ^ n))) :
    AdicCompletion J F ≃ₗ[R] M :=
  (LinearEquiv.ofBijective ((map J φ).restrictScalars R) (map_bijective_of_forall J φ h)).trans
    (LinearEquiv.ofBijective (of J M) (of_bijective_of_isAdicComplete J)).symm

/-- The equivalence of `equivOfForallBijective` extends `φ`. -/
theorem equivOfForallBijective_of [IsAdicComplete J M] (φ : F →ₗ[R] M)
    (h : ∀ n : ℕ, Function.Bijective (φ.reduceModIdeal (J ^ n))) (x : F) :
    equivOfForallBijective J φ h (of J F x) = φ x := by
  apply (of_bijective_of_isAdicComplete (M := M) J).1
  simp only [equivOfForallBijective, LinearEquiv.trans_apply]
  erw [(LinearEquiv.ofBijective (of J M) (of_bijective_of_isAdicComplete J)).apply_symm_apply]
  ext n
  rfl

end AdicCompletion

namespace UGB.Adic

variable {R : Type*} [CommRing R]
variable {F M : Type*} [AddCommGroup F] [Module R F] [AddCommGroup M] [Module R M]

/-- Membership in `(h)ⁿ • ⊤` is divisibility by `hⁿ`. -/
theorem mem_span_singleton_pow_smul_top {N : Type*} [AddCommGroup N] [Module R N] (h : R)
    (n : ℕ) (x : N) :
    x ∈ ((Ideal.span {h}) ^ n • ⊤ : Submodule R N) ↔ ∃ y : N, h ^ n • y = x := by
  rw [Ideal.span_singleton_pow, Submodule.ideal_span_singleton_smul,
    Submodule.mem_smul_pointwise_iff_exists]
  simp

/-- A non-zero-divisor `h` on `M` stays one in every power. -/
theorem pow_smul_eq_zero {h : R} (hreg : ∀ m : M, h • m = 0 → m = 0) (n : ℕ) (m : M)
    (hm : h ^ n • m = 0) : m = 0 := by
  induction n generalizing m with
  | zero => simpa using hm
  | succ n ih =>
    apply ih
    apply hreg
    rw [← mul_smul, ← pow_succ']
    exact hm

/-- **Step 1, principal case.** For `J = (h)`: if `φ` is bijective modulo `h` and `h` is a
non-zero-divisor on `M`, then `φ` is bijective modulo every `hⁿ`. No hypothesis on `R`, on
`F` or on `h` in `R` is needed. -/
theorem forall_bijective_of_principal (h : R) (φ : F →ₗ[R] M)
    (hreg : ∀ m : M, h • m = 0 → m = 0)
    (h1 : Function.Bijective (φ.reduceModIdeal (Ideal.span {h}))) (n : ℕ) :
    Function.Bijective (φ.reduceModIdeal (Ideal.span {h} ^ n)) := by
  have hs1 : ∀ m : M, ∃ x : F, ∃ y : M, h • y = m - φ x := fun m => by
    obtain ⟨x, hx⟩ := (reduceModIdeal_surjective_iff _ φ).mp h1.2 m
    rw [← pow_one (Ideal.span {h}), mem_span_singleton_pow_smul_top] at hx
    obtain ⟨y, hy⟩ := hx
    exact ⟨x, y, by simpa using hy⟩
  have hi1 : ∀ x : F, (∃ m : M, h • m = φ x) → ∃ y : F, h • y = x := fun x ⟨m, hm⟩ => by
    have := (reduceModIdeal_injective_iff _ φ).mp h1.1 x (by
      rw [← pow_one (Ideal.span {h}), mem_span_singleton_pow_smul_top]
      exact ⟨m, by simpa using hm⟩)
    rw [← pow_one (Ideal.span {h}), mem_span_singleton_pow_smul_top] at this
    obtain ⟨y, hy⟩ := this
    exact ⟨y, by simpa using hy⟩
  refine ⟨(reduceModIdeal_injective_iff _ φ).mpr ?_, (reduceModIdeal_surjective_iff _ φ).mpr ?_⟩
  · simp only [mem_span_singleton_pow_smul_top]
    induction n with
    | zero => intro x _; exact ⟨x, by simp⟩
    | succ n ih =>
      rintro x ⟨m, hm⟩
      obtain ⟨y, rfl⟩ := ih x ⟨h • m, by rw [← hm, ← mul_smul, pow_succ]⟩
      have hy : φ y = h • m := by
        rw [← sub_eq_zero]
        apply pow_smul_eq_zero hreg n
        rw [smul_sub, ← map_smul, ← mul_smul, ← pow_succ, hm, sub_self]
      obtain ⟨z, rfl⟩ := hi1 y ⟨m, hy.symm⟩
      exact ⟨z, by rw [← mul_smul, ← pow_succ]⟩
  · simp only [mem_span_singleton_pow_smul_top]
    induction n with
    | zero => intro m; exact ⟨0, m - φ 0, by simp⟩
    | succ n ih =>
      intro m
      obtain ⟨x, m', hm'⟩ := ih m
      obtain ⟨x', m'', hm''⟩ := hs1 m'
      refine ⟨x + h ^ n • x', m'', ?_⟩
      have : m' = φ x' + h • m'' := by rw [hm'']; abel
      rw [map_add, map_smul, ← sub_sub, ← hm', this, smul_add, ← mul_smul, ← pow_succ]
      abel

/-- **Step 1, principal case, as an equivalence.** If `M` is `h`-adically complete and
separated, `h` is a non-zero-divisor on `M`, and `φ` is bijective modulo `h`, then `M` is the
`h`-adic completion of `F`. With `F = ι →₀ R`: a lift of a basis of `M / hM` over `R / h` is a
topological basis of `M`. -/
noncomputable def equivOfPrincipal (h : R) [IsAdicComplete (Ideal.span {h}) M]
    (φ : F →ₗ[R] M) (hreg : ∀ m : M, h • m = 0 → m = 0)
    (h1 : Function.Bijective (φ.reduceModIdeal (Ideal.span {h}))) :
    AdicCompletion (Ideal.span {h}) F ≃ₗ[R] M :=
  AdicCompletion.equivOfForallBijective _ φ (forall_bijective_of_principal h φ hreg h1)

end UGB.Adic

namespace AdicCompletion

variable {R : Type*} [CommRing R] (J : Ideal R)
variable {F M : Type*} [AddCommGroup F] [Module R F] [AddCommGroup M] [Module R M]

/-- If `φ` is onto modulo `J`, it is onto `Jⁿ M` modulo `Jⁿ⁺¹ M`, from `Jⁿ F`. -/
theorem exists_pow_smul_of_surjective (φ : F →ₗ[R] M)
    (hs : ∀ m : M, ∃ x : F, m - φ x ∈ (J • ⊤ : Submodule R M)) (n : ℕ) {y : M}
    (hy : y ∈ (J ^ n • ⊤ : Submodule R M)) :
    ∃ x ∈ (J ^ n • ⊤ : Submodule R F), y - φ x ∈ (J ^ (n + 1) • ⊤ : Submodule R M) := by
  refine Submodule.smul_induction_on
    (p := fun y => ∃ x ∈ (J ^ n • ⊤ : Submodule R F), y - φ x ∈ (J ^ (n + 1) • ⊤ : Submodule R M))
    hy ?_ ?_
  · intro r hr y' _
    obtain ⟨x', hx'⟩ := hs y'
    refine ⟨r • x', Submodule.smul_mem_smul hr Submodule.mem_top, ?_⟩
    rw [map_smul, ← smul_sub, pow_succ, Submodule.mul_smul]
    exact Submodule.smul_mem_smul hr hx'
  · rintro y₁ y₂ ⟨x₁, hx₁, h₁⟩ ⟨x₂, hx₂, h₂⟩
    refine ⟨x₁ + x₂, Submodule.add_mem _ hx₁ hx₂, ?_⟩
    rw [map_add, add_sub_add_comm]
    exact Submodule.add_mem _ h₁ h₂

/-- **Topological spanning, for any ideal `J`.** If `φ : F → M` is onto modulo `J`, then every
element of `M` is the limit of `φ` of a `J`-adic Cauchy sequence: `of J M m` lies in the range
of the completion of `φ`. No completeness or separatedness of `M` is needed for this. -/
theorem of_mem_range_map_of_surjective (φ : F →ₗ[R] M)
    (hs : ∀ m : M, ∃ x : F, m - φ x ∈ (J • ⊤ : Submodule R M)) (m : M) :
    of J M m ∈ LinearMap.range (map J φ) := by
  choose δ hδ hδ' using fun (n : ℕ) (y : M) (hy : y ∈ (J ^ n • ⊤ : Submodule R M)) =>
    exists_pow_smul_of_surjective J φ hs n hy
  let f : (n : ℕ) → {x : F // m - φ x ∈ (J ^ n • ⊤ : Submodule R M)} := fun n =>
    Nat.rec ⟨0, by simp⟩ (fun n x => ⟨x.1 + δ n _ x.2, by
      rw [map_add, ← sub_sub]; exact hδ' n _ x.2⟩) n
  have hstep : ∀ n, (f (n + 1)).1 = (f n).1 + δ n _ (f n).2 := fun n => rfl
  let s : AdicCauchySequence J F := AdicCauchySequence.mk J F (fun n => (f n).1) (by
    intro n
    show (f n).1 ≡ (f (n + 1)).1 [SMOD _]
    rw [hstep, SModEq.sub_mem, sub_add_cancel_left, neg_mem_iff]
    exact hδ n _ (f n).2)
  refine ⟨mk J F s, ?_⟩
  ext n
  simp only [map_val_apply, mk_apply_coe, mkQ_apply,
    LinearMap.reduceModIdeal_apply, of_apply]
  rw [Submodule.Quotient.eq, ← neg_mem_iff, neg_sub]
  exact (f n).2

/-- **Step 2 in module form.** If `M` is `J`-adically complete and separated and `φ : F → M` is
onto modulo `J`, then the completion of `φ`, read in `M`, is onto. -/
theorem surjective_of_surjective_mod [IsAdicComplete J M] (φ : F →ₗ[R] M)
    (hs : ∀ m : M, ∃ x : F, m - φ x ∈ (J • ⊤ : Submodule R M)) :
    Function.Surjective ((LinearEquiv.ofBijective (of J M) (of_bijective_of_isAdicComplete J)).symm.toLinearMap ∘ₗ
      (map J φ).restrictScalars R) := by
  intro m
  obtain ⟨x, hx⟩ := of_mem_range_map_of_surjective J φ hs m
  refine ⟨x, ?_⟩
  simp only [LinearMap.coe_comp, Function.comp_apply, LinearMap.coe_restrictScalars,
    LinearEquiv.coe_coe]
  rw [hx]
  exact (LinearEquiv.ofBijective (of J M) (of_bijective_of_isAdicComplete J)).symm_apply_apply m

end AdicCompletion

namespace UGB.Adic

variable {R : Type*} [CommRing R] (J : Ideal R)
variable {M : Type*} [AddCommGroup M] [Module R M]

/-- The `J`-adic closure of a submodule: `⋂ₙ (N + Jⁿ M)`. -/
def adicClosure (N : Submodule R M) : Submodule R M := ⨅ n : ℕ, N ⊔ (J ^ n • ⊤ : Submodule R M)

theorem le_adicClosure (N : Submodule R M) : N ≤ adicClosure J N :=
  le_iInf fun _ => le_sup_left

theorem mem_adicClosure_iff (N : Submodule R M) (x : M) :
    x ∈ adicClosure J N ↔ ∀ n : ℕ, x ∈ N ⊔ (J ^ n • ⊤ : Submodule R M) := by
  simp [adicClosure, Submodule.mem_iInf]

theorem adicClosure_le_sup (N : Submodule R M) (n : ℕ) :
    adicClosure J N ≤ N ⊔ (J ^ n • ⊤ : Submodule R M) :=
  iInf_le _ n

/-- The closure is closed. -/
theorem adicClosure_adicClosure (N : Submodule R M) :
    adicClosure J (adicClosure J N) = adicClosure J N := by
  refine le_antisymm (le_iInf fun n => ?_) (le_adicClosure J _)
  refine (iInf_le _ n).trans (sup_le (adicClosure_le_sup J N n) le_sup_right)

theorem adicClosure_mono {N N' : Submodule R M} (h : N ≤ N') :
    adicClosure J N ≤ adicClosure J N' :=
  iInf_mono fun _ => sup_le_sup_right h _

/-- In a quotient `M ⧸ N`, `Jⁿ • ⊤` is the image of `Jⁿ • ⊤`. -/
theorem mem_smul_top_quotient (N : Submodule R M) (n : ℕ) (y : M ⧸ N) :
    y ∈ (J ^ n • ⊤ : Submodule R (M ⧸ N)) ↔
      ∃ a ∈ (J ^ n • ⊤ : Submodule R M), N.mkQ a = y := by
  have : (J ^ n • ⊤ : Submodule R (M ⧸ N)) = (J ^ n • ⊤ : Submodule R M).map N.mkQ := by
    rw [Submodule.map_smul'', Submodule.map_top, Submodule.range_mkQ]
  rw [this, Submodule.mem_map]

/-- A quotient of a `J`-adically precomplete module is precomplete. -/
theorem isPrecomplete_quotient [IsPrecomplete J M] (N : Submodule R M) :
    IsPrecomplete J (M ⧸ N) := by
  refine ⟨fun f hf => ?_⟩
  have hd : ∀ n, ∃ a ∈ (J ^ n • ⊤ : Submodule R M), N.mkQ a = f (n + 1) - f n := fun n => by
    rw [← mem_smul_top_quotient]
    have := hf (Nat.le_succ n)
    rw [SModEq.sub_mem, ← neg_mem_iff, neg_sub] at this
    exact this
  choose a ha ha' using hd
  obtain ⟨g₀, hg₀⟩ := N.mkQ_surjective (f 0)
  let g : ℕ → M := fun n => g₀ + ∑ i ∈ Finset.range n, a i
  have hg : ∀ n, N.mkQ (g n) = f n := by
    intro n
    induction n with
    | zero => simp [g, hg₀]
    | succ n ih =>
      have : g (n + 1) = g n + a n := by simp [g, Finset.sum_range_succ, add_assoc]
      rw [this, map_add, ih, ha', add_sub_cancel]
  obtain ⟨L, hL⟩ := IsPrecomplete.prec (I := J) inferInstance (f := g) (by
    refine (AdicCompletion.isAdicCauchy_iff (I := J) (M := M) g).mpr ?_
    intro n
    have : g (n + 1) = g n + a n := by simp [g, Finset.sum_range_succ, add_assoc]
    rw [this, SModEq.sub_mem, sub_add_cancel_left, neg_mem_iff]
    exact ha n)
  refine ⟨N.mkQ L, fun n => ?_⟩
  rw [← hg n]
  have := hL n
  rw [SModEq.sub_mem] at this ⊢
  rw [← map_sub, mem_smul_top_quotient]
  exact ⟨_, this, rfl⟩

/-- A quotient by a closed submodule is `J`-adically separated. -/
theorem isHausdorff_quotient (N : Submodule R M) (hN : adicClosure J N = N) :
    IsHausdorff J (M ⧸ N) := by
  refine ⟨fun y hy => ?_⟩
  obtain ⟨x, rfl⟩ := N.mkQ_surjective y
  rw [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero, ← hN, mem_adicClosure_iff]
  intro n
  have := hy n
  rw [SModEq.zero, mem_smul_top_quotient] at this
  obtain ⟨a, ha, hax⟩ := this
  have hxa : x - a ∈ N := by
    rw [← Submodule.Quotient.mk_eq_zero, Submodule.Quotient.mk_sub]
    rw [Submodule.mkQ_apply] at hax
    rw [hax]; exact sub_self _
  have : x = (x - a) + a := by abel
  rw [this]
  exact Submodule.add_mem_sup hxa ha

/-- A quotient of a `J`-adically complete module by a closed submodule is complete. -/
theorem isAdicComplete_quotient [IsAdicComplete J M] (N : Submodule R M)
    (hN : adicClosure J N = N) : IsAdicComplete J (M ⧸ N) :=
  { isHausdorff_quotient J N hN, isPrecomplete_quotient J N with }

end UGB.Adic
