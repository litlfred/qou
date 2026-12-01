import Mathlib.Tactic
import Mathlib.GroupTheory.PresentedGroup

/-!
# Mass states, downstream: each scored observable as a state applied to an object

Owner, 2026-12-01 (verbatim): *"push this viewpoint as far as poisisble (up and downstream ...
catefgridcal),... Scalar masses become states on that ring: "which trace" turns into "which state",
each forced by a named structural axiom: lean prove all assertions"*. Owner rule #10604: formalise
first; only reduce fittings. Audit: `docs/audits/2026-12-01-mass-states-downstream.md`.

The upstream file (F12k, `computations/probes/mtower/f12k_k0_states.lean`, #10616) classifies the
states on `K₀(Rep U_q(sl₂))`. This file proves the finite "observable = state(object)" identities
for the rows of `ACCURACY.md`. It restates F12k's Chebyshev integers `qi` and S1–S3 so that the
corpus has them; nothing here chooses a state or changes a value.

## What is proved (no `sorry`, no axiom)

* `multiplicative_state_forced`, `qdim_bridge`, `classical_dim`: F12k S1–S3 restated. A state that
  respects Clebsch–Gordan is `[k+1]_δ`, `δ = φ[V₁]`; pivotal `δ = q + q⁻¹` gives the quantum
  dimension; `δ = 2` gives the classical dimension.
* **α_EM tree** (`em_tree_cg`): `[9][10] = Σ_{j<9} [2j+2]`, so `q[9][10] = q · qdim(V₈ ⊗ V₉)` with
  `V₈ ⊗ V₉ = ⊕_{j<9} V_{2j+1}`: the pivotal ring state on an explicit `K₀` element.
* **v_weak tree** (`ew_pair_cg`, `ew_half_is_state_ratio`, `ew_half_ne_markov`):
  `[4][6] = [3] + [5] + [7] + [9]`; the factor `[2]/2` is `qdim V₁ / dim V₁`, the ratio of the
  pivotal and the classical state on `V₁`, and it differs from the Markov normalisation
  `qdim V₁ / qdim V₁ = 1` at every `q > 0`, `q ≠ 1`. So the EW tree mixes two states.
* **Kaon ratio core** (`kaon_core_cg`): `[3][4] = [2] + [4] + [6]`, i.e. `qdim(V₂ ⊗ V₃)`.
* **C1 normalisation of Δm_np / Q_β** (`three_strand_qdim`): `[2]³ = [4] + 2[2]`, the quantum
  dimension of `V₁^{⊗3} = V₃ ⊕ 2V₁`: the denominator of C1 is the Markov normalisation at `n = 3`.
* **Proton F_Bor factor** (`bor_factor_poincare`): `[3]_q!/q³ = P_{S₃}(q⁻²)`, the Poincaré
  polynomial of `S₃` at `q⁻²`, i.e. the inverse of the bar-conjugate Frobenius (τ₀) value of the
  three-strand symmetriser. An identity; reading the factor as that state is not a derivation.
* **Colour weights** (`colour_weight_is_qdim_ratio`, `markov_level_independent`,
  `markov_isotypic_level`, `colour_weight_partial_sum`): `w_k = [k+1]/[2]^k = qdim V_k / qdim(V₁)^k`,
  the same value for `P_k ⊗ 1` at every strand level, but `w_k/δ^{2j}` for a copy of `V_k` first
  realised at level `k + 2j` (so `w_k` is the Markov state at first appearance), and the exact finite
  partial sum
  `Σ_{k<N} w_k = δ²(1 − [N+1]/δ^N + [N]/δ^{N+1})`.
* **Charge** (`braid_character_generators_eq`, `braid_character_eq_writhe`): every homomorphism
  `B₃ → ℤ` is `c · writhe`. The additive charge state is forced up to scale; `Q(p) = 1` fixes it.
-/

set_option autoImplicit false

namespace QOU.MTower.MassStatesDownstream

/-- Chebyshev q-integers: `[0] = 0`, `[1] = 1`, `[n+2] = δ[n+1] − [n]` (F12k). -/
def qi {R : Type*} [CommRing R] (δ : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => δ * qi δ (n + 1) - qi δ n

section Ring

variable {R : Type*} [CommRing R]

lemma qi_add_two (δ : R) (n : ℕ) : qi δ (n + 2) = δ * qi δ (n + 1) - qi δ n := rfl

/-- Explicit low values, as polynomials in `δ`. -/
lemma qi_vals (δ : R) :
    qi δ 0 = 0 ∧ qi δ 1 = 1 ∧ qi δ 2 = δ ∧ qi δ 3 = δ ^ 2 - 1 ∧ qi δ 4 = δ ^ 3 - 2 * δ ∧
    qi δ 5 = δ ^ 4 - 3 * δ ^ 2 + 1 ∧ qi δ 6 = δ ^ 5 - 4 * δ ^ 3 + 3 * δ ∧
    qi δ 7 = δ ^ 6 - 5 * δ ^ 4 + 6 * δ ^ 2 - 1 ∧
    qi δ 8 = δ ^ 7 - 6 * δ ^ 5 + 10 * δ ^ 3 - 4 * δ ∧
    qi δ 9 = δ ^ 8 - 7 * δ ^ 6 + 15 * δ ^ 4 - 10 * δ ^ 2 + 1 ∧
    qi δ 10 = δ ^ 9 - 8 * δ ^ 7 + 21 * δ ^ 5 - 20 * δ ^ 3 + 5 * δ := by
  have h0 : qi δ 0 = 0 := rfl
  have h1 : qi δ 1 = 1 := rfl
  have h2 : qi δ 2 = δ := by rw [qi_add_two, h1, h0]; ring
  have h3 : qi δ 3 = δ ^ 2 - 1 := by rw [qi_add_two, h2, h1]; ring
  have h4 : qi δ 4 = δ ^ 3 - 2 * δ := by rw [qi_add_two, h3, h2]; ring
  have h5 : qi δ 5 = δ ^ 4 - 3 * δ ^ 2 + 1 := by rw [qi_add_two, h4, h3]; ring
  have h6 : qi δ 6 = δ ^ 5 - 4 * δ ^ 3 + 3 * δ := by rw [qi_add_two, h5, h4]; ring
  have h7 : qi δ 7 = δ ^ 6 - 5 * δ ^ 4 + 6 * δ ^ 2 - 1 := by rw [qi_add_two, h6, h5]; ring
  have h8 : qi δ 8 = δ ^ 7 - 6 * δ ^ 5 + 10 * δ ^ 3 - 4 * δ := by rw [qi_add_two, h7, h6]; ring
  have h9 : qi δ 9 = δ ^ 8 - 7 * δ ^ 6 + 15 * δ ^ 4 - 10 * δ ^ 2 + 1 := by
    rw [qi_add_two, h8, h7]; ring
  have h10 : qi δ 10 = δ ^ 9 - 8 * δ ^ 7 + 21 * δ ^ 5 - 20 * δ ^ 3 + 5 * δ := by
    rw [qi_add_two, h9, h8]; ring
  exact ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩

/-- F12k S1, restated: a `K₀`-multiplicative state is determined by `δ = φ 1`. -/
theorem multiplicative_state_forced (φ : ℕ → R) (h0 : φ 0 = 1)
    (hCG : ∀ k, φ 1 * φ (k + 1) = φ (k + 2) + φ k) : ∀ k, φ k = qi (φ 1) (k + 1) := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    match k, ih with
    | 0, _ => simp [qi, h0]
    | 1, _ => simp [qi]
    | n + 2, ih =>
      have e := hCG n
      have a := ih n (by omega)
      have b := ih (n + 1) (by omega)
      show φ (n + 2) = qi (φ 1) (n + 3)
      rw [show qi (φ 1) (n + 3) = φ 1 * qi (φ 1) (n + 2) - qi (φ 1) (n + 1) from rfl, ← a, ← b]
      linear_combination -e

/-- F12k S3, restated: at `δ = 2` (q = 1) the state is the classical dimension. -/
theorem classical_dim : ∀ n, qi (2 : R) n = n := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => simp [qi]
    | 1, _ => simp [qi]
    | m + 2, ih =>
      rw [qi_add_two, ih (m + 1) (by omega), ih m (by omega)]
      push_cast; ring

/-! ## Clebsch–Gordan expansions of the scored tree objects -/

/-- **α_EM tree.** `[9][10] = Σ_{j<9} [2j+2]`: `qdim(V₈ ⊗ V₉) = Σ_{j<9} qdim V_{2j+1}`. -/
theorem em_tree_cg (δ : R) :
    qi δ 9 * qi δ 10 = ∑ j ∈ Finset.range 9, qi δ (2 * j + 2) := by
  obtain ⟨-, -, h2, -, h4, -, h6, -, h8, h9, h10⟩ := qi_vals δ
  have h12 : qi δ 12 = δ * qi δ 11 - qi δ 10 := rfl
  have h11 : qi δ 11 = δ * qi δ 10 - qi δ 9 := rfl
  have h14 : qi δ 14 = δ * qi δ 13 - qi δ 12 := rfl
  have h13 : qi δ 13 = δ * qi δ 12 - qi δ 11 := rfl
  have h16 : qi δ 16 = δ * qi δ 15 - qi δ 14 := rfl
  have h15 : qi δ 15 = δ * qi δ 14 - qi δ 13 := rfl
  have h18 : qi δ 18 = δ * qi δ 17 - qi δ 16 := rfl
  have h17 : qi δ 17 = δ * qi δ 16 - qi δ 15 := rfl
  simp only [Finset.sum_range_succ, Finset.sum_range_zero]
  norm_num
  rw [h18, h17, h16, h15, h14, h13, h12, h11, h10, h9, h8, h6, h4, h2]
  ring

/-- **v_weak tree, first pair.** `[4][6] = [3] + [5] + [7] + [9]`: `V₃ ⊗ V₅ = V₂ ⊕ V₄ ⊕ V₆ ⊕ V₈`. -/
theorem ew_pair_cg (δ : R) : qi δ 4 * qi δ 6 = qi δ 3 + qi δ 5 + qi δ 7 + qi δ 9 := by
  obtain ⟨-, -, -, h3, h4, h5, h6, h7, -, h9, -⟩ := qi_vals δ
  rw [h3, h4, h5, h6, h7, h9]; ring

/-- **Kaon core.** `[3][4] = [2] + [4] + [6]`: `V₂ ⊗ V₃ = V₁ ⊕ V₃ ⊕ V₅`. -/
theorem kaon_core_cg (δ : R) : qi δ 3 * qi δ 4 = qi δ 2 + qi δ 4 + qi δ 6 := by
  obtain ⟨-, -, h2, h3, h4, -, h6, -⟩ := qi_vals δ
  rw [h2, h3, h4, h6]; ring

/-- **C1 normalisation.** `[2]³ = [4] + 2[2]`: `V₁^{⊗3} = V₃ ⊕ 2 V₁`. -/
theorem three_strand_qdim (δ : R) : qi δ 2 ^ 3 = qi δ 4 + 2 * qi δ 2 := by
  obtain ⟨-, -, h2, -, h4, -⟩ := qi_vals δ
  rw [h2, h4]; ring

/-! ## Colour weights of the colour-fidelity tower -/

/-- The finite generating-function identity behind `Σ w_k`:
`(1 − δt + t²) Σ_{k<N} [k+1] t^k = 1 − [N+1] t^N + [N] t^{N+1}`. -/
theorem colour_weight_gen (δ t : R) (N : ℕ) :
    (1 - δ * t + t ^ 2) * ∑ k ∈ Finset.range N, qi δ (k + 1) * t ^ k =
      1 - qi δ (N + 1) * t ^ N + qi δ N * t ^ (N + 1) := by
  induction N with
  | zero => simp [qi]
  | succ N ih =>
    rw [Finset.sum_range_succ, mul_add, ih, show N + 1 + 1 = N + 2 from rfl, qi_add_two]
    ring

end Ring

section Field

variable {K : Type*} [Field K]

/-- F12k S2, restated: the pivotal value `δ = q + q⁻¹` gives the quantum dimension. -/
theorem qdim_bridge (q : K) (hq : q ≠ 0) (hd : q - q⁻¹ ≠ 0) :
    ∀ n, qi (q + q⁻¹) n = (q ^ n - (q ^ n)⁻¹) / (q - q⁻¹) := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => simp [qi]
    | 1, _ => simp [qi, div_self hd]
    | m + 2, ih =>
      rw [qi_add_two, ih (m + 1) (by omega), ih m (by omega)]
      field_simp
      ring

/-- **Colour weight = Markov state of `P_k`.** `w_k = [k+1]/[2]^k = qdim V_k / qdim(V₁)^k`. -/
theorem colour_weight_is_qdim_ratio (q : K) (hq : q ≠ 0) (hd : q - q⁻¹ ≠ 0) (k : ℕ) :
    qi (q + q⁻¹) (k + 1) / qi (q + q⁻¹) 2 ^ k =
      ((q ^ (k + 1) - (q ^ (k + 1))⁻¹) / (q - q⁻¹)) / (q + q⁻¹) ^ k := by
  rw [qdim_bridge q hq hd (k + 1), (qi_vals (q + q⁻¹)).2.2.1]

/-- **Level independence.** The normalised Markov value of `P_k ⊗ 1` (one more strand) equals that
of `P_k`: `qdim(V_k) δ / δ^{k+1} = qdim(V_k)/δ^k`. -/
theorem markov_level_independent (δ x : K) (hδ : δ ≠ 0) (k : ℕ) :
    x * δ / δ ^ (k + 1) = x / δ ^ k := by
  rw [pow_succ]; field_simp

/-- **Realisation level matters for an isotypic copy.** A minimal idempotent of the `V_k` block in
`TL_{k+2j}` has normalised Markov value `qdim V_k / δ^{k+2j}`, i.e. `w_k / δ^{2j}`. So `w_k` is the
Markov state evaluated at the first appearance `j = 0` (the ruled one-row choice). -/
theorem markov_isotypic_level (δ x : K) (hδ : δ ≠ 0) (k j : ℕ) :
    x / δ ^ (k + 2 * j) = (x / δ ^ k) / (δ ^ 2) ^ j := by
  rw [pow_add, pow_mul]; field_simp

/-- **Finite partial sum of the colour weights.**
`Σ_{k<N} [k+1]/δ^k = δ² (1 − [N+1]/δ^N + [N]/δ^{N+1})`. -/
theorem colour_weight_partial_sum (δ : K) (hδ : δ ≠ 0) (N : ℕ) :
    ∑ k ∈ Finset.range N, qi δ (k + 1) / δ ^ k =
      δ ^ 2 * (1 - qi δ (N + 1) / δ ^ N + qi δ N / δ ^ (N + 1)) := by
  have g := colour_weight_gen δ δ⁻¹ N
  have e : (1 : K) - δ * δ⁻¹ + δ⁻¹ ^ 2 = (δ ^ 2)⁻¹ := by field_simp; ring
  rw [e] at g
  have s : ∑ k ∈ Finset.range N, qi δ (k + 1) / δ ^ k =
      ∑ k ∈ Finset.range N, qi δ (k + 1) * δ⁻¹ ^ k := by
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [inv_pow, div_eq_mul_inv]
  have h2 : (δ ^ 2 : K) ≠ 0 := pow_ne_zero 2 hδ
  rw [s, ← mul_inv_cancel_left₀ h2 (∑ k ∈ Finset.range N, qi δ (k + 1) * δ⁻¹ ^ k), g]
  simp only [div_eq_mul_inv, inv_pow]

/-- **Proton factor.** `[3]_q!/q³ = P_{S₃}(q⁻²)`, `P_{S₃}(x) = 1 + 2x + 2x² + x³`. -/
theorem bor_factor_poincare (q : K) (hq : q ≠ 0) :
    qi (q + q⁻¹) 1 * qi (q + q⁻¹) 2 * qi (q + q⁻¹) 3 / q ^ 3 =
      1 + 2 * q⁻¹ ^ 2 + 2 * (q⁻¹ ^ 2) ^ 2 + (q⁻¹ ^ 2) ^ 3 := by
  obtain ⟨-, h1, h2, h3, -⟩ := qi_vals (q + q⁻¹)
  rw [h1, h2, h3]
  field_simp
  ring

end Field

/-! ## The v_weak `[2]/2`: two states on `V₁` -/

/-- `[2]/2 = qdim V₁ / dim V₁`: the pivotal state over the classical state on `V₁`. -/
theorem ew_half_is_state_ratio (q : ℝ) :
    (q + q⁻¹) / 2 = qi (q + q⁻¹) 2 / qi (2 : ℝ) 2 := by
  rw [(qi_vals (q + q⁻¹)).2.2.1, classical_dim]; norm_num

/-- The classical normalisation `[2]/2` is not the Markov normalisation `[2]/[2] = 1` off `q = 1`. -/
theorem ew_half_ne_markov (q : ℝ) (hq : 0 < q) (h1 : q ≠ 1) : (q + q⁻¹) / 2 ≠ 1 := by
  intro h
  have hq0 : q ≠ 0 := hq.ne'
  have : (q - 1) ^ 2 = 0 := by
    field_simp at h
    nlinarith [h]
  exact h1 (by nlinarith [pow_eq_zero_iff (n := 2) (two_ne_zero) |>.mp this])

/-! ## Charge: the additive state on `B₃` is forced up to scale -/

/-- The braid relation `σ₁σ₂σ₁ = σ₂σ₁σ₂` as a relator in the free group on two letters. -/
def braidRel : FreeGroup (Fin 2) :=
  FreeGroup.of 0 * FreeGroup.of 1 * FreeGroup.of 0 *
    (FreeGroup.of 1 * FreeGroup.of 0 * FreeGroup.of 1)⁻¹

/-- `B₃ = ⟨σ₁, σ₂ | σ₁σ₂σ₁ = σ₂σ₁σ₂⟩`. -/
abbrev B3 := PresentedGroup ({braidRel} : Set (FreeGroup (Fin 2)))

/-- The writhe `B₃ → ℤ`, `σᵢ ↦ 1`. -/
def writhe : B3 →* Multiplicative ℤ :=
  PresentedGroup.toGroup (f := fun _ => Multiplicative.ofAdd (1 : ℤ)) (by
    intro r hr
    rw [Set.mem_singleton_iff] at hr
    subst hr
    simp only [braidRel, map_mul, map_inv, FreeGroup.lift_apply_of]
    apply Multiplicative.toAdd.injective
    norm_num)

/-- Every character of a group presented with the braid relator takes the same value on both
generators (they are conjugate). -/
theorem character_generators_eq {S : Set (FreeGroup (Fin 2))}
    (hS : FreeGroup.of 0 * FreeGroup.of 1 * FreeGroup.of 0 *
      (FreeGroup.of 1 * FreeGroup.of 0 * FreeGroup.of 1)⁻¹ ∈ S)
    (f : PresentedGroup S →* Multiplicative ℤ) :
    f (PresentedGroup.of 0) = f (PresentedGroup.of 1) := by
  have h := congrArg (fun x => Multiplicative.toAdd (f x)) (PresentedGroup.one_of_mem hS)
  simp only [map_mul, map_inv, map_one, toAdd_mul, toAdd_inv, toAdd_one] at h
  have e0 : PresentedGroup.mk S (FreeGroup.of 0) = PresentedGroup.of 0 := rfl
  have e1 : PresentedGroup.mk S (FreeGroup.of 1) = PresentedGroup.of 1 := rfl
  rw [e0, e1] at h
  apply Multiplicative.toAdd.injective
  linarith

/-- On `B₃`: both generators have the same character value. -/
theorem braid_character_generators_eq (f : B3 →* Multiplicative ℤ) :
    f (PresentedGroup.of 0) = f (PresentedGroup.of 1) :=
  character_generators_eq (S := ({braidRel} : Set (FreeGroup (Fin 2)))) (Set.mem_singleton _) f

/-- **Charge state forced up to scale.** Every character `f : B₃ → ℤ` is `c · writhe`, with
`c = f(σ₁)`. -/
theorem braid_character_eq_writhe (f : B3 →* Multiplicative ℤ) (g : B3) :
    Multiplicative.toAdd (f g) =
      Multiplicative.toAdd (f (PresentedGroup.of 0)) * Multiplicative.toAdd (writhe g) := by
  set c := Multiplicative.toAdd (f (PresentedGroup.of 0))
  have hf : f = (zpowGroupHom c).comp writhe := by
    apply PresentedGroup.ext
    intro x
    simp only [MonoidHom.comp_apply, writhe, PresentedGroup.toGroup.of, zpowGroupHom_apply]
    have hx : f (PresentedGroup.of x) = f (PresentedGroup.of 0) := by
      fin_cases x
      · rfl
      · exact (braid_character_generators_eq f).symm
    rw [hx, ← ofAdd_zsmul, smul_eq_mul, mul_one]
    rfl
  rw [hf]
  simp only [MonoidHom.comp_apply, zpowGroupHom_apply, toAdd_zpow, smul_eq_mul]

end QOU.MTower.MassStatesDownstream
