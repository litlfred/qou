import QOU.StandardModel.HeckeH3Model

/-!
# The photon and the tangent of the pilot wave

`a = σ₀`, `b = σ₁` satisfy the `H₃(q)` relations over a commutative ring `R`, `h = q - q⁻¹`,
`V = σ₀σ₁⁻¹ = σ₀(σ₁ - h)`, `W = span{σ₀, σ₁, V}`.

An *ordered step* of the wave acts once on each pair of neighbouring strands, in a fixed order:
`step f g = (1 + f σ₀)(1 + g σ₁)`. It is the definition of `def:wave-step`: a choice, not a consequence of the photon's definition.

* `step_eq_photon`: every ordered step is a photon, `γ(f + h f g, g, f g)`.
* `span_steps`: `W` is the span of the differences `step f g - 1`.
* `step_first_order`, `V_not_first_order`: to first order at `1` a step reaches only
  `span{σ₀, σ₁}`, and `V` is not there. `V` enters with the product `f g`.
* `photon_is_step_iff`: a photon is one ordered step iff `φ₀₁ = (φ₀ - h φ₀₁) φ₁`.
* `wave_step_photon_directions`: these four statements together, in the regular model of `H₃(q)`.
* `reversed_step_not_photon`: with the other order and `f g ≠ 0`, a step is not in `span{1} + W`.
* `gW_conj_stable`, `W_le_gW`, `gW_least`: the least submodule that contains `W` and is stable under
  conjugation by `σ₀^{±1}`, `σ₁^{±1}` is `𝔤_W`. It contains `σ₀σ₁σ₀` (`electron_mem_of_stable`).
* `skew_part`, `sym_part_eq_zero`: for the anti-involution fixing `σ₀, σ₁`, the skew part of a
  photon direction is `φ₀₁ [σ₀, σ₁]`, and its symmetric part vanishes only for zero weights
  (up to 2-torsion).
* `readout_variation`: the first variation of a cyclic readout sees only the symmetric part.

-- Ref: [leitner2026] def:wave-step, prop:wave-step-photon-directions,
-- rem:intrinsic-photon-directions
-/

set_option autoImplicit false

namespace QOU.StandardModel.PhotonWaveTangent

open QOU.HeckeH3Model
open QOU.Mass.BorromeanPhotonFactorisation
open QOU.StandardModel.PhotonLieClosure (gW gens cC dD elem_mem_gW_iff)

section Abstract

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {h : R} {a b : A}

/-- One ordered step: first index `1` on the right, then index `0`. -/
def step (a b : A) (f g : R) : A := (1 + f • a) * (1 + g • b)

/-- The photon directions `W`. -/
def W (h : R) (a b : A) : Submodule R A := Submodule.span R {a, b, vertex h a b}

theorem step_expand (a b : A) (f g : R) :
    step a b f g = 1 + f • a + g • b + (f * g) • (a * b) := by
  simp only [step, add_mul, mul_add, one_mul, mul_one, smul_mul_smul_comm]; abel

/-- **Every ordered step is a photon.** No relation of the algebra is used. -/
theorem step_eq_photon (h : R) (a b : A) (f g : R) :
    step a b f g = 1 + (f + h * (f * g)) • a + g • b + (f * g) • vertex h a b := by
  rw [step_expand, vertex, mul_sub, mul_smul_comm, mul_one]; module

/-- **`W` is the span of the ordered steps, measured from `1`.** -/
theorem span_steps (h : R) (a b : A) :
    Submodule.span R {x | ∃ f g : R, x = step a b f g - 1} = W h a b := by
  apply le_antisymm
  · rw [Submodule.span_le]
    rintro _ ⟨f, g, rfl⟩
    have e : step a b f g - 1
        = (f + h * (f * g)) • a + g • b + (f * g) • vertex h a b := by
      rw [step_eq_photon h]; abel
    rw [e]
    exact add_mem (add_mem (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
      (Submodule.smul_mem _ _ (Submodule.subset_span (by simp))))
      (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
  · set S := Submodule.span R {x | ∃ f g : R, x = step a b f g - 1}
    have ha : a ∈ S := Submodule.subset_span ⟨1, 0, by simp [step]⟩
    have hb : b ∈ S := Submodule.subset_span ⟨0, 1, by simp [step]⟩
    have h1 : step a b (1 : R) 1 - 1 ∈ S := Submodule.subset_span ⟨1, 1, rfl⟩
    have hV : vertex h a b = (step a b (1 : R) 1 - 1) - b - (1 + h) • a := by
      rw [step_eq_photon h]; module
    rw [W, Submodule.span_le]
    rintro x (rfl | rfl | rfl)
    · exact ha
    · exact hb
    · rw [hV]; exact sub_mem (sub_mem h1 hb) (Submodule.smul_mem _ _ ha)

/-- **First order.** If `f g = 0`, for instance `f, g` multiples of one `ε` with `ε² = 0`, the
step has no `V` term. -/
theorem step_first_order (a b : A) {f g : R} (hfg : f * g = 0) :
    step a b f g = 1 + f • a + g • b := by
  rw [step_expand, hfg, zero_smul, add_zero]

/-- **The mixed difference of the step is the two-crossing term.** -/
theorem step_mixed (a b : A) (f g : R) :
    step a b f g - step a b f 0 - step a b 0 g + 1 = (f * g) • (a * b) := by
  simp only [step_expand, mul_zero, zero_mul, zero_smul]; abel

/-- **Skew part of a photon direction.** For an anti-multiplicative linear `d` fixing `a, b`,
the skew part of `φ₀σ₀ + φ₁σ₁ + φ₀₁V` is `φ₀₁[σ₀, σ₁]`: only the vertex contributes. -/
theorem skew_part (d : A →ₗ[R] A) (hd : ∀ x y, d (x * y) = d y * d x)
    (ha : d a = a) (hb : d b = b) (x y z : R) :
    (x • a + y • b + z • vertex h a b) - d (x • a + y • b + z • vertex h a b)
      = z • (a * b - b * a) := by
  simp only [vertex, map_add, map_smul, hd, map_sub, ha, hb, mul_sub, mul_smul_comm, mul_one]
  module

/-- **First variation of a cyclic readout.** The first-order change of `τ(ψ† x ψ)` at `ψ = 1` in
the direction `w` is `τ((w + w†) x)`, so a skew `w` changes nothing at first order. -/
theorem readout_variation (τ : A →ₗ[R] R) (hτ : ∀ x y, τ (x * y) = τ (y * x)) (w w' x : A) :
    τ (w' * x) + τ (x * w) = τ ((w + w') * x) := by
  rw [hτ x w, ← map_add, ← add_mul, add_comm]

end Abstract

section Model

variable {R : Type*} [CommRing R]

/-- **`V` is not a first-order direction of the ordered step.** -/
theorem V_not_first_order [Nontrivial R] (h : R) :
    modelV h ∉ Submodule.span R {heckeL0 h, heckeL1 h} := by
  rw [Submodule.mem_span_pair]
  rintro ⟨x, y, e⟩
  have := (F1_independent h (c₀ := 0) (c₁ := x) (c₂ := y) (c₃ := -1) (by
    rw [← e]; module)).2.2.2
  exact one_ne_zero (neg_eq_zero.mp this)

/-- **Which photons are one ordered step.** -/
theorem photon_is_step_iff (h x y z : R) :
    (∃ f g : R, step (heckeL0 h) (heckeL1 h) f g
        = 1 + x • heckeL0 h + y • heckeL1 h + z • modelV h)
      ↔ z = (x - h * z) * y := by
  constructor
  · rintro ⟨f, g, e⟩
    rw [step_eq_photon h] at e
    obtain ⟨-, e1, e2, e3⟩ := F1_independent h (c₀ := 0) (c₁ := f + h * (f * g) - x)
      (c₂ := g - y) (c₃ := f * g - z) (by
        linear_combination (norm := module) e)
    have e2' : g = y := sub_eq_zero.mp e2
    have e3' : f * g = z := sub_eq_zero.mp e3
    rw [e3'] at e1
    have e1' : f = x - h * z := by linear_combination e1
    rw [← e2', ← e1', e3']
  · intro hz
    refine ⟨x - h * z, y, ?_⟩
    rw [step_eq_photon h, ← hz]
    module

/-- **The ordered steps and the photon directions**, in the regular model of `H₃(q)`: every step is
a photon; the steps measured from `1` span `W`; a step with `f g = 0` has no `V` term, and `V` is
not in `span{σ₀, σ₁}`; and a photon is one step exactly when `φ₀₁ = (φ₀ - h φ₀₁) φ₁`. -/
theorem wave_step_photon_directions [Nontrivial R] (h : R) :
    (∀ f g : R, step (heckeL0 h) (heckeL1 h) f g
      = 1 + (f + h * (f * g)) • heckeL0 h + g • heckeL1 h + (f * g) • modelV h) ∧
    Submodule.span R {x | ∃ f g : R, x = step (heckeL0 h) (heckeL1 h) f g - 1}
      = W h (heckeL0 h) (heckeL1 h) ∧
    ((∀ f g : R, f * g = 0 →
        step (heckeL0 h) (heckeL1 h) f g = 1 + f • heckeL0 h + g • heckeL1 h) ∧
      modelV h ∉ Submodule.span R {heckeL0 h, heckeL1 h}) ∧
    (∀ x y z : R, (∃ f g : R, step (heckeL0 h) (heckeL1 h) f g
        = 1 + x • heckeL0 h + y • heckeL1 h + z • modelV h) ↔ z = (x - h * z) * y) :=
  ⟨step_eq_photon h _ _, span_steps h _ _,
    ⟨fun _ _ hfg => step_first_order _ _ hfg, V_not_first_order h⟩, photon_is_step_iff h⟩

/-- **The other order leaves the photon plane.** -/
theorem reversed_step_not_photon (h : R) {f g : R} (hfg : f * g ≠ 0) (c₀ c₁ c₂ c₃ : R) :
    step (heckeL1 h) (heckeL0 h) g f
      ≠ c₀ • (1 : M6 R) + c₁ • heckeL0 h + c₂ • heckeL1 h + c₃ • modelV h := by
  intro hc
  have e := coord_F1 h c₀ c₁ c₂ c₃ 4
  rw [← hc, step_expand] at e
  simp [coord, te, Module.End.mul_apply] at e
  exact hfg (by rw [mul_comm]; exact e)

/-- Every element of `𝔤_W` is `Σ cᵢTᵢ` with `c₀ = 0`. -/
theorem exists_elem_of_mem_gW (h : R) {x : M6 R} (hx : x ∈ gW h) :
    ∃ c : Fin 6 → R, c 0 = 0 ∧ x = elem h c := by
  induction hx using Submodule.span_induction with
  | mem y hy =>
    simp only [gens, Set.mem_insert_iff, Set.mem_singleton_iff] at hy
    rcases hy with rfl | rfl | rfl | rfl | rfl
    · exact ⟨![0, 1, 0, 0, 0, 0], rfl, by simp [elem]⟩
    · exact ⟨![0, 0, 1, 0, 0, 0], rfl, by simp [elem]⟩
    · exact ⟨![0, -h, 0, 1, 0, 0], rfl, by
        simp [elem, vertex_eq]; module⟩
    · exact ⟨![0, 0, 0, 1, -1, 0], rfl, by simp [elem, cC]; module⟩
    · exact ⟨![0, 0, 0, 0, 0, 1], rfl, by simp [elem, dD]⟩
  | zero => exact ⟨0, rfl, by simp [elem]⟩
  | add y z _ _ hy hz =>
    obtain ⟨c, c0, rfl⟩ := hy
    obtain ⟨d, d0, rfl⟩ := hz
    exact ⟨c + d, by simp [c0, d0], by simp only [elem, Pi.add_apply]; module⟩
  | smul r y _ hy =>
    obtain ⟨c, c0, rfl⟩ := hy
    exact ⟨r • c, by simp [c0], by simp only [elem, Pi.smul_apply, smul_eq_mul]; module⟩

/-- Stability under conjugation by `σ₀^{±1}` and `σ₁^{±1}`. -/
def ConjStable (h : R) (S : Submodule R (M6 R)) : Prop :=
  ∀ x ∈ S, heckeL0 h * x * (heckeL0 h - h • 1) ∈ S ∧ (heckeL0 h - h • 1) * x * heckeL0 h ∈ S ∧
    heckeL1 h * x * (heckeL1 h - h • 1) ∈ S ∧ (heckeL1 h - h • 1) * x * heckeL1 h ∈ S

theorem s0_mul_elem (h : R) (c : Fin 6 → R) : heckeL0 h * elem h c
    = elem h ![c 1, c 0 + h * c 1, c 3, c 2 + h * c 3, c 5, c 4 + h * c 5] := by
  ext v i; fin_cases i <;> simp [elem, Module.End.mul_apply] <;> ring

theorem s1_mul_elem (h : R) (c : Fin 6 → R) : heckeL1 h * elem h c
    = elem h ![c 2, c 4, c 0 + h * c 2, c 5, c 1 + h * c 4, c 3 + h * c 5] := by
  ext v i; fin_cases i <;> simp [elem, Module.End.mul_apply] <;> ring

theorem elem_mul_s0 (h : R) (c : Fin 6 → R) : elem h c * heckeL0 h
    = elem h ![c 1, c 0 + h * c 1, c 4, c 5, c 2 + h * c 4, c 3 + h * c 5] := by
  ext v i; fin_cases i <;> simp [elem, Module.End.mul_apply] <;> ring

theorem elem_mul_s1 (h : R) (c : Fin 6 → R) : elem h c * heckeL1 h
    = elem h ![c 2, c 3, c 0 + h * c 2, c 1 + h * c 3, c 5, c 4 + h * c 5] := by
  ext v i; fin_cases i <;> simp [elem, Module.End.mul_apply] <;> ring

theorem elem_sub_smul (h : R) (c d : Fin 6 → R) :
    elem h c - h • elem h d = elem h (c - h • d) := by
  simp only [elem, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; module

/-- **`𝔤_W` is stable under conjugation.** -/
theorem gW_conj_stable (h : R) : ConjStable h (gW h) := by
  intro x hx
  obtain ⟨c, c0, rfl⟩ := exists_elem_of_mem_gW h hx
  simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, one_mul, s0_mul_elem,
    s1_mul_elem, elem_mul_s0, elem_mul_s1, elem_sub_smul, elem_mem_gW_iff]
  simp [c0]

/-- `W ⊆ 𝔤_W`. -/
theorem W_le_gW (h : R) : W h (heckeL0 h) (heckeL1 h) ≤ gW h := by
  refine Submodule.span_mono ?_
  rintro x (rfl | rfl | rfl) <;> simp [gens]

/-- **`𝔤_W` is the least conjugation-stable submodule containing `W`.** -/
theorem gW_least (h : R) (S : Submodule R (M6 R)) (hS : ConjStable h S)
    (hW : W h (heckeL0 h) (heckeL1 h) ≤ S) : gW h ≤ S := by
  have h0 : heckeL0 h ∈ S := hW (Submodule.subset_span (by simp))
  have h1 : heckeL1 h ∈ S := hW (Submodule.subset_span (by simp))
  have hV : modelV h ∈ S := hW (Submodule.subset_span (by simp))
  -- `σ₀σ₁σ₀⁻¹ = σ₀σ₁σ₀ - hσ₀σ₁`
  have hD : dD h ∈ S := by
    have e : dD h = heckeL0 h * heckeL1 h * (heckeL0 h - h • 1)
        + h • (modelV h + h • heckeL0 h) := by
      simp only [dD, vertex, mul_sub, mul_smul_comm, mul_one]; module
    rw [e]
    exact add_mem (hS _ h1).1 (S.smul_mem _ (add_mem hV (S.smul_mem _ h0)))
  -- `σ₁⁻¹σ₀σ₁ = σ₀σ₁σ₀⁻¹`; the mirror vertex comes from `σ₁⁻¹Vσ₁ = σ₁⁻¹σ₀`
  have hba : heckeL1 h * heckeL0 h ∈ S := by
    have e : heckeL1 h * heckeL0 h
        = (heckeL1 h - h • 1) * modelV h * heckeL1 h + h • heckeL0 h := by
      ext v i; fin_cases i <;> simp [vertex, Module.End.mul_apply]
    rw [e]; exact add_mem (hS _ hV).2.2.2 (S.smul_mem _ h0)
  have hC : cC h ∈ S := by
    have e : cC h = modelV h + h • heckeL0 h - heckeL1 h * heckeL0 h := by
      simp only [cC, vertex, mul_sub, mul_smul_comm, mul_one]; abel
    rw [e]; exact sub_mem (add_mem hV (S.smul_mem _ h0)) hba
  rw [gW, Submodule.span_le]
  intro x hx
  simp only [gens, Set.mem_insert_iff, Set.mem_singleton_iff] at hx
  rcases hx with rfl | rfl | rfl | rfl | rfl <;> assumption

/-- **A conjugation-stable space of directions that contains the photon directions contains the
electron word.** -/
theorem electron_mem_of_stable (h : R) (S : Submodule R (M6 R)) (hS : ConjStable h S)
    (hW : W h (heckeL0 h) (heckeL1 h) ≤ S) : heckeL0 h * heckeL1 h * heckeL0 h ∈ S :=
  gW_least h S hS hW (Submodule.subset_span (by simp [gens]))

/-- **The electron word is not a photon direction.** -/
theorem electron_not_mem_W [Nontrivial R] (h c₀ c₁ c₂ c₃ : R) :
    heckeL0 h * heckeL1 h * heckeL0 h
      ≠ c₀ • (1 : M6 R) + c₁ • heckeL0 h + c₂ • heckeL1 h + c₃ • modelV h := by
  intro hc
  have e := coord_F1 h c₀ c₁ c₂ c₃ 5
  rw [← hc] at e
  simp [coord, te, Module.End.mul_apply] at e

/-- **No photon direction is purely skew.** The symmetric part
`2φ₀σ₀ + 2φ₁σ₁ + φ₀₁(V + V†)`, `V† = σ₁⁻¹σ₀`, vanishes only if `φ₀₁ = 0` and
`2φ₀ = 2φ₁ = 0`. -/
theorem sym_part_eq_zero (h x y z : R)
    (e : (2 * x) • heckeL0 h + (2 * y) • heckeL1 h
      + z • (modelV h + (heckeL1 h - h • 1) * heckeL0 h) = 0) :
    z = 0 ∧ 2 * x = 0 ∧ 2 * y = 0 := by
  have k : ∀ i, coord ((2 * x) • heckeL0 h + (2 * y) • heckeL1 h
      + z • (modelV h + (heckeL1 h - h • 1) * heckeL0 h)) i = 0 := fun i => by rw [e]; rfl
  have k1 := k 1; have k2 := k 2; have k4 := k 4
  simp [coord, te, vertex, Module.End.mul_apply] at k1 k2 k4
  refine ⟨k4, ?_, ?_⟩
  · rw [k4] at k1; simpa using k1
  · simpa using k2

end Model

end QOU.StandardModel.PhotonWaveTangent
