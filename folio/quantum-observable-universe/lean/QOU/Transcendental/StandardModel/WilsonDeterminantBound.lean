import MathlibContrib.Analysis.LinearAlgebra.TwoComponentChain

/-!
# No photon field raises the determinant of a spin 1/2 strand

One spin 1/2 strand on a periodic box, Wilson form with `r = 1`, bare mass `m > -1`, fermions antiperiodic
along every axis. The photon field `A` enters by phases on the links.

* `norm_det_wilson_le_det`: `|det M(A)| ≤ det M(0)` for every field `A`.
* `det_wilson_one_pos`: `det M(0)` is positive.
* `free_energy_le`: whatever the law of the photon and the background, the energy per site and time step is at
  least the one-loop energy without a background. The bound holds in every finite box, through `m = 0`.

Proof. Call one axis time. The determinant is a trace over a product of time steps, each a positive matrix
times a phase (Lüscher's transfer matrix, positive because `m > -1`). Hölder's inequality for traces bounds it
by fields that repeat one slice at all times and have no component along time. The same step for each axis in
turn leaves no field.

The reduction axis by axis is the strategy of P. Zin and A. Veitia, "Nonperturbative bounds on the ground-state
energy of lattice QED", arXiv:2611.27975, for naive fermions up to a surface term. A bound of this kind by
reflection positivity goes back to D. Brydges, J. Fröhlich and E. Seiler, Ann. Phys. 121 (1979) 227-284. By
hand: `docs/audits/2026-12-29-fine-structure-spin-half-near-one-loop.md`, section 4.

No measured value enters.

Archimedean step: T3 norm_integral_det_wilson_le
-/

set_option autoImplicit false

open Finset Matrix
open scoped Kronecker ComplexOrder

namespace QOU.StandardModel.WilsonDeterminantBound

variable {ι σ : Type*} [Fintype ι] [DecidableEq ι] [Fintype σ] [DecidableEq σ]
variable (L : ι → ℕ) [∀ μ, NeZero (L μ)]

/-- The sites of a periodic box with side `L μ` along the axis `μ`. -/
abbrev Site : Type _ := ∀ μ, Fin (L μ)

variable {L}

/-- One covariant step along the axis `μ`, with a sign `-1` where the axis closes: the fermions are
antiperiodic along every axis. `U μ x` is the phase `exp (i A μ x)` of the photon on a link. -/
noncomputable def hop (U : ι → Site L → Circle) (μ : ι) : Matrix (Site L) (Site L) ℂ :=
  of fun x y => if y = Function.update x μ (x μ + 1) then
    (if x μ + 1 = 0 then -1 else 1) * (U μ x : ℂ) else 0

/-- The Wilson matrix (`r = 1`) with bare mass `m`: `m + D` on the diagonal, and for each axis `μ` minus
half of `(1 - γ μ)` times the step forward plus `(1 + γ μ)` times the step back. -/
noncomputable def wilson (γ : ι → Matrix σ σ ℂ) (m : ℝ) (U : ι → Site L → Circle) :
    Matrix (Site L × σ) (Site L × σ) ℂ :=
  ((m : ℂ) + Fintype.card ι) • 1 -
    ∑ μ, (2⁻¹ : ℂ) • (hop U μ ⊗ₖ (1 - γ μ) + (hop U μ)ᴴ ⊗ₖ (1 + γ μ))

/-- A matrix with one entry of size one in each row, at places that do not collide, is unitary. -/
theorem monomial_mul_conjTranspose {X : Type*} [Fintype X] [DecidableEq X] {π : X → X}
    (hπ : Function.Injective π) {c : X → ℂ} (hc : ∀ x, c x * star (c x) = 1) :
    (of fun x y => if y = π x then c x else 0 : Matrix X X ℂ) *
      (of fun x y => if y = π x then c x else 0 : Matrix X X ℂ)ᴴ = 1 := by
  ext x z
  simp only [mul_apply, conjTranspose_apply, of_apply, ite_mul, zero_mul, sum_ite_eq', mem_univ,
    ite_true, one_apply]
  by_cases h : x = z
  · subst h; simpa using hc x
  · have : ¬ π x = π z := fun h' => h (hπ h')
    simp [h, this]

/-- A step along an axis is injective. -/
theorem step_injective {κ : Type*} [DecidableEq κ] {K : κ → ℕ} [∀ k, NeZero (K k)] (μ : κ) :
    Function.Injective fun x : (∀ k, Fin (K k)) => Function.update x μ (x μ + 1) := by
  intro x y h
  funext k
  by_cases hk : k = μ
  · subst hk
    have := congrFun h k
    simpa using this
  · have := congrFun h k
    simpa [hk] using this

/-- A signed phase has size one. -/
theorem phase_mul_star (b : Prop) [Decidable b] (u : Circle) :
    ((if b then -1 else 1) * (u : ℂ)) * star ((if b then -1 else 1) * (u : ℂ)) = 1 := by
  have h : (u : ℂ) * (starRingEnd ℂ) u = 1 := by
    rw [Complex.mul_conj, Circle.normSq_coe]; simp
  split_ifs <;> simpa using h

section axis
variable (a : ι)

/-- The positions along the axes other than `a`. -/
abbrev Rest (L : ι → ℕ) (a : ι) : Type _ := ∀ j : {j // j ≠ a}, Fin (L j)

/-- The site at position `s` along the axis `a` and at `x` along the others. -/
def glue (s : Fin (L a)) (x : Rest L a) : Site L := (Equiv.piSplitAt a fun μ => Fin (L μ)).symm (s, x)

/-- The position along the axis `a`. -/
@[simp] theorem glue_self (s : Fin (L a)) (x : Rest L a) : glue a s x a = s := by
  simp [glue, Equiv.piSplitAt]

/-- The position along the other axes. -/
theorem glue_ne (s : Fin (L a)) (x : Rest L a) (j : {j // j ≠ a}) : glue a s x j = x j := by
  simp [glue, Equiv.piSplitAt, j.2]

/-- The two parts determine the site. -/
theorem glue_inj {s t : Fin (L a)} {x y : Rest L a} : glue a s x = glue a t y ↔ s = t ∧ x = y := by
  simp [glue]

/-- Moving along the axis `a`. -/
theorem update_glue_self (s t : Fin (L a)) (x : Rest L a) :
    Function.update (glue a s x) a t = glue a t x := by
  funext k
  by_cases hk : k = a
  · subst hk; simp
  · simp only [Function.update_of_ne hk]
    rw [glue_ne a s x ⟨k, hk⟩, glue_ne a t x ⟨k, hk⟩]

/-- Moving along another axis. -/
theorem update_glue_ne (s : Fin (L a)) (x : Rest L a) (j : {j // j ≠ a}) (v : Fin (L j)) :
    Function.update (glue a s x) j v = glue a s (Function.update x j v) := by
  funext k
  by_cases hk : k = a
  · subst hk
    rw [Function.update_of_ne (fun h => j.2 h.symm)]; simp
  · by_cases hj : k = j
    · subst hj; rw [Function.update_self, glue_ne]; simp
    · rw [Function.update_of_ne hj, glue_ne a s x ⟨k, hk⟩, glue_ne a s _ ⟨k, hk⟩,
        Function.update_of_ne (fun h => hj (congrArg Subtype.val h))]

/-- A step along `j ≠ a` inside the slice `s`. -/
noncomputable def sliceHop (U : ι → Site L → Circle) (s : Fin (L a)) (j : {j // j ≠ a}) :
    Matrix (Rest L a) (Rest L a) ℂ :=
  of fun x y => if y = Function.update x j (x j + 1) then
    (if x j + 1 = 0 then -1 else 1) * (U j (glue a s x) : ℂ) else 0

/-- A step inside a slice is unitary. -/
theorem sliceHop_mul_conjTranspose (U : ι → Site L → Circle) (s : Fin (L a)) (j : {j // j ≠ a}) :
    sliceHop a U s j * (sliceHop a U s j)ᴴ = 1 :=
  monomial_mul_conjTranspose (step_injective j) fun _ => phase_mul_star _ _

/-- Splitting off the axis `a`. -/
def split : (Rest L a × σ) × Fin (L a) ≃ Site L × σ where
  toFun p := (glue a p.2 p.1.1, p.1.2)
  invFun q := ((fun j => q.1 j, q.2), q.1 a)
  left_inv p := by
    obtain ⟨⟨x, p⟩, s⟩ := p
    simp only [glue_self, glue_ne]
  right_inv q := by
    obtain ⟨x, p⟩ := q
    refine Prod.ext ?_ rfl
    funext k
    by_cases hk : k = a
    · subst hk; simp
    · exact glue_ne a _ _ ⟨k, hk⟩

/-- The links along `a` on the slice `s`. -/
noncomputable def axisLinks (σ : Type*) [Fintype σ] [DecidableEq σ] (U : ι → Site L → Circle)
    (s : Fin (L a)) : Matrix (Rest L a × σ) (Rest L a × σ) ℂ :=
  diagonal fun x => (U a (glue a s x.1) : ℂ)

/-- The step along `a`, after splitting off the axis `a`. -/
theorem hop_split_axis (U : ι → Site L → Circle) (X : Matrix σ σ ℂ) :
    (hop U a ⊗ₖ X).submatrix (split a) (split a) =
      blockDiagonal (fun _ => (1 : Matrix (Rest L a) (Rest L a) ℂ) ⊗ₖ X) *
        covariantShift (axisLinks a σ U) := by
  have h1 : covariantShift (axisLinks a σ U) = of fun p q : (Rest L a × σ) × Fin (L a) =>
      if q.1 = p.1 ∧ q.2 = p.2 + 1 then
        (if p.2 + 1 = 0 then -1 else 1) * (U a (glue a p.2 p.1.1) : ℂ) else 0 := by
    have : blockDiagonal (axisLinks a σ U) =
        diagonal fun p : (Rest L a × σ) × Fin (L a) => (U a (glue a p.2 p.1.1) : ℂ) := by
      exact blockDiagonal_diagonal _
    ext p q
    obtain ⟨p, s⟩ := p; obtain ⟨q, t⟩ := q
    rw [covariantShift, this, diagonal_mul]
    change (U a (glue a s p.1) : ℂ) *
      ((1 : Matrix (Rest L a × σ) (Rest L a × σ) ℂ) p q * twistedShift ℂ (L a) s t) =
      if q = p ∧ t = s + 1 then (if s + 1 = 0 then -1 else 1) * (U a (glue a s p.1) : ℂ) else 0
    simp only [one_apply, twistedShift, of_apply]
    by_cases h1 : p = q
    · subst h1
      by_cases h2 : t = s + 1 <;> simp [h2, mul_comm]
    · have : ¬ q = p := fun h => h1 h.symm
      simp [h1, this]
  ext p q
  obtain ⟨⟨x, i⟩, s⟩ := p; obtain ⟨⟨y, j⟩, t⟩ := q
  rw [h1, mul_apply, Finset.sum_eq_single ((x, j), s)]
  · simp only [submatrix_apply, split, Equiv.coe_fn_mk, kroneckerMap_apply, hop, of_apply,
      glue_self, update_glue_self, glue_inj, blockDiagonal_apply, one_apply, Prod.mk.injEq,
      and_true, ite_true, one_mul]
    by_cases h2 : t = s + 1 <;> by_cases h3 : y = x <;> simp [h2, h3, mul_comm]
  · rintro ⟨⟨z, k⟩, u⟩ - hne
    simp only [blockDiagonal_apply, kroneckerMap_apply, one_apply, of_apply, Prod.mk.injEq]
    by_cases h2 : s = u
    · by_cases h3 : x = z
      · have h4 : ¬ j = k := fun h => hne (by rw [h, h2, h3])
        simp [h4]
      · simp [h3]
    · simp [h2]
  · simp

/-- A step along another axis stays inside the slices. -/
theorem hop_split_ne (U : ι → Site L → Circle) (j : {j // j ≠ a}) (X : Matrix σ σ ℂ) :
    (hop U j ⊗ₖ X).submatrix (split a) (split a) =
      blockDiagonal fun s => sliceHop a U s j ⊗ₖ X := by
  ext p q
  obtain ⟨⟨x, i⟩, s⟩ := p; obtain ⟨⟨y, k⟩, t⟩ := q
  simp only [submatrix_apply, split, Equiv.coe_fn_mk, kroneckerMap_apply, hop, of_apply,
    update_glue_ne, glue_inj, blockDiagonal_apply, sliceHop, glue_ne]
  by_cases h2 : s = t
  · subst h2; simp
  · have : ¬ t = s := fun h => h2 h.symm
    simp [h2, this]
end axis

/-- The Clifford relations: Hermitian matrices of square one that anticommute. -/
structure IsClifford (γ : ι → Matrix σ σ ℂ) : Prop where
  herm : ∀ μ, (γ μ)ᴴ = γ μ
  sq : ∀ μ, γ μ * γ μ = 1
  anti : ∀ μ ν, μ ≠ ν → γ μ * γ ν = -(γ ν * γ μ)

/-- Three anticommuting matrices give four, on twice the space. -/
theorem isClifford_four_of_three {a b c : Matrix σ σ ℂ} (ha : aᴴ = a) (hb : bᴴ = b) (hc : cᴴ = c)
    (ha2 : a * a = 1) (hb2 : b * b = 1) (hc2 : c * c = 1) (hab : a * b = -(b * a))
    (hbc : b * c = -(c * b)) (hac : a * c = -(c * a)) :
    IsClifford ![c ⊗ₖ (1 : Matrix σ σ ℂ), a ⊗ₖ a, a ⊗ₖ b, a ⊗ₖ c] := by
  have hba : b * a = -(a * b) := by rw [hab, neg_neg]
  have hcb : c * b = -(b * c) := by rw [hbc, neg_neg]
  have hca : c * a = -(a * c) := by rw [hac, neg_neg]
  have n1 : ∀ X Y : Matrix σ σ ℂ, (-X) ⊗ₖ Y = -(X ⊗ₖ Y) := fun X Y => by
    ext; simp [kroneckerMap_apply]
  have n2 : ∀ X Y : Matrix σ σ ℂ, X ⊗ₖ (-Y) = -(X ⊗ₖ Y) := fun X Y => by
    ext; simp [kroneckerMap_apply]
  refine ⟨?_, ?_, ?_⟩
  · intro μ; fin_cases μ
    · change (c ⊗ₖ (1 : Matrix σ σ ℂ))ᴴ = c ⊗ₖ 1; rw [conjTranspose_kronecker, hc, conjTranspose_one]
    · change (a ⊗ₖ a)ᴴ = a ⊗ₖ a; rw [conjTranspose_kronecker, ha]
    · change (a ⊗ₖ b)ᴴ = a ⊗ₖ b; rw [conjTranspose_kronecker, ha, hb]
    · change (a ⊗ₖ c)ᴴ = a ⊗ₖ c; rw [conjTranspose_kronecker, ha, hc]
  · intro μ; fin_cases μ
    · change (c ⊗ₖ (1 : Matrix σ σ ℂ)) * (c ⊗ₖ 1) = 1
      rw [← mul_kronecker_mul, hc2, mul_one, one_kronecker_one]
    · change (a ⊗ₖ a) * (a ⊗ₖ a) = 1; rw [← mul_kronecker_mul, ha2, one_kronecker_one]
    · change (a ⊗ₖ b) * (a ⊗ₖ b) = 1; rw [← mul_kronecker_mul, ha2, hb2, one_kronecker_one]
    · change (a ⊗ₖ c) * (a ⊗ₖ c) = 1; rw [← mul_kronecker_mul, ha2, hc2, one_kronecker_one]
  · have h0 : ∀ x : Matrix σ σ ℂ, (c ⊗ₖ (1 : Matrix σ σ ℂ)) * (a ⊗ₖ x) = -((a ⊗ₖ x) * (c ⊗ₖ 1)) :=
      fun x => by rw [← mul_kronecker_mul, ← mul_kronecker_mul, hca, n1, one_mul, mul_one]
    have h0' : ∀ x : Matrix σ σ ℂ, (a ⊗ₖ x) * (c ⊗ₖ (1 : Matrix σ σ ℂ)) = -((c ⊗ₖ 1) * (a ⊗ₖ x)) :=
      fun x => by rw [h0, neg_neg]
    have h1 : ∀ x y : Matrix σ σ ℂ, x * y = -(y * x) → (a ⊗ₖ x) * (a ⊗ₖ y) = -((a ⊗ₖ y) * (a ⊗ₖ x)) :=
      fun x y h => by rw [← mul_kronecker_mul, ← mul_kronecker_mul, h, n2]
    intro μ ν h
    fin_cases μ <;> fin_cases ν
    exacts [absurd rfl h, h0 _, h0 _, h0 _, h0' _, absurd rfl h, h1 _ _ hab, h1 _ _ hac, h0' _,
      h1 _ _ hba, absurd rfl h, h1 _ _ hbc, h0' _, h1 _ _ hca, h1 _ _ hcb, absurd rfl h]

/-- The relations can be met in four dimensions with four spin components (Pauli matrices). -/
theorem exists_isClifford_four :
    ∃ γ : Fin 4 → Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ, IsClifford γ :=
  ⟨_, isClifford_four_of_three (a := !![0, 1; 1, 0]) (b := !![0, -Complex.I; Complex.I, 0])
    (c := !![1, 0; 0, -1])
    (by ext i j; fin_cases i <;> fin_cases j <;> simp)
    (by ext i j; fin_cases i <;> fin_cases j <;> simp)
    (by ext i j; fin_cases i <;> fin_cases j <;> simp)
    (by ext i j; fin_cases i <;> fin_cases j <;> simp)
    (by ext i j; fin_cases i <;> fin_cases j <;> simp)
    (by ext i j; fin_cases i <;> fin_cases j <;> simp)
    (by ext i j; fin_cases i <;> fin_cases j <;> simp)
    (by ext i j; fin_cases i <;> fin_cases j <;> simp)
    (by ext i j; fin_cases i <;> fin_cases j <;> simp)⟩

section reduce
variable (a : ι) (γ : ι → Matrix σ σ ℂ) (m : ℝ) (U : ι → Site L → Circle)

/-- The projection `(1 + γ a) / 2`. -/
noncomputable def projector : Matrix (Rest L a × σ) (Rest L a × σ) ℂ :=
  1 ⊗ₖ ((2⁻¹ : ℂ) • (1 + γ a))

/-- The part of a slice that commutes with `γ a`: bare mass plus one, plus the lattice Laplacian. -/
noncomputable def massPart (s : Fin (L a)) : Matrix (Rest L a × σ) (Rest L a × σ) ℂ :=
  ((m : ℂ) + 1) • 1 +
    ∑ j, (1 - (2⁻¹ : ℂ) • (sliceHop a U s j + (sliceHop a U s j)ᴴ)) ⊗ₖ (1 : Matrix σ σ ℂ)

/-- The part of a slice that anticommutes with `γ a`. -/
noncomputable def spinPart (s : Fin (L a)) : Matrix (Rest L a × σ) (Rest L a × σ) ℂ :=
  ∑ j : {j // j ≠ a}, ((2⁻¹ : ℂ) • (sliceHop a U s j - (sliceHop a U s j)ᴴ)) ⊗ₖ γ j

/-- The projection on the other spin half. -/
theorem one_sub_projector : 1 - projector a γ =
    (1 : Matrix (Rest L a) (Rest L a) ℂ) ⊗ₖ ((2⁻¹ : ℂ) • (1 - γ a)) := by
  ext p q
  obtain ⟨x, i⟩ := p; obtain ⟨y, j⟩ := q
  simp only [projector, Matrix.sub_apply, kroneckerMap_apply, Matrix.smul_apply, Matrix.add_apply,
    smul_eq_mul, one_apply, Prod.mk.injEq]
  by_cases h1 : x = y <;> by_cases h2 : i = j <;> simp [h1, h2] <;> ring

variable {γ}

/-- With the axis `a` split off, the Wilson matrix is a two-component chain. -/
theorem wilson_split (hγ : IsClifford γ) :
    (wilson γ m U).submatrix (split a) (split a) =
      twoComponentChain (projector a γ) (fun s => massPart a m U s + spinPart a γ U s)
        (axisLinks a σ U) := by
  have hUE : ∀ s, axisLinks a σ U s * projector a γ = projector a γ * axisLinks a σ U s := by
    intro s
    have : axisLinks a σ U s =
        (diagonal fun x : Rest L a => (U a (glue a s x) : ℂ)) ⊗ₖ (1 : Matrix σ σ ℂ) := by
      rw [← diagonal_one, diagonal_kronecker_diagonal]; simp [axisLinks]
    rw [this, projector, ← mul_kronecker_mul, ← mul_kronecker_mul]; simp
  have hcs := covariantShift_comm (N := L a) hUE
  have hsub : ∀ X Y : Matrix (Site L × σ) (Site L × σ) ℂ,
    (X + Y).submatrix (split a) (split a) =
      X.submatrix (split a) (split a) + Y.submatrix (split a) (split a) := fun _ _ => rfl
  have hct : ∀ (μ : ι) (X : Matrix σ σ ℂ), Xᴴ = X →
      ((hop U μ)ᴴ ⊗ₖ X).submatrix (split a) (split a) =
        ((hop U μ ⊗ₖ X).submatrix (split a) (split a))ᴴ := fun μ X hX => by
    rw [conjTranspose_submatrix, conjTranspose_kronecker, hX]
  have hm : (1 - γ a)ᴴ = 1 - γ a := by simp [hγ.herm]
  have hp : ∀ μ, (1 + γ μ)ᴴ = 1 + γ μ := fun μ => by simp [hγ.herm]
  have hax : ((2⁻¹ : ℂ) • (hop U a ⊗ₖ (1 - γ a) + (hop U a)ᴴ ⊗ₖ (1 + γ a))).submatrix
      (split a) (split a) =
      blockDiagonal (fun _ => projector a γ) * (covariantShift (axisLinks a σ U))ᴴ +
        blockDiagonal (fun _ => 1 - projector a γ) * covariantShift (axisLinks a σ U) := by
    have e1 : ∀ X : Matrix σ σ ℂ,
        blockDiagonal (fun _ : Fin (L a) => (1 : Matrix (Rest L a) (Rest L a) ℂ) ⊗ₖ ((2⁻¹ : ℂ) • X)) =
        (2⁻¹ : ℂ) • blockDiagonal (fun _ : Fin (L a) => (1 : Matrix (Rest L a) (Rest L a) ℂ) ⊗ₖ X) := by
      intro X
      rw [← blockDiagonal_smul]; congr 1; funext _; exact kronecker_smul _ _ _
    have e2 : (blockDiagonal (fun _ : Fin (L a) => projector (L := L) a γ))ᴴ =
        blockDiagonal (fun _ => projector a γ) := by
      rw [blockDiagonal_conjTranspose]; congr 1; funext _
      rw [projector, conjTranspose_kronecker, conjTranspose_smul, hp]; simp
    have e3 := congrArg conjTranspose hcs
    rw [conjTranspose_mul, conjTranspose_mul, e2] at e3
    rw [e3, one_sub_projector, e1]
    have e4 : (2⁻¹ : ℂ) • ((hop U a)ᴴ ⊗ₖ (1 + γ a)).submatrix (split a) (split a) =
        (covariantShift (axisLinks a σ U))ᴴ * blockDiagonal (fun _ => projector a γ) := by
      rw [hct _ _ (hp a), hop_split_axis, conjTranspose_mul]
      conv_rhs => rw [← e2, projector, e1, conjTranspose_smul, Matrix.mul_smul]
      simp
    rw [← e4, smul_mul, ← hop_split_axis, smul_add, hsub]
    exact add_comm _ _
  have hne : ∀ j : {j // j ≠ a}, ((2⁻¹ : ℂ) • (hop U j ⊗ₖ (1 - γ j) +
      (hop U j)ᴴ ⊗ₖ (1 + γ j))).submatrix (split a) (split a) =
      blockDiagonal fun s => (2⁻¹ : ℂ) • (sliceHop a U s j ⊗ₖ (1 - γ j) +
        (sliceHop a U s j)ᴴ ⊗ₖ (1 + γ j)) := fun j => by
    have : (fun s => (2⁻¹ : ℂ) • (sliceHop a U s j ⊗ₖ (1 - γ j) +
        (sliceHop a U s j)ᴴ ⊗ₖ (1 + γ j))) = (2⁻¹ : ℂ) • ((fun s => sliceHop a U s j ⊗ₖ (1 - γ j)) +
        fun s => (sliceHop a U s j ⊗ₖ (1 + γ j))ᴴ) := by
      funext s; simp [conjTranspose_kronecker, hγ.herm]
    rw [this, blockDiagonal_smul, blockDiagonal_add, ← blockDiagonal_conjTranspose,
      ← hop_split_ne, ← hop_split_ne, ← hct _ _ (hp j)]
    rfl
  have hsum : ∑ μ, (2⁻¹ : ℂ) • (hop U μ ⊗ₖ (1 - γ μ) + (hop U μ)ᴴ ⊗ₖ (1 + γ μ)) =
      (2⁻¹ : ℂ) • (hop U a ⊗ₖ (1 - γ a) + (hop U a)ᴴ ⊗ₖ (1 + γ a)) +
      ∑ j : {j // j ≠ a}, (2⁻¹ : ℂ) • (hop U j ⊗ₖ (1 - γ j) + (hop U j)ᴴ ⊗ₖ (1 + γ j)) :=
    Fintype.sum_eq_add_sum_subtype_ne _ a
  have hrest : (∑ j : {j // j ≠ a}, (2⁻¹ : ℂ) • (hop U j ⊗ₖ (1 - γ j) +
      (hop U j)ᴴ ⊗ₖ (1 + γ j))).submatrix (split a) (split a) =
      blockDiagonal fun s => ∑ j : {j // j ≠ a}, (2⁻¹ : ℂ) • (sliceHop a U s j ⊗ₖ (1 - γ j) +
        (sliceHop a U s j)ᴴ ⊗ₖ (1 + γ j)) := by
    have h1 : ∀ (S : Finset {j // j ≠ a}) (f : {j // j ≠ a} → Matrix (Site L × σ) (Site L × σ) ℂ),
        (∑ j ∈ S, f j).submatrix (split a) (split a) =
          ∑ j ∈ S, (f j).submatrix (split a) (split a) := fun S f => by
      ext; simp [Matrix.sum_apply]
    rw [h1, sum_congr rfl fun j _ => hne j]
    ext p q
    simp only [Matrix.sum_apply, blockDiagonal_apply]
    split_ifs
    · rfl
    · simp
  have hD : (fun s => massPart a m U s + spinPart a γ U s) =
      fun s => ((m : ℂ) + Fintype.card ι) • 1 -
        ∑ j : {j // j ≠ a}, (2⁻¹ : ℂ) • (sliceHop a U s j ⊗ₖ (1 - γ j) +
        (sliceHop a U s j)ᴴ ⊗ₖ (1 + γ j)) := by
    funext s
    have hcard : (Fintype.card ι : ℂ) = 1 + (Fintype.card {j // j ≠ a} : ℂ) := by
      have h1 : Fintype.card {j // j ≠ a} = Fintype.card ι - 1 := by simp
      have h2 : 0 < Fintype.card ι := Fintype.card_pos_iff.2 ⟨a⟩
      rw [h1, Nat.cast_sub h2]; simp
    have hone : (Fintype.card {j // j ≠ a} : ℂ) • (1 : Matrix (Rest L a × σ) (Rest L a × σ) ℂ) =
        ∑ _j : {j // j ≠ a}, 1 := by
      rw [sum_const, card_univ, Nat.cast_smul_eq_nsmul]
    rw [massPart, spinPart, hcard, ← add_assoc, add_smul _ (Fintype.card {j // j ≠ a} : ℂ), hone,
      add_assoc, add_sub_assoc, ← sum_add_distrib, ← sum_sub_distrib]
    congr 1
    refine sum_congr rfl fun j _ => ?_
    ext p q
    obtain ⟨x, i⟩ := p; obtain ⟨y, k⟩ := q
    simp only [Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply, kroneckerMap_apply, one_apply,
      smul_eq_mul, Prod.mk.injEq]
    by_cases h1 : x = y <;> by_cases h2 : i = k <;> simp [h1, h2] <;> ring
  have hone : ((((m : ℂ) + Fintype.card ι) • (1 : Matrix (Site L × σ) (Site L × σ) ℂ))).submatrix
      (split a) (split a) = blockDiagonal fun _ => ((m : ℂ) + Fintype.card ι) • 1 := by
    have : (fun _ : Fin (L a) => ((m : ℂ) + Fintype.card ι) •
      (1 : Matrix (Rest L a × σ) (Rest L a × σ) ℂ)) = ((m : ℂ) + Fintype.card ι) • 1 := rfl
    rw [this, blockDiagonal_smul, blockDiagonal_one, submatrix_smul]
    simp
  have hbs : blockDiagonal (fun s => massPart a m U s + spinPart a γ U s) =
      blockDiagonal (fun _ => ((m : ℂ) + Fintype.card ι) • 1) -
        blockDiagonal fun s => ∑ j : {j // j ≠ a}, (2⁻¹ : ℂ) • (sliceHop a U s j ⊗ₖ (1 - γ j) +
        (sliceHop a U s j)ᴴ ⊗ₖ (1 + γ j)) := by
    rw [hD, ← blockDiagonal_sub]; rfl
  rw [twoComponentChain, hbs, wilson, hsum, ← hone, ← hrest]
  have e : ∀ X Y Z : Matrix (Site L × σ) (Site L × σ) ℂ, (X - (Y + Z)).submatrix (split a) (split a) =
      X.submatrix (split a) (split a) - (Y.submatrix (split a) (split a) +
        Z.submatrix (split a) (split a)) := fun _ _ _ => rfl
  rw [e, hax]
  abel

/-- The projection is Hermitian. -/
theorem isHermitian_projector (hγ : IsClifford γ) :
    (projector (L := L) a γ)ᴴ = projector a γ := by
  rw [projector, conjTranspose_kronecker, conjTranspose_smul]; simp [hγ.herm]

/-- The projection is a projection. -/
theorem projector_mul_self (hγ : IsClifford γ) :
    projector (L := L) a γ * projector a γ = projector a γ := by
  rw [projector, ← mul_kronecker_mul, mul_one]
  congr 1
  rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul, add_mul, mul_add, mul_add, hγ.sq, one_mul,
    one_mul, mul_one, add_comm (γ a) 1, ← two_smul ℂ (1 + γ a), smul_smul]
  norm_num

/-- The mass part keeps the spin halves. -/
theorem massPart_comm (s : Fin (L a)) :
    massPart a m U s * projector a γ = projector a γ * massPart a m U s := by
  simp only [massPart, projector, add_mul, mul_add, Matrix.sum_mul, Matrix.mul_sum,
    ← mul_kronecker_mul, Matrix.smul_mul, Matrix.mul_smul, one_mul, mul_one]

/-- The spin part exchanges the spin halves. -/
theorem spinPart_comm (hγ : IsClifford γ) (s : Fin (L a)) :
    projector a γ * spinPart a γ U s = spinPart a γ U s * (1 - projector a γ) := by
  rw [one_sub_projector]
  simp only [spinPart, projector, Matrix.sum_mul, Matrix.mul_sum, ← mul_kronecker_mul, one_mul,
    mul_one]
  refine sum_congr rfl fun j _ => ?_
  congr 1
  rw [Matrix.smul_mul, Matrix.mul_smul, add_mul, mul_sub, one_mul, mul_one, hγ.anti a j j.2.symm,
    sub_eq_add_neg]

/-- The spin part is skew-Hermitian. -/
theorem spinPart_conjTranspose (hγ : IsClifford γ) (s : Fin (L a)) :
    (spinPart a γ U s)ᴴ = -spinPart a γ U s := by
  rw [spinPart, conjTranspose_sum, ← sum_neg_distrib]
  refine sum_congr rfl fun j _ => ?_
  rw [conjTranspose_kronecker, hγ.herm]
  ext p q
  simp only [kroneckerMap_apply, conjTranspose_smul, conjTranspose_sub, conjTranspose_conjTranspose,
    Matrix.neg_apply, Matrix.smul_apply, Matrix.sub_apply, smul_eq_mul]
  simp; ring

/-- For bare mass above `-1` the mass part is positive definite, for every field. -/
theorem posDef_massPart {m : ℝ} (hm : -1 < m) (s : Fin (L a)) :
    (massPart (σ := σ) a m U s).PosDef := by
  have h1 : (((m : ℂ) + 1) • (1 : Matrix (Rest L a × σ) (Rest L a × σ) ℂ)).PosDef := by
    refine PosDef.one.smul ?_
    have : (0 : ℝ) < m + 1 := by linarith
    exact_mod_cast this
  refine h1.add_posSemidef (posSemidef_sum _ fun j _ => ?_)
  set T := sliceHop a U s j with hT
  have hTT : Tᴴ * T = 1 := mul_eq_one_comm.1 (sliceHop_mul_conjTranspose a U s j)
  have h2 : (1 - (2⁻¹ : ℂ) • (T + Tᴴ)) ⊗ₖ (1 : Matrix σ σ ℂ) =
      (2⁻¹ : ℂ) • (((1 - T) ⊗ₖ (1 : Matrix σ σ ℂ))ᴴ * ((1 - T) ⊗ₖ (1 : Matrix σ σ ℂ))) := by
    rw [conjTranspose_kronecker, ← mul_kronecker_mul, conjTranspose_one, mul_one,
      conjTranspose_sub, conjTranspose_one, sub_mul, mul_sub, mul_sub, hTT, ← smul_kronecker]
    congr 1
    rw [one_mul, one_mul, mul_one]
    ext x y
    simp only [Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul]
    ring
  rw [h2]
  refine (posSemidef_conjTranspose_mul_self _).smul ?_
  have : (0 : ℂ) ≤ ((2⁻¹ : ℝ) : ℂ) := Complex.zero_le_real.2 (by norm_num)
  simpa using this

/-- The links along `a` keep the spin halves. -/
theorem axisLinks_comm (s : Fin (L a)) :
    axisLinks a σ U s * projector a γ = projector a γ * axisLinks a σ U s := by
  have : axisLinks a σ U s =
      (diagonal fun x : Rest L a => (U a (glue a s x) : ℂ)) ⊗ₖ (1 : Matrix σ σ ℂ) := by
    rw [← diagonal_one, diagonal_kronecker_diagonal]; simp [axisLinks]
  rw [this, projector, ← mul_kronecker_mul, ← mul_kronecker_mul]; simp

/-- The links along `a` are unitary. -/
theorem axisLinks_mul_conjTranspose (s : Fin (L a)) :
    axisLinks a σ U s * (axisLinks a σ U s)ᴴ = 1 := by
  rw [axisLinks, diagonal_conjTranspose, diagonal_mul_diagonal, ← diagonal_one]
  congr 1
  funext x
  have h := phase_mul_star False (U a (glue a s x.1))
  simpa using h

/-- The field on the slice `s`, repeated along the axis `a`, no field on the links along `a`. -/
noncomputable def freeze (s : Fin (L a)) : ι → Site L → Circle :=
  fun μ x => if μ = a then 1 else U μ (Function.update x a s)

/-- The frozen field gives the chain with equal blocks and trivial links. -/
theorem wilson_freeze_split (hγ : IsClifford γ) (s : Fin (L a)) :
    (wilson γ m (freeze a U s)).submatrix (split a) (split a) =
      twoComponentChain (projector a γ) (fun _ => massPart a m U s + spinPart a γ U s)
        (fun _ => 1) := by
  rw [wilson_split a m _ hγ]
  have h1 : axisLinks a σ (freeze a U s) = fun _ => 1 := by
    funext t; simp [axisLinks, freeze]
  have h2 : ∀ t, sliceHop a (freeze a U s) t = sliceHop a U s := fun t => by
    funext j; ext x y
    simp [sliceHop, freeze, j.2, update_glue_self]
  rw [h1]
  simp only [massPart, spinPart, h2]

/-- Splitting off an axis does not change the determinant. -/
theorem norm_det_split (X : Matrix (Site L × σ) (Site L × σ) ℂ) :
    ‖(X.submatrix (split a) (split a)).det‖ = ‖X.det‖ := by
  rw [det_submatrix_equiv_self]

/-- **One axis.** The determinant, to the power `L a`, is at most the product over the slices `s` of the
determinants in the fields that repeat the slice `s` along `a`. -/
theorem norm_det_wilson_pow_le (hγ : IsClifford γ) {m : ℝ} (hm : -1 < m) :
    ‖(wilson γ m U).det‖ ^ L a ≤ ∏ s, ‖(wilson γ m (freeze a U s)).det‖ := by
  have h := norm_det_twoComponentChain_pow_le (projector_mul_self (L := L) a hγ)
    (isHermitian_projector a hγ) (fun s => posDef_massPart a U hm s)
    (fun s => massPart_comm a m U s) (fun s => spinPart_conjTranspose a U hγ s)
    (fun s => spinPart_comm a U hγ s) (fun s => axisLinks_mul_conjTranspose (σ := σ) a U s)
    (fun s => axisLinks_comm a U s)
  rw [← wilson_split a m U hγ, norm_det_split] at h
  refine h.trans_eq (prod_congr rfl fun s _ => ?_)
  rw [← wilson_freeze_split a m U hγ, norm_det_split]
end reduce

/-- **All axes**, one after the other; the field that is left is zero. -/
theorem norm_det_wilson_le {γ : ι → Matrix σ σ ℂ} (hγ : IsClifford γ) {m : ℝ} (hm : -1 < m)
    (U : ι → Site L → Circle) : ‖(wilson γ m U).det‖ ≤ ‖(wilson γ m (1 : ι → Site L → Circle)).det‖ := by
  suffices h : ∀ (K : Finset ι) (V : ι → Site L → Circle),
      (∀ a ∉ K, V a = 1 ∧ ∀ μ x s, V μ (Function.update x a s) = V μ x) →
      ‖(wilson γ m V).det‖ ≤ ‖(wilson γ m (1 : ι → Site L → Circle)).det‖ from
    h univ U fun a ha => absurd (mem_univ a) ha
  intro K
  induction K using Finset.induction_on with
  | empty =>
    intro V hV
    rw [show V = 1 from funext fun a => (hV a (notMem_empty a)).1]
  | insert a K ha ih =>
    intro V hV
    refine le_of_pow_le_pow_left₀ (NeZero.ne (L a)) (norm_nonneg _)
      ((norm_det_wilson_pow_le a V hγ hm).trans ?_)
    refine (Finset.prod_le_prod₀ (fun s _ => norm_nonneg _) fun s _ => ih (freeze a V s) ?_).trans_eq
      (by simp)
    intro b hb
    by_cases hba : b = a
    · subst hba
      refine ⟨funext fun x => by simp [freeze], fun μ x t => ?_⟩
      simp [freeze]
    · have hb' := hV b (by simp [hba, hb])
      refine ⟨funext fun x => by simp [freeze, hb'.1], fun μ x t => ?_⟩
      simp only [freeze]
      rw [Function.update_comm hba, hb'.2]

section positive

/-- A chain with equal blocks and trivial links has a non-zero determinant. -/
theorem det_chain_ne_zero {n : Type*} [Fintype n] [DecidableEq n] {N : ℕ} [NeZero N]
    {E B C : Matrix n n ℂ} (hE : E * E = E) (hEh : Eᴴ = E) (hB : B.PosDef) (hBE : B * E = E * B)
    (hCh : Cᴴ = -C) (hC : E * C = C * (1 - E)) :
    (twoComponentChain (N := N) E (fun _ => B + C) (fun _ => 1)).det ≠ 0 := by
  have hu : IsUnit B.det := hB.det_pos.ne'.isUnit
  have h := norm_det_twoComponentChain (N := N) (B := fun _ => B) (C := fun _ => C)
    (U := fun _ => 1) hE hEh (fun _ => hu) (fun _ => hBE) (fun _ => hC) (fun _ => by simp)
    (fun _ => by simp)
  rw [← norm_ne_zero_iff, h]
  refine mul_ne_zero (prod_ne_zero_iff.2 fun _ _ => norm_ne_zero_iff.2 ?_) (norm_ne_zero_iff.2 ?_)
  · -- `P (chain step) = F - D E` and `P (P-inverse) = 1`
    have hFE : (1 - E) * E = 0 := by rw [sub_mul, hE, one_mul, sub_self]
    have hEF : E * (1 - E) = 0 := by rw [mul_sub, hE, mul_one, sub_self]
    have hFF : (1 - E) * (1 - E) = 1 - E := by rw [mul_sub, hFE, mul_one, sub_zero]
    have hb : B * B⁻¹ = 1 := mul_nonsing_inv B hu
    have hBF : B * (1 - E) = (1 - E) * B := by rw [mul_sub, sub_mul, hBE, mul_one, one_mul]
    have h1 : ((B + C) * (1 - E) - E) * (1 + E * C * (1 - E)) = B * (1 - E) - E := by
      calc _ = B * (1 - E) + C * (1 - E) - E + (B + C) * ((1 - E) * E) * C * (1 - E)
            - (E * E) * C * (1 - E) := by noncomm_ring
        _ = B * (1 - E) + C * (1 - E) - E - E * C * (1 - E) := by rw [hFE, hE]; noncomm_ring
        _ = _ := by rw [hC, Matrix.mul_assoc, hFF]; noncomm_ring
    have h2 : (B * (1 - E) - E) * ((1 - E) * B⁻¹ - E) = 1 := by
      calc _ = B * ((1 - E) * (1 - E)) * B⁻¹ - B * ((1 - E) * E) - (E * (1 - E)) * B⁻¹ + E * E := by
            noncomm_ring
        _ = (1 - E) * (B * B⁻¹) + E := by
            rw [hFF, hFE, hEF, hE, hBF]; simp only [Matrix.mul_assoc]; simp
        _ = 1 := by rw [hb]; simp
    intro h0
    have := congrArg det h2
    rw [← h1, det_mul, det_mul, h0] at this
    simp at this
  · rw [List.ofFn_const, List.prod_replicate, mul_one]
    exact (PosDef.one.add_posSemidef
      ((posSemidef_chainStep hE hEh hB hBE hCh).pow N)).det_pos.ne'

variable {γ : ι → Matrix σ σ ℂ}

/-- Without a field the determinant is not zero. -/
theorem det_wilson_one_ne_zero [Nonempty ι] (hγ : IsClifford γ) {m : ℝ} (hm : -1 < m) :
    (wilson γ m (1 : ι → Site L → Circle)).det ≠ 0 := by
  obtain ⟨a⟩ := ‹Nonempty ι›
  have h1 : freeze a (1 : ι → Site L → Circle) 0 = 1 := by
    funext μ x; simp [freeze]
  rw [← norm_ne_zero_iff, ← norm_det_split a, ← h1, wilson_freeze_split a m 1 hγ, norm_ne_zero_iff]
  exact det_chain_ne_zero (projector_mul_self a hγ) (isHermitian_projector a hγ)
    (posDef_massPart a 1 hm 0) (massPart_comm a m 1 0) (spinPart_conjTranspose a 1 hγ 0)
    (spinPart_comm a 1 hγ 0)

/-- Reflection of all axes. -/
def reflect (L : ι → ℕ) [∀ μ, NeZero (L μ)] : Site L ≃ Site L :=
  Function.Involutive.toPerm (fun x μ => -(x μ + 1)) fun x => funext fun μ => by simp

/-- The reflection reverses the steps. -/
theorem hop_reflect (μ : ι) : (hop (1 : ι → Site L → Circle) μ).submatrix (reflect L) (reflect L) =
    (hop 1 μ)ᴴ := by
  ext x y
  have hc : reflect L y = Function.update (reflect L x) μ (reflect L x μ + 1) ↔
      x = Function.update y μ (y μ + 1) := by
    have e : ∀ z ν, reflect L z ν = -(z ν + 1) := fun _ _ => rfl
    constructor
    · intro h
      funext ν
      have h1 := congrFun h ν
      by_cases hν : ν = μ
      · subst hν
        rw [Function.update_self, e, e] at h1
        rw [Function.update_self]
        have h2 : -(y ν + 1) = -x ν := by rw [h1]; abel
        exact (neg_injective h2).symm
      · rw [Function.update_of_ne hν, e, e] at h1
        rw [Function.update_of_ne hν]
        exact (add_right_cancel (neg_injective h1)).symm
    · intro h
      funext ν
      by_cases hν : ν = μ
      · subst hν
        rw [Function.update_self, e, e, congrFun h ν, Function.update_self]; abel
      · rw [Function.update_of_ne hν, e, e, congrFun h ν, Function.update_of_ne hν]
  simp only [submatrix_apply, conjTranspose_apply, hop, of_apply, hc]
  by_cases h : x = Function.update y μ (y μ + 1)
  · have h3 : reflect L x μ + 1 = 0 ↔ y μ + 1 = 0 := by
      have : x μ = y μ + 1 := by rw [h, Function.update_self]
      change -(x μ + 1) + 1 = 0 ↔ _
      rw [← this]
      have : -(x μ + 1) + 1 = - x μ := by abel
      rw [this, neg_eq_zero]
    rw [ite_eq_left h, ite_eq_left h]
    simp only [h3]
    split_ifs <;> simp
  · rw [ite_eq_right h, ite_eq_right h]; simp

/-- Without a field the determinant is real. -/
theorem star_det_wilson_one (hγ : IsClifford γ) (m : ℝ) :
    star (wilson γ m (1 : ι → Site L → Circle)).det =
      (wilson γ m (1 : ι → Site L → Circle)).det := by
  rw [← det_conjTranspose, ← det_submatrix_equiv_self ((reflect L).prodCongr (Equiv.refl σ))
    (wilson γ m (1 : ι → Site L → Circle))]
  congr 1
  have h1 : ∀ μ (X : Matrix σ σ ℂ), (hop (1 : ι → Site L → Circle) μ ⊗ₖ X).submatrix
      ((reflect L).prodCongr (Equiv.refl σ)) ((reflect L).prodCongr (Equiv.refl σ)) =
      (hop 1 μ)ᴴ ⊗ₖ X := fun μ X => by rw [← hop_reflect]; rfl
  have h2 : ∀ μ (X : Matrix σ σ ℂ), ((hop (1 : ι → Site L → Circle) μ)ᴴ ⊗ₖ X).submatrix
      ((reflect L).prodCongr (Equiv.refl σ)) ((reflect L).prodCongr (Equiv.refl σ)) =
      hop 1 μ ⊗ₖ X := fun μ X => by
    have := congrArg conjTranspose (hop_reflect (L := L) μ)
    rw [conjTranspose_submatrix, conjTranspose_conjTranspose] at this
    calc _ = ((hop (1 : ι → Site L → Circle) μ)ᴴ.submatrix (reflect L) (reflect L)) ⊗ₖ X := rfl
      _ = _ := by rw [this]
  have hs : (wilson γ m (1 : ι → Site L → Circle)).submatrix
      ((reflect L).prodCongr (Equiv.refl σ)) ((reflect L).prodCongr (Equiv.refl σ)) =
      ((m : ℂ) + Fintype.card ι) • 1 -
        ∑ μ, (2⁻¹ : ℂ) • ((hop (1 : ι → Site L → Circle) μ)ᴴ ⊗ₖ (1 - γ μ) + hop 1 μ ⊗ₖ (1 + γ μ)) := by
    rw [show ∑ μ, (2⁻¹ : ℂ) • ((hop (1 : ι → Site L → Circle) μ)ᴴ ⊗ₖ (1 - γ μ) +
        hop 1 μ ⊗ₖ (1 + γ μ)) = ∑ μ, (2⁻¹ : ℂ) •
        ((hop (1 : ι → Site L → Circle) μ ⊗ₖ (1 - γ μ)).submatrix
          ((reflect L).prodCongr (Equiv.refl σ)) ((reflect L).prodCongr (Equiv.refl σ)) +
        ((hop (1 : ι → Site L → Circle) μ)ᴴ ⊗ₖ (1 + γ μ)).submatrix
          ((reflect L).prodCongr (Equiv.refl σ)) ((reflect L).prodCongr (Equiv.refl σ))) from
      sum_congr rfl fun μ _ => by rw [h1, h2]]
    ext x y
    simp [wilson, Matrix.sum_apply, one_apply]
    exact ite_congr (propext ((reflect L).prodCongr (Equiv.refl σ)).injective.eq_iff)
      (fun _ => rfl) fun _ => rfl
  rw [hs, wilson, conjTranspose_sub, conjTranspose_sum]
  congr 1
  · simp
  · refine sum_congr rfl fun μ _ => ?_
    simp [conjTranspose_kronecker, hγ.herm]

/-- Without a field the determinant is positive. -/
theorem det_wilson_one_pos [Nonempty ι] (hγ : IsClifford γ) {m : ℝ} (hm : -1 < m) :
    0 < (wilson γ m (1 : ι → Site L → Circle)).det.re := by
  set K : Matrix (Site L × σ) (Site L × σ) ℂ := wilson γ 0 1 with hK
  have hw : ∀ x : ℝ, wilson γ x (1 : ι → Site L → Circle) = (x : ℂ) • 1 + K := fun x => by
    rw [hK, wilson, wilson]; simp only [add_smul, Complex.ofReal_zero, zero_add]; abel
  have hcont : Continuous fun x : ℝ => (wilson γ x (1 : ι → Site L → Circle)).det.re := by
    simp only [hw]
    refine Complex.continuous_re.comp (Continuous.matrix_det ?_)
    exact (Complex.continuous_ofReal.smul continuous_const).add continuous_const
  have hg : Continuous fun u : ℝ => (1 + (u : ℂ) • K).det.re :=
    Complex.continuous_re.comp (Continuous.matrix_det
      (continuous_const.add (Complex.continuous_ofReal.smul continuous_const)))
  have hev : ∀ᶠ u : ℝ in nhds 0, 0 < (1 + (u : ℂ) • K).det.re :=
    hg.continuousAt.eventually (lt_mem_nhds (by simp))
  obtain ⟨δ, hδ, hball⟩ := Metric.eventually_nhds_iff.1 hev
  -- a large mass
  set M : ℝ := max (m + 1) (2 / δ) + 1 with hM
  have hM0 : 0 < M := by have := le_max_right (m + 1) (2 / δ); positivity
  have hmM : m ≤ M := by have := le_max_left (m + 1) (2 / δ); linarith
  have hMpos : 0 < (wilson γ M (1 : ι → Site L → Circle)).det.re := by
    have h1 : (M : ℂ) • (1 : Matrix (Site L × σ) (Site L × σ) ℂ) + K =
        (M : ℂ) • (1 + ((M⁻¹ : ℝ) : ℂ) • K) := by
      have : (M : ℂ) ≠ 0 := by exact_mod_cast hM0.ne'
      rw [smul_add, smul_smul]; push_cast; rw [mul_inv_cancel₀ this, one_smul]
    rw [hw, h1, det_smul, ← Complex.ofReal_pow, Complex.re_ofReal_mul]
    refine mul_pos (by positivity) (hball ?_)
    rw [dist_zero_right, Real.norm_of_nonneg (by positivity)]
    refine inv_lt_of_inv_lt₀ hδ ?_
    have := le_max_right (m + 1) (2 / δ)
    have h2 : δ⁻¹ ≤ 2 / δ := by rw [div_eq_mul_inv]; nlinarith [inv_pos.2 hδ]
    linarith
  by_contra hneg
  obtain ⟨x, hx, hx0⟩ := intermediate_value_Icc hmM hcont.continuousOn
    ⟨not_lt.1 hneg, hMpos.le⟩
  refine det_wilson_one_ne_zero (L := L) hγ (lt_of_lt_of_le hm hx.1) (Complex.ext hx0 ?_)
  have := congrArg Complex.im (star_det_wilson_one (L := L) hγ x)
  simp only [Complex.star_def, Complex.conj_im] at this
  simp only [Complex.zero_im]; linarith

/-- **No field raises the determinant**: `|det M(A)| ≤ det M(0)` for every photon field `A`, every side
length, every number of axes and every bare mass above `-1`, fermions antiperiodic. -/
theorem norm_det_wilson_le_det [Nonempty ι] (hγ : IsClifford γ) {m : ℝ} (hm : -1 < m)
    (U : ι → Site L → Circle) :
    ‖(wilson γ m U).det‖ ≤ (wilson γ m (1 : ι → Site L → Circle)).det.re := by
  refine (norm_det_wilson_le hγ hm U).trans_eq ?_
  have h := star_det_wilson_one (L := L) hγ m
  have h1 : (wilson γ m (1 : ι → Site L → Circle)).det =
      (((wilson γ m (1 : ι → Site L → Circle)).det.re : ℝ) : ℂ) :=
    (Complex.conj_eq_iff_re.1 h).symm
  rw [h1, Complex.norm_real, Complex.ofReal_re, Real.norm_of_nonneg (det_wilson_one_pos hγ hm).le]

open MeasureTheory in
/-- The average of the determinant over any law of the photon, a background included, is at most its value
without a field. -/
theorem norm_integral_det_wilson_le [Nonempty ι] (hγ : IsClifford γ) {m : ℝ} (hm : -1 < m)
    {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P]
    (U : Ω → ι → Site L → Circle) :
    ‖∫ ω, (wilson γ m (U ω)).det ∂P‖ ≤ (wilson γ m (1 : ι → Site L → Circle)).det.re := by
  have h := norm_integral_le_of_norm_le_const (μ := P)
    (Filter.Eventually.of_forall fun ω => norm_det_wilson_le_det (L := L) hγ hm (U ω))
  simpa using h

open MeasureTheory in
/-- **Lower side for all fields.** The energy per site and time step, with any law of the photon and any
background, is at least the one-loop energy without a background. -/
theorem free_energy_le [Nonempty ι] (hγ : IsClifford γ) {m : ℝ} (hm : -1 < m)
    {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P]
    (U : Ω → ι → Site L → Circle) (hZ : ∫ ω, (wilson γ m (U ω)).det ∂P ≠ 0) :
    -(Real.log ‖(wilson γ m (1 : ι → Site L → Circle)).det‖ / Fintype.card (Site L)) ≤
      -(Real.log ‖∫ ω, (wilson γ m (U ω)).det ∂P‖ / Fintype.card (Site L)) := by
  refine neg_le_neg (div_le_div_of_nonneg_right (Real.log_le_log (norm_pos_iff.2 hZ) ?_)
    (Nat.cast_nonneg _))
  exact (norm_integral_det_wilson_le hγ hm P U).trans (Complex.re_le_norm _)
end positive

end QOU.StandardModel.WilsonDeterminantBound
