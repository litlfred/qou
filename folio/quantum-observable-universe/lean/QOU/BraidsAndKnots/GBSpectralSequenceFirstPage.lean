import QOU.BraidsAndKnots.GBSpectralSequenceFiltration
import QOU.BraidsAndKnots.LengthSpectralSequenceH3

/-!
# `QOU.BraidKnot.FirstPage` — the zeroth page of the length spectral sequence is the graded algebra's Hochschild complex

LaTeX label: `rem:gb-spectral-sequence-first-page` (interpreting `prop:gb-spectral-sequence`;
bean `qou-6ks0`). This file formalises the *argument* of the remark up to the step
`E₁ = H(E₀)`, which is cited ([weibel1994] §5.4).

**Setting (ring-first).** `R` is a commutative ring and `W` a finite type indexing a basis
`{b_w}` of an `R`-algebra, given by its structure constants `c u w v` (the coefficient of `b_v`
in `b_u b_w`), and a weight `ℓ : W → ℤ` (for `H_n(R, q)`: `W = S_n`, `b_w = T_w`, `ℓ` the
Coxeter length). The basis splits the filtration `L_a = span{b_w : ℓ w ≤ a}`; the filtration is
multiplicative exactly when `c u w v = 0` whenever `ℓ u + ℓ w < ℓ v`
(`IsLengthFiltered`). The **graded algebra** `B = gr_L A` has the structure constants
`topPart ℓ c`, which keep only the length-additive coefficients
(`ℓ v = ℓ u + ℓ w`) and drop the rest.

A `k`-cochain is given on basis tuples, `f : (Fin k → W) → W → R` (the coefficient of `b_v` in
`f(b_{x₁}, …, b_{x_k})`); since `W` is finite, every multilinear cochain is of this form.
`coordDiff c f` is the Hochschild coboundary in these coordinates (the formula of
`LengthFiltration.hochschildDiff` with each product `b_{x_i} b_{x_{i+1}}` expanded as
`Σ_u c(x_i, x_{i+1}, u) b_u` and `f` extended multilinearly); for `k = 1` it is the `d1` of
`LengthSpectralSequenceH3` (`coordDiff_one`, `d1_eq_coordDiff`). The file stays at
pre-transcription stage `T2`: structure constants, no module or basis API. The elementary cochain `x ↦ b_v` has weight
`Σ ℓ(x_j) − ℓ(v)`; `F^p` is the set of cochains whose components of weight `< p` vanish
(`InF`), and `gr^p C^k = F^p / F^{p+1}`.

**Results.**

* `coordDiff_inF` — `d` preserves `F^p` (the coordinate form of part (1) of the proposition).
* `inF_succ_iff_proj_eq_zero`, `proj_homog`, `homog_inF`, `proj_isHomog` — `f ↦ proj ℓ p f`
  (keep the weight-`p` components) maps `F^p` onto the weight-`p` cochains with kernel `F^{p+1}`,
  so `gr^p C^k` is the module of weight-`p` cochains.
* `coordDiff_isHomog` — the Hochschild coboundary of `B` preserves weight.
* `proj_coordDiff` — **the identification of `d₀`**: for `f ∈ F^p`,
  `proj ℓ p (d_A f) = d_B (proj ℓ p f)`. So under `gr^p C ≅ C_B^{(p)}`, the induced
  differential `d₀` of `gr^p` is the Hochschild coboundary of `B` on weight-`p` cochains.
* `topPart_isLengthFiltered`, `topPart_topPart` — `B` is itself filtered, and graded.
* `h3_isLengthFiltered`, `h3_topPart_eq_ncTbl` — instance `n = 3`: the structure constants of
  `H₃(R, q)` from `LengthSpectralSequenceH3` satisfy the hypothesis, and their top part is the
  nil-Coxeter table `ncTbl`; `h3_proj_d1` is the resulting statement for `1`-cochains in the
  `d1` notation of that file, and `nc_proj_d1` the nil-Coxeter case.
* `gb_spectral_sequence_first_page` — the bundle.

**Not formalised here.** `E₁ = H(E₀)` for a filtered cochain complex ([weibel1994] §5.4), so
that the theorem above gives `E₁^{p,k} = HH^k(B, B)_p`; and the instance for general `n`, which
needs `H_n(R, q)` with its `T_w`-basis indexed by `S_n` and the multiplication rule
`T_u T_w = T_{uw} + (lower length)` ([geckpfeiffer2000] §4.4) in Lean.

Ring-first: no field, no fraction, no matrix type, no `classical`; the only case splits are on
integer equalities of weights.
-/

namespace QOU.BraidKnot

namespace FirstPage

open LengthFiltration

variable {R : Type*} [CommRing R] {W : Type*}

/-! ## §1. Weights, filtration, graded part -/

/-- Weight `Σ ℓ(x_j) − ℓ(v)` of the elementary cochain `b_{x₁} ⊗ ⋯ ⊗ b_{x_k} ↦ b_v`. -/
def weight (ℓ : W → ℤ) {k : ℕ} (x : Fin k → W) (v : W) : ℤ := (∑ j, ℓ (x j)) - ℓ v

/-- The basis-split filtration `L_a = span{b_w : ℓ w ≤ a}` is multiplicative:
`b_u b_w ∈ L_{ℓ u + ℓ w}`, i.e. no coefficient of length above `ℓ u + ℓ w`. -/
def IsLengthFiltered (ℓ : W → ℤ) (c : W → W → W → R) : Prop :=
  ∀ u w v, ℓ u + ℓ w < ℓ v → c u w v = 0

/-- Structure constants of the associated graded algebra `B = gr_L A`: the length-additive
coefficients of `c`. -/
def topPart (ℓ : W → ℤ) (c : W → W → W → R) : W → W → W → R :=
  fun u w v => if ℓ v = ℓ u + ℓ w then c u w v else 0

/-- `f ∈ F^p C^k`: every component of weight `< p` vanishes. -/
def InF (ℓ : W → ℤ) (p : ℤ) {k : ℕ} (f : (Fin k → W) → W → R) : Prop :=
  ∀ x v, weight ℓ x v < p → f x v = 0

/-- `f` is homogeneous of weight `p`: every component of weight `≠ p` vanishes. -/
def IsHomog (ℓ : W → ℤ) (p : ℤ) {k : ℕ} (f : (Fin k → W) → W → R) : Prop :=
  ∀ x v, weight ℓ x v ≠ p → f x v = 0

/-- The weight-`p` component of a cochain. -/
def proj (ℓ : W → ℤ) (p : ℤ) {k : ℕ} (f : (Fin k → W) → W → R) : (Fin k → W) → W → R :=
  fun x v => if weight ℓ x v = p then f x v else 0

/-- The graded algebra is filtered. -/
theorem topPart_isLengthFiltered (ℓ : W → ℤ) (c : W → W → W → R) :
    IsLengthFiltered ℓ (topPart ℓ c) := by
  intro u w v huv
  unfold topPart
  rw [if_neg (by omega)]

/-- The graded algebra is graded: taking the top part again changes nothing. -/
theorem topPart_topPart (ℓ : W → ℤ) (c : W → W → W → R) :
    topPart ℓ (topPart ℓ c) = topPart ℓ c := by
  funext u w v
  unfold topPart
  by_cases h : ℓ v = ℓ u + ℓ w
  · rw [if_pos h, if_pos h]
  · rw [if_neg h, if_neg h]

/-! ## §2. `gr^p C^k` is the module of weight-`p` cochains -/

/-- A weight-`p` cochain lies in `F^p`. -/
theorem homog_inF {ℓ : W → ℤ} {p : ℤ} {k : ℕ} {f : (Fin k → W) → W → R}
    (hf : IsHomog ℓ p f) : InF ℓ p f :=
  fun x v hlt => hf x v (ne_of_lt hlt)

/-- The weight-`p` component is homogeneous of weight `p`. -/
theorem proj_isHomog (ℓ : W → ℤ) (p : ℤ) {k : ℕ} (f : (Fin k → W) → W → R) :
    IsHomog ℓ p (proj ℓ p f) :=
  fun x v hne => by unfold proj; rw [if_neg hne]

/-- Projecting a weight-`p` cochain to weight `p` changes nothing (so `proj ℓ p` maps `F^p`
onto the weight-`p` cochains). -/
theorem proj_homog {ℓ : W → ℤ} {p : ℤ} {k : ℕ} {f : (Fin k → W) → W → R}
    (hf : IsHomog ℓ p f) : proj ℓ p f = f := by
  funext x v
  unfold proj
  by_cases h : weight ℓ x v = p
  · rw [if_pos h]
  · rw [if_neg h, hf x v h]

/-- The kernel of `proj ℓ p` on `F^p` is `F^{p+1}`; with `proj_homog` this gives
`gr^p C^k = F^p / F^{p+1} ≅ {weight-p cochains}`. -/
theorem inF_succ_iff_proj_eq_zero {ℓ : W → ℤ} {p : ℤ} {k : ℕ} {f : (Fin k → W) → W → R}
    (hf : InF ℓ p f) : InF ℓ (p + 1) f ↔ proj ℓ p f = 0 := by
  constructor
  · intro h
    funext x v
    unfold proj
    by_cases hw : weight ℓ x v = p
    · rw [if_pos hw, h x v (by omega)]
      rfl
    · rw [if_neg hw]
      rfl
  · intro h x v hlt
    by_cases hw : weight ℓ x v = p
    · have := congrFun (congrFun h x) v
      unfold proj at this
      rw [if_pos hw] at this
      exact this
    · exact hf x v (by omega)

/-! ## §3. The Hochschild coboundary in basis coordinates -/

theorem weight_tail (ℓ : W → ℤ) {k : ℕ} (x : Fin (k + 1) → W) (v z : W) :
    weight ℓ (Fin.tail x) z = weight ℓ x v + (ℓ v - ℓ (x 0) - ℓ z) := by
  unfold weight
  rw [Fin.sum_univ_succ (fun j => ℓ (x j))]
  simp only [Fin.tail]
  ring

theorem weight_init (ℓ : W → ℤ) {k : ℕ} (x : Fin (k + 1) → W) (v z : W) :
    weight ℓ (Fin.init x) z = weight ℓ x v + (ℓ v - ℓ z - ℓ (x (Fin.last k))) := by
  unfold weight
  rw [Fin.sum_univ_castSucc (fun j => ℓ (x j))]
  simp only [Fin.init]
  ring

theorem weight_face (ℓ : W → ℤ) {k : ℕ} (i : Fin k) (x : Fin (k + 1) → W) (u v : W) :
    weight ℓ (faceWith (fun _ _ => u) i x) v
      = weight ℓ x v + (ℓ u - ℓ (x i.castSucc) - ℓ (x i.succ)) := by
  set g := Function.update x i.castSucc u with hg
  have hne : i.succ ≠ i.castSucc := (Fin.castSucc_lt_succ i).ne'
  have h1 : (∑ j, ℓ (g j)) = ℓ (g i.succ) + ∑ j : Fin k, ℓ (g (i.succ.succAbove j)) :=
    Fin.sum_univ_succAbove (fun j => ℓ (g j)) i.succ
  have h2 : g i.succ = x i.succ := by rw [hg, Function.update_of_ne hne]
  have hgl : (fun j => ℓ (g j)) = Function.update (fun j => ℓ (x j)) i.castSucc (ℓ u) := by
    funext j
    by_cases hj : j = i.castSucc
    · rw [hj, hg, Function.update_self, Function.update_self]
    · rw [hg, Function.update_of_ne hj, Function.update_of_ne hj]
  have h3 : (∑ j, ℓ (g j)) = ℓ u + ∑ j ∈ Finset.univ \ {i.castSucc}, ℓ (x j) := by
    rw [show (∑ j, ℓ (g j)) = ∑ j, (fun j => ℓ (g j)) j from rfl, hgl]
    exact Finset.sum_update_of_mem (Finset.mem_univ _) _ _
  have h4 : (∑ j, ℓ (x j)) = ℓ (x i.castSucc) + ∑ j ∈ Finset.univ \ {i.castSucc}, ℓ (x j) :=
    Finset.sum_eq_add_sum_diff_singleton (Finset.mem_univ _) _
  have h5 : weight ℓ (faceWith (fun _ _ => u) i x) v
      = (∑ j : Fin k, ℓ (g (i.succ.succAbove j))) - ℓ v := rfl
  rw [h5]
  unfold weight
  rw [h2] at h1
  linarith

section Coboundary

variable [Fintype W]

/-- The Hochschild coboundary of the algebra with structure constants `c`, on cochains given on
basis tuples:
`(d f)(x₀, …, x_k) = x₀ f(x₁, …) + Σ_{i<k} (-1)^{i+1} f(…, x_i x_{i+1}, …) + (-1)^{k+1} f(…, x_{k-1}) x_k`,
coefficient of `b_v`; the product `x_i x_{i+1}` is expanded as `Σ_u c(x_i, x_{i+1}, u) b_u`. -/
def coordDiff (c : W → W → W → R) {k : ℕ} (f : (Fin k → W) → W → R) :
    (Fin (k + 1) → W) → W → R := fun x v =>
  (∑ z, c (x 0) z v * f (Fin.tail x) z)
    + ∑ i : Fin k, (-1 : R) ^ (i.val + 1) *
        ∑ u, c (x i.castSucc) (x i.succ) u * f (faceWith (fun _ _ => u) i x) v
    + (-1 : R) ^ (k + 1) * ∑ z, f (Fin.init x) z * c z (x (Fin.last k)) v

/-- **Term-wise congruence.** If every product term `c a b u · f y z` whose input has weight
`weight x v + (ℓ u − ℓ a − ℓ b)` agrees with the same term for `(c', f')`, the coboundaries
agree at `(x, v)`. -/
theorem coordDiff_congr (ℓ : W → ℤ) {c c' : W → W → W → R} {k : ℕ}
    {f f' : (Fin k → W) → W → R} (x : Fin (k + 1) → W) (v : W)
    (H : ∀ a b u (y : Fin k → W) z, weight ℓ y z = weight ℓ x v + (ℓ u - ℓ a - ℓ b) →
      c a b u * f y z = c' a b u * f' y z) :
    coordDiff c f x v = coordDiff c' f' x v := by
  unfold coordDiff
  congr 1
  · congr 1
    · refine Finset.sum_congr rfl (fun z _ => H _ _ _ _ _ (weight_tail ℓ x v z))
    · refine Finset.sum_congr rfl (fun i _ => ?_)
      congr 1
      exact Finset.sum_congr rfl (fun u _ => H _ _ _ _ _ (weight_face ℓ i x u v))
  · congr 1
    refine Finset.sum_congr rfl (fun z _ => ?_)
    rw [mul_comm, H _ _ _ _ _ (weight_init ℓ x v z), mul_comm]

/-! ## §4. `d` preserves `F^p`; `d_B` preserves weight; `d₀ = d_B` -/

/-- **`d(F^p) ⊆ F^p`** for a length-filtered algebra (coordinate form of part (1)). -/
theorem coordDiff_inF {ℓ : W → ℤ} {c : W → W → W → R} (hc : IsLengthFiltered ℓ c)
    {p : ℤ} {k : ℕ} {f : (Fin k → W) → W → R} (hf : InF ℓ p f) :
    InF ℓ p (coordDiff c f) := by
  intro x v hlt
  have h0 : coordDiff c f x v = coordDiff c (0 : (Fin k → W) → W → R) x v := by
    refine coordDiff_congr ℓ x v (fun a b u y z hw => ?_)
    show c a b u * f y z = c a b u * 0
    rw [mul_zero]
    by_cases hab : ℓ a + ℓ b < ℓ u
    · rw [hc a b u hab, zero_mul]
    · rw [hf y z (by omega), mul_zero]
  rw [h0]
  unfold coordDiff
  simp

/-- **The Hochschild coboundary of the graded algebra preserves weight.** -/
theorem coordDiff_isHomog (ℓ : W → ℤ) (c : W → W → W → R) {p : ℤ} {k : ℕ}
    {g : (Fin k → W) → W → R} (hg : IsHomog ℓ p g) :
    IsHomog ℓ p (coordDiff (topPart ℓ c) g) := by
  intro x v hne
  have h0 : coordDiff (topPart ℓ c) g x v
      = coordDiff (topPart ℓ c) (0 : (Fin k → W) → W → R) x v := by
    refine coordDiff_congr ℓ x v (fun a b u y z hw => ?_)
    show topPart ℓ c a b u * g y z = topPart ℓ c a b u * 0
    rw [mul_zero]
    unfold topPart
    by_cases hab : ℓ u = ℓ a + ℓ b
    · rw [if_pos hab, hg y z (by omega), mul_zero]
    · rw [if_neg hab, zero_mul]
  rw [h0]
  unfold coordDiff
  simp

/-- **`d₀` is the coboundary of `B` (pointwise form).** For `f ∈ F^p` and a weight-`p` place
`(x, v)`, the coefficient of `d_A f` equals that of `d_B (proj ℓ p f)`. -/
theorem coordDiff_eq_topPart_of_weight {ℓ : W → ℤ} {c : W → W → W → R}
    (hc : IsLengthFiltered ℓ c) {p : ℤ} {k : ℕ} {f : (Fin k → W) → W → R} (hf : InF ℓ p f)
    (x : Fin (k + 1) → W) (v : W) (hxv : weight ℓ x v = p) :
    coordDiff c f x v = coordDiff (topPart ℓ c) (proj ℓ p f) x v := by
  refine coordDiff_congr ℓ x v (fun a b u y z hw => ?_)
  unfold topPart proj
  by_cases hab : ℓ u = ℓ a + ℓ b
  · rw [if_pos hab, if_pos (by omega)]
  · rw [if_neg hab, zero_mul]
    rcases lt_or_gt_of_ne hab with hlt | hgt
    · rw [hf y z (by omega), mul_zero]
    · rw [hc a b u (by omega), zero_mul]

/-- **`d₀ = d_B` on `gr^p`.** For a length-filtered algebra `A` with graded algebra
`B = gr_L A` (`topPart`) and `f ∈ F^p C^k(A)`, the weight-`p` part of `d_A f` is the Hochschild
coboundary of `B` applied to the weight-`p` part of `f`. With `inF_succ_iff_proj_eq_zero` and
`proj_homog` (`gr^p C^k ≅` weight-`p` cochains) this identifies the complex
`(gr^p C^•(A), d₀)` with the weight-`p` Hochschild cochain complex of `B`. -/
theorem proj_coordDiff {ℓ : W → ℤ} {c : W → W → W → R} (hc : IsLengthFiltered ℓ c)
    {p : ℤ} {k : ℕ} {f : (Fin k → W) → W → R} (hf : InF ℓ p f) :
    proj ℓ p (coordDiff c f) = coordDiff (topPart ℓ c) (proj ℓ p f) := by
  funext x v
  unfold proj
  by_cases hxv : weight ℓ x v = p
  · rw [if_pos hxv]
    exact coordDiff_eq_topPart_of_weight hc hf x v hxv
  · rw [if_neg hxv]
    exact (coordDiff_isHomog ℓ c (proj_isHomog ℓ p f) x v hxv).symm

/-- For a weight-`p` cochain `g` (a representative of `gr^p`), `d₀ g = d_B g`. -/
theorem proj_coordDiff_homog {ℓ : W → ℤ} {c : W → W → W → R} (hc : IsLengthFiltered ℓ c)
    {p : ℤ} {k : ℕ} {g : (Fin k → W) → W → R} (hg : IsHomog ℓ p g) :
    proj ℓ p (coordDiff c g) = coordDiff (topPart ℓ c) g := by
  rw [proj_coordDiff hc (homog_inF hg), proj_homog hg]

/-! ## §5. Degree one, in the notation of `LengthSpectralSequenceH3` -/

/-- In cochain degree `1`, `coordDiff` is `(d c)(x, y) = x c(y) − c(xy) + c(x) y`. -/
theorem coordDiff_one (c : W → W → W → R) (f : (Fin 1 → W) → W → R) (x : Fin 2 → W) (v : W) :
    coordDiff c f x v
      = (∑ z, c (x 0) z v * f (fun _ => x 1) z)
        - (∑ u, c (x 0) (x 1) u * f (fun _ => u) v)
        + ∑ z, f (fun _ => x 0) z * c z (x 1) v := by
  have ht : Fin.tail x = fun _ => x 1 := by
    funext j; rw [Fin.fin_one_eq_zero j]; rfl
  have hi : Fin.init x = fun _ => x 0 := by
    funext j; rw [Fin.fin_one_eq_zero j]; rfl
  have hf : ∀ u : W, faceWith (fun _ _ => u) (0 : Fin 1) x = fun _ => u := by
    intro u; funext j; rw [Fin.fin_one_eq_zero j]
    unfold faceWith Fin.removeNth
    exact Function.update_self _ _ _
  unfold coordDiff
  rw [ht, hi, Fin.sum_univ_one]
  simp only [hf, Fin.val_zero, zero_add, pow_one, Fin.castSucc_zero, Fin.succ_zero_eq_one,
    Fin.last, Nat.reduceAdd, neg_one_mul, neg_one_sq, one_mul]
  rw [sub_eq_add_neg]
  rfl


end Coboundary

end FirstPage

namespace LengthSpectralSequence.H3

open FirstPage

variable {R : Type*} [CommRing R]

/-- **Instance `n = 3`.** The length filtration of `H₃(R, q)` is multiplicative in the standard
basis: `T_u T_w` has no coefficient of length above `ℓ u + ℓ w`. -/
theorem h3_isLengthFiltered (h : R) : IsLengthFiltered len (heckeTbl h) := by
  intro u w v huv
  fin_cases u <;> fin_cases w <;> fin_cases v <;>
    simp_all [len, heckeTbl]

/-- **`gr_L H₃ = NC₃`.** The length-additive part of the multiplication of `H₃(R, q)` is the
nil-Coxeter multiplication `ncTbl`. -/
theorem h3_topPart_eq_ncTbl (h : R) : topPart len (heckeTbl h) = (ncTbl : Fin 6 → Fin 6 → Fin 6 → R) := by
  funext u w v
  unfold topPart
  fin_cases u <;> fin_cases w <;> fin_cases v <;>
    simp [len, heckeTbl, ncTbl]

/-- The coordinate coboundary in degree `1` is the `d1` of this file. -/
theorem d1_eq_coordDiff (T : Fin 6 → Fin 6 → Fin 6 → R) (c : Fin 6 → Fin 6 → R) (x y v : Fin 6) :
    d1 T c x y v = coordDiff T (fun t z => c (t 0) z) ![x, y] v := by
  rw [coordDiff_one]
  rfl

/-- **`d₀ = d_{NC₃}` in degree one.** If a `1`-cochain `c` of `H₃` lies in `F^p` (its
components `c w v` with `ℓ w − ℓ v < p` vanish), then the weight-`p` components of `d1 c` in
`H₃` are those of the nil-Coxeter coboundary of the weight-`p` part of `c`. -/
theorem h3_proj_d1 (h : R) (p : ℤ) (c : Fin 6 → Fin 6 → R)
    (hc : ∀ w v, len w - len v < p → c w v = 0) (x y v : Fin 6)
    (hw : len x + len y - len v = p) :
    d1 (heckeTbl h) c x y v
      = d1 ncTbl (fun w v => if len w - len v = p then c w v else 0) x y v := by
  have hF : InF len p (fun (t : Fin 1 → Fin 6) z => c (t 0) z) := by
    intro t z ht
    apply hc
    have : weight len t z = len (t 0) - len z := by
      unfold weight; rw [Fin.sum_univ_one]
    omega
  have hwt : weight len ![x, y] v = p := by
    unfold weight; rw [Fin.sum_univ_two]; simpa using hw
  rw [d1_eq_coordDiff, d1_eq_coordDiff,
    coordDiff_eq_topPart_of_weight (h3_isLengthFiltered h) hF _ _ hwt, h3_topPart_eq_ncTbl]
  refine coordDiff_congr len ![x, y] v (fun a b u t z _ => ?_)
  congr 1
  unfold proj weight
  rw [Fin.sum_univ_one]

/-- **The nil-Coxeter algebra `NC₃`** is length-filtered and equal to its own graded algebra, so
for it `d₀` is its whole coboundary restricted to weight `p`. -/
theorem nc_isLengthFiltered_and_graded :
    IsLengthFiltered len (ncTbl : Fin 6 → Fin 6 → Fin 6 → R) ∧
      topPart len (ncTbl : Fin 6 → Fin 6 → Fin 6 → R) = ncTbl := by
  rw [← h3_topPart_eq_ncTbl (0 : R)]
  exact ⟨topPart_isLengthFiltered _ _, topPart_topPart _ _⟩

end LengthSpectralSequence.H3

open FirstPage in
/-- **`rem:gb-spectral-sequence-first-page`, the identification of `E₀` (bundle).** For every
length-filtered algebra given by structure constants `c` in a basis indexed by a finite `W`:

1. `d` preserves `F^p`;
2. `F^p → {weight-p cochains}`, `f ↦ proj ℓ p f`, is onto with kernel `F^{p+1}`
   (so `gr^p C^k` is the module of weight-`p` cochains);
3. the coboundary of `B = gr_L A` preserves weight;
4. `proj ℓ p ∘ d_A = d_B ∘ proj ℓ p` on `F^p` (so `d₀ = d_B` on `gr^p`);
5. for `H₃(R, q)` the hypothesis holds and `B` is the nil-Coxeter algebra `NC₃`.

`E₁ = H(E₀)` is cited ([weibel1994] §5.4), not formalised here. -/
theorem gb_spectral_sequence_first_page (R : Type*) [CommRing R] :
    (∀ {W : Type*} [Fintype W] (ℓ : W → ℤ) (c : W → W → W → R), IsLengthFiltered ℓ c →
      ∀ (p : ℤ) (k : ℕ) (f : (Fin k → W) → W → R), InF ℓ p f →
        InF ℓ p (coordDiff c f) ∧
        IsHomog ℓ p (proj ℓ p f) ∧
        (InF ℓ (p + 1) f ↔ proj ℓ p f = 0) ∧
        IsHomog ℓ p (coordDiff (topPart ℓ c) (proj ℓ p f)) ∧
        proj ℓ p (coordDiff c f) = coordDiff (topPart ℓ c) (proj ℓ p f)) ∧
    (∀ h : R, IsLengthFiltered LengthSpectralSequence.H3.len (LengthSpectralSequence.H3.heckeTbl h) ∧
      topPart LengthSpectralSequence.H3.len (LengthSpectralSequence.H3.heckeTbl h)
        = LengthSpectralSequence.H3.ncTbl) :=
  ⟨fun ℓ c hc p _ f hf =>
    ⟨coordDiff_inF hc hf, proj_isHomog ℓ p f, inF_succ_iff_proj_eq_zero hf,
      coordDiff_isHomog ℓ c (proj_isHomog ℓ p f), proj_coordDiff hc hf⟩,
   fun h => ⟨LengthSpectralSequence.H3.h3_isLengthFiltered h,
     LengthSpectralSequence.H3.h3_topPart_eq_ncTbl h⟩⟩

end QOU.BraidKnot
