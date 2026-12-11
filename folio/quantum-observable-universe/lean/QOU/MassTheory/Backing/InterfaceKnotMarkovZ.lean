import HeckeTemperleyLieb.BraidedBlockShiftTrace

/-!
# Backing for `prop:interface-knot-markov-z`

The canonical atomic braid is a chain of nucleon blocks joined by single interface
letters: `𝓑_K = b₀ ε₀ b₁ ε₁ ⋯ ε_{n-1} b_n`. Block `k` sits on the strand window
`3k, 3k+1, 3k+2` (generators `g_{3k}`, `g_{3k+1}`), and the interface letter `ε_k`
is an affine letter `a • 1 + b • g_{3k+2}` on the one generator that joins block `k`
to block `k+1`. A positive interface `g` is the letter `(0, 1)`; a negative interface
`g⁻¹ = g − h` is the letter `(−h, 1)`.

* `tr_atomProd` — on every braided tower, the Markov trace of the chain is
  `∏ₖ (aₖ + bₖ z) · ∏ₖ tr(bₖ)`. Each step is the Markov axiom for the interface
  letter, which is the top generator of the prefix, followed by the disjoint-block
  law (`disjointBlock_of_braided`, proved from the three Hecke relations) for the
  next block, which lives on fresh strands.
* `tr_atomProd_eq_vac` — the same, with `∏ₖ tr(bₖ)` replaced by the trace of the
  vacuum braid `b₀ b₁ ⋯ b_n` (`tr_blockProd`).
* `interface_knot_markov_z` — with positive interfaces `g` and negative interfaces
  `g⁻¹`, `tr(𝓑_K) = z^{p₊} (z − h)^{p₋} tr(𝓑_K^vac)`, the division-free form of the
  boxed ratio.

Base ring: generic `[CommRing R]`, generic `R`-algebra `A`; no ordering, no division.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/interface-knot-markov-z.md
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.InterfaceKnotMarkovZ

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.DisjointBlockTrace
  QOU.MathlibExt.HeckeSandwichReduces QOU.MathlibExt.BraidedBlockShiftTrace

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable (T : MarkovTrace R A)

/-- The interface letter `a • 1 + b • g_{3k+2}` joining block `k` to block `k + 1`. -/
def connector (k : ℕ) (c : R × R) : A := c.1 • (1 : A) + c.2 • T.g (3 * k + 2)

/-- The chain `b₀ ε₀ b₁ ε₁ ⋯ ε_{n-1} b_n`, multiplied left to right. -/
def atomProd (blk : ℕ → A) (eps : ℕ → R × R) : ℕ → A
  | 0 => blk 0
  | n + 1 => atomProd blk eps n * connector T n (eps n) * blk (n + 1)

theorem connector_mem_H (k : ℕ) (c : R × R) : connector T k c ∈ T.H (3 * k + 3) :=
  Subalgebra.add_mem _ (Subalgebra.smul_mem _ (Subalgebra.one_mem _) _)
    (Subalgebra.smul_mem _ (T.g_mem _) _)

theorem atomProd_mem_H (blk : ℕ → A) (eps : ℕ → R × R)
    (hlow : ∀ k, blk k ∈ T.H (3 * k + 2)) : ∀ n, atomProd T blk eps n ∈ T.H (3 * n + 2)
  | 0 => by simpa [atomProd] using hlow 0
  | n + 1 => by
      have h1 : atomProd T blk eps n ∈ T.H (3 * (n + 1) + 2) :=
        T.H_mono (by omega) (atomProd_mem_H blk eps hlow n)
      have h2 : connector T n (eps n) ∈ T.H (3 * (n + 1) + 2) :=
        T.H_mono (by omega) (connector_mem_H T n (eps n))
      exact Subalgebra.mul_mem _ (Subalgebra.mul_mem _ h1 h2) (hlow (n + 1))

/-- **One interface letter at the top of the prefix.** If `x ∈ H (3k + 2)`, then the
letter `a • 1 + b • g_{3k+2}` multiplies its trace by `a + b z` (Markov axiom). -/
theorem tr_mul_connector (k : ℕ) (c : R × R) {x : A} (hx : x ∈ T.H (3 * k + 2)) :
    T.tr (x * connector T k c) = (c.1 + c.2 * T.z) * T.tr x := by
  simp only [connector, mul_add, mul_smul_comm, mul_one, map_add, map_smul, smul_eq_mul,
    T.markov (3 * k + 2) x hx]
  ring

/-- The interface letter of a crossing of sign `s`: `g` for `s = true`, `g⁻¹ = g − h` for
`s = false`. -/
def signLetter (h : R) (s : Bool) : R × R := if s then (0, 1) else (-h, 1)

theorem connector_signLetter_false (h : R)
    (hq : ∀ m, T.g m * T.g m = h • T.g m + 1) (k : ℕ) :
    connector T k (signLetter h false) = T.ginv (3 * k + 2) := by
  rw [T.gen_inv_eq_of_quadratic (3 * k + 2) h (hq _)]
  simp only [connector, signLetter, Bool.false_eq_true, if_false, one_smul, neg_smul]
  abel

theorem connector_signLetter_true (h : R) (k : ℕ) :
    connector T k (signLetter h true) = T.g (3 * k + 2) := by
  simp [connector, signLetter]

/-- The chain word with positive interfaces `g_{3k+2}` and negative interfaces
`g_{3k+2}⁻¹` (`ginv`). -/
def atomWord (blk : ℕ → A) (sgn : ℕ → Bool) : ℕ → A
  | 0 => blk 0
  | n + 1 => atomWord blk sgn n
      * (if sgn n then T.g (3 * n + 2) else T.ginv (3 * n + 2)) * blk (n + 1)

/-- Under the Hecke quadratic, the `g`/`g⁻¹` chain is the affine-letter chain with letters
`(0, 1)` and `(−h, 1)`. -/
theorem atomWord_eq_atomProd (h : R) (hq : ∀ m, T.g m * T.g m = h • T.g m + 1)
    (blk : ℕ → A) (sgn : ℕ → Bool) :
    ∀ n, atomWord T blk sgn n = atomProd T blk (fun k => signLetter h (sgn k)) n
  | 0 => rfl
  | n + 1 => by
      rw [atomWord, atomProd, atomWord_eq_atomProd h hq blk sgn n]
      cases hs : sgn n
      · rw [connector_signLetter_false T h hq]; rfl
      · rw [connector_signLetter_true T h]; rfl

variable [BraidedTower T]

/-- **The trace of the chain factors** into the interface factors times the block
traces. -/
theorem tr_atomProd (blk : ℕ → A) (eps : ℕ → R × R)
    (hlow : ∀ k, blk k ∈ T.H (3 * k + 2)) (hhigh : ∀ k, blk k ∈ shifted T (3 * k)) :
    ∀ n, T.tr (atomProd T blk eps n)
      = (∏ k ∈ Finset.range n, ((eps k).1 + (eps k).2 * T.z))
        * ∏ k ∈ Finset.range (n + 1), T.tr (blk k)
  | 0 => by simp [atomProd]
  | n + 1 => by
      have hx := atomProd_mem_H T blk eps hlow n
      have hpre : atomProd T blk eps n * connector T n (eps n) ∈ T.H (3 * (n + 1)) := by
        have h2 := connector_mem_H T n (eps n)
        have h1 : atomProd T blk eps n ∈ T.H (3 * n + 3) := T.H_mono (by omega) hx
        simpa [show 3 * (n + 1) = 3 * n + 3 by ring] using Subalgebra.mul_mem _ h1 h2
      rw [atomProd, disjointBlock_of_braided T (3 * (n + 1)) _ hpre _ (hhigh (n + 1)),
        tr_mul_connector T n (eps n) hx, tr_atomProd blk eps hlow hhigh n,
        Finset.prod_range_succ (fun k => (eps k).1 + (eps k).2 * T.z) n,
        Finset.prod_range_succ (fun k => T.tr (blk k)) (n + 1)]
      ring

/-- **Against the vacuum braid.** The chain's trace is the product of the interface
factors times the trace of the vacuum braid `b₀ b₁ ⋯ b_n`. -/
theorem tr_atomProd_eq_vac (blk : ℕ → A) (eps : ℕ → R × R)
    (hlow : ∀ k, blk k ∈ T.H (3 * k + 2)) (hhigh : ∀ k, blk k ∈ shifted T (3 * k)) (n : ℕ) :
    T.tr (atomProd T blk eps n)
      = (∏ k ∈ Finset.range n, ((eps k).1 + (eps k).2 * T.z)) * T.tr (blockProd blk n) := by
  rw [tr_atomProd T blk eps hlow hhigh n, tr_blockProd T blk hlow hhigh n]

/-- **`prop:interface-knot-markov-z`.** Positive interfaces are `g_{3k+2}`, negative
ones `g_{3k+2}⁻¹`, with the Hecke quadratic `g² = h g + 1`. Then
`tr(𝓑_K) = z^{p₊} · (z − h)^{p₋} · tr(𝓑_K^vac)`, where `p₊`, `p₋` count the positive
and negative interfaces. -/
theorem interface_knot_markov_z (h : R) (hq : ∀ m, T.g m * T.g m = h • T.g m + 1)
    (blk : ℕ → A) (sgn : ℕ → Bool)
    (hlow : ∀ k, blk k ∈ T.H (3 * k + 2)) (hhigh : ∀ k, blk k ∈ shifted T (3 * k)) (n : ℕ) :
    T.tr (atomWord T blk sgn n)
      = T.z ^ ((Finset.range n).filter (fun k => sgn k = true)).card
        * (T.z - h) ^ ((Finset.range n).filter (fun k => ¬ sgn k = true)).card
        * T.tr (blockProd blk n) := by
  rw [atomWord_eq_atomProd T h hq blk sgn n, tr_atomProd_eq_vac T blk _ hlow hhigh n]
  congr 1
  have e : ∀ k, ((signLetter h (sgn k)).1 + (signLetter h (sgn k)).2 * T.z)
      = if sgn k = true then T.z else T.z - h := fun k => by
    cases sgn k <;> simp [signLetter]; ring
  simp_rw [e]
  rw [Finset.prod_ite, Finset.prod_const, Finset.prod_const]

end QOU.MassTheory.Backing.InterfaceKnotMarkovZ
