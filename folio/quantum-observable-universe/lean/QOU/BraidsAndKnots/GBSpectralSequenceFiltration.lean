import Mathlib.Algebra.Algebra.Operations
import Mathlib.Algebra.BigOperators.Fin
import QOU.BraidsAndKnots.NonKoszulLengthFiltrationStabilization

/-!
# `QOU.BraidKnot.GBSpectralSequenceFiltration` — the length filtration of the Hochschild complex

LaTeX label: `prop:gb-spectral-sequence` (parts (1) and (3)).

Owner card 2026-12-11 ("Formalise part 1, cite Weibel"): *"Prove the filtration part in Lean
for any filtered algebra and cite Weibel §5.5 for existence and convergence; dependents stay
proved."*

This file proves, over every commutative ring `R` and every associative `R`-algebra `A`
(ring-first; no fractions, no matrices):

* `LengthFiltration.mul_le_of_generated` — an increasing family `L_a` of submodules that is
  generated in degree one (`L_a ≤ G ^ a` for a submodule `G`) and satisfies the one-step rule
  `G * L_b ≤ L_{b+1}` is multiplicative, `L_a * L_b ≤ L_{a+b}`. For the Hecke algebra
  `G = L_1 = span {1, T_s}`; the two inputs are the reduced-word factorisation
  `T_u = T_{s_1} ⋯ T_{s_a}` and the multiplication rule for `T_s T_w`.
* `LengthFiltration.extZ_mul` — extending such a filtration by `0` in negative degree keeps it
  multiplicative, so it is a `ℤ`-indexed filtered algebra.
* `LengthFiltration.hochschildDiff_mem` — for any `ℤ`-indexed multiplicative family `L`, the
  Hochschild coboundary preserves the cochain filtration
  `F^p C^k = {f : f(L_{a_1}, …, L_{a_k}) ⊆ L_{a_1 + ⋯ + a_k - p}}`.
  Cochains are taken as functions on `k`-tuples; `R`-multilinear cochains (equivalently linear
  maps on `A^{⊗k}`) are a special case, and for them the tuple condition is the tensor condition
  because `L_{a_1} ⊗ ⋯ ⊗ L_{a_k}` is spanned by elementary tensors.
* `InFiltration.add`, `.smul`, `.zero`, `.anti` — each `F^p C^k` is an `R`-submodule and
  `F^{p+1} ⊆ F^p` when `L` is increasing.

Part (3) (finite window `[-N, kN]` and page stabilisation `r > (k + 2) N`) is
`hochschild_coxeter_weight_bounds` and `coxeter_hochschild_diff_vanishes_above_k_plus_two_N`
in `QOU.BraidsAndKnots.NonKoszulLengthFiltrationStabilization`.

Not formalised here, and cited instead: `d ∘ d = 0` for the Hochschild complex
([weibel1994] §9.1), the spectral sequence of a filtered cochain complex
([weibel1994] Thm 5.4.1, §5.4) and its convergence for a bounded filtration ([weibel1994]
Classical Convergence Theorem 5.5.1). Lean-formalisation bean: see the content block.

The bundle `gb_spectral_sequence_filtration` is the block's `lean.ref`.
-/

namespace QOU.BraidKnot

universe u v

namespace LengthFiltration

variable {R : Type u} [CommRing R] {A : Type v} [Ring A] [Algebra R A]

/-! ## §1. Multiplicativity of a filtration generated in degree one -/

/-- **Multiplicativity from generation in degree one.** If every `L a` lies in `G ^ a` and
`G * L b ≤ L (b + 1)` for every `b`, then `L a * L b ≤ L (a + b)`. -/
theorem mul_le_of_generated (L : ℕ → Submodule R A) (G : Submodule R A)
    (hgen : ∀ a, L a ≤ G ^ a) (hstep : ∀ b, G * L b ≤ L (b + 1)) (a b : ℕ) :
    L a * L b ≤ L (a + b) := by
  have key : ∀ a b : ℕ, G ^ a * L b ≤ L (a + b) := by
    intro a
    induction a with
    | zero =>
      intro b
      rw [pow_zero, Submodule.one_mul, Nat.zero_add]
    | succ a ih =>
      intro b
      calc G ^ (a + 1) * L b = G ^ a * (G * L b) := by rw [pow_succ, mul_assoc]
        _ ≤ G ^ a * L (b + 1) := mul_le_mul_left' (hstep b) _
        _ ≤ L (a + (b + 1)) := ih (b + 1)
        _ = L (a + 1 + b) := by rw [Nat.add_comm b 1, Nat.add_assoc]
  exact (mul_le_mul_right' (hgen a) _).trans (key a b)

/-- Extension of an `ℕ`-indexed filtration by `⊥` in negative degree. -/
def extZ (L : ℕ → Submodule R A) (a : ℤ) : Submodule R A :=
  if 0 ≤ a then L a.toNat else ⊥

/-- The extension by `⊥` of a multiplicative `ℕ`-filtration is multiplicative over `ℤ`. -/
theorem extZ_mul (L : ℕ → Submodule R A) (hmul : ∀ a b, L a * L b ≤ L (a + b)) (a b : ℤ) :
    extZ L a * extZ L b ≤ extZ L (a + b) := by
  unfold extZ
  by_cases ha : 0 ≤ a
  · by_cases hb : 0 ≤ b
    · rw [if_pos ha, if_pos hb, if_pos (add_nonneg ha hb), Int.toNat_add ha hb]
      exact hmul _ _
    · rw [if_neg hb, Submodule.mul_bot]
      exact bot_le
  · rw [if_neg ha, Submodule.bot_mul]
    exact bot_le

/-! ## §2. The Hochschild coboundary preserves the cochain filtration -/

/-- The `i`-th inner face of a `(k + 1)`-tuple: combine entries `i` and `i + 1` with `op`,
giving `(x₀, …, x_{i-1}, op x_i x_{i+1}, x_{i+2}, …, x_k)`. -/
def faceWith {α : Type*} {k : ℕ} (op : α → α → α) (i : Fin k) (x : Fin (k + 1) → α) :
    Fin k → α :=
  Fin.removeNth i.succ (Function.update x i.castSucc (op (x i.castSucc) (x i.succ)))

/-- The Hochschild coboundary of `A` with coefficients in `A`, on `k`-cochains viewed as
functions of `k`-tuples:
`(d f)(x₀, …, x_k) = x₀ f(x₁, …, x_k) + Σ_{i<k} (-1)^{i+1} f(…, x_i x_{i+1}, …)
  + (-1)^{k+1} f(x₀, …, x_{k-1}) x_k`. -/
def hochschildDiff {k : ℕ} (f : (Fin k → A) → A) : (Fin (k + 1) → A) → A := fun x =>
  x 0 * f (Fin.tail x)
    + ∑ i : Fin k, ((-1 : ℤ) ^ (i.val + 1)) • f (faceWith (· * ·) i x)
    + ((-1 : ℤ) ^ (k + 1)) • (f (Fin.init x) * x (Fin.last k))

/-- `f ∈ F^p C^k`: whenever `x_j ∈ L (a j)` for all `j`, `f x ∈ L (Σ a - p)`. -/
def InFiltration (L : ℤ → Submodule R A) (p : ℤ) {k : ℕ} (f : (Fin k → A) → A) : Prop :=
  ∀ (a : Fin k → ℤ) (x : Fin k → A), (∀ j, x j ∈ L (a j)) → f x ∈ L ((∑ j, a j) - p)

/-- The index tuple of a face has the same total weight. -/
theorem sum_faceWith_add {k : ℕ} (i : Fin k) (a : Fin (k + 1) → ℤ) :
    (∑ j, faceWith (· + ·) i a j) = ∑ j, a j := by
  set g := Function.update a i.castSucc (a i.castSucc + a i.succ) with hg
  have hne : i.succ ≠ i.castSucc := (Fin.castSucc_lt_succ i).ne'
  have h1 : (∑ j, g j) = g i.succ + ∑ j : Fin k, g (i.succ.succAbove j) :=
    Fin.sum_univ_succAbove g i.succ
  have h2 : g i.succ = a i.succ := by rw [hg, Function.update_of_ne hne]
  have h3 : (∑ j, g j) = (a i.castSucc + a i.succ) + ∑ j ∈ Finset.univ \ {i.castSucc}, a j :=
    Finset.sum_update_of_mem (Finset.mem_univ _) _ _
  have h4 : (∑ j, a j) = a i.castSucc + ∑ j ∈ Finset.univ \ {i.castSucc}, a j :=
    Finset.sum_eq_add_sum_diff_singleton (Finset.mem_univ _) _
  have h5 : (∑ j, faceWith (· + ·) i a j) = ∑ j : Fin k, g (i.succ.succAbove j) := rfl
  rw [h5]
  linarith

/-- Entry-wise filtration membership passes to a face. -/
theorem faceWith_mem (L : ℤ → Submodule R A) (hmul : ∀ a b, L a * L b ≤ L (a + b))
    {k : ℕ} (i : Fin k) (a : Fin (k + 1) → ℤ) (x : Fin (k + 1) → A)
    (hx : ∀ j, x j ∈ L (a j)) (j : Fin k) :
    faceWith (· * ·) i x j ∈ L (faceWith (· + ·) i a j) := by
  unfold faceWith Fin.removeNth
  by_cases h : i.succ.succAbove j = i.castSucc
  · rw [h, Function.update_self, Function.update_self]
    exact hmul _ _ (Submodule.mul_mem_mul (hx _) (hx _))
  · rw [Function.update_of_ne h, Function.update_of_ne h]
    exact hx _

/-- **Part (1), filtration preservation.** For any multiplicative `ℤ`-indexed family of
submodules of an `R`-algebra, the Hochschild coboundary maps `F^p C^k` into `F^p C^{k+1}`. -/
theorem hochschildDiff_mem (L : ℤ → Submodule R A) (hmul : ∀ a b, L a * L b ≤ L (a + b))
    {k : ℕ} {p : ℤ} {f : (Fin k → A) → A} (hf : InFiltration L p f) :
    InFiltration L p (hochschildDiff f) := by
  intro a x hx
  unfold hochschildDiff
  refine Submodule.add_mem _ (Submodule.add_mem _ ?_ ?_) ?_
  · -- `x₀ · f(x₁, …, x_k)`
    have hft : f (Fin.tail x) ∈ L ((∑ j, Fin.tail a j) - p) :=
      hf (Fin.tail a) (Fin.tail x) (fun j => hx j.succ)
    have hm := hmul _ _ (Submodule.mul_mem_mul (hx 0) hft)
    have he : a 0 + ((∑ j, Fin.tail a j) - p) = (∑ j, a j) - p := by
      rw [Fin.sum_univ_succ]; simp only [Fin.tail]; ring
    rw [he] at hm
    exact hm
  · -- the inner faces
    refine Submodule.sum_mem _ (fun i _ => ?_)
    refine Submodule.smul_of_tower_mem _ _ ?_
    have hfi := hf (faceWith (· + ·) i a) (faceWith (· * ·) i x) (faceWith_mem L hmul i a x hx)
    rw [sum_faceWith_add] at hfi
    exact hfi
  · -- `f(x₀, …, x_{k-1}) · x_k`
    refine Submodule.smul_of_tower_mem _ _ ?_
    have hfi : f (Fin.init x) ∈ L ((∑ j, Fin.init a j) - p) :=
      hf (Fin.init a) (Fin.init x) (fun j => hx j.castSucc)
    have hm := hmul _ _ (Submodule.mul_mem_mul hfi (hx (Fin.last k)))
    have he : ((∑ j, Fin.init a j) - p) + a (Fin.last k) = (∑ j, a j) - p := by
      rw [Fin.sum_univ_castSucc]; simp only [Fin.init]; ring
    rw [he] at hm
    exact hm

/-- `F^p C^k` is closed under addition. -/
theorem InFiltration.add {L : ℤ → Submodule R A} {p : ℤ} {k : ℕ} {f g : (Fin k → A) → A}
    (hf : InFiltration L p f) (hg : InFiltration L p g) : InFiltration L p (f + g) :=
  fun a x hx => Submodule.add_mem _ (hf a x hx) (hg a x hx)

/-- `F^p C^k` is closed under scalars from `R`. -/
theorem InFiltration.smul {L : ℤ → Submodule R A} {p : ℤ} {k : ℕ} {f : (Fin k → A) → A}
    (r : R) (hf : InFiltration L p f) : InFiltration L p (r • f) :=
  fun a x hx => Submodule.smul_mem _ r (hf a x hx)

/-- `0 ∈ F^p C^k`. -/
theorem InFiltration.zero {L : ℤ → Submodule R A} {p : ℤ} {k : ℕ} :
    InFiltration L p (0 : (Fin k → A) → A) :=
  fun _ _ _ => Submodule.zero_mem _

/-- The cochain filtration is decreasing, `F^{p+1} C^k ⊆ F^p C^k`, when `L` is increasing. -/
theorem InFiltration.anti {L : ℤ → Submodule R A} (hmono : Monotone L) {p : ℤ} {k : ℕ}
    {f : (Fin k → A) → A} (hf : InFiltration L (p + 1) f) : InFiltration L p f :=
  fun a x hx => hmono (by linarith) (hf a x hx)

end LengthFiltration

open LengthFiltration

/-- **`prop:gb-spectral-sequence`, parts (1) and (3) (bundle).**

1. *(multiplicativity)* a filtration of an `R`-algebra generated in degree one with the
   one-step rule `G · L_b ⊆ L_{b+1}` satisfies `L_a L_b ⊆ L_{a+b}`;
2. *(filtration preservation)* for every multiplicative `ℤ`-indexed filtration, the Hochschild
   coboundary maps `F^p C^k` into `F^p C^{k+1}`;
3. *(finite window)* an elementary `k`-cochain of `H_n(R, q)` has weight in `[-N, kN]`;
4. *(page stabilisation)* in a spectral page system with that window, `d_r = 0` out of total
   degree `k ≥ 0` once `r > (k + 2) N`.

Existence of the spectral sequence of a filtered complex and its convergence are cited
(Weibel, Thm 5.4.1 and Thm 5.5.1), not formalised here. -/
theorem gb_spectral_sequence_filtration (R : Type u) [CommRing R] (A : Type v) [Ring A]
    [Algebra R A] :
    (∀ (L : ℕ → Submodule R A) (G : Submodule R A),
        (∀ a, L a ≤ G ^ a) → (∀ b, G * L b ≤ L (b + 1)) →
        ∀ a b, L a * L b ≤ L (a + b)) ∧
    (∀ (L : ℤ → Submodule R A), (∀ a b, L a * L b ≤ L (a + b)) →
        ∀ (k : ℕ) (p : ℤ) (f : (Fin k → A) → A),
          InFiltration L p f → InFiltration L p (hochschildDiff f)) ∧
    (∀ (N k : ℕ) (inLen : Fin k → ℕ) (outLen : ℕ),
        (∀ i, inLen i ≤ N) → outLen ≤ N →
        -(N : ℤ) ≤ (∑ i, (inLen i : ℤ)) - (outLen : ℤ) ∧
          (∑ i, (inLen i : ℤ)) - (outLen : ℤ) ≤ (k : ℤ) * (N : ℤ)) ∧
    (∀ (S : FilteredSpectralPageSystem.{u}) (N : ℕ),
        S.HasBoundedFiltrationWindow (fun _ => -(N : ℤ)) (fun k => max 0 k * (N : ℤ)) →
        ∀ (c : SSBidegreeIndex), 0 ≤ c.totDeg → (c.totDeg + 2) * (N : ℤ) < (c.r : ℤ) →
          ∀ x : S.cell c, S.diff c x = 0) :=
  ⟨fun L G hgen hstep a b => mul_le_of_generated L G hgen hstep a b,
   fun L hmul _ _ _ hf => hochschildDiff_mem L hmul hf,
   fun N k inLen outLen h_in h_out => hochschild_coxeter_weight_bounds N k inLen outLen h_in h_out,
   fun S N hwin c hk hr x => coxeter_hochschild_diff_vanishes_above_k_plus_two_N S N hwin c hk hr x⟩

end QOU.BraidKnot
