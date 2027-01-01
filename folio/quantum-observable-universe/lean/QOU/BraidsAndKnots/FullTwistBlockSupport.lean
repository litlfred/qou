import QOU.BraidsAndKnots.SeminormalFullTwist

/-!
# Which elements does the full twist fix?

`SeminormalFullTwist.fullTwist_hoefsmitData` shows that the full twist `Δ_n²` acts on the
seminormal module of every shape `μ ⊢ n` by the scalar `q^{2κ_μ}`, where `κ_μ` is the total
content. This file draws the consequence for `conj:categorical-neutrality-saturated-shells`.

* `fixed_iff_support` — on a product of blocks, each acted on by a scalar `c_μ`, an element
  `Φ` satisfies `zΦ = Φ` exactly when every component `Φ_μ` is killed by `c_μ − 1`. When
  `c_μ − 1` cancels (`IsLeftRegular`), that means `Φ_μ = 0` for every block with `c_μ ≠ 1`.
* `fullTwist_fixed_iff` — for the seminormal blocks with Hoefsmit's scalars (which need
  `q^{2k} − 1` invertible for `k ≠ 0`, as over `ℚ(q)`), `Δ_n² Φ = Φ` exactly when `Φ`
  vanishes on every block with `κ_μ ≠ 0`.
* `twoStrand_fixed_eq_zero` — on two strands, in any ring with `σ² = hσ + 1` in which
  multiplication by `h` cancels, the only element fixed by the full twist `σ²` is `0`.
  Both shapes of size two have `κ = ±1`, so there is no block to support `Φ₂`.

No field and no numerical value of `q` is used; the only inverses are the units
`q^{2k} − 1` that Hoefsmit's scalars already require.

-- Ref: [mathas1999] A. Mathas, Iwahori–Hecke Algebras and Schur Algebras of the Symmetric
--      Group, Ch. 3, Cor. 3.29
-- Ref: [leitner2026] conj:categorical-neutrality-saturated-shells
-/

set_option autoImplicit false

namespace QOU.BraidKnot.FullTwistBlockSupport

open QOU.BraidKnot.SeminormalGeneral QOU.SchurWeyl.BraidMonoidTwist

variable {R : Type*} [CommRing R]

/-! ## A central scalar on a product of blocks -/

section Blocks

variable {ι : Type*} {X : ι → Type*}

/-- **A scalar fixes exactly the elements killed by `c − 1`, block by block.** -/
theorem fixed_iff_support (c : ι → R) (Φ : ∀ i, X i → R) :
    (fun i => c i • Φ i) = Φ ↔ ∀ i x, (c i - 1) * Φ i x = 0 := by
  constructor
  · intro h i x
    have := congrFun (congrFun h i) x
    simp only [Pi.smul_apply, smul_eq_mul] at this
    rw [sub_mul, one_mul, this, sub_self]
  · intro h
    funext i x
    have := h i x
    simp only [Pi.smul_apply, smul_eq_mul]
    rw [sub_mul, one_mul, sub_eq_zero] at this
    exact this

/-- With cancellation: `Φ` is fixed exactly when it vanishes on the blocks with `c ≠ 1`. -/
theorem fixed_iff_vanish (c : ι → R) (hreg : ∀ i, c i ≠ 1 → IsLeftRegular (c i - 1))
    (Φ : ∀ i, X i → R) :
    (fun i => c i • Φ i) = Φ ↔ ∀ i, c i ≠ 1 → Φ i = 0 := by
  rw [fixed_iff_support]
  constructor
  · intro h i hi
    funext x
    exact hreg i hi (show (c i - 1) * Φ i x = (c i - 1) * 0 by rw [h i x, mul_zero])
  · intro h i x
    by_cases hi : c i = 1
    · rw [hi, sub_self, zero_mul]
    · rw [h i hi, Pi.zero_apply, mul_zero]

end Blocks

/-! ## The full twist on the seminormal blocks -/

section Seminormal

variable {ι : Type*} (sh : ι → YoungDiagram) (n : ℕ)

/-- The full twist on the product of seminormal blocks `∏_i (SYT (sh i) n → R)`, block by
block, with Hoefsmit's scalars. -/
noncomputable def fullTwistBlocks (q : Rˣ) {d : ℤ → R}
    (hd : ∀ x : ℤ, x ≠ 0 → (qpow2 q x - 1) * d x = 1)
    (Φ : ∀ i, SYT (sh i) n → R) : ∀ i, SYT (sh i) n → R :=
  fun i => (halfTwist (sgen (sh i) n (hoefsmitData q hd)) n *
    halfTwist (sgen (sh i) n (hoefsmitData q hd)) n) (Φ i)

/-- **Block support of a full-twist-fixed element.** At a generic `q`, `Δ_n² Φ = Φ` exactly
when `Φ` vanishes on every block whose total content `κ` is non-zero. -/
theorem fullTwist_fixed_iff [Nontrivial R] (q : Rˣ) {d : ℤ → R}
    (hd : ∀ x : ℤ, x ≠ 0 → (qpow2 q x - 1) * d x = 1)
    (Φ : ∀ i, SYT (sh i) n → R) :
    fullTwistBlocks sh n q hd Φ = Φ ↔ ∀ i, kappa (sh i) ≠ 0 → Φ i = 0 := by
  -- Hoefsmit's scalars already make `q^{2k} − 1` a unit for `k ≠ 0`: it cancels and is not `0`.
  have hgen : ∀ k : ℤ, k ≠ 0 → IsLeftRegular (((q ^ (2 * k) : Rˣ) : R) - 1) := by
    intro k hk
    exact (IsUnit.of_mul_eq_one (a := _) _ (hd k hk)).isRegular.left
  have hne : ∀ k : ℤ, k ≠ 0 → ((q ^ (2 * k) : Rˣ) : R) ≠ 1 := by
    intro k hk h1
    have := hd k hk
    rw [qpow2, h1, sub_self, zero_mul] at this
    exact zero_ne_one this
  have hblk : fullTwistBlocks sh n q hd Φ
      = (fun i => ((q ^ (2 * kappa (sh i)) : Rˣ) : R) • Φ i) := by
    funext i
    simp only [fullTwistBlocks]
    rw [fullTwist_hoefsmitData]
  rw [hblk, fixed_iff_vanish (fun i => ((q ^ (2 * kappa (sh i)) : Rˣ) : R))]
  · constructor
    · intro h i hk
      exact h i (hne _ hk)
    · intro h i hc
      apply h i
      rintro hk
      apply hc
      simp [hk]
  · intro i hc
    apply hgen
    rintro hk
    apply hc
    simp [hk]

end Seminormal

/-! ## Two strands -/

section TwoStrands

variable {A : Type*} [Ring A] [Algebra R A]

/-- **On two strands the full twist fixes only `0`.** In a ring with `σ² = hσ + 1` in which
`h • x = 0` forces `x = 0`, the full twist `Δ₂² = σ²` fixes no non-zero element. -/
theorem twoStrand_fixed_eq_zero (h : R) (σ Φ : A) (hquad : σ * σ = h • σ + 1)
    (hcancel : ∀ x : A, h • x = 0 → x = 0) (hfix : σ * σ * Φ = Φ) : Φ = 0 := by
  have hinv : (σ - h • 1) * σ = 1 := by
    rw [sub_mul, smul_mul_assoc, one_mul, hquad]; abel
  have h1 : h • (σ * Φ) = 0 := by
    have : (σ * σ - 1) * Φ = 0 := by rw [sub_mul, one_mul, hfix, sub_self]
    rw [hquad, add_sub_cancel_right, smul_mul_assoc] at this
    exact this
  have h2 : σ * Φ = 0 := hcancel _ h1
  calc Φ = (σ - h • 1) * σ * Φ := by rw [hinv, one_mul]
    _ = 0 := by rw [mul_assoc, h2, mul_zero]

end TwoStrands

/-- **Complete package for `prop:full-twist-block-support`** (`qou-96s3`): unites the `n`-strand
seminormal block-support equivalence `Δ_n² Φ = Φ ↔ ∀ i, κ(sh i) ≠ 0 → Φ i = 0`
(`fullTwist_fixed_iff`, requiring `[Nontrivial R]` and Hoefsmit's denominators) with the
hypothesis-free two-strand vanishing theorem `σ² Φ₂ = Φ₂ → Φ₂ = 0` over any `[CommRing R]`
whenever `σ² = h σ + 1` and `h` cancels (`twoStrand_fixed_eq_zero`). -/
theorem fullTwist_block_support_complete :
    (∀ [Nontrivial R] {ι : Type*} (sh : ι → YoungDiagram) (n : ℕ) (q : Rˣ) {d : ℤ → R}
      (hd : ∀ x : ℤ, x ≠ 0 → (qpow2 q x - 1) * d x = 1) (Φ : ∀ i, SYT (sh i) n → R),
      fullTwistBlocks sh n q hd Φ = Φ ↔ ∀ i, kappa (sh i) ≠ 0 → Φ i = 0) ∧
    (∀ {A : Type*} [Ring A] [Algebra R A] (h : R) (σ Φ₂ : A),
      σ * σ = h • σ + 1 → (∀ x : A, h • x = 0 → x = 0) → σ * σ * Φ₂ = Φ₂ → Φ₂ = 0) :=
  ⟨fun [_] {_} sh n q {_} hd Φ => fullTwist_fixed_iff sh n q hd Φ,
    fun h σ Φ₂ hquad hcancel hfix => twoStrand_fixed_eq_zero h σ Φ₂ hquad hcancel hfix⟩

end QOU.BraidKnot.FullTwistBlockSupport
