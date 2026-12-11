/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Nuclear.NucleonSpectralVariety
import QOU.Confinement.PhotonPairPolygon

/-!
# Content-Block Formalisation: `prop:nucleon-block-spectral-coordinates`

The five items of the proposition, over any commutative ring:

1. `trace_pow_eq_chebP`: `tr(B^k) = P_k(tr B, det B)` for every `2 × 2` matrix `B`;
2. `p3_word`: on the trivial type `p₃` (`σᵢ ↦ q`) a braid word acts by `q^{writhe}`;
   `p21_word_det`: on the two-dimensional type `p₂₁` (the matrices `s0`, `s1` of
   `PhotonPairPolygon`, whose letters have determinant `q · (−q⁻¹) = −1`, `p21Letter_det`) a word
   of length `ℓ` has determinant `(−1)^ℓ`;
3. `nucleonBlockTrace` is the block trace `T_J(k) = Σ_S M(J, |S|) ∏_{a∈S} tr(B_a^k) ∏_{a∉S} u_a^k`
   with the coupling counts `M`; it depends on the blocks only through `(tr B_a, det B_a)`;
4. `blockTrace_perm`: it is invariant under relabelling the nucleons;
5. `nucleonBlockTrace_jet_relation`: `Σ_J T_J(k) χ_J^{(i)}(0) = 0` for `i < A`, through
   `nucleonBlockTrace_eq_sum` (`T_J = Σ_r M(J, r) E_r`), `trace_jet_relation` and `coup_eq_M`;
   `linear_relation_A2` is the `A = 2` case.

Not formalised: that `T_J(k)` is the trace of `x^k` on the two-row Specht module `S^λ`
(the Gelfand–Tsetlin splitting along `H₃ ⊂ H₆ ⊂ ⋯` and the Schur–Weyl identification of `p₃`,
`p₂₁` with spins `3/2`, `1/2`); the proof block states it as a cited remark.
-/

set_option autoImplicit false

namespace QOU.Confinement

open QOU.Nuclear.NucleonSpectralVariety Matrix

/-! ### Item 2: the blocks of a braid word -/

/-- Letters acting by `q^{ε_i}` multiply to `q^{Σ ε_i}`. -/
theorem prod_zpow_eq_zpow_sum {G : Type*} [CommGroup G] (q : G) (l : List ℤ) :
    (l.map (q ^ ·)).prod = q ^ l.sum := by
  induction l with
  | nil => simp
  | cons e l ih => simp [List.prod_cons, List.sum_cons, ih, zpow_add]

/-- A braid word in `H₃`: letters `(i, positive?)`, `i ∈ {0, 1}`. -/
abbrev Word3 := List (Fin 2 × Bool)

/-- The writhe of a braid word: `+1` per positive letter, `−1` per negative one. -/
def writhe (w : Word3) : ℤ := (w.map fun x => if x.2 then (1 : ℤ) else -1).sum

/-- The trivial type `p₃`: `σᵢ ↦ q`, `σᵢ⁻¹ ↦ q⁻¹`. -/
def p3Letter {R : Type*} [CommRing R] (q : Rˣ) (x : Fin 2 × Bool) : Rˣ :=
  if x.2 then q else q⁻¹

/-- On the trivial type a braid word acts by `q^{writhe}`. -/
theorem p3_word (R : Type*) [CommRing R] (q : Rˣ) (w : Word3) :
    (w.map (p3Letter q)).prod = q ^ writhe w := by
  induction w with
  | nil => simp [writhe]
  | cons x w ih =>
    obtain ⟨i, b⟩ := x
    cases b <;> simp [p3Letter, writhe, List.prod_cons, ih, zpow_add, zpow_neg, zpow_one]

open PhotonPairPolygon in
/-- The two-dimensional type `p₂₁` (the matrices `s0`, `s1` of `PhotonPairPolygon`, with
`σᵢ⁻¹ = σᵢ − h`). -/
noncomputable def p21Letter {R : Type*} [CommRing R] (q : R) : Fin 2 × Bool → Matrix (Fin 2) (Fin 2) R
  | (0, true) => s0 q
  | (1, true) => s1 q
  | (0, false) => s0 q - hq q • 1
  | (1, false) => s1inv q

open PhotonPairPolygon in
/-- Each negative letter of `p₂₁` is the inverse of the positive one. -/
theorem p21Letter_inv {R : Type*} [CommRing R] {q : R} (hq0 : IsUnit q) (i : Fin 2) :
    p21Letter q (i, true) * p21Letter q (i, false) = 1 := by
  fin_cases i
  · show s0 q * (s0 q - hq q • 1) = 1
    rw [mul_sub, s0_quad hq0, mul_smul_comm, mul_one]; abel
  · exact s1_mul_s1inv hq0

open PhotonPairPolygon in
/-- Each letter of `p₂₁` has eigenvalues `q`, `−q⁻¹` and so determinant `−1`. -/
theorem p21Letter_det {R : Type*} [CommRing R] {q : R} (hq0 : IsUnit q) (x : Fin 2 × Bool) :
    (p21Letter q x).det = -1 := by
  have e := Ring.mul_inverse_cancel _ hq0
  obtain ⟨i, b⟩ := x
  fin_cases i <;> cases b <;>
    simp [p21Letter, s0, s1, s1inv_eq, hq, QStep.stepTwo,
      Matrix.det_fin_two] <;>
    first | linear_combination e | linear_combination -e

/-- On the two-dimensional type a braid word of length `ℓ` has determinant `(−1)^ℓ`. -/
theorem p21_word_det {R : Type*} [CommRing R] {q : R} (hq0 : IsUnit q) (w : Word3) :
    (w.map (p21Letter q)).prod.det = (-1) ^ w.length := by
  rw [det_list_prod_of_det_eq_neg_one _ (by
    intro S hS; obtain ⟨x, -, rfl⟩ := List.mem_map.mp hS; exact p21Letter_det hq0 x),
    List.length_map]

/-! ### Items 3 and 5: the block trace with the coupling counts `M(j, r)` -/

/-- The block trace `T_J(k) = Σ_S M(J, |S|) ∏_{a∈S} tr(B_a^k) ∏_{a∉S} u_a^k` with `J = 2j`. -/
noncomputable def nucleonBlockTrace {R : Type*} [CommRing R] {A : ℕ} (J : ℕ) (u : Fin A → R)
    (B : Fin A → Matrix (Fin 2) (Fin 2) R) (k : ℕ) : R :=
  blockTrace (fun r => (M A r J : R)) u B k

/-- The contribution of the patterns with `r` nucleons of type `p₂₁`. -/
noncomputable def patternSum {R : Type*} [CommRing R] {A : ℕ} (u : Fin A → R)
    (B : Fin A → Matrix (Fin 2) (Fin 2) R) (k r : ℕ) : R :=
  ∑ S ∈ (Finset.univ : Finset (Finset (Fin A))).filter (fun S => S.card = r),
    (∏ a ∈ S, (B a ^ k).trace) * ∏ a ∈ Sᶜ, u a ^ k

/-- The block trace is the combination `Σ_r M(J, r) E_r` of the pattern sums. -/
theorem nucleonBlockTrace_eq_sum {R : Type*} [CommRing R] {A : ℕ} (J : ℕ) (u : Fin A → R)
    (B : Fin A → Matrix (Fin 2) (Fin 2) R) (k : ℕ) :
    nucleonBlockTrace J u B k =
      ∑ r ∈ Finset.range (A + 1), (M A r J : R) * patternSum u B k r := by
  unfold nucleonBlockTrace blockTrace patternSum
  rw [← Finset.sum_fiberwise_of_maps_to (s := Finset.univ) (t := Finset.range (A + 1))
    (g := Finset.card) (fun S _ => by
      simpa [Finset.mem_range, Nat.lt_succ_iff] using (Finset.card_le_univ S).trans
        (le_of_eq (Fintype.card_fin A)))]
  refine Finset.sum_congr rfl fun r _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun S hS => ?_
  rw [(Finset.mem_filter.mp hS).2, mul_assoc]

/-- **Item 5 for the block traces.** For `i < A`, `Σ_J T_J(k) χ_J^{(i)}(0) = 0`. -/
theorem nucleonBlockTrace_jet_relation {R : Type*} [CommRing R] {A : ℕ} (u : Fin A → R)
    (B : Fin A → Matrix (Fin 2) (Fin 2) R) (k i : ℕ) (hi : i < A) :
    ∑ J ∈ Finset.range (3 * A + 1), nucleonBlockTrace J u B k * (jetWeight i J : R) = 0 := by
  simp only [nucleonBlockTrace_eq_sum]
  have h := trace_jet_relation (R := R) A (patternSum u B k) i hi
  simpa only [coup_eq_M] using h

/-- **`prop:nucleon-block-spectral-coordinates`.** -/
theorem nucleon_block_spectral_coordinates :
    -- (1)
    (∀ {R : Type*} [CommRing R] (B : Matrix (Fin 2) (Fin 2) R) (k : ℕ),
      (B ^ k).trace = chebP B.trace B.det k) ∧
    -- (2) a braid word acts by `q^{writhe}` on `p₃` and with determinant `(−1)^ℓ` on `p₂₁`
    (∀ {R : Type*} [CommRing R] (q : Rˣ) (w : Word3),
      (w.map (p3Letter q)).prod = q ^ writhe w ∧
      (w.map (p21Letter (q : R))).prod.det = (-1) ^ w.length) ∧
    -- (3) the block trace with coupling counts `M(J, r)` depends only on `(tr B_a, det B_a)`
    (∀ {R : Type*} [CommRing R] {A : ℕ} (J : ℕ) (u : Fin A → R)
       (B : Fin A → Matrix (Fin 2) (Fin 2) R) (k : ℕ),
      nucleonBlockTrace J u B k =
        ∑ S : Finset (Fin A), (M A S.card J : R) *
          (∏ a ∈ S, chebP (B a).trace (B a).det k) * ∏ a ∈ Sᶜ, u a ^ k) ∧
    -- (4)
    (∀ {R : Type*} [CommRing R] {A : ℕ} (J : ℕ) (u : Fin A → R)
       (B : Fin A → Matrix (Fin 2) (Fin 2) R) (σ : Equiv.Perm (Fin A)) (k : ℕ),
      nucleonBlockTrace J (u ∘ σ) (B ∘ σ) k = nucleonBlockTrace J u B k) ∧
    -- (5)
    (∀ {R : Type*} [CommRing R] {A : ℕ} (u : Fin A → R)
       (B : Fin A → Matrix (Fin 2) (Fin 2) R) (k i : ℕ), i < A →
      ∑ J ∈ Finset.range (3 * A + 1), nucleonBlockTrace J u B k * (jetWeight i J : R) = 0) ∧
    (∀ r ∈ Finset.range 3, -M 2 r 6 + M 2 r 4 - M 2 r 2 + M 2 r 0 = 0) :=
  ⟨fun B k => trace_pow_eq_chebP B k,
    fun {R} _ q w => ⟨p3_word R q w, p21_word_det q.isUnit w⟩,
    fun _ u B k => blockTrace_eq_chebP _ u B k,
    fun _ u B σ k => blockTrace_perm _ u B σ k,
    fun u B k i hi => nucleonBlockTrace_jet_relation u B k i hi,
    linear_relation_A2⟩

end QOU.Confinement
