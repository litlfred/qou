import QOU.MassTheory.ClassicalLogBindingCycleCount
import Mathlib.Tactic

/-!
# The four candidate words for the bond between two nucleons, formalised first

Owner, 2026-11-29: *"Explore all the options. See what we can derive formalize first"*.
Audit: `docs/audits/2026-11-29-bond-word-options-formalised.md`.

The four options for the bond word of the deuteron, whose free word is
`F = V(0)³ · V(3)³` on six strands (`V(s) = σ_s σ_{s+1}⁻¹`):

* **(A)** a rule "a nuclear bond must be non-trivial at `q = 1`", whose cheapest γγ word
  passing reading 3 at the proton pin is `B10 = V(1)V(2)²V(1)V(2)²` (tied with its reverse);
* **(B)** the ruled `V(2)³`;
* **(C)** the `T_z`-even interface letter `T = σ₂ − h/2 = (σ₂ + σ₂⁻¹)/2`;
* **(D)** the Temperley–Lieb cup–cap `e = q − σ₂`.

## What is proved (sorry-free)

1. **Two-strand trace, exactly** (§1, generic field). The convention-D trace of
   `a + bσ` is `tr₂ = ([3]·(a + bq) + (a − bq⁻¹)) / [2]²`. Then `tr₂(1) = 1`,
   `z_D = tr₂(σ) = q³/(q²+1)`, `tr₂(e) = 1/[2]`, `tr₂(T) = (q⁴+1)/(2q(q²+1))`,
   `tr₂(σ²) = 1 + h z_D`, and `tr₂(e) + tr₂(T) = [2]/2`.
2. **Algebra of the two letters** (§1). In any commutative ring where `σ` satisfies the Hecke
   relation, `e² = [2]·e` and `T² = ([2]/2)²`: `2T/[2]` is an involution (the `q`-transposition)
   and `e = [2]/2 − T`.
3. **Reduction `r₂ = tr₂(ℓ)`** (§2), from the one-strand law stated as a named hypothesis.
4. **The `q → 1` limits** (§3): all three interface letters have `r₂(1) = 1/2`, the classical
   trace of a transposition, so `L₂(1) = log 2`; over `ℝ`, `L₂(e) = log [2]_q` and
   `L₂(T) = log [2]_q − log (1 + h²/2)` exactly.
5. **Option A on structural grounds** (§4). With a classically trivial free word, the classical
   log binding is zero **iff** the bond permutation is the identity, and positive iff not;
   a non-trivial γγ bond (even permutation) has classical binding at least `2 E₀ log 2`.
   `V(2)³` is excluded by rule A; `B10` and its reverse merge **two** components, so
   `L₂(1) = 2 log 2`, not `log 2`.
6. **Reading-3 certificate for `T`** (§5). The level-4 `(2,2)` character has the closed form
   `−(h³/2)(2+h²)(3+h²)·t₁`, `t₁ = tr₃(V³) = 1 − x²(3+x)/(4+x)`, which is negative for every
   `1 < q` with `h² ≤ 1/4`, and positive for the mirror `q < 1`.
7. **`B10` reading 3 is a window, not an interval** (§6). The level-6 `(3,3)` character of the
   `B10` deuteron is `−1` at `q = 1`, negative at `q = 11/10`, positive at `q = 111/100`.
8. **The `B10` tie** (§6). The two tied words have different exact `r₂ ∈ ℚ(q)` (they differ at
   `q = 2`) and both equal `1/4` at `q = 1`.

## What stays a named hypothesis

* `OneStrandLaw` — `τ(a·b·σ) = z_D · τ(a·b)` for the six-strand trace, the content of
  `markovTrace_disjointProduct` plus the Markov property; both are proved in
  `mass-endomorphism/markov-trace-recursive-reducer.lean`, outside the `qou` Lake package.
* The identification of the closed forms in §5–§6 with the Hecke characters: they are exact
  `ℚ(q)` outputs of the seminormal-form script recorded in the audit note, entered here as
  definitions. The sign statements are theorems about those rational functions.

No number here is measured. The proton pin `q₀` does not occur: sign facts are proved at
rational points and on intervals of `q`.

## Base ring (§7c)

§1–§2 are over a generic `[Field F]` (or a commutative ring for §1's algebra). `Real.log` and
the order enter in §3–§6 only.
-/

namespace QOU.Nuclear.BondWordOptions

open Equiv Equiv.Perm QOU.MassTheory QOU.MassTheory.ClassicalLogBindingCycleCount

set_option maxRecDepth 20000

/-! ## 1. The two-strand convention-D trace -/

section TwoStrand

variable {F : Type*} [Field F]

/-- Convention-D trace of `a·1 + b·σ` on two strands: `y_(2) χ_(2) + y_(1,1) χ_(1,1)` with
`y_(2) = [3]/[2]²`, `y_(1,1) = 1/[2]²`, `χ_(2)(σ) = q`, `χ_(1,1)(σ) = −q⁻¹`. -/
def tr2 (q a b : F) : F :=
  ((q ^ 2 + 1 + q⁻¹ ^ 2) * (a + b * q) + (a - b * q⁻¹)) / (q + q⁻¹) ^ 2

variable {q : F}

theorem qtwo_ne (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) : q + q⁻¹ ≠ 0 := by
  intro h
  apply h2
  have : (q + q⁻¹) * q = q ^ 2 + 1 := by field_simp
  rw [← this, h, zero_mul]

theorem tr2_linear (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (a b : F) :
    tr2 q a b = a * tr2 q 1 0 + b * tr2 q 0 1 := by
  have := qtwo_ne hq h2
  unfold tr2; field_simp; ring

/-- `tr₂(1) = 1`. -/
theorem tr2_one (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) : tr2 q 1 0 = 1 := by
  have := qtwo_ne hq h2
  unfold tr2; field_simp; ring

/-- **`r₂(σ) = z_D = q³/(q²+1)`** (option B7, the bare crossing). -/
theorem tr2_sigma (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) : tr2 q 0 1 = q ^ 3 / (q ^ 2 + 1) := by
  have := qtwo_ne hq h2
  unfold tr2; field_simp; ring

/-- **`r₂(e) = 1/[2]_q`** for the cup–cap `e = q − σ` (option D). -/
theorem tr2_cupcap (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) : tr2 q q (-1) = 1 / (q + q⁻¹) := by
  have := qtwo_ne hq h2
  unfold tr2; field_simp; ring

/-- **`r₂(σ − h/2) = z_D − h/2 = (q⁴+1)/(2q(q²+1))`** (option C). -/
theorem tr2_Tz (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h2' : (2 : F) ≠ 0) :
    tr2 q (-(q - q⁻¹) / 2) 1 = (q ^ 4 + 1) / (2 * q * (q ^ 2 + 1)) ∧
    tr2 q (-(q - q⁻¹) / 2) 1 = tr2 q 0 1 - (q - q⁻¹) / 2 := by
  have := qtwo_ne hq h2
  constructor <;> (unfold tr2; field_simp; ring)

/-- `r₂(σ²) = 1 + h z_D` (option B5), from `σ² = hσ + 1`. -/
theorem tr2_sigma_sq (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    tr2 q 1 (q - q⁻¹) = 1 + (q - q⁻¹) * (q ^ 3 / (q ^ 2 + 1)) := by
  rw [tr2_linear hq h2, tr2_one hq h2, tr2_sigma hq h2]; ring

/-- **Options C and D are affinely tied**: `e + T = [2]/2`, so `r₂(e) + r₂(T) = [2]/2`. -/
theorem tr2_cupcap_add_Tz (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h2' : (2 : F) ≠ 0) :
    tr2 q q (-1) + tr2 q (-(q - q⁻¹) / 2) 1 = (q + q⁻¹) / 2 := by
  have := qtwo_ne hq h2
  unfold tr2; field_simp; ring

/-- Options C and D are mirror-invariant: unchanged under `q ↦ q⁻¹`. The crossing `σ` is not:
it goes to `σ⁻¹ = σ − h`. -/
theorem tr2_mirror (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h2' : (2 : F) ≠ 0) :
    tr2 q⁻¹ q⁻¹ (-1) = tr2 q q (-1) ∧
    tr2 q⁻¹ (-(q⁻¹ - q⁻¹⁻¹) / 2) 1 = tr2 q (-(q - q⁻¹) / 2) 1 ∧
    tr2 q⁻¹ 0 1 = tr2 q (-(q - q⁻¹)) 1 := by
  have hi : q⁻¹ ≠ 0 := inv_ne_zero hq
  have hi2 : q⁻¹ ^ 2 + 1 ≠ 0 := by
    intro h; apply h2
    have : q ^ 2 * (q⁻¹ ^ 2 + 1) = q ^ 2 + 1 := by
      rw [mul_add, ← mul_pow, mul_inv_cancel₀ hq]; ring
    rw [← this, h, mul_zero]
  have := qtwo_ne hq h2
  have h2c : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  refine ⟨?_, ?_, ?_⟩
  · rw [tr2_cupcap hi hi2, tr2_cupcap hq h2, inv_inv, add_comm]
  · rw [(tr2_Tz hi hi2 h2').1, (tr2_Tz hq h2 h2').1]; field_simp; ring
  · rw [tr2_linear hi hi2, tr2_one hi hi2, tr2_sigma hi hi2, tr2_linear hq h2, tr2_one hq h2,
      tr2_sigma hq h2]
    field_simp; ring

end TwoStrand

/-- **The algebra of options C and D.** If `σ` obeys the Hecke relation
`σ² = (Q − Q⁻¹)σ + 1` (written with `Q·Qi = 1`, `2·half = 1`), then the cup–cap `e = Q − σ`
is a quasi-idempotent with loop value `[2]` and `T = σ − h/2` squares to the scalar `([2]/2)²`:
`2T/[2]` is an involution, the `q`-transposition, and `e = [2]/2 − T`. -/
theorem cupcap_and_Tz_algebra {A : Type*} [CommRing A] (Q Qi half s : A)
    (hQ : Q * Qi = 1) (hhalf : 2 * half = 1) (hs : s ^ 2 = (Q - Qi) * s + 1) :
    (Q - s) ^ 2 = (Q + Qi) * (Q - s) ∧
    (s - (Q - Qi) * half) ^ 2 = ((Q + Qi) * half) ^ 2 ∧
    (Q - s) + (s - (Q - Qi) * half) = (Q + Qi) * half := by
  refine ⟨?_, ?_, ?_⟩
  · linear_combination hs - hQ
  · linear_combination hs - 4 * half ^ 2 * hQ - (2 * half + 1) * hhalf - (s * Q - s * Qi) * hhalf
  · linear_combination -Q * hhalf

/-! ## 2. The reduction `r₂ = tr₂(ℓ)` for an interface letter -/

/-- **Named hypothesis: the one-strand law.** For the deuteron free word `F = a·b` (the two
nucleon blocks) and the interface generator `σ₂`, `τ(a·b·σ₂) = z_D · τ(a·b)`. Its content is
`markovTrace_disjointProduct` (the two blocks share one strand with `a·σ₂`) and the Markov
property, both proved in `mass-endomorphism/markov-trace-recursive-reducer.lean`, outside this
Lake package. -/
def OneStrandLaw {F A : Type*} [Field F] [Ring A] [Algebra F A] (τ : A →ₗ[F] F)
    (a b σ : A) (z : F) : Prop :=
  τ (a * b * σ) = z * τ (a * b)

/-- **`r₂ = tr₂(ℓ)` for every nucleon block.** Under the one-strand law, the deuteron ratio of
an interface letter `ℓ = α + β σ₂` is the two-strand trace of `ℓ`, whatever the blocks are. -/
theorem ratio_eq_tr2 {F A : Type*} [Field F] [Ring A] [Algebra F A] (τ : A →ₗ[F] F)
    (a b σ : A) {q : F} (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0)
    (hlaw : OneStrandLaw τ a b σ (tr2 q 0 1)) (hF : τ (a * b) ≠ 0) (α β : F) :
    τ (a * b * (algebraMap F A α + β • σ)) / τ (a * b) = tr2 q α β := by
  unfold OneStrandLaw at hlaw
  have hc : a * b * algebraMap F A α = α • (a * b) := by
    rw [← Algebra.commutes, Algebra.smul_def]
  rw [mul_add, hc, Algebra.mul_smul_comm, map_add, map_smul, map_smul, hlaw, smul_eq_mul,
    smul_eq_mul, tr2_linear hq h2 α β, tr2_one hq h2]
  field_simp

/-! ## 3. The `q → 1` limits and the exact log drops -/

/-- At `q = 1` each interface letter (σ, T, e) has `r₂ = 1/2`. -/
theorem tr2_at_one :
    tr2 (1 : ℚ) 0 1 = 1 / 2 ∧ tr2 (1 : ℚ) (-(1 - 1⁻¹) / 2) 1 = 1 / 2 ∧
    tr2 (1 : ℚ) 1 (-1) = 1 / 2 := by
  unfold tr2; norm_num

/-- …which is the classical (Schur–Weyl) trace of a transposition on two strands. -/
theorem classicalTrace_transposition :
    classicalTrace (swap (0 : Fin 2) 1) = 1 / 2 := by
  unfold classicalTrace
  have : orbitCount (swap (0 : Fin 2) 1) = 1 := by decide
  rw [this]; norm_num

/-- …so each letter's classical log drop is `log 2 = log 2 · (Cayley length 1)`. -/
theorem interface_letter_classical_drop :
    classicalLogBinding 1 1 (swap (0 : Fin 2) 1) = Real.log 2 := by
  rw [classicalLogBinding_of_trivial_free, orbitDefect_swap (by decide)]
  simp

/-- **Option D exactly: `L₂(e) = log [2]_q`** for real `q > 0`. -/
theorem logDrop_cupcap {q : ℝ} (hq : 0 < q) :
    -Real.log (tr2 q q (-1)) = Real.log (q + q⁻¹) := by
  rw [tr2_cupcap hq.ne' (by positivity), one_div, Real.log_inv, neg_neg]

/-- **Option C exactly: `L₂(T) = log [2]_q − log (1 + h²/2)`**, so `L₂(T) < L₂(e)` for
`q ≠ 1`, and both tend to `log 2`. -/
theorem logDrop_Tz {q : ℝ} (hq : 0 < q) :
    -Real.log (tr2 q (-(q - q⁻¹) / 2) 1) =
      Real.log (q + q⁻¹) - Real.log (1 + (q - q⁻¹) ^ 2 / 2) := by
  have h2 : (0 : ℝ) < q ^ 2 + 1 := by positivity
  have hqq : 0 < q + q⁻¹ := by positivity
  have hx : 0 < 1 + (q - q⁻¹) ^ 2 / 2 := by positivity
  have key : tr2 q (-(q - q⁻¹) / 2) 1 = (1 + (q - q⁻¹) ^ 2 / 2) / (q + q⁻¹) := by
    rw [(tr2_Tz hq.ne' h2.ne' two_ne_zero).1]; field_simp; ring
  rw [key, Real.log_div hx.ne' hqq.ne']; ring

/-! ## 4. Option A: a bond is classically non-trivial iff its permutation is -/

variable {α : Type*} [Fintype α] [DecidableEq α]

/-- The Cayley length vanishes exactly on the identity. -/
theorem orbitDefect_eq_zero_iff (π : Perm α) : orbitDefect π = 0 ↔ π = 1 := by
  constructor
  · intro h
    obtain ⟨l, hl, hp⟩ := exists_swapProd π
    rw [h, List.length_eq_zero_iff] at hl
    subst hl
    exact hp.symm
  · rintro rfl; exact orbitDefect_one

/-- **Option A, structural core (⇐ and ⇒).** With a classically trivial free word and
`E₀ ≠ 0`, the classical log binding of a bond vanishes iff its `q = 1` permutation is trivial. -/
theorem classicalBond_eq_zero_iff {E₀ : ℝ} (hE : E₀ ≠ 0) (π : Perm α) :
    classicalLogBinding E₀ 1 π = 0 ↔ π = 1 := by
  rw [classicalLogBinding_of_trivial_free, ← orbitDefect_eq_zero_iff]
  have hl : Real.log 2 ≠ 0 := (Real.log_pos (by norm_num)).ne'
  constructor
  · intro h
    rcases mul_eq_zero.mp h with h | h
    · exact absurd h (mul_ne_zero hE hl)
    · exact_mod_cast h
  · intro h; rw [h]; simp

/-- **Option A, positive form.** For `E₀ > 0`: `L(1) > 0 ⇔ π ≠ 1`, and then
`L(1) = E₀ log 2 · ℓ(π)` with `ℓ` the Cayley length. -/
theorem classicalBond_pos_iff {E₀ : ℝ} (hE : 0 < E₀) (π : Perm α) :
    0 < classicalLogBinding E₀ 1 π ↔ π ≠ 1 := by
  rw [classicalLogBinding_of_trivial_free]
  have hl : 0 < E₀ * Real.log 2 := mul_pos hE (Real.log_pos (by norm_num))
  constructor
  · intro h h1
    rw [h1, orbitDefect_one] at h; simp at h
  · intro h
    have h0 : orbitDefect π ≠ 0 := fun h0 => h ((orbitDefect_eq_zero_iff π).mp h0)
    have : (0 : ℝ) < orbitDefect π := by exact_mod_cast Nat.pos_of_ne_zero h0
    positivity

/-- **A non-trivial γγ bond merges at least two components.** An even bond permutation that is
not the identity has classical binding at least `2 E₀ log 2`. -/
theorem classicalBond_ge_two_of_even {E₀ : ℝ} (hE : 0 < E₀) (π : Perm α)
    (hsign : sign π = 1) (hne : π ≠ 1) :
    2 * (E₀ * Real.log 2) ≤ classicalLogBinding E₀ 1 π := by
  rw [classicalLogBinding_of_trivial_free]
  obtain ⟨k, hk⟩ := merges_even_of_sign_one π hsign
  have h0 : orbitDefect π ≠ 0 := fun h => hne ((orbitDefect_eq_zero_iff π).mp h)
  have hk1 : 1 ≤ k := by omega
  have : (2 : ℝ) ≤ orbitDefect π := by rw [hk]; push_cast; exact_mod_cast (by omega : 2 ≤ k + k)
  have hl : 0 ≤ E₀ * Real.log 2 := mul_nonneg hE.le (Real.log_nonneg (by norm_num))
  nlinarith

/-- **Rule A excludes the ruled bond `V(2)³`**: its deuteron permutation is the identity. -/
theorem optionA_excludes_V3 :
    (vertex 2 (by omega) : Perm (Fin 6)) ^ 3 * freeDeuteron = 1 :=
  (orbitDefect_eq_zero_iff _).mp selected_bond_merges_none

/-- The `q = 1` image of `B10 = V(1)V(2)²V(1)V(2)²` (left-to-right product). -/
def bondB10 : Perm (Fin 6) :=
  vertex 1 (by omega) * vertex 2 (by omega) ^ 2 * vertex 1 (by omega) * vertex 2 (by omega) ^ 2

/-- The `q = 1` image of the reversed word `V(2)²V(1)V(2)²V(1)`. -/
def bondB10rev : Perm (Fin 6) :=
  vertex 2 (by omega) ^ 2 * vertex 1 (by omega) * vertex 2 (by omega) ^ 2 * vertex 1 (by omega)

/-- **Both tied words merge two components** (each is a 3-cycle, not a transposition). -/
theorem bondB10_merges_two :
    orbitDefect (bondB10 * freeDeuteron) = 2 ∧ orbitDefect (bondB10rev * freeDeuteron) = 2 := by
  constructor <;> decide

/-- **So under rule A, `B10` and its reverse have `L₂(1) = 2 log 2`.** -/
theorem bondB10_classical_drop (E₀ : ℝ) :
    classicalLogBinding E₀ 1 (bondB10 * freeDeuteron) = 2 * (E₀ * Real.log 2) ∧
    classicalLogBinding E₀ 1 (bondB10rev * freeDeuteron) = 2 * (E₀ * Real.log 2) := by
  simp only [classicalLogBinding_of_trivial_free, bondB10_merges_two]
  constructor <;> (push_cast; ring)

/-- The interface crossing `σ₂` (and so `T` at `q = 1`) merges one component of the deuteron. -/
theorem interface_crossing_merges_one :
    orbitDefect (swap (2 : Fin 6) 3 * freeDeuteron) = 1 := by decide

/-! ## 5. Reading-3 certificate for option C -/

/-- `t₁ = tr₃(V³)` in the factored form the seminormal script returns. -/
noncomputable def t1Factored (q : ℝ) : ℝ :=
  -(q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1) /
    (q ^ 4 * (q ^ 2 + 1) ^ 2)

/-- The script's factored form is the closed form used in `DeuteronBondDrop`,
`t₁ = 1 − x²(3+x)/(4+x)`, `x = h²`. -/
theorem t1Factored_eq {q : ℝ} (hq : q ≠ 0) :
    t1Factored q = 1 - ((q - q⁻¹) ^ 2) ^ 2 * (3 + (q - q⁻¹) ^ 2) / (4 + (q - q⁻¹) ^ 2) := by
  have h4 : 4 + (q - q⁻¹) ^ 2 ≠ 0 := by positivity
  have h2 : q ^ 2 + 1 ≠ 0 := by positivity
  unfold t1Factored
  field_simp
  ring

/-- The level-4 `(2,2)` character `χ_(2,2)(E_{6→4}(F·T))` of the `T`-bonded deuteron, as the
exact `ℚ(q)` value of the seminormal script. -/
noncomputable def tzLevel4Block22 (q : ℝ) : ℝ :=
  (q - 1) ^ 3 * (q + 1) ^ 3 * (q ^ 4 + 1) * (q ^ 2 - q + 1) * (q ^ 2 + q + 1) *
      (q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1) /
    (2 * q ^ 11 * (q ^ 2 + 1) ^ 2)

/-- **Closed form**: `χ_(2,2) = −(h³/2)(2+h²)(3+h²)·t₁`. -/
theorem tzLevel4Block22_eq {q : ℝ} (hq : q ≠ 0) :
    tzLevel4Block22 q =
      -((q - q⁻¹) ^ 3 / 2) * (2 + (q - q⁻¹) ^ 2) * (3 + (q - q⁻¹) ^ 2) * t1Factored q := by
  have h2 : q ^ 2 + 1 ≠ 0 := by positivity
  unfold tzLevel4Block22 t1Factored
  field_simp
  ring

/-- `t₁ > 0` whenever `0 ≤ h² ≤ 1/4`. -/
theorem t1Factored_pos {q : ℝ} (hq : q ≠ 0) (hx : (q - q⁻¹) ^ 2 ≤ 1 / 4) : 0 < t1Factored q := by
  rw [t1Factored_eq hq]
  set x := (q - q⁻¹) ^ 2 with hxdef
  have hx0 : 0 ≤ x := sq_nonneg _
  have h4 : 0 < 4 + x := by linarith
  rw [sub_pos, div_lt_one h4]
  nlinarith

/-- **Option C fails reading 3 at level 4 for every `q > 1` with `h² ≤ 1/4`** (the interval
contains the proton pin; no pin value is used). -/
theorem tz_fails_reading3 {q : ℝ} (hq : 1 < q) (hx : (q - q⁻¹) ^ 2 ≤ 1 / 4) :
    tzLevel4Block22 q < 0 := by
  have hq0 : q ≠ 0 := by positivity
  rw [tzLevel4Block22_eq hq0]
  have hh : 0 < q - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  have ht := t1Factored_pos hq0 hx
  have h3 : 0 < (q - q⁻¹) ^ 3 / 2 := by positivity
  have : 0 < (q - q⁻¹) ^ 3 / 2 * (2 + (q - q⁻¹) ^ 2) * (3 + (q - q⁻¹) ^ 2) * t1Factored q := by
    have h5 : 0 < 2 + (q - q⁻¹) ^ 2 := by positivity
    have h6 : 0 < 3 + (q - q⁻¹) ^ 2 := by positivity
    exact mul_pos (mul_pos (mul_pos h3 h5) h6) ht
  linarith

/-- **…and passes that block for the mirror `0 < q < 1`**: the failure is odd in `h`, a
chirality effect of the nucleon blocks, although `r₂(T)` itself is mirror-invariant. -/
theorem tz_block22_pos_mirror {q : ℝ} (hq0 : 0 < q) (hq : q < 1)
    (hx : (q - q⁻¹) ^ 2 ≤ 1 / 4) : 0 < tzLevel4Block22 q := by
  rw [tzLevel4Block22_eq hq0.ne']
  have hh : q - q⁻¹ < 0 := by
    have : 1 < q⁻¹ := one_lt_inv₀ hq0 |>.mpr hq
    linarith
  have ht := t1Factored_pos hq0.ne' hx
  have h3 : (q - q⁻¹) ^ 3 < 0 := by
    have : (q - q⁻¹) ^ 3 = (q - q⁻¹) * (q - q⁻¹) ^ 2 := by ring
    rw [this]; exact mul_neg_of_neg_of_pos hh (pow_pos (neg_pos.mpr hh) 2 |>.trans_eq (by ring))
  have : 0 < (-(q - q⁻¹) ^ 3) / 2 * (2 + (q - q⁻¹) ^ 2) * (3 + (q - q⁻¹) ^ 2) *
      t1Factored q := by
    have h7 : 0 < -(q - q⁻¹) ^ 3 / 2 := by linarith
    have h5 : 0 < 2 + (q - q⁻¹) ^ 2 := by positivity
    have h6 : 0 < 3 + (q - q⁻¹) ^ 2 := by positivity
    exact mul_pos (mul_pos (mul_pos h7 h5) h6) ht
  linarith [show -((q - q⁻¹) ^ 3 / 2) = (-(q - q⁻¹) ^ 3) / 2 by ring]

/-! ## 6. Option A's word `B10`: a reading-3 window, and the tie -/

/-- The level-6 `(3,3)` character of the `B10` deuteron, `χ_(3,3)(F·B10)`, as the exact `ℚ(q)`
value of the seminormal script. -/
noncomputable def b10Block33 (q : ℝ) : ℝ :=
  (2 * q ^ 14 - 6 * q ^ 12 + 12 * q ^ 10 - 16 * q ^ 8 + 15 * q ^ 6 - 12 * q ^ 4 + 6 * q ^ 2 - 2) /
    q ^ 6

/-- **`B10` passes reading 3 in a window only.** The `(3,3)` character is `−1` at `q = 1`,
still negative at `q = 11/10`, and positive at `q = 111/100`; so `B10`'s reading-3 status is
not uniform on `1 < q ≤ 23/20`, unlike `V³` (`GammaGammaH6Interface.interface_frobenius_table`). -/
theorem b10Block33_window :
    b10Block33 1 = -1 ∧ b10Block33 (11 / 10) < 0 ∧ 0 < b10Block33 (111 / 100) := by
  unfold b10Block33; norm_num

/-- Exact deuteron ratio `r₂(B10)` from the script. -/
noncomputable def r2B10 (q : ℝ) : ℝ :=
  q ^ 4 * (q ^ 22 - 3 * q ^ 20 + 9 * q ^ 18 - 13 * q ^ 16 + 21 * q ^ 14 - 19 * q ^ 12 +
      22 * q ^ 10 - 17 * q ^ 8 + 13 * q ^ 6 - 7 * q ^ 4 + 2 * q ^ 2 - 1) /
    ((q ^ 2 + 1) * (q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1) ^ 2)

/-- Exact deuteron ratio `r₂` of the reversed word, from the script. -/
noncomputable def r2B10rev (q : ℝ) : ℝ :=
  (q ^ 36 - 8 * q ^ 34 + 29 * q ^ 32 - 70 * q ^ 30 + 128 * q ^ 28 - 187 * q ^ 26 +
      235 * q ^ 24 - 245 * q ^ 22 + 224 * q ^ 20 - 162 * q ^ 18 + 86 * q ^ 16 - 11 * q ^ 14 -
      41 * q ^ 12 + 63 * q ^ 10 - 60 * q ^ 8 + 41 * q ^ 6 - 21 * q ^ 4 + 7 * q ^ 2 - 1) /
    (q ^ 4 * (q ^ 2 + 1) *
      (q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1) ^ 2)

/-- **The tie.** Both closed forms equal `1/4` at `q = 1` — the classical value
`2^{c}/2^6` for a 3-cycle, matching `bondB10_merges_two` computed independently on
permutations — and they are different rational functions (they differ at `q = 2`). -/
theorem b10_tie :
    r2B10 1 = 1 / 4 ∧ r2B10rev 1 = 1 / 4 ∧ r2B10 2 ≠ r2B10rev 2 := by
  unfold r2B10 r2B10rev; norm_num

/-- …and the classical trace of the `B10` deuteron permutation is `1/4`. -/
theorem classicalTrace_bondB10 :
    classicalTrace (bondB10 * freeDeuteron) = 1 / 4 ∧
    classicalTrace (bondB10rev * freeDeuteron) = 1 / 4 := by
  unfold classicalTrace
  have h1 : orbitCount (bondB10 * freeDeuteron) = 4 := by decide
  have h2 : orbitCount (bondB10rev * freeDeuteron) = 4 := by decide
  rw [h1, h2]; norm_num

end QOU.Nuclear.BondWordOptions
