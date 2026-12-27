import MathlibExt.CellChain

/-!
# Central characters and first-order deformations

Let `P` be a Hochschild 2-cocycle of an algebra `A`, that is, a multiplication `x y + ε P(x, y)` on `A[ε]`, and `β` a central
idempotent. If the class of `P` vanishes on the block `β A`, a central element `z₀ + ε z₁` of the deformed algebra gives a central
element of `A` that acts on the layers of a cell chain by the `ε`-parts of the scalars (`CellChain.derivative_scalar`). So on a
block the `ε`-parts of the central characters agree (`CellChain.scalars_eq`).

* `exists_primitive_of_corner`: a primitive of `β P` on `β A` extends to one on `A`.
-/

set_option autoImplicit false

namespace QOU.MathlibExt

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- `ψ` is a primitive of `β P` on the block `β A`. -/
def IsPrimitiveOn (β : A) (P : A →ₗ[K] A →ₗ[K] A) (ψ : A →ₗ[K] A) : Prop :=
  ∀ x y, β * x = x → β * y = y → β * P x y = x * ψ y - ψ (x * y) + ψ x * y

/-- **A primitive on a block extends to the whole algebra.** -/
theorem exists_primitive_of_corner {β : A} (hβ : ∀ a, β * a = a * β) (h2 : β * β = β) {P : A →ₗ[K] A →ₗ[K] A}
    (hP : ∀ x y z, x * P y z + P x (y * z) = P x y * z + P (x * y) z) {ψ : A →ₗ[K] A} (hψ : IsPrimitiveOn β P ψ) :
    ∃ φ : A →ₗ[K] A, ∀ x y, β * P x y = x * φ y - φ (x * y) + φ x * y := by
  have hc : ∀ a b : A, a * (β * b) = β * (a * b) := fun a b => by rw [← mul_assoc, ← hβ a, mul_assoc]
  have hbb : ∀ a : A, β * (β * a) = β * a := fun a => by rw [← mul_assoc, h2]
  let ψ' : A →ₗ[K] A := LinearMap.mulLeft K β ∘ₗ ψ
  refine ⟨LinearMap.mulLeft K β ∘ₗ P β + ψ' ∘ₗ LinearMap.mulLeft K β - LinearMap.mulRight K (ψ' β), fun x y => ?_⟩
  simp only [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.comp_apply, LinearMap.mulLeft_apply, LinearMap.mulRight_apply, ψ']
  have h1 := congrArg (β * ·) (hP β x y)
  have h3 := congrArg (β * ·) (hP (β * x) β y)
  have h4 := hψ (β * x) (β * y) (hbb x) (hbb y)
  have h5 := hψ (β * x) β (hbb x) h2
  have h4' := congrArg (β * ·) h4
  have h5' := congrArg (fun t => β * (t * y)) h5
  have e1 : β * x * β = β * x := by rw [← hβ, hbb]
  simp only [mul_add, mul_sub, add_mul, sub_mul, hbb, hc, mul_assoc] at h1 h3 h4' h5' e1 ⊢
  simp only [show x * β = β * x from (hβ x).symm, hbb] at h3 h5' ⊢
  linear_combination (norm := abel) h1 - h3 + h4' - h5'

namespace CellChain

variable {n : ℕ} (C : CellChain K A n) {β : A}

/-- **The derivative of a central character.** Let `z₀ + ε z₁` be central for the multiplication `x y + ε P(x, y)`, acting on the
idempotent `e u + ε e₁` of the layer `u` by `c₀ + ε c₁`, up to the ideal. If `β P` is the coboundary of `ψ`, then
`β z₁ + ψ(z₀)` acts on the layer `u` of the block by `c₁`. -/
theorem derivative_scalar (hβ : ∀ a, β * a = a * β) (h2 : β * β = β) {P : A →ₗ[K] A →ₗ[K] A} {ψ : A →ₗ[K] A}
    (hψ : ∀ x y, β * P x y = x * ψ y - ψ (x * y) + ψ x * y) {z₀ z₁ : A} (hz : ∀ a, z₀ * a = a * z₀) {u : ℕ}
    (hJ : ∀ x ∈ C.J u, ψ x ∈ C.J u) {e₁ : A} {c₀ c₁ : K} (h0 : C.e u * z₀ - c₀ • C.e u ∈ C.J u)
    (h1 : e₁ * z₀ + C.e u * z₁ + P (C.e u) z₀ - c₀ • e₁ - c₁ • C.e u ∈ C.J u)
    (hy : ∀ a, (β * z₁ + ψ z₀) * a = a * (β * z₁ + ψ z₀)) :
    (β * z₁ + ψ z₀) * (β * C.e u) - c₁ • (β * C.e u) ∈ C.J u := by
  set e := C.e u with he
  set y := β * z₁ + ψ z₀ with hy0
  have hP := hψ e z₀
  -- `e y` up to the ideal
  have k1 := C.mul_left u β h1
  have k2 := hJ _ h0
  have k3 : e * (e * y) - c₁ • (β * e) ∈ C.J u := by
    have k4 := C.mul_left u e k1
    have k5 := C.mul_left u e k2
    have k6 := C.mul_right u (ψ e) h0
    have k7 := C.mul_right u (β * e₁) h0
    have hee : e * e = e := C.idem u
    have := (C.J u).add_mem ((C.J u).add_mem k4 k5) ((C.J u).neg_mem ((C.J u).add_mem k6 k7))
    convert this using 1
    have a1 : e * (β * (e₁ * z₀)) = e * z₀ * (β * e₁) := by
      rw [mul_assoc, hz (β * e₁), mul_assoc β]
    have a2 : e * (ψ e * z₀) = e * z₀ * ψ e := by rw [mul_assoc, hz (ψ e)]
    have a3 : e * (β * (e * z₁)) = e * (e * (β * z₁)) := by rw [← mul_assoc β, hβ e, mul_assoc]
    have a4 : e * (β * e) = β * e := by rw [hβ e, ← mul_assoc, hee]
    simp only [mul_add, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, map_sub, map_smul, hP, hy0]
    simp only [a1, a2, a3, a4]
    abel
  have k8 := C.mul_left u β k3
  have : β * (e * (e * y) - c₁ • (β * e)) = y * (β * e) - c₁ • (β * e) := by
    rw [mul_sub, mul_smul_comm, ← mul_assoc β β, h2, ← mul_assoc e e, C.idem u, ← hy e, ← mul_assoc, hβ y, mul_assoc]
  rwa [this] at k8

/-- The element `β z₁ + ψ(z₀)` is central. -/
theorem derivative_central (hβ : ∀ a, β * a = a * β) {P : A →ₗ[K] A →ₗ[K] A} {ψ : A →ₗ[K] A}
    (hψ : ∀ x y, β * P x y = x * ψ y - ψ (x * y) + ψ x * y) {z₀ z₁ : A} (hz : ∀ a, z₀ * a = a * z₀)
    (hz' : ∀ a, a * z₁ + P a z₀ = z₁ * a + P z₀ a) (a : A) : (β * z₁ + ψ z₀) * a = a * (β * z₁ + ψ z₀) := by
  have h := congrArg (β * ·) (hz' a)
  have h1 := hψ a z₀
  have h2 := hψ z₀ a
  rw [hz a] at h2
  have h3 : β * (a * z₁) = a * (β * z₁) := by rw [← mul_assoc, hβ a, mul_assoc]
  simp only [mul_add, add_mul, mul_assoc] at h ⊢
  rw [h3, h1, h2, hz (ψ a)] at h
  linear_combination (norm := abel) -h

theorem J_mono {u v : ℕ} (h : u ≤ v) : C.J u ≤ C.J v := monotone_nat_of_le_succ C.mono h

/-- A layer that is met is one of the first `n + 1`. -/
theorem le_of_meets {u : ℕ} (hu : C.Meets β u) : u ≤ n := by
  by_contra h
  refine hu ?_
  have := C.mul_left u (β * C.e u) (C.J_mono (by omega : n + 1 ≤ u) C.one_mem)
  rwa [mul_one] at this

/-- The ideals are idempotent. -/
theorem J_le_sq : ∀ u, C.J u ≤ Submodule.span K {x | ∃ a ∈ C.J u, ∃ b ∈ C.J u, x = a * b}
  | 0 => fun x hx => by rw [C.bot x hx]; exact zero_mem _
  | u + 1 => (C.gen u).trans <| sup_le (Submodule.span_le.2 (by
      rintro _ ⟨a, b, rfl⟩
      refine Submodule.subset_span ⟨a * C.e u, C.mul_left _ a (C.e_mem u), C.e u * b, C.mul_right _ b (C.e_mem u), ?_⟩
      rw [mul_assoc a (C.e u) (C.e u * b), ← mul_assoc (C.e u) (C.e u), C.idem, mul_assoc])) ((J_le_sq u).trans (Submodule.span_mono (by
      rintro _ ⟨a, ha, b, hb, rfl⟩
      exact ⟨a, C.mono u ha, b, C.mono u hb, rfl⟩)))

/-- A primitive preserves the ideals that the cocycle preserves. -/
theorem primitive_mem {P : A →ₗ[K] A →ₗ[K] A} {ψ : A →ₗ[K] A}
    (hψ : ∀ x y, β * P x y = x * ψ y - ψ (x * y) + ψ x * y) {u : ℕ} (hPJ : ∀ x ∈ C.J u, ∀ y ∈ C.J u, P x y ∈ C.J u) :
    ∀ x ∈ C.J u, ψ x ∈ C.J u := by
  intro x hx
  replace hx := C.J_le_sq u hx
  induction hx using Submodule.span_induction with
  | mem x h =>
    obtain ⟨a, ha, b, hb, rfl⟩ := h
    have e1 : ψ (a * b) = a * ψ b + ψ a * b - β * P a b := by rw [hψ]; abel
    rw [e1]
    exact sub_mem (add_mem (C.mul_right u _ ha) (C.mul_left u _ hb)) (C.mul_left u β (hPJ a ha b hb))
  | zero => rw [map_zero]; exact zero_mem _
  | add x y _ _ h1 h2 =>
    rw [map_add]
    exact add_mem h1 h2
  | smul c x _ h => rw [map_smul]; exact Submodule.smul_mem _ c h

/-- **A block that is not semisimple meets two layers.** Here `N ≠ 0` is an ideal of nilpotent elements in the block. -/
theorem exists_two_meets (hK : IsField K) (hβ : ∀ a, β * a = a * β) (h2 : β * β = β) {N : AddSubgroup A}
    (hl : ∀ a, ∀ x ∈ N, a * x ∈ N) (hr : ∀ a, ∀ x ∈ N, x * a ∈ N) (hN : ∀ x ∈ N, IsNilpotent x) (hNβ : ∀ x ∈ N, β * x = x)
    (hN0 : ∃ x ∈ N, x ≠ 0) : ∃ u t, u ≠ t ∧ C.Meets β u ∧ C.Meets β t := by
  have key : ∀ s ≤ n, ∃ v, v ≠ s ∧ C.Meets β v := fun s hs => by
    by_contra hcon
    push_neg at hcon
    obtain ⟨x, hx, hx0⟩ := hN0
    exact hx0 (eq_zero_of_nil hK hβ h2 hs hcon hl hr hN hNβ hx)
  obtain ⟨u, -, hu⟩ := key 0 (Nat.zero_le _)
  obtain ⟨t, htu, ht⟩ := key u (C.le_of_meets hu)
  exact ⟨u, t, htu.symm, hu, ht⟩

/-- **The central characters on a block agree to first order**, if the cocycle is a coboundary on it. Here `β` is a primitive
central idempotent, and `z₀ + ε z₁` a central element of the deformed algebra that acts on the idempotent `e u + ε e₁ u` by
`c₀ u + ε c₁ u`. -/
theorem scalars_eq (hK : IsField K) [Module.Finite K A] (hβ : ∀ a, β * a = a * β) (h2 : β * β = β)
    (hprim : ∀ g : A, (∀ a, g * a = a * g) → g * g = g → β * g = g → g = 0 ∨ g = β)
    {P : A →ₗ[K] A →ₗ[K] A} (hP : ∀ x y z, x * P y z + P x (y * z) = P x y * z + P (x * y) z)
    (hPJ : ∀ u, ∀ x ∈ C.J u, ∀ y ∈ C.J u, P x y ∈ C.J u) {ψ : A →ₗ[K] A} (hψ : IsPrimitiveOn β P ψ)
    {z₀ z₁ : A} (hz : ∀ a, z₀ * a = a * z₀) (hz' : ∀ a, a * z₁ + P a z₀ = z₁ * a + P z₀ a)
    {e₁ : ℕ → A} {c₀ c₁ : ℕ → K} (h0 : ∀ u, C.e u * z₀ - c₀ u • C.e u ∈ C.J u)
    (h1 : ∀ u, e₁ u * z₀ + C.e u * z₁ + P (C.e u) z₀ - c₀ u • e₁ u - c₁ u • C.e u ∈ C.J u)
    {u t : ℕ} (hu : C.Meets β u) (ht : C.Meets β t) : c₀ u = c₀ t ∧ c₁ u = c₁ t := by
  obtain ⟨φ, hφ⟩ := exists_primitive_of_corner hβ h2 hP hψ
  have hy := derivative_central hβ hφ hz hz'
  have hs : ∀ v, (β * z₁ + φ z₀) * (β * C.e v) - c₁ v • (β * C.e v) ∈ C.J v := fun v =>
    C.derivative_scalar hβ h2 hφ hz (C.primitive_mem hφ (hPJ v)) (h0 v) (h1 v) hy
  have hs0 : ∀ v, z₀ * (β * C.e v) - c₀ v • (β * C.e v) ∈ C.J v := fun v => by
    have := C.mul_left v β (h0 v)
    rwa [mul_sub, mul_smul_comm, ← mul_assoc, ← hz] at this
  exact ⟨scalar_eq_of_primitive hK hβ h2 hprim hu ht hz (hs0 u) (hs0 t),
    scalar_eq_of_primitive hK hβ h2 hprim hu ht hy (hs u) (hs t)⟩

end CellChain

end QOU.MathlibExt
