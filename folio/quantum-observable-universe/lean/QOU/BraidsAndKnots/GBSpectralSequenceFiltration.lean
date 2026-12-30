import Mathlib.Algebra.Algebra.Operations
import Mathlib.Algebra.BigOperators.Fin
import QOU.BraidsAndKnots.NonKoszulLengthFiltrationStabilization

/-!
# `QOU.BraidKnot.GBSpectralSequenceFiltration` — the length filtration of the Hochschild complex

LaTeX label: `prop:gb-spectral-sequence` (parts (1) and (2)).

Owner card 2026-12-11 ("Formalise part 1, cite Weibel"): *"Prove the filtration part in Lean
for any filtered algebra and cite Weibel §5.5 for existence and convergence; dependents stay
proved."*

This file proves, for every ring `A` (and, for scalars, every `R`-algebra `A` over a commutative
ring `R`), with the filtration pieces taken as additive subgroups (ring-first; no fractions, no
matrices, no module API):

* `LengthFiltration.mul_le_of_generated` — a family `L_a` generated in degree one by a set `G`
  (each `L_{a+1}` lies in the additive closure of the products `g · x` with `g ∈ G`, `x ∈ L_a`;
  `L_0 · L_b ⊆ L_b`) with the one-step rule `G · L_b ⊆ L_{b+1}` is multiplicative,
  `L_a · L_b ⊆ L_{a+b}`. For the Hecke algebra, `G = {1} ∪ {T_s}`; the inputs are
  `T_w = T_s T_{sw}` when `ℓ(sw) < ℓ(w)`, `L_0 = R·1`, and the multiplication rule for `T_s T_w`.
* `LengthFiltration.extZ_mul` — extending such a filtration by `0` in negative degree keeps it
  multiplicative, so it is a `ℤ`-indexed filtered ring.
* `LengthFiltration.hochschildDiff_mem` — for any `ℤ`-indexed multiplicative family `L`, the
  Hochschild coboundary preserves the cochain filtration
  `F^p C^k = {f : f(L_{a_1}, …, L_{a_k}) ⊆ L_{a_1 + ⋯ + a_k - p}}`.
  Cochains are taken as functions on `k`-tuples; `R`-multilinear cochains (equivalently linear
  maps on `A^{⊗k}`) are a special case, and for them the tuple condition is the tensor condition
  because `L_{a_1} ⊗ ⋯ ⊗ L_{a_k}` is spanned by elementary tensors.
* `InFiltration.add`, `.smul`, `.zero`, `.anti` — each `F^p C^k` is closed under addition and
  under `R`-scalars (when each `L_c` is), and `F^{p+1} ⊆ F^p` when `L` is increasing.

Part (2) of the block (finite window `[-N, kN]` and page stabilisation `r > (k + 2) N`) is
`hochschild_coxeter_weight_bounds` and `coxeter_hochschild_diff_vanishes_above_k_plus_two_N`
in `QOU.BraidsAndKnots.NonKoszulLengthFiltrationStabilization`.

Not formalised here, and cited instead: `d ∘ d = 0` for the Hochschild complex
([weibel1994] §9.1), the spectral sequence of a filtered cochain complex
([weibel1994] Thm 5.4.1, §5.4) and its convergence for a bounded filtration ([weibel1994]
Classical Convergence Theorem 5.5.1). Lean-formalisation bean: see the content block.

The bundle `gb_spectral_sequence_filtration` is part (1) of the block; the block's `lean.ref` is
`gb_spectral_sequence_length` (`GBSpectralSequenceDSquared`), which adds part (2).
-/

namespace QOU.BraidKnot

universe u v

namespace LengthFiltration

variable {R : Type u} [CommRing R] {A : Type v} [Ring A] [Algebra R A]

/-! ## §1. Multiplicativity of a filtration generated in degree one -/

/-- A family of additive subgroups indexed by an additive monoid is *multiplicative* when
`L a · L b ⊆ L (a + b)` elementwise. -/
def IsMulFiltered {ι : Type*} [Add ι] (L : ι → AddSubgroup A) : Prop :=
  ∀ a b (x y : A), x ∈ L a → y ∈ L b → x * y ∈ L (a + b)

/-- **Multiplicativity from generation in degree one.** Let `G ⊆ A` be a set of degree-one
generators. If `L 0 · L b ⊆ L b`, every element of `L (a + 1)` is a sum of differences of
products `g · x'` with `g ∈ G` and `x' ∈ L a`, and `G · L b ⊆ L (b + 1)`, then
`L a · L b ⊆ L (a + b)`. -/
theorem mul_le_of_generated (L : ℕ → AddSubgroup A) (G : Set A)
    (hzero : ∀ b (x y : A), x ∈ L 0 → y ∈ L b → x * y ∈ L b)
    (hgen : ∀ a, L (a + 1) ≤ AddSubgroup.closure {z | ∃ g ∈ G, ∃ x ∈ L a, z = g * x})
    (hstep : ∀ b (g y : A), g ∈ G → y ∈ L b → g * y ∈ L (b + 1)) :
    IsMulFiltered L := by
  intro a
  induction a with
  | zero =>
    intro b x y hx hy
    rw [Nat.zero_add]
    exact hzero b x y hx hy
  | succ a ih =>
    intro b x y hx hy
    have hcl : AddSubgroup.closure {z | ∃ g ∈ G, ∃ x ∈ L a, z = g * x} ≤
        (L (a + 1 + b)).comap (AddMonoidHom.mulRight y) := by
      rw [AddSubgroup.closure_le]
      rintro z ⟨g, hg, x', hx', rfl⟩
      show g * x' * y ∈ L (a + 1 + b)
      rw [mul_assoc, Nat.add_assoc, Nat.add_comm 1 b, ← Nat.add_assoc]
      exact hstep (a + b) g (x' * y) hg (ih b x' y hx' hy)
    exact hcl (hgen a hx)

/-- Extension of an `ℕ`-indexed filtration by `⊥` in negative degree. -/
def extZ (L : ℕ → AddSubgroup A) (a : ℤ) : AddSubgroup A :=
  if 0 ≤ a then L a.toNat else ⊥

/-- The extension by `⊥` of a multiplicative `ℕ`-filtration is multiplicative over `ℤ`. -/
theorem extZ_mul (L : ℕ → AddSubgroup A) (hmul : IsMulFiltered L) : IsMulFiltered (extZ L) := by
  intro a b x y hx hy
  unfold extZ at *
  by_cases ha : 0 ≤ a
  · by_cases hb : 0 ≤ b
    · rw [if_pos ha] at hx
      rw [if_pos hb] at hy
      rw [if_pos (add_nonneg ha hb), Int.toNat_add ha hb]
      exact hmul _ _ x y hx hy
    · rw [if_neg hb, AddSubgroup.mem_bot] at hy
      rw [hy, mul_zero]
      exact AddSubgroup.zero_mem _
  · rw [if_neg ha, AddSubgroup.mem_bot] at hx
    rw [hx, zero_mul]
    exact AddSubgroup.zero_mem _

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
def InFiltration (L : ℤ → AddSubgroup A) (p : ℤ) {k : ℕ} (f : (Fin k → A) → A) : Prop :=
  ∀ (a : Fin k → ℤ) (x : Fin k → A), (∀ j, x j ∈ L (a j)) → f x ∈ L ((∑ j, a j) - p)

/-- The index tuple of a face has the same total weight. -/
theorem sum_faceWith_add {k : ℕ} (i : Fin k) (a : Fin (k + 1) → ℤ) :
    (∑ j, faceWith (· + ·) i a j) = ∑ j, a j := by
  set g := Function.update a i.castSucc (a i.castSucc + a i.succ) with hg
  have hne : i.succ ≠ i.castSucc := (Fin.castSucc_lt_succ (i := i)).ne'
  have h1 : (∑ j, g j) = g i.succ + ∑ j : Fin k, g (i.succ.succAbove j) :=
    Fin.sum_univ_succAbove g i.succ
  have h2 : g i.succ = a i.succ := by rw [hg, Function.update_of_ne hne]
  have h3 : (∑ j, g j) = (a i.castSucc + a i.succ) + ∑ j ∈ Finset.univ \ {i.castSucc}, a j :=
    Finset.sum_update_of_mem (Finset.mem_univ _) _ _
  have h4 : (∑ j, a j) = a i.castSucc + ∑ j ∈ Finset.univ \ {i.castSucc}, a j :=
    Finset.sum_eq_add_sum_sdiff_singleton_of_mem (Finset.mem_univ _) _
  have h5 : (∑ j, faceWith (· + ·) i a j) = ∑ j : Fin k, g (i.succ.succAbove j) := rfl
  rw [h5]
  linarith

/-- Entry-wise filtration membership passes to a face. -/
theorem faceWith_mem (L : ℤ → AddSubgroup A) (hmul : IsMulFiltered L)
    {k : ℕ} (i : Fin k) (a : Fin (k + 1) → ℤ) (x : Fin (k + 1) → A)
    (hx : ∀ j, x j ∈ L (a j)) (j : Fin k) :
    faceWith (· * ·) i x j ∈ L (faceWith (· + ·) i a j) := by
  unfold faceWith Fin.removeNth
  by_cases h : i.succ.succAbove j = i.castSucc
  · rw [h, Function.update_self, Function.update_self]
    exact hmul _ _ _ _ (hx _) (hx _)
  · rw [Function.update_of_ne h, Function.update_of_ne h]
    exact hx _

/-- **Part (1), filtration preservation.** For any multiplicative `ℤ`-indexed family of
submodules of an `R`-algebra, the Hochschild coboundary maps `F^p C^k` into `F^p C^{k+1}`. -/
theorem hochschildDiff_mem (L : ℤ → AddSubgroup A) (hmul : IsMulFiltered L)
    {k : ℕ} {p : ℤ} {f : (Fin k → A) → A} (hf : InFiltration L p f) :
    InFiltration L p (hochschildDiff f) := by
  intro a x hx
  unfold hochschildDiff
  refine AddSubgroup.add_mem _ (AddSubgroup.add_mem _ ?_ ?_) ?_
  · -- `x₀ · f(x₁, …, x_k)`
    have hft : f (Fin.tail x) ∈ L ((∑ j, Fin.tail a j) - p) :=
      hf (Fin.tail a) (Fin.tail x) (fun j => hx j.succ)
    have hm := hmul _ _ _ _ (hx 0) hft
    have he : a 0 + ((∑ j, Fin.tail a j) - p) = (∑ j, a j) - p := by
      rw [Fin.sum_univ_succ]; simp only [Fin.tail]; ring
    rw [he] at hm
    exact hm
  · -- the inner faces
    refine sum_mem (fun i _ => ?_)
    refine zsmul_mem ?_ _
    have hfi := hf (faceWith (· + ·) i a) (faceWith (· * ·) i x) (faceWith_mem L hmul i a x hx)
    rw [sum_faceWith_add] at hfi
    exact hfi
  · -- `f(x₀, …, x_{k-1}) · x_k`
    refine zsmul_mem ?_ _
    have hfi : f (Fin.init x) ∈ L ((∑ j, Fin.init a j) - p) :=
      hf (Fin.init a) (Fin.init x) (fun j => hx j.castSucc)
    have hm := hmul _ _ _ _ hfi (hx (Fin.last k))
    have he : ((∑ j, Fin.init a j) - p) + a (Fin.last k) = (∑ j, a j) - p := by
      rw [Fin.sum_univ_castSucc]; simp only [Fin.init]; ring
    rw [he] at hm
    exact hm

/-- `F^p C^k` is closed under addition. -/
theorem InFiltration.add {L : ℤ → AddSubgroup A} {p : ℤ} {k : ℕ} {f g : (Fin k → A) → A}
    (hf : InFiltration L p f) (hg : InFiltration L p g) : InFiltration L p (f + g) :=
  fun a x hx => AddSubgroup.add_mem _ (hf a x hx) (hg a x hx)

/-- `F^p C^k` is closed under scalars from `R` when each `L c` is. -/
theorem InFiltration.smul {L : ℤ → AddSubgroup A}
    (hsmul : ∀ (r : R) c (x : A), x ∈ L c → r • x ∈ L c) {p : ℤ} {k : ℕ}
    {f : (Fin k → A) → A} (r : R) (hf : InFiltration L p f) : InFiltration L p (r • f) :=
  fun a x hx => hsmul r _ _ (hf a x hx)

/-- `0 ∈ F^p C^k`. -/
theorem InFiltration.zero {L : ℤ → AddSubgroup A} {p : ℤ} {k : ℕ} :
    InFiltration L p (0 : (Fin k → A) → A) :=
  fun _ _ _ => AddSubgroup.zero_mem _

/-- The cochain filtration is decreasing, `F^{p+1} C^k ⊆ F^p C^k`, when `L` is increasing. -/
theorem InFiltration.anti {L : ℤ → AddSubgroup A} (hmono : Monotone L) {p : ℤ} {k : ℕ}
    {f : (Fin k → A) → A} (hf : InFiltration L (p + 1) f) : InFiltration L p f :=
  fun a x hx => hmono (by linarith) (hf a x hx)

end LengthFiltration

open LengthFiltration

/-- **`prop:gb-spectral-sequence`, parts (1) and (2) (bundle).**

1. *(multiplicativity)* a filtration of a ring by additive subgroups, generated in degree one
   by a set `G` with the one-step rule `G · L_b ⊆ L_{b+1}`, satisfies `L_a L_b ⊆ L_{a+b}`;
2. *(filtration preservation)* for every multiplicative `ℤ`-indexed filtration, the Hochschild
   coboundary maps `F^p C^k` into `F^p C^{k+1}`;
3. *(finite window)* an elementary `k`-cochain of `H_n(R, q)` has weight in `[-N, kN]`;
4. *(page stabilisation)* in a spectral page system with that window, `d_r = 0` out of total
   degree `k ≥ 0` once `r > (k + 2) N`.

Existence of the spectral sequence of a filtered complex and its convergence are cited
(Weibel, Thm 5.4.1 and Thm 5.5.1), not formalised here. -/
theorem gb_spectral_sequence_filtration (A : Type v) [Ring A] :
    (∀ (L : ℕ → AddSubgroup A) (G : Set A),
        (∀ b (x y : A), x ∈ L 0 → y ∈ L b → x * y ∈ L b) →
        (∀ a, L (a + 1) ≤ AddSubgroup.closure {z | ∃ g ∈ G, ∃ x ∈ L a, z = g * x}) →
        (∀ b (g y : A), g ∈ G → y ∈ L b → g * y ∈ L (b + 1)) →
        IsMulFiltered L) ∧
    (∀ (L : ℤ → AddSubgroup A), IsMulFiltered L →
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
  ⟨fun L G hzero hgen hstep => mul_le_of_generated L G hzero hgen hstep,
   fun L hmul _ _ _ hf => hochschildDiff_mem L hmul hf,
   fun N k inLen outLen h_in h_out => hochschild_coxeter_weight_bounds N k inLen outLen h_in h_out,
   fun S N hwin c hk hr x => coxeter_hochschild_diff_vanishes_above_k_plus_two_N S N hwin c hk hr x⟩

end QOU.BraidKnot
