import QOU.MathlibExt.Plucker.DivDx

/-!
# Regular differentials that come from an intermediate field

`E` is a function field over `k(x)`, `k` algebraically closed of characteristic zero. Fix a nonzero
Weil differential `ω₀` of `k(x)` with divisor `W₀` (`exists_canonical_ratFunc`; `deg W₀ = -2`). Its
cotrace `ω_E` to `E` has divisor `δ_E = conorm W₀ + 𝔇(E / k(x))` (`cotrace_canonical`).

* `mem_L_of_mulDual`: if `f ω_E` is regular, then `f ∈ L(δ_E)`.
* `exists_regular`: for an intermediate function field `k(x) ⊆ F ⊆ E` of genus at least one there
  is `f ∈ F`, `f ≠ 0`, with `f ∈ L(δ_E)`: `f ω_F` is a regular differential of `F`, and its cotrace
  `f ω_E` to `E` is regular. With `ω₀ = dx`, these are the `f` with `f dx` regular on `E`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain

namespace RiemannRoch

section base

variable (k : Type*) [Field k] [IsAlgClosed k] (F : Type*) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- **A canonical divisor.** A nonzero Weil differential, with its divisor, of degree
`2 g - 2`. -/
theorem exists_canonical_genus :
    ∃ (ω : Module.Dual k F) (W : Divisor (chart₁ k F) (chart₂ k F)),
      ω ≠ 0 ∧ (∀ D, ω ∈ Ω k F D ↔ D ≤ W) ∧ deg k W = 2 * genus k F - 2 := by
  have hk := closed_of_isAlgClosed' (k := k) (F := F)
  obtain ⟨P⟩ := nonempty_place₁ k F
  have hχ := eulerChar_genus k F hk
  obtain ⟨A, ω, hA, hω⟩ := exists_ne_zero_Ω _ hχ (L_zero_eq k _ hk) P
  obtain ⟨W, hW⟩ := exists_canonical _ hχ hA hω
  refine ⟨ω, W, hω, hW, ?_⟩
  rw [deg_canonical _ hχ (L_zero_eq k _ hk) P hω hW]
  ring

set_option maxHeartbeats 1000000 in
/-- **A differential of the line.** A nonzero Weil differential of `k(x)`, with its divisor, of
degree `-2`. -/
theorem exists_canonical_ratFunc :
    ∃ (ω₀ : Module.Dual k (RatFunc k)) (W₀ : Divisor (chart₁ k (RatFunc k)) (chart₂ k (RatFunc k))),
      ω₀ ≠ 0 ∧ (∀ D, ω₀ ∈ Ω k (RatFunc k) D ↔ D ≤ W₀) ∧ deg k W₀ = -2 := by
  obtain ⟨ω, W, hω, hW, hd⟩ := exists_canonical_genus k (RatFunc k)
  have hg0 : genus k (RatFunc k) = 0 :=
    (genus_of_surjective (K := k) (F := RatFunc k) fun y => ⟨y, rfl⟩).1
  refine ⟨ω, W, hω, hW, ?_⟩
  rw [hd, hg0]
  norm_num

end base

section top

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

variable (k E) in
/-- The divisor `conorm W₀ + 𝔇` of the cotrace to `E` of a differential of `k(x)` with divisor
`W₀`. -/
noncomputable abbrev cotraceDiv (W₀ : Divisor (chart₁ k (RatFunc k)) (chart₂ k (RatFunc k))) :
    Divisor (chart₁ k E) (chart₂ k E) :=
  conormDiv (S₁ := chart₁ k E) (S₂ := chart₂ k E) W₀ +
    diffDiv (chart₁ k (RatFunc k)) (chart₂ k (RatFunc k)) (chart₁ k E) (chart₂ k E)

set_option maxHeartbeats 1000000 in
/-- The cotrace to `E` of a differential with divisor `W₀` has divisor `conorm W₀ + 𝔇`. -/
theorem cotrace_canonical {ω₀ : Module.Dual k (RatFunc k)}
    {W₀ : Divisor (chart₁ k (RatFunc k)) (chart₂ k (RatFunc k))}
    (hW₀ : ∀ D, ω₀ ∈ Ω k (RatFunc k) D ↔ D ≤ W₀) (D : Divisor (chart₁ k E) (chart₂ k E)) :
    cotrace (RatFunc k) E ω₀ ∈ Ω k E D ↔ D ≤ cotraceDiv k E W₀ :=
  cotrace_mem_Ω_iff (E := E) (S₁ := chart₁ k E) (S₂ := chart₂ k E) hW₀ D

variable [IsAlgClosed k]

/-- If `f ω` is regular and `W` is the divisor of `ω`, then `f ∈ L(W)`. -/
theorem mem_L_of_mulDual {ω : Module.Dual k E} {W : Divisor (chart₁ k E) (chart₂ k E)}
    (hω : ω ≠ 0) (hW : ∀ D, ω ∈ Ω k E D ↔ D ≤ W) {f : E}
    (hf : mulDual f ω ∈ Ω k E (0 : Divisor (chart₁ k E) (chart₂ k E))) : f ∈ L k E W := by
  have hk := closed_of_isAlgClosed' (k := k) (F := E)
  obtain ⟨P⟩ := nonempty_place₁ k E
  have hb := toΩ_bijective _ (eulerChar_genus k E hk) (L_zero_eq k E hk) P hω hW 0
  obtain ⟨x, hx⟩ := hb.2 ⟨mulDual f ω, hf⟩
  have h1 : mulDual (x.1 - f) ω = 0 := by
    have := congrArg Subtype.val hx
    change mulDual x.1 ω = mulDual f ω at this
    ext y
    simp only [mulDual_apply, sub_mul, map_sub, LinearMap.zero_apply]
    rw [← mulDual_apply, ← mulDual_apply, this, sub_self]
  have h2 := mulDual_eq_zero hω h1
  have hxf : x.1 = f := sub_eq_zero.1 h2
  have h3 : x.1 ∈ L k E (W - 0) := x.2
  rw [hxf] at h3
  simpa using h3

end top

section tower

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]
variable {E : Type*} [Field E] [Algebra k E] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]
variable [Algebra F E] [IsScalarTower k F E] [IsScalarTower k[X] F E]
  [IsScalarTower (RatFunc k) F E] [FiniteDimensional F E] [Algebra.IsSeparable F E]

/-- The cotrace from `F` to `E` of `f ω` is `f` times the cotrace of `ω`. -/
theorem cotrace_mulDual (ω : Module.Dual k F) (f : F) :
    cotrace F E (mulDual f ω) = mulDual (algebraMap F E f) (cotrace F E ω) := by
  ext y
  rw [cotrace_apply, mulDual_apply, mulDual_apply, cotrace_apply, ← smul_eq_mul,
    ← Algebra.smul_def, LinearMap.map_smul, smul_eq_mul]

/-- Cotraces compose. -/
theorem cotrace_cotrace (ω : Module.Dual k (RatFunc k)) :
    cotrace F E (cotrace (RatFunc k) F ω) = cotrace (RatFunc k) E ω := by
  ext y
  rw [cotrace_apply, cotrace_apply, cotrace_apply, Algebra.trace_trace]

variable [IsAlgClosed k]

set_option maxHeartbeats 2000000 in
/-- **A regular differential from an intermediate field.** If `F` has genus at least one, some
`f ∈ F`, `f ≠ 0`, lies in `L(conorm W₀ + 𝔇)` of `E`: `f ω₀` is regular on `E`. -/
theorem exists_regular (hF : 1 ≤ genus k F) {ω₀ : Module.Dual k (RatFunc k)}
    {W₀ : Divisor (chart₁ k (RatFunc k)) (chart₂ k (RatFunc k))} (hω₀ : ω₀ ≠ 0)
    (hW₀ : ∀ D, ω₀ ∈ Ω k (RatFunc k) D ↔ D ≤ W₀) :
    ∃ f : F, f ≠ 0 ∧ algebraMap F E f ∈ L k E (cotraceDiv k E W₀) := by
  have hkF := closed_of_isAlgClosed' (k := k) (F := F)
  obtain ⟨P⟩ := nonempty_place₁ k F
  have hχF := eulerChar_genus k F hkF
  set ωF := cotrace (RatFunc k) F ω₀ with hωF
  have hωF0 : ωF ≠ 0 := cotrace_ne_zero hω₀
  have hωFmem : ωF ∈ Ω k F (cotraceDiv k F W₀) := (cotrace_canonical hW₀ _).2 le_rfl
  -- a nonzero regular differential of `F`
  obtain ⟨_, hH1, -⟩ := riemann k F (0 : Divisor (chart₁ k F) (chart₂ k F))
  have hdim : Module.finrank k (Ω k F (0 : Divisor (chart₁ k F) (chart₂ k F))) = genus k F :=
    finrank_Ω _
  have hne : Ω k F (0 : Divisor (chart₁ k F) (chart₂ k F)) ≠ ⊥ := by
    intro h
    rw [h, finrank_bot] at hdim
    omega
  obtain ⟨η, hη, hη0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hne
  obtain ⟨f, hf⟩ := exists_mulDual_eq _ hχF (L_zero_eq k F hkF) P hωFmem hη hωF0
  refine ⟨f, fun h0 => hη0 ?_, ?_⟩
  · rw [← hf, h0]
    ext y
    simp [mulDual_apply]
  -- its cotrace is regular on `E`
  have h1 : cotrace F E η ∈ Ω k E (conormDiv (S₁ := chart₁ k E) (S₂ := chart₂ k E)
      (0 : Divisor (chart₁ k F) (chart₂ k F)) +
        diffDiv (chart₁ k F) (chart₂ k F) (chart₁ k E) (chart₂ k E)) :=
    cotrace_mem_Ω hη
  have h0 : (0 : Divisor (chart₁ k E) (chart₂ k E)) ≤ conormDiv (S₁ := chart₁ k E)
      (S₂ := chart₂ k E) (0 : Divisor (chart₁ k F) (chart₂ k F)) +
        diffDiv (chart₁ k F) (chart₂ k F) (chart₁ k E) (chart₂ k E) := by
    have hc : conormDiv (S₁ := chart₁ k E) (S₂ := chart₂ k E)
        (0 : Divisor (chart₁ k F) (chart₂ k F)) = 0 := by
      simp only [conormDiv, Prod.fst_zero, Prod.snd_zero, conorm_zero]; rfl
    rw [hc, zero_add]
    exact diffDiv_nonneg
  have h2 := Ω_anti h0 h1
  rw [← hf, cotrace_mulDual, hωF, cotrace_cotrace] at h2
  exact mem_L_of_mulDual (cotrace_ne_zero hω₀) (cotrace_canonical hW₀) h2

end tower

end RiemannRoch
