import QOU.StandardModel.HeckeH3Model

/-!
# The photon and the tangent of the pilot wave

`a = σ₀`, `b = σ₁` satisfy the `H₃(q)` relations over a commutative ring `R`, `h = q - q⁻¹`,
`V = σ₀σ₁⁻¹ = σ₀(σ₁ - h)`. The photon directions are the combinations of `σ₀, σ₁, V` (`InW`).

An *ordered step* of the wave acts at most once on each pair of neighbouring strands, in a fixed
order: `step a b f g = (1 + f σ₀)(1 + g σ₁)`. It is the definition of `def:wave-step`: a choice, not
a consequence of the photon's definition.

`IsH3 h a b` says that `a, b` satisfy the relations and that the six normal forms
`1, a, b, ab, ba, aba` are linearly independent. This holds in `H₃(q)`, which is free on them; the
regular model satisfies it (`isH3_model`). Spaces of directions are given by predicates closed
under sums and multiples (`IsSpace`), and `InSpan P` is membership in every space containing `P`.

* `wave_step_photon_directions`: every ordered step is the photon `γ(f + h f g, g, f g)`; the
  differences `step f g - 1` span the photon directions; to first order at `1` a step reaches only
  combinations of `σ₀, σ₁`, and `V` is not one; a photon is one ordered step iff
  `φ₀₁ = (φ₀ - h φ₀₁) φ₁`.
* `reversed_step_not_photon`: with the other order and `f g ≠ 0`, a step is not in `span{1} + W`.
* `inG_isSpace`, `inG_of_inW`, `inG_conjStable`, `inG_least`: the elements with zero coefficient on
  `1` are the least space that contains the photon directions and is stable under conjugation by
  `σ₀^{±1}`, `σ₁^{±1}`. It contains `σ₀σ₁σ₀` (`electron_of_stable`), which is not in
  `span{1} + W` (`electron_not_photon`).

-- Ref: [leitner2026] def:wave-step, prop:wave-step-photon-directions,
-- rem:intrinsic-photon-directions
-/

set_option autoImplicit false

namespace QOU.StandardModel.PhotonWaveTangent

open QOU.Mass.BorromeanPhotonFactorisation

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {h : R} {a b : A}

/-- One ordered step of the wave. -/
def step (a b : A) (f g : R) : A := (1 + f • a) * (1 + g • b)

/-- The combination of the six normal forms with the given coefficients. -/
def nf (a b : A) (c₀ c₁ c₂ c₃ c₄ c₅ : R) : A :=
  c₀ • (1 : A) + c₁ • a + c₂ • b + c₃ • (a * b) + c₄ • (b * a) + c₅ • (a * b * a)

/-- `a, b` satisfy the `H₃(q)` relations and the six normal forms are linearly independent. -/
structure IsH3 (h : R) (a b : A) : Prop where
  rel : HeckeH3Rel h a b
  ind : ∀ c₀ c₁ c₂ c₃ c₄ c₅ : R, nf a b c₀ c₁ c₂ c₃ c₄ c₅ = 0 →
    c₀ = 0 ∧ c₁ = 0 ∧ c₂ = 0 ∧ c₃ = 0 ∧ c₄ = 0 ∧ c₅ = 0

/-- A space of directions: a predicate closed under sums and multiples. -/
structure IsSpace (R : Type*) {A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (Q : A → Prop) : Prop where
  zero : Q 0
  add : ∀ x y, Q x → Q y → Q (x + y)
  smul : ∀ (r : R) x, Q x → Q (r • x)

theorem IsSpace.sub {Q : A → Prop} (hQ : IsSpace R Q) {x y : A} (hx : Q x) (hy : Q y) :
    Q (x - y) := by
  have := hQ.add _ _ hx (hQ.smul (-1 : R) _ hy)
  rwa [neg_one_smul, ← sub_eq_add_neg] at this

/-- Membership in the span of `P`: in every space of directions that contains `P`. -/
def InSpan (R : Type*) {A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (P : A → Prop) (x : A) : Prop :=
  ∀ Q : A → Prop, IsSpace R Q → (∀ y, P y → Q y) → Q x

/-- The photon directions: combinations of `σ₀, σ₁, V`. -/
def InW (h : R) (a b x : A) : Prop := ∃ u v w : R, x = u • a + v • b + w • vertex h a b

/-- The combinations of normal forms with zero coefficient on `1`. -/
def InG (R : Type*) {A : Type*} [CommRing R] [Ring A] [Algebra R A] (a b x : A) : Prop :=
  ∃ c₁ c₂ c₃ c₄ c₅ : R, x = nf a b 0 c₁ c₂ c₃ c₄ c₅

/-! ### Ordered steps -/

theorem step_expand (a b : A) (f g : R) :
    step a b f g = 1 + f • a + g • b + (f * g) • (a * b) := by
  simp only [step, add_mul, mul_add, one_mul, mul_one, smul_mul_smul_comm]; abel

/-- **Every ordered step is a photon.** No relation of the algebra is used. -/
theorem step_eq_photon (h : R) (a b : A) (f g : R) :
    step a b f g = 1 + (f + h * (f * g)) • a + g • b + (f * g) • vertex h a b := by
  rw [step_expand, vertex_eq]; module

theorem inW_isSpace (h : R) (a b : A) : IsSpace R (InW h a b) where
  zero := ⟨0, 0, 0, by module⟩
  add := by
    rintro _ _ ⟨u, v, w, rfl⟩ ⟨u', v', w', rfl⟩
    exact ⟨u + u', v + v', w + w', by module⟩
  smul := by
    rintro r _ ⟨u, v, w, rfl⟩
    exact ⟨r * u, r * v, r * w, by module⟩

/-- **The ordered steps, measured from `1`, span the photon directions.** -/
theorem span_steps (h : R) (a b x : A) :
    InSpan R (fun y => ∃ f g : R, y = step a b f g - 1) x ↔ InW h a b x := by
  constructor
  · intro hx
    refine hx _ (inW_isSpace h a b) ?_
    rintro _ ⟨f, g, rfl⟩
    exact ⟨f + h * (f * g), g, f * g, by rw [step_eq_photon h]; abel⟩
  · rintro ⟨u, v, w, rfl⟩ Q hQ hP
    have ha : Q a := by simpa [step] using hP _ ⟨1, 0, rfl⟩
    have hb : Q b := by simpa [step] using hP _ ⟨0, 1, rfl⟩
    have h1 : Q (step a b (1 : R) 1 - 1) := hP _ ⟨1, 1, rfl⟩
    have hV : vertex h a b = (step a b (1 : R) 1 - 1) - b - (1 + h) • a := by
      rw [step_eq_photon h]; module
    have hv : Q (vertex h a b) := by
      rw [hV]; exact hQ.sub (hQ.sub h1 hb) (hQ.smul _ _ ha)
    exact hQ.add _ _ (hQ.add _ _ (hQ.smul _ _ ha) (hQ.smul _ _ hb)) (hQ.smul _ _ hv)

/-- **First order.** If `f g = 0`, for instance `f, g` multiples of one `ε` with `ε² = 0`, the
step has no `V` term. -/
theorem step_first_order (a b : A) {f g : R} (hfg : f * g = 0) :
    step a b f g = 1 + f • a + g • b := by
  rw [step_expand, hfg, zero_smul, add_zero]

/-- `1, σ₀, σ₁, V` are linearly independent. -/
theorem photon_independent (H : IsH3 h a b) {c₀ c₁ c₂ c₃ : R}
    (e : c₀ • (1 : A) + c₁ • a + c₂ • b + c₃ • vertex h a b = 0) :
    c₀ = 0 ∧ c₁ = 0 ∧ c₂ = 0 ∧ c₃ = 0 := by
  obtain ⟨e0, e1, e2, e3, -, -⟩ := H.ind c₀ (c₁ - h * c₃) c₂ c₃ 0 0 (by
    rw [← e, nf, vertex_eq]; module)
  exact ⟨e0, by rw [e3, mul_zero, sub_zero] at e1; exact e1, e2, e3⟩

/-- **`V` is not a first-order direction of the ordered step.** -/
theorem V_not_first_order [Nontrivial R] (H : IsH3 h a b) (u v : R) :
    vertex h a b ≠ u • a + v • b := by
  intro e
  have := (photon_independent H (c₀ := 0) (c₁ := u) (c₂ := v) (c₃ := -1) (by
    rw [e]; module)).2.2.2
  exact one_ne_zero (neg_eq_zero.mp this)

/-- **Which photons are one ordered step.** -/
theorem photon_is_step_iff (H : IsH3 h a b) (x y z : R) :
    (∃ f g : R, step a b f g = 1 + x • a + y • b + z • vertex h a b)
      ↔ z = (x - h * z) * y := by
  constructor
  · rintro ⟨f, g, e⟩
    rw [step_eq_photon h] at e
    obtain ⟨-, e1, e2, e3⟩ := photon_independent H (c₀ := 0) (c₁ := f + h * (f * g) - x)
      (c₂ := g - y) (c₃ := f * g - z) (by linear_combination (norm := module) e)
    linear_combination (-1 - h * y) * e3 + y * e1 + f * e2
  · intro hz
    refine ⟨x - h * z, y, ?_⟩
    rw [step_eq_photon h, ← hz]
    module

/-- **The ordered steps and the photon directions in `H₃(q)`.** Every step is a photon; the steps
measured from `1` span the photon directions; a step with `f g = 0` has no `V` term, and `V` is not
a combination of `σ₀` and `σ₁`; and a photon is one step exactly when `φ₀₁ = (φ₀ - h φ₀₁) φ₁`. -/
theorem wave_step_photon_directions [Nontrivial R] (H : IsH3 h a b) :
    (∀ f g : R, step a b f g
      = 1 + (f + h * (f * g)) • a + g • b + (f * g) • vertex h a b) ∧
    (∀ x : A, InSpan R (fun y => ∃ f g : R, y = step a b f g - 1) x ↔ InW h a b x) ∧
    ((∀ f g : R, f * g = 0 → step a b f g = 1 + f • a + g • b) ∧
      ∀ u v : R, vertex h a b ≠ u • a + v • b) ∧
    (∀ x y z : R, (∃ f g : R, step a b f g = 1 + x • a + y • b + z • vertex h a b)
      ↔ z = (x - h * z) * y) :=
  ⟨step_eq_photon h a b, span_steps h a b,
    ⟨fun _ _ hfg => step_first_order a b hfg, V_not_first_order H⟩, photon_is_step_iff H⟩

/-- **The other order leaves the photon plane.** -/
theorem reversed_step_not_photon (H : IsH3 h a b) {f g : R} (hfg : f * g ≠ 0)
    (c₀ c₁ c₂ c₃ : R) :
    step b a g f ≠ c₀ • (1 : A) + c₁ • a + c₂ • b + c₃ • vertex h a b := by
  intro e
  have := (H.ind (1 - c₀) (f - c₁ + h * c₃) (g - c₂) (-c₃) (g * f) 0 (by
    rw [step_expand, vertex_eq] at e
    rw [nf]; linear_combination (norm := module) e)).2.2.2.2.1
  exact hfg (by rw [mul_comm]; exact this)

/-! ### Directions preserved by conjugation -/

theorem inG_isSpace (a b : A) : IsSpace R (InG R a b) where
  zero := ⟨0, 0, 0, 0, 0, by rw [nf]; module⟩
  add := by
    rintro _ _ ⟨c₁, c₂, c₃, c₄, c₅, rfl⟩ ⟨d₁, d₂, d₃, d₄, d₅, rfl⟩
    exact ⟨c₁ + d₁, c₂ + d₂, c₃ + d₃, c₄ + d₄, c₅ + d₅, by simp only [nf]; module⟩
  smul := by
    rintro r _ ⟨c₁, c₂, c₃, c₄, c₅, rfl⟩
    exact ⟨r * c₁, r * c₂, r * c₃, r * c₄, r * c₅, by simp only [nf]; module⟩

/-- The photon directions have zero coefficient on `1`. -/
theorem inG_of_inW {x : A} (hx : InW h a b x) : InG R a b x := by
  obtain ⟨u, v, w, rfl⟩ := hx
  exact ⟨u - h * w, v, w, 0, 0, by rw [nf, vertex_eq]; module⟩

/-- Stability under conjugation by `σ₀^{±1}` and `σ₁^{±1}`. -/
def ConjStable (h : R) (a b : A) (Q : A → Prop) : Prop :=
  ∀ x, Q x → Q (a * x * (a - h • 1)) ∧ Q ((a - h • 1) * x * a) ∧
    Q (b * x * (b - h • 1)) ∧ Q ((b - h • 1) * x * b)

section Products

variable (H : HeckeH3Rel h a b) (c₀ c₁ c₂ c₃ c₄ c₅ : R)
include H

theorem mul_nf_a : a * nf a b c₀ c₁ c₂ c₃ c₄ c₅
    = nf a b c₁ (c₀ + h * c₁) c₃ (c₂ + h * c₃) c₅ (c₄ + h * c₅) := by
  have e1 : a * (a * b) = h • (a * b) + b := by
    rw [← mul_assoc, H.quad_a, add_mul, smul_mul_assoc, one_mul]
  have e2 : a * (b * a) = a * b * a := (mul_assoc _ _ _).symm
  have e3 : a * (a * b * a) = h • (a * b * a) + b * a := by
    rw [← mul_assoc, e1, add_mul, smul_mul_assoc]
  simp only [nf, mul_add, mul_smul_comm, mul_one, H.quad_a, e1, e2, e3]; module

theorem nf_mul_a : nf a b c₀ c₁ c₂ c₃ c₄ c₅ * a
    = nf a b c₁ (c₀ + h * c₁) c₄ c₅ (c₂ + h * c₄) (c₃ + h * c₅) := by
  have e1 : b * a * a = h • (b * a) + b := by
    rw [mul_assoc, H.quad_a, mul_add, mul_smul_comm, mul_one]
  have e2 : a * b * a * a = h • (a * b * a) + a * b := by
    rw [mul_assoc (a * b), H.quad_a, mul_add, mul_smul_comm, mul_one]
  simp only [nf, add_mul, smul_mul_assoc, one_mul, H.quad_a, e1, e2]; module

theorem mul_nf_b : b * nf a b c₀ c₁ c₂ c₃ c₄ c₅
    = nf a b c₂ c₄ (c₀ + h * c₂) c₅ (c₁ + h * c₄) (c₃ + h * c₅) := by
  have e1 : b * (a * b) = a * b * a := by rw [← mul_assoc, H.braid]
  have e2 : b * (b * a) = h • (b * a) + a := by
    rw [← mul_assoc, H.quad_b, add_mul, smul_mul_assoc, one_mul]
  have e3 : b * (a * b * a) = h • (a * b * a) + a * b := by
    rw [H.braid, mul_assoc b a b, ← mul_assoc b b, H.quad_b, add_mul, smul_mul_assoc, one_mul]
  simp only [nf, mul_add, mul_smul_comm, mul_one, H.quad_b, e1, e2, e3]; module

theorem nf_mul_b : nf a b c₀ c₁ c₂ c₃ c₄ c₅ * b
    = nf a b c₂ c₃ (c₀ + h * c₂) (c₁ + h * c₃) c₅ (c₄ + h * c₅) := by
  have e1 : a * b * b = h • (a * b) + a := by
    rw [mul_assoc, H.quad_b, mul_add, mul_smul_comm, mul_one]
  have e2 : a * b * a * b = h • (a * b * a) + b * a := by
    rw [H.braid, mul_assoc (b * a), H.quad_b, mul_add, mul_smul_comm, mul_one]
  simp only [nf, add_mul, smul_mul_assoc, one_mul, H.quad_b, e1, e2, ← H.braid]; module

end Products

theorem nf_sub_smul (a b : A) (c₀ c₁ c₂ c₃ c₄ c₅ d₀ d₁ d₂ d₃ d₄ d₅ r : R) :
    nf a b c₀ c₁ c₂ c₃ c₄ c₅ - r • nf a b d₀ d₁ d₂ d₃ d₄ d₅
      = nf a b (c₀ - r * d₀) (c₁ - r * d₁) (c₂ - r * d₂) (c₃ - r * d₃) (c₄ - r * d₄)
        (c₅ - r * d₅) := by
  simp only [nf]; module

theorem inG_of_eq {c₀ c₁ c₂ c₃ c₄ c₅ : R} (h0 : c₀ = 0) :
    InG R a b (nf a b c₀ c₁ c₂ c₃ c₄ c₅) := ⟨c₁, c₂, c₃, c₄, c₅, by rw [h0]⟩

/-- **The directions with zero coefficient on `1` are stable under conjugation.** -/
theorem inG_conjStable (H : HeckeH3Rel h a b) : ConjStable h a b (InG R a b) := by
  rintro _ ⟨c₁, c₂, c₃, c₄, c₅, rfl⟩
  simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, one_mul, mul_nf_a H,
    mul_nf_b H, nf_mul_a H, nf_mul_b H, nf_sub_smul]
  refine ⟨inG_of_eq ?_, inG_of_eq ?_, inG_of_eq ?_, inG_of_eq ?_⟩ <;> ring

/-- **They are the least such space that contains the photon directions.** -/
theorem inG_least (H : HeckeH3Rel h a b) {Q : A → Prop} (hQ : IsSpace R Q)
    (hS : ConjStable h a b Q) (hW : ∀ x, InW h a b x → Q x) {x : A} (hx : InG R a b x) : Q x := by
  have ha : Q a := hW _ ⟨1, 0, 0, by module⟩
  have hb : Q b := hW _ ⟨0, 1, 0, by module⟩
  have hab : Q (a * b) := hW _ ⟨h, 0, 1, by rw [vertex_eq]; module⟩
  have hD : Q (a * b * a) := by
    have e : a * b * a = a * b * (a - h • 1) + h • (a * b) := by
      rw [mul_sub, mul_smul_comm, mul_one]; abel
    rw [e]; exact hQ.add _ _ (hS _ hb).1 (hQ.smul _ _ hab)
  have hba : Q (b * a) := by
    have e : b * a = (b - h • 1) * vertex h a b * b + h • a := by
      rw [mul_assoc, vertex, mul_assoc a, H.inv_mul, mul_one, sub_mul, smul_mul_assoc, one_mul]
      abel
    rw [e]; exact hQ.add _ _ (hS _ (hW _ ⟨0, 0, 1, by module⟩)).2.2.2 (hQ.smul _ _ ha)
  obtain ⟨c₁, c₂, c₃, c₄, c₅, rfl⟩ := hx
  have h1 : Q ((0 : R) • (1 : A)) := by rw [zero_smul]; exact hQ.zero
  exact hQ.add _ _ (hQ.add _ _ (hQ.add _ _ (hQ.add _ _ (hQ.add _ _ h1 (hQ.smul _ _ ha))
    (hQ.smul _ _ hb)) (hQ.smul _ _ hab)) (hQ.smul _ _ hba)) (hQ.smul _ _ hD)

/-- **A conjugation-stable space that contains the photon directions contains the electron
word.** -/
theorem electron_of_stable (H : HeckeH3Rel h a b) {Q : A → Prop} (hQ : IsSpace R Q)
    (hS : ConjStable h a b Q) (hW : ∀ x, InW h a b x → Q x) : Q (a * b * a) :=
  inG_least H hQ hS hW ⟨0, 0, 0, 0, 1, by rw [nf]; module⟩

/-- **The electron word is not in `span{1} + W`.** -/
theorem electron_not_photon [Nontrivial R] (H : IsH3 h a b) (c₀ c₁ c₂ c₃ : R) :
    a * b * a ≠ c₀ • (1 : A) + c₁ • a + c₂ • b + c₃ • vertex h a b := by
  intro e
  have := (H.ind (-c₀) (-c₁ + h * c₃) (-c₂) (-c₃) 0 1 (by
    rw [vertex_eq] at e
    rw [nf]; linear_combination (norm := module) e)).2.2.2.2.2
  exact one_ne_zero this

/-! ### The hypothesis holds -/

open QOU.HeckeH3Model in
/-- **The regular model satisfies `IsH3`**, for every commutative ring and every `h`. -/
theorem isH3_model (h : R) : IsH3 h (heckeL0 h) (heckeL1 h) where
  rel := model_rel h
  ind c₀ c₁ c₂ c₃ c₄ c₅ e := by
    have k : ∀ i, coord (nf (heckeL0 h) (heckeL1 h) c₀ c₁ c₂ c₃ c₄ c₅) i = 0 := fun i => by
      rw [e]; rfl
    have k0 := k 0; have k1 := k 1; have k2 := k 2; have k3 := k 3; have k4 := k 4
    have k5 := k 5
    simp [nf, coord, te] at k0 k1 k2 k3 k4 k5
    exact ⟨k0, k1, k2, k3, k4, k5⟩

end QOU.StandardModel.PhotonWaveTangent
