import MathlibExt.UnimodularPairs

/-!
# Frames in a module over a ring of finite stable rank

`StableRange s R` is the condition of H. Bass: a unimodular row of length `s + 1` can be shortened
by adding multiples of the last entry to the others.

Let `A` be a submodule of a left `R`-module `M` and `C` a submodule of the dual of `M`.
`HasFrame A C n` says that `A` contains `n` vectors with dual forms in `C`.

* `StableRange.of_le`: the condition for longer rows.
* `UnimodularPair.HasFrame.ann`: passing from `C` to the forms that kill a given `C`-unimodular
  vector `v` costs one vector of the frame, also when `v` is not in `A`.
* `UnimodularPair.Adapted.ann`: the same for frames adapted to a further linear form.

Reference: W. van der Kallen, *Homology stability for linear groups*, Invent. Math. 60 (1980), §2.
-/

open MulOpposite

/-- Bass's stable range condition, for rows that generate `R` as a right ideal. -/
def StableRange (s : ℕ) (R : Type*) [Ring R] : Prop :=
  ∀ (x : Fin s → R) (y : R), (∃ (r : Fin s → R) (r₀ : R), ∑ i, x i * r i + y * r₀ = 1) →
    ∃ t r : Fin s → R, ∑ i, (x i + y * t i) * r i = 1

theorem StableRange.of_le {s : ℕ} {R : Type*} [Ring R] (h : StableRange s R) {n : ℕ} (hn : s ≤ n) :
    StableRange n R := by
  induction n, hn using Nat.le_induction with
  | base => exact h
  | succ n _ ih =>
    rintro x y ⟨r, r₀, hr⟩
    rw [Fin.sum_univ_succ] at hr
    obtain ⟨t, ρ, hρ⟩ := ih (fun i => x i.succ) (x 0 * r 0 + y * r₀)
      ⟨fun i => r i.succ, 1, by rw [mul_one, ← hr]; abel⟩
    refine ⟨Fin.cons 0 fun i => r₀ * t i, Fin.cons (r 0 * ∑ i, t i * ρ i) ρ, ?_⟩
    rw [Fin.sum_univ_succ]
    simp only [Fin.cons_zero, Fin.cons_succ]
    rw [← hρ, mul_zero, add_zero, ← mul_assoc, Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    noncomm_ring

namespace UnimodularPair

variable {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]
  {A : Submodule R M} {C : Submodule Rᵐᵒᵖ (M →ₗ[R] R)}

/-- `A` contains `n` vectors with dual forms in `C`. -/
def HasFrame (A : Submodule R M) (C : Submodule Rᵐᵒᵖ (M →ₗ[R] R)) (n : ℕ) : Prop :=
  ∃ (a : Fin n → M) (α : Fin n → M →ₗ[R] R), (∀ i, a i ∈ A) ∧ (∀ i, α i ∈ C) ∧
    ∀ i j, α i (a j) = if i = j then 1 else 0

theorem HasFrame.mono {A' : Submodule R M} {C' : Submodule Rᵐᵒᵖ (M →ₗ[R] R)} {n : ℕ}
    (h : HasFrame A C n) (hA : A ≤ A') (hC : C ≤ C') : HasFrame A' C' n := by
  obtain ⟨a, α, h1, h2, h3⟩ := h
  exact ⟨a, α, fun i => hA (h1 i), fun i => hC (h2 i), h3⟩

theorem HasFrame.of_le {m n : ℕ} (h : HasFrame A C n) (hmn : m ≤ n) : HasFrame A C m := by
  obtain ⟨a, α, h1, h2, h3⟩ := h
  refine ⟨a ∘ Fin.castLE hmn, α ∘ Fin.castLE hmn, fun i => h1 _, fun i => h2 _, fun i j => ?_⟩
  simp [h3]

/-- A combination of forms. -/
theorem sum_op_smul_apply {n : ℕ} (ρ : Fin n → R) (α : Fin n → M →ₗ[R] R) (v : M) :
    (∑ i, op (ρ i) • α i) v = ∑ i, α i v * ρ i := by simp

theorem sum_op_smul_mem {n : ℕ} (ρ : Fin n → R) {α : Fin n → M →ₗ[R] R} (h : ∀ i, α i ∈ C) :
    ∑ i, op (ρ i) • α i ∈ C := C.sum_mem fun i _ => C.smul_mem _ (h i)

/-- One pair `(b, η)` and a frame `(a, α)`, dual to each other. -/
structure Dual {n : ℕ} (b : M) (η : M →ₗ[R] R) (a : Fin n → M) (α : Fin n → M →ₗ[R] R) : Prop where
  hb : η b = 1
  ha : ∀ i, η (a i) = 0
  hα : ∀ i, α i b = 0
  h : ∀ i j, α i (a j) = if i = j then 1 else 0

theorem HasFrame.exists_dual {n : ℕ} (h : HasFrame A C (n + 1)) :
    ∃ b ∈ A, ∃ η ∈ C, ∃ (a : Fin n → M) (α : Fin n → M →ₗ[R] R), (∀ i, a i ∈ A) ∧
      (∀ i, α i ∈ C) ∧ Dual b η a α := by
  obtain ⟨a, α, h1, h2, h3⟩ := h
  refine ⟨a 0, h1 0, α 0, h2 0, fun i => a i.succ, fun i => α i.succ, fun i => h1 _, fun i => h2 _,
    ⟨by simp [h3], fun i => ?_, fun i => ?_, fun i j => ?_⟩⟩
  · rw [h3, if_neg (Fin.succ_ne_zero i).symm]
  · rw [h3, if_neg (Fin.succ_ne_zero i)]
  · rw [h3]; simp

/-- The forms can be changed so that their values at `v` form a unimodular row. -/
theorem Dual.exists_row {s n : ℕ} (hR : StableRange s R) (hn : s ≤ n + 1) {b : M}
    {η : M →ₗ[R] R} {a : Fin n → M} {α : Fin n → M →ₗ[R] R} (hD : Dual b η a α) (hη : η ∈ C)
    (hα : ∀ i, α i ∈ C) {v : M} {β : M →ₗ[R] R} (hβ : β ∈ C) (hv : β v = 1) :
    ∃ η' ∈ C, ∃ α' : Fin n → M →ₗ[R] R, (∀ i, α' i ∈ C) ∧ Dual b η' a α' ∧
      ∃ (ρ : Fin n → R) (ρ₀ : R), ∑ i, α' i v * ρ i + η' v * ρ₀ = 1 := by
  let γ : M →ₗ[R] R := β - op (β b) • η - ∑ i, op (β (a i)) • α i
  have hγC : γ ∈ C := C.sub_mem (C.sub_mem hβ (C.smul_mem _ hη)) (sum_op_smul_mem _ hα)
  have hγ : ∀ w, γ w = β w - η w * β b - ∑ i, α i w * β (a i) := fun w => by
    simp only [γ, LinearMap.sub_apply, sum_op_smul_apply, LinearMap.smul_apply, op_smul_eq_mul]
  have hγb : γ b = 0 := by rw [hγ, hD.hb]; simp [hD.hα]
  have hγa : ∀ j, γ (a j) = 0 := fun j => by rw [hγ, hD.ha]; simp [hD.h]
  obtain ⟨t, r, ht⟩ := hR.of_le hn (Fin.cons (η v) fun i => α i v) (γ v)
    ⟨Fin.cons (β b) fun i => β (a i), 1, by
      rw [Fin.sum_univ_succ]
      simp only [Fin.cons_zero, Fin.cons_succ]
      rw [hγ, hv]; noncomm_ring⟩
  rw [Fin.sum_univ_succ] at ht
  simp only [Fin.cons_zero, Fin.cons_succ] at ht
  refine ⟨η + op (t 0) • γ, C.add_mem hη (C.smul_mem _ hγC), fun i => α i + op (t i.succ) • γ,
    fun i => C.add_mem (hα i) (C.smul_mem _ hγC), ⟨?_, fun i => ?_, fun i => ?_, fun i j => ?_⟩,
    fun i => r i.succ, r 0, ?_⟩
  · simp [hD.hb, hγb]
  · simp [hD.ha, hγa]
  · simp [hD.hα, hγb]
  · simp [hD.h, hγa]
  · rw [← ht, add_comm]; simp

/-- After a change of `b` the values of the forms `α` at `v` already form a unimodular row. -/
theorem Dual.exists_row' {s n : ℕ} (hR : StableRange s R) (hn : s ≤ n) {b : M}
    {η : M →ₗ[R] R} {a : Fin n → M} {α : Fin n → M →ₗ[R] R} (hD : Dual b η a α) (hη : η ∈ C)
    (hα : ∀ i, α i ∈ C) {v : M} {β : M →ₗ[R] R} (hβ : β ∈ C) (hv : β v = 1) :
    ∃ (t : Fin n → R), ∃ η' ∈ C, ∃ α' : Fin n → M →ₗ[R] R, (∀ i, α' i ∈ C) ∧
      Dual (b - ∑ i, t i • a i) η' a α' ∧ ∃ ρ : Fin n → R, ∑ i, α' i v * ρ i = 1 := by
  obtain ⟨η, hη, α, hα, hD, ρ, ρ₀, h1⟩ := hD.exists_row hR (by omega) hη hα hβ hv
  obtain ⟨t, r, ht⟩ := hR.of_le hn (fun i => α i v) (η v) ⟨ρ, ρ₀, h1⟩
  refine ⟨t, η, hη, fun i => α i + op (t i) • η, fun i => C.add_mem (hα i) (C.smul_mem _ hη),
    ⟨?_, hD.ha, fun i => ?_, fun i j => ?_⟩, r, ?_⟩
  · simp [hD.hb, hD.ha]
  · simp [hD.hb, hD.ha, hD.hα, hD.h]
  · simp [hD.ha, hD.h]
  · rw [← ht]; simp

/-- **Killing a unimodular vector** costs one vector of a frame. -/
theorem HasFrame.ann {s n : ℕ} (hR : StableRange s R) (hn : s ≤ n) (h : HasFrame A C (n + 1))
    {v : M} {β : M →ₗ[R] R} (hβ : β ∈ C) (hv : β v = 1) : HasFrame A (C ⊓ ann v) n := by
  obtain ⟨b, hb, η, hη, a, α, ha, hα, hD⟩ := h.exists_dual
  obtain ⟨t, η, hη, α, hα, hD, ρ, hρ⟩ := hD.exists_row' hR hn hη hα hβ hv
  have hb' : b - ∑ i, t i • a i ∈ A := A.sub_mem hb (A.sum_mem fun i _ => A.smul_mem _ (ha i))
  generalize b - ∑ i, t i • a i = b at hb' hD
  let y : R := η v - 1
  let η' : M →ₗ[R] R := η - ∑ i, op (ρ i * y) • α i
  have hη'C : η' ∈ C := C.sub_mem hη (sum_op_smul_mem _ hα)
  have hη' : ∀ w, η' w = η w - ∑ i, α i w * (ρ i * y) := fun w => by
    simp only [η', LinearMap.sub_apply, sum_op_smul_apply]
  have hv' : η' v = 1 := by
    rw [hη']; simp only [← mul_assoc, ← Finset.sum_mul]; rw [hρ]; simp [y]
  have hb1 : η' b = 1 := by rw [hη']; simp [hD.hb, hD.hα]
  have ha1 : ∀ j, η' (a j) = -(ρ j * y) := fun j => by rw [hη', hD.ha]; simp [hD.h]
  refine ⟨fun i => a i + (ρ i * y) • b, fun i => α i - op (α i v) • η',
    fun i => A.add_mem (ha i) (A.smul_mem _ hb'),
    fun i => ⟨C.sub_mem (hα i) (C.smul_mem _ hη'C), ?_⟩, fun i j => ?_⟩
  · simp [hv']
  · simp [hb1, ha1, hD.hα, hD.h]

/-- A frame of `n + 1` vectors, one of which has value `1` under `θ` and the others value `0`. -/
def Adapted (A : Submodule R M) (C : Submodule Rᵐᵒᵖ (M →ₗ[R] R)) (θ : M →ₗ[R] R) (n : ℕ) : Prop :=
  ∃ e ∈ A, ∃ η ∈ C, θ e = 1 ∧ η e = 1 ∧
    HasFrame (A ⊓ LinearMap.ker θ ⊓ LinearMap.ker η) (C ⊓ UnimodularPair.ann e) n

/-- Killing a unimodular vector costs one vector of an adapted frame. -/
theorem Adapted.ann {s n : ℕ} (hR : StableRange s R) (hn : s ≤ n) {θ : M →ₗ[R] R}
    (h : Adapted A C θ (n + 1)) {v : M} {β : M →ₗ[R] R} (hβ : β ∈ C) (hv : β v = 1) :
    Adapted A (C ⊓ UnimodularPair.ann v) θ n := by
  obtain ⟨b, hb, η, hη, hθ, hηb, a, α, ha, hα, h3⟩ := h
  have hD : Dual b η a α := ⟨hηb, fun i => (ha i).2, fun i => (hα i).2, h3⟩
  obtain ⟨t, η, hη, α, hα, hD, ρ, hρ⟩ :=
    hD.exists_row' hR (by omega) hη (fun i => (hα i).1) hβ hv
  have hbA : b - ∑ i, t i • a i ∈ A :=
    A.sub_mem hb (A.sum_mem fun i _ => A.smul_mem _ (ha i).1.1)
  have hbθ : θ (b - ∑ i, t i • a i) = 1 := by
    have : ∀ i, θ (a i) = 0 := fun i => (ha i).1.2
    simp [hθ, this]
  generalize b - ∑ i, t i • a i = b at hbA hbθ hD
  have hF : HasFrame (A ⊓ LinearMap.ker θ ⊓ LinearMap.ker η) (C ⊓ UnimodularPair.ann b) (n + 1) :=
    ⟨a, α, fun i => ⟨(ha i).1, hD.ha i⟩, fun i => ⟨hα i, hD.hα i⟩, hD.h⟩
  let γ : M →ₗ[R] R := ∑ i, op (ρ i) • α i
  have hγ : γ ∈ C ⊓ UnimodularPair.ann b := sum_op_smul_mem _ fun i => ⟨hα i, hD.hα i⟩
  have hγv : γ v = 1 := by rw [← hρ]; exact sum_op_smul_apply _ _ _
  obtain ⟨a', α', ha', hα', h4⟩ := hF.ann hR hn hγ hγv
  let η₁ : M →ₗ[R] R := η - op (η v) • γ
  have h1v : η₁ v = 0 := by simp [η₁, hγv]
  have h1b : η₁ b = 1 := by
    have : γ b = 0 := hγ.2
    simp [η₁, hD.hb, this]
  let η₂ : M →ₗ[R] R := η₁ - ∑ i, op (η₁ (a' i)) • α' i
  have h2 : ∀ w, η₂ w = η₁ w - ∑ i, α' i w * η₁ (a' i) := fun w => by
    simp only [η₂, LinearMap.sub_apply, sum_op_smul_apply]
  have hαv : ∀ i, α' i v = 0 := fun i => (hα' i).2
  have hαb : ∀ i, α' i b = 0 := fun i => (hα' i).1.2
  refine ⟨b, hbA, η₂, ⟨C.sub_mem (C.sub_mem hη (C.smul_mem _ hγ.1))
    (sum_op_smul_mem _ fun i => (hα' i).1.1), ?_⟩, hbθ, ?_, a', α', fun i => ⟨(ha' i).1, ?_⟩,
    fun i => ⟨⟨(hα' i).1.1, hαv i⟩, hαb i⟩, h4⟩
  · change η₂ v = 0
    rw [h2, h1v]; simp [hαv]
  · rw [h2, h1b]; simp [hαb]
  · change η₂ (a' i) = 0
    rw [h2]; simp [h4]

/-- In the borderline case one vector survives. -/
theorem Adapted.exists_ann {s : ℕ} (hR : StableRange s R) {θ : M →ₗ[R] R}
    (h : Adapted A C θ s) {v : M} {β : M →ₗ[R] R} (hβ : β ∈ C) (hv : β v = 1) :
    ∃ e ∈ A, θ e = 1 ∧ ∃ η ∈ C ⊓ UnimodularPair.ann v, η e = 1 := by
  obtain ⟨b, hb, η, hη, hθ, hηb, a, α, ha, hα, h3⟩ := h
  have hD : Dual b η a α := ⟨hηb, fun i => (ha i).2, fun i => (hα i).2, h3⟩
  obtain ⟨t, η, hη, α, hα, hD, ρ, hρ⟩ :=
    hD.exists_row' hR le_rfl hη (fun i => (hα i).1) hβ hv
  refine ⟨b - ∑ i, t i • a i, A.sub_mem hb (A.sum_mem fun i _ => A.smul_mem _ (ha i).1.1), ?_,
    η - op (η v) • ∑ i, op (ρ i) • α i, ⟨C.sub_mem hη (C.smul_mem _ (sum_op_smul_mem _ hα)), ?_⟩,
    ?_⟩
  · have : ∀ i, θ (a i) = 0 := fun i => (ha i).1.2
    simp [hθ, this]
  · change (η - op (η v) • ∑ i, op (ρ i) • α i) v = 0
    rw [LinearMap.sub_apply, LinearMap.smul_apply, sum_op_smul_apply, hρ]; simp
  · rw [LinearMap.sub_apply, LinearMap.smul_apply, sum_op_smul_apply, hD.hb]; simp [hD.hα]

end UnimodularPair
