import QOU.BraidsAndKnots.GBSpectralSequenceE1

/-!
# `QOU.BraidKnot.FirstPage` — `d ∘ d = 0` for the coordinate Hochschild complex, and `E₁ = H(E₀)` for the length spectral sequence of `H_{n+1}(R, q)` without hypotheses

LaTeX label: `prop:gb-spectral-sequence`, part (2)
(bean `qou-6ks0`). `GBSpectralSequenceE1` proves `E₁ ≅ H(E₀)` for the length filtration of the
Hochschild complex in coordinates (`coordDiff`), except that the inclusion
`B₀^p + Z₀^{p+1} ⊆ Z₁^p` (`inE1Denom_zr`), which makes the first page a quotient, takes
`d ∘ d = 0` as a hypothesis. This file proves `d ∘ d = 0` for every associative table of
structure constants, proves associativity for the Hecke and nil-Coxeter tables, and removes the
hypothesis.

**Setting (ring-first).** As in `GBSpectralSequenceFirstPage`: `c u w v` is the coefficient of
`b_v` in `b_u b_w` for a basis indexed by a finite `W`, over a commutative ring `R`, and a
`k`-cochain is `f : (Fin k → W) → W → R`. The table is **associative** (`IsAssocTable c`) when
`(b_a b_b) b_e = b_a (b_b b_e)` in coordinates:
`Σ_z c(a, b, z) c(z, e, v) = Σ_z c(b, e, z) c(a, z, v)`.

**Results.**

* `cofaceAltSum_cofaceAltSum` — for additive maps `δ_j : C^k → C^{k+1}` (`j ≤ k + 1`) with the
  cosimplicial identities `δ_j δ_i = δ_i δ_{j−1}` (`i < j`), the alternating sum
  `d = Σ_j (−1)^j δ_j` satisfies `d ∘ d = 0` (the standard cancellation; [weibel1994] §9.1
  for the Hochschild complex).
* `leftFace`, `innerFace`, `rightFace`, `coface` — the Hochschild cofaces in coordinates:
  `δ_0 f = x₀ f(x₁, …)`, `δ_{i+1} f = f(…, x_i x_{i+1}, …)`, `δ_{k+1} f = f(…, x_{k−1}) x_k`;
  `coordDiff_eq_altSum` — `coordDiff c` is their alternating sum.
* `coface_coface` — the cosimplicial identities, for an associative table: four of the seven
  cases are associativity (`innerFace_zero_leftFace`, `rightFace_leftFace`,
  `innerFace_succ_innerFace`, `rightFace_rightFace`), three are identities of index tuples
  (`innerFace_succ_leftFace`, `innerFace_innerFace`, `rightFace_innerFace`).
* `coordDiff_coordDiff` — **`d ∘ d = 0`** for every associative table.
* `topPart_isAssoc` — the graded algebra of an associative length-filtered algebra is
  associative.
* `HeckeExistenceData.heckeC_assoc` — **the constructed Hecke table is associative**: the
  operator `T_e ↦ (T_a T_b) T_e`, a combination of the `Λ_z`, commutes with every right
  operator `ρ_t`, as does `Λ_a Λ_b`, and the two agree on `T_1` (`eq_of_comm_rho`).
  `HeckeExistenceData.nilCoxeter_assoc` — so is the nil-Coxeter table.
* `hochschild_e1Denom_z1`, `hochschild_e1_eq_h_e0` — for an associative length-filtered algebra,
  `B₀^p + Z₀^{p+1} ⊆ Z₁^p` and the full `E₁ = H(E₀)` bijection, with no hypothesis left.
* `PermLength.permHeckeC_assoc`, `PermLength.nilCoxeter_assoc`,
  `PermLength.perm_hecke_coordDiff_coordDiff`, and
  `PermLength.perm_hecke_e1_eq_hh_nilCoxeter_full` — **for every `n`, `E₁^{p,k}` of the length
  spectral sequence of `H_{n+1}(R, q)` is `HH^k(NC_{n+1})_p`**, as a bijection whose
  well-definedness is now proved.
* `gb_spectral_sequence_length` — the block's `lean.ref`: part (1) of the proposition
  (`gb_spectral_sequence_filtration`) and part (2) (`perm_hecke_e1_eq_hh_nilCoxeter_full`) in one
  statement.

Ring-first: generic `CommRing R`, no field, no fraction, no matrix, no module API, no
`classical`; case splits are on natural-number and integer comparisons and on decidable
equality of `W`. Pre-transcription stage `T2`.
-/

namespace QOU.BraidKnot

namespace FirstPage

open LengthFiltration

section Alternating

variable {M : Type*} [AddCommGroup M]

/-- Splitting `Σ_{j ≤ n} Σ_{i < n}` into the parts `i < j` and `j ≤ i`. -/
theorem sum_range_triangle_split (G : ℕ → ℕ → M) (n : ℕ) :
    ∑ j ∈ Finset.range (n + 1), ∑ i ∈ Finset.range n, G j i
      = ∑ j ∈ Finset.range (n + 1), ∑ i ∈ Finset.range j, G j i
        + ∑ i ∈ Finset.range n, ∑ j ∈ Finset.range (i + 1), G j i := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h1 : ∑ j ∈ Finset.range (n + 1 + 1), ∑ i ∈ Finset.range (n + 1), G j i
        = ∑ j ∈ Finset.range (n + 1 + 1), (∑ i ∈ Finset.range n, G j i + G j n) :=
      Finset.sum_congr rfl (fun j _ => Finset.sum_range_succ _ _)
    rw [h1, Finset.sum_add_distrib, Finset.sum_range_succ (fun j => ∑ i ∈ Finset.range n, G j i),
      ih, Finset.sum_range_succ (fun j => ∑ i ∈ Finset.range j, G j i) (n + 1),
      Finset.sum_range_succ (fun i => ∑ j ∈ Finset.range (i + 1), G j i) n,
      Finset.sum_range_succ (fun i => G (n + 1) i) n,
      Finset.sum_range_succ (fun j => G j n) (n + 1)]
    abel

variable {C : ℕ → Type*} [∀ k, AddCommGroup (C k)]

/-- The alternating sum `Σ_{j ≤ k+1} (-1)^j δ_j` of coface maps. -/
def cofaceAltSum (δ : ∀ k, ℕ → C k →+ C (k + 1)) (k : ℕ) (x : C k) : C (k + 1) :=
  ∑ j ∈ Finset.range (k + 2), ((-1 : ℤ) ^ j) • δ k j x

/-- **`d ∘ d = 0` for an alternating sum of cofaces** satisfying the cosimplicial identities
`δ_j δ_i = δ_i δ_{j−1}` (`i < j`): the terms `i < j` cancel against the terms `j ≤ i`. -/
theorem cofaceAltSum_cofaceAltSum (δ : ∀ k, ℕ → C k →+ C (k + 1))
    (hδ : ∀ k i j (x : C k), i < j → j ≤ k + 2 →
      δ (k + 1) j (δ k i x) = δ (k + 1) i (δ k (j - 1) x))
    (k : ℕ) (x : C k) : cofaceAltSum δ (k + 1) (cofaceAltSum δ k x) = 0 := by
  unfold cofaceAltSum
  simp only [map_sum, map_zsmul, Finset.smul_sum, smul_smul]
  rw [sum_range_triangle_split (fun j i => ((-1 : ℤ) ^ j * (-1) ^ i) • δ (k + 1) j (δ k i x)) (k + 2)]
  rw [Finset.sum_range_succ', Finset.sum_range_zero, add_zero]
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_eq_zero (fun j hj => ?_)
  rw [Finset.mem_range] at hj
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_eq_zero (fun i hi => ?_)
  rw [Finset.mem_range] at hi
  rw [hδ k i (j + 1) x (by omega) (by omega), Nat.add_sub_cancel, pow_succ]
  rw [← add_smul]
  have : (-1 : ℤ) ^ j * -1 * (-1) ^ i + (-1) ^ i * (-1) ^ j = 0 := by ring
  rw [this, zero_smul]

end Alternating

section Cofaces

variable {R : Type*} [CommRing R] {W : Type*}

/-- The entries of an inner face: `(x₀, …, x_{i−1}, u, x_{i+2}, …)`. -/
theorem faceWith_apply {k : ℕ} (i : Fin k) (x : Fin (k + 1) → W) (u : W) (m : Fin k) :
    faceWith (fun _ _ => u) i x m
      = if m.val < i.val then x m.castSucc else if m.val = i.val then u else x m.succ := by
  unfold faceWith Fin.removeNth Fin.succAbove
  by_cases h1 : m.val < i.val
  · have hc : m.castSucc < i.succ := by rw [Fin.lt_def]; simp; omega
    have hne : m.castSucc ≠ i.castSucc := by intro e; rw [Fin.ext_iff] at e; simp at e; omega
    rw [if_pos hc, if_pos h1, Function.update_of_ne hne]
  · by_cases h2 : m.val = i.val
    · have hc : m.castSucc < i.succ := by rw [Fin.lt_def]; simp; omega
      have he : m.castSucc = i.castSucc := by rw [Fin.ext_iff]; simp; omega
      rw [if_pos hc, if_neg h1, if_pos h2, he, Function.update_self]
    · have hc : ¬ m.castSucc < i.succ := by rw [Fin.lt_def]; simp; omega
      have hne : m.succ ≠ i.castSucc := by intro e; rw [Fin.ext_iff] at e; simp at e; omega
      rw [if_neg hc, if_neg h1, if_neg h2, Function.update_of_ne hne]

/-- Associativity of the structure constants: `(b_a b_b) b_e = b_a (b_b b_e)`, coefficient of
`b_v`. -/
def IsAssocTable [Fintype W] (c : W → W → W → R) : Prop :=
  ∀ a b e v, ∑ z, c a b z * c z e v = ∑ z, c b e z * c a z v

variable [Fintype W]

/-- Coface `δ_0`: `(δ_0 f)(x₀, …, x_k) = x₀ f(x₁, …, x_k)`. -/
def leftFace (c : W → W → W → R) {k : ℕ} (f : (Fin k → W) → W → R) :
    (Fin (k + 1) → W) → W → R :=
  fun x v => ∑ z, c (x 0) z v * f (Fin.tail x) z

/-- Coface `δ_{k+1}`: `(δ_{k+1} f)(x₀, …, x_k) = f(x₀, …, x_{k-1}) x_k`. -/
def rightFace (c : W → W → W → R) {k : ℕ} (f : (Fin k → W) → W → R) :
    (Fin (k + 1) → W) → W → R :=
  fun x v => ∑ z, f (Fin.init x) z * c z (x (Fin.last k)) v

/-- Coface `δ_{m+1}`: `(δ_{m+1} f)(x₀, …, x_k) = f(…, x_m x_{m+1}, …)`. -/
def innerFace (c : W → W → W → R) {k : ℕ} (m : Fin k) (f : (Fin k → W) → W → R) :
    (Fin (k + 1) → W) → W → R :=
  fun x v => ∑ u, c (x m.castSucc) (x m.succ) u * f (faceWith (fun _ _ => u) m x) v

/-- Regrouping a double sum by its second index. -/
theorem sum_sum_mul_congr {A B : W → W → R} {g : W → R}
    (h : ∀ t, ∑ u, A u t = ∑ u, B u t) :
    ∑ u, ∑ t, A u t * g t = ∑ u, ∑ t, B u t * g t := by
  rw [Finset.sum_comm, Finset.sum_comm (f := fun u t => B u t * g t)]
  refine Finset.sum_congr rfl (fun t _ => ?_)
  rw [← Finset.sum_mul, ← Finset.sum_mul, h t]

variable {c : W → W → W → R}

/-- `δ_1 δ_0 = δ_0 δ_0`. -/
theorem innerFace_zero_leftFace (hc : IsAssocTable c) {k : ℕ} (f : (Fin k → W) → W → R) :
    innerFace c (0 : Fin (k + 1)) (leftFace c f) = leftFace c (leftFace c f) := by
  funext x v
  have ht : ∀ u, Fin.tail (faceWith (fun _ _ => u) (0 : Fin (k + 1)) x) = Fin.tail (Fin.tail x) := by
    intro u; funext m
    simp only [Fin.tail, faceWith_apply]
    rw [if_neg (by simp), if_neg (by simp)]
  have h0 : ∀ u, faceWith (fun _ _ => u) (0 : Fin (k + 1)) x 0 = u := by
    intro u; rw [faceWith_apply, if_neg (by simp), if_pos rfl]
  simp only [innerFace, leftFace, ht, h0, Finset.mul_sum]
  calc ∑ u, ∑ t, c (x (Fin.castSucc 0)) (x (Fin.succ 0)) u * (c u t v * f (Fin.tail (Fin.tail x)) t)
      = ∑ u, ∑ t, (c (x 0) (x 1) u * c u t v) * f (Fin.tail (Fin.tail x)) t :=
        Finset.sum_congr rfl (fun _ _ => Finset.sum_congr rfl (fun _ _ => by
          rw [mul_assoc]; rfl))
    _ = ∑ u, ∑ t, (c (x 1) t u * c (x 0) u v) * f (Fin.tail (Fin.tail x)) t :=
        sum_sum_mul_congr (fun t => hc _ _ _ _)
    _ = _ := Finset.sum_congr rfl (fun _ _ => Finset.sum_congr rfl (fun _ _ => by
          simp only [Fin.tail, Fin.succ_zero_eq_one]; ring))

/-- `δ_{m+2} δ_0 = δ_0 δ_{m+1}`. -/
theorem innerFace_succ_leftFace {k : ℕ} (m : Fin k) (f : (Fin k → W) → W → R) :
    innerFace c m.succ (leftFace c f) = leftFace c (innerFace c m f) := by
  funext x v
  have ht : ∀ u, Fin.tail (faceWith (fun _ _ => u) m.succ x)
      = faceWith (fun _ _ => u) m (Fin.tail x) := by
    intro u; funext j
    simp only [Fin.tail, faceWith_apply, Fin.val_succ]
    split_ifs <;> first | rfl | omega
  have h0 : ∀ u, faceWith (fun _ _ => u) m.succ x 0 = x 0 := by
    intro u; rw [faceWith_apply, if_pos (by simp)]; rfl
  simp only [innerFace, leftFace, ht, h0, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl (fun _ _ => Finset.sum_congr rfl (fun _ _ => ?_))
  simp only [Fin.tail, Fin.succ_castSucc]
  ring

/-- `δ_{k+2} δ_0 = δ_0 δ_{k+1}`. -/
theorem rightFace_leftFace (hc : IsAssocTable c) {k : ℕ} (f : (Fin k → W) → W → R) :
    rightFace c (leftFace c f) = leftFace c (rightFace c f) := by
  funext x v
  have hti : Fin.tail (Fin.init x) = Fin.init (Fin.tail x) := by
    funext j; simp only [Fin.tail, Fin.init, Fin.succ_castSucc]
  have hl : Fin.tail x (Fin.last k) = x (Fin.last (k + 1)) := by
    simp only [Fin.tail, Fin.succ_last]
  have h0 : Fin.init x 0 = x 0 := rfl
  simp only [rightFace, leftFace, hti, hl, h0, Finset.mul_sum, Finset.sum_mul]
  calc ∑ z, ∑ t, c (x 0) t z * f (Fin.init (Fin.tail x)) t * c z (x (Fin.last (k + 1))) v
      = ∑ z, ∑ t, (c (x 0) t z * c z (x (Fin.last (k + 1))) v) * f (Fin.init (Fin.tail x)) t :=
        Finset.sum_congr rfl (fun _ _ => Finset.sum_congr rfl (fun _ _ => by ring))
    _ = ∑ z, ∑ t, (c t (x (Fin.last (k + 1))) z * c (x 0) z v) * f (Fin.init (Fin.tail x)) t :=
        sum_sum_mul_congr (fun t => hc _ _ _ _)
    _ = _ := Finset.sum_congr rfl (fun _ _ => Finset.sum_congr rfl (fun _ _ => by ring))

/-- `δ_{m+2} δ_{m+1} = δ_{m+1} δ_{m+1}`. -/
theorem innerFace_succ_innerFace (hc : IsAssocTable c) {k : ℕ} (m : Fin k) (f : (Fin k → W) → W → R) :
    innerFace c m.succ (innerFace c m f) = innerFace c m.castSucc (innerFace c m f) := by
  funext x v
  let G : W → Fin k → W := fun t j =>
    if j.val < m.val then x j.castSucc.castSucc else if j.val = m.val then t else x j.succ.succ
  have hL : ∀ u t, faceWith (fun _ _ => t) m (faceWith (fun _ _ => u) m.succ x) = G t := by
    intro u t; funext j
    simp only [G, faceWith_apply, Fin.val_succ, Fin.coe_castSucc]
    split_ifs <;> first | rfl | omega
  have hR : ∀ u t, faceWith (fun _ _ => t) m (faceWith (fun _ _ => u) m.castSucc x) = G t := by
    intro u t; funext j
    simp only [G, faceWith_apply, Fin.val_succ, Fin.coe_castSucc]
    split_ifs <;> first | rfl | omega
  have hL1 : ∀ u, faceWith (fun _ _ => u) m.succ x m.castSucc = x m.castSucc.castSucc := by
    intro u; rw [faceWith_apply, if_pos (by simp)]
  have hL2 : ∀ u, faceWith (fun _ _ => u) m.succ x m.succ = u := by
    intro u; rw [faceWith_apply, if_neg (by simp), if_pos rfl]
  have hR1 : ∀ u, faceWith (fun _ _ => u) m.castSucc x m.castSucc = u := by
    intro u; rw [faceWith_apply, if_neg (by simp), if_pos rfl]
  have hR2 : ∀ u, faceWith (fun _ _ => u) m.castSucc x m.succ = x m.succ.succ := by
    intro u; rw [faceWith_apply, if_neg (by simp), if_neg (by simp)]
  simp only [innerFace, hL, hR, hL1, hL2, hR1, hR2, Finset.mul_sum, Fin.succ_castSucc]
  calc ∑ u, ∑ t, c (x m.succ.castSucc) (x m.succ.succ) u * (c (x m.castSucc.castSucc) u t * f (G t) v)
      = ∑ u, ∑ t, (c (x m.succ.castSucc) (x m.succ.succ) u * c (x m.castSucc.castSucc) u t)
          * f (G t) v :=
        Finset.sum_congr rfl (fun _ _ => Finset.sum_congr rfl (fun _ _ => by ring))
    _ = ∑ u, ∑ t, (c (x m.castSucc.castSucc) (x m.succ.castSucc) u * c u (x m.succ.succ) t)
          * f (G t) v :=
        sum_sum_mul_congr (fun t => (hc _ _ _ _).symm)
    _ = _ := Finset.sum_congr rfl (fun _ _ => Finset.sum_congr rfl (fun _ _ => by ring))

/-- `δ_{b+2} δ_{a+1} = δ_{a+1} δ_{b+1}` for `a < b`. -/
theorem innerFace_innerFace {k : ℕ} (a b : Fin k) (hab : a.val < b.val) (f : (Fin k → W) → W → R) :
    innerFace c b.succ (innerFace c a f) = innerFace c a.castSucc (innerFace c b f) := by
  funext x v
  have hT : ∀ u t, faceWith (fun _ _ => t) a (faceWith (fun _ _ => u) b.succ x)
      = faceWith (fun _ _ => u) b (faceWith (fun _ _ => t) a.castSucc x) := by
    intro u t; funext m
    simp only [faceWith_apply, Fin.coe_castSucc, Fin.val_succ]
    split_ifs <;> first | rfl | omega
  have hL1 : ∀ u, faceWith (fun _ _ => u) b.succ x a.castSucc = x a.castSucc.castSucc := by
    intro u; rw [faceWith_apply, if_pos (by simp; omega)]
  have hL2 : ∀ u, faceWith (fun _ _ => u) b.succ x a.succ = x a.succ.castSucc := by
    intro u; rw [faceWith_apply, if_pos (by simp; omega)]
  have hR1 : ∀ t, faceWith (fun _ _ => t) a.castSucc x b.castSucc = x b.castSucc.succ := by
    intro t; rw [faceWith_apply, if_neg (by simp; omega), if_neg (by simp; omega)]
  have hR2 : ∀ t, faceWith (fun _ _ => t) a.castSucc x b.succ = x b.succ.succ := by
    intro t; rw [faceWith_apply, if_neg (by simp; omega), if_neg (by simp; omega)]
  simp only [innerFace, hT, hL1, hL2, hR1, hR2, Finset.mul_sum, Fin.succ_castSucc]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl (fun _ _ => Finset.sum_congr rfl (fun _ _ => ?_))
  ring

/-- `δ_{k+2} δ_{m+1} = δ_{m+1} δ_{k+1}`. -/
theorem rightFace_innerFace {k : ℕ} (m : Fin k) (f : (Fin k → W) → W → R) :
    rightFace c (innerFace c m f) = innerFace c m.castSucc (rightFace c f) := by
  funext x v
  have hI : ∀ u, Fin.init (faceWith (fun _ _ => u) m.castSucc x)
      = faceWith (fun _ _ => u) m (Fin.init x) := by
    intro u; funext j
    simp only [Fin.init, faceWith_apply, Fin.coe_castSucc]
    split_ifs <;> rfl
  have hl : ∀ u, faceWith (fun _ _ => u) m.castSucc x (Fin.last k) = x (Fin.last (k + 1)) := by
    intro u; rw [faceWith_apply, if_neg (by simp), if_neg (by simp; omega)]; rfl
  simp only [rightFace, innerFace, hI, hl, Finset.mul_sum, Finset.sum_mul, Fin.init,
    Fin.succ_castSucc]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl (fun _ _ => Finset.sum_congr rfl (fun _ _ => ?_))
  ring

/-- `δ_{k+2} δ_{k+1} = δ_{k+1} δ_{k+1}`. -/
theorem rightFace_rightFace (hc : IsAssocTable c) {k : ℕ} (f : (Fin k → W) → W → R) :
    rightFace c (rightFace c f) = innerFace c (Fin.last k) (rightFace c f) := by
  funext x v
  have hI : ∀ u, Fin.init (faceWith (fun _ _ => u) (Fin.last k) x) = Fin.init (Fin.init x) := by
    intro u; funext j
    simp only [Fin.init, faceWith_apply, Fin.coe_castSucc, Fin.val_last]
    rw [if_pos (by omega)]
  have hl : ∀ u, faceWith (fun _ _ => u) (Fin.last k) x (Fin.last k) = u := by
    intro u; rw [faceWith_apply, if_neg (by simp), if_pos rfl]
  have hil : Fin.init x (Fin.last k) = x (Fin.last k).castSucc := rfl
  simp only [rightFace, innerFace, hI, hl, hil, Finset.mul_sum, Finset.sum_mul, Fin.succ_last]
  calc ∑ z, ∑ t, f (Fin.init (Fin.init x)) t * c t (x (Fin.last k).castSucc) z
        * c z (x (Fin.last (k + 1))) v
      = ∑ z, ∑ t, (c t (x (Fin.last k).castSucc) z * c z (x (Fin.last (k + 1))) v)
          * f (Fin.init (Fin.init x)) t :=
        Finset.sum_congr rfl (fun _ _ => Finset.sum_congr rfl (fun _ _ => by ring))
    _ = ∑ z, ∑ t, (c (x (Fin.last k).castSucc) (x (Fin.last (k + 1))) z * c t z v)
          * f (Fin.init (Fin.init x)) t :=
        sum_sum_mul_congr (fun t => hc _ _ _ _)
    _ = _ := Finset.sum_congr rfl (fun _ _ => Finset.sum_congr rfl (fun _ _ => by ring))

/-- The coface maps of the Hochschild complex, indexed by `j ≤ k + 1`: `δ_0` (left action),
`δ_j` for `1 ≤ j ≤ k` (multiply entries `j − 1` and `j`), `δ_{k+1}` (right action). -/
def coface (c : W → W → W → R) (k j : ℕ) (f : (Fin k → W) → W → R) :
    (Fin (k + 1) → W) → W → R :=
  if hj0 : j = 0 then leftFace c f
  else if hj : j ≤ k then innerFace c ⟨j - 1, by omega⟩ f
  else rightFace c f

/-- Each coface is additive. -/
theorem coface_add (c : W → W → W → R) (k j : ℕ) (f g : (Fin k → W) → W → R) :
    coface c k j (f + g) = coface c k j f + coface c k j g := by
  funext x v
  unfold coface
  split_ifs <;>
    simp only [leftFace, innerFace, rightFace, Pi.add_apply, mul_add, add_mul,
      Finset.sum_add_distrib]

/-- The coface map as an additive map. -/
def cofaceHom (c : W → W → W → R) (k j : ℕ) :
    ((Fin k → W) → W → R) →+ ((Fin (k + 1) → W) → W → R) where
  toFun := coface c k j
  map_zero' := by
    funext x v
    unfold coface
    split_ifs <;> simp [leftFace, innerFace, rightFace]
  map_add' := coface_add c k j

/-- `δ_0` is the left face. -/
theorem coface_zero (c : W → W → W → R) {k : ℕ} (f : (Fin k → W) → W → R) :
    coface c k 0 f = leftFace c f := by
  unfold coface; rw [dif_pos rfl]

/-- `δ_{k+1}` is the right face. -/
theorem coface_eq_right (c : W → W → W → R) {k j : ℕ} (hj : j = k + 1)
    (f : (Fin k → W) → W → R) : coface c k j f = rightFace c f := by
  unfold coface; rw [dif_neg (by omega), dif_neg (by omega)]

/-- `δ_{i+1}` is the `i`-th inner face. -/
theorem coface_eq_inner (c : W → W → W → R) {k j : ℕ} (i : Fin k) (hi : i.val + 1 = j)
    (f : (Fin k → W) → W → R) : coface c k j f = innerFace c i f := by
  unfold coface
  rw [dif_neg (by omega), dif_pos (by omega)]
  congr 1
  exact Fin.ext (by simp; omega)

/-- **The cosimplicial identities** `δ_j δ_i = δ_i δ_{j−1}` for `i < j`, for an associative
table. -/
theorem coface_coface (hc : IsAssocTable c) (k i j : ℕ) (f : (Fin k → W) → W → R)
    (hij : i < j) (hj : j ≤ k + 2) :
    coface c (k + 1) j (coface c k i f) = coface c (k + 1) i (coface c k (j - 1) f) := by
  rcases Nat.eq_zero_or_pos i with hi0 | hi0
  · subst hi0
    rcases Nat.lt_or_ge j 2 with hj2 | hj2
    · -- `j = 1`
      rw [coface_zero c f, coface_eq_inner c (0 : Fin (k + 1)) (by simp; omega),
        show j - 1 = 0 by omega, coface_zero c f, coface_zero c (leftFace c f)]
      exact innerFace_zero_leftFace hc f
    · rcases Nat.lt_or_ge j (k + 2) with hjk | hjk
      · -- `2 ≤ j ≤ k + 1`
        let m : Fin k := ⟨j - 2, by omega⟩
        rw [coface_zero c f, coface_eq_inner c m.succ (by simp [m]; omega),
          coface_eq_inner c m (show m.val + 1 = j - 1 by simp [m]; omega), coface_zero]
        exact innerFace_succ_leftFace m f
      · -- `j = k + 2`
        rw [coface_zero c f, coface_eq_right c (show j = k + 1 + 1 by omega),
          coface_eq_right c (show j - 1 = k + 1 by omega), coface_zero]
        exact rightFace_leftFace hc f
  · rcases Nat.lt_or_ge i (k + 1) with hik | hik
    · let m : Fin k := ⟨i - 1, by omega⟩
      rcases Nat.lt_or_ge j (i + 2) with hj1 | hj1
      · -- `j = i + 1`
        rw [coface_eq_inner c m (show m.val + 1 = i by simp [m]; omega),
          coface_eq_inner c m.succ (show m.succ.val + 1 = j by simp [m]; omega),
          coface_eq_inner c m (show m.val + 1 = j - 1 by simp [m]; omega),
          coface_eq_inner c m.castSucc (show m.castSucc.val + 1 = i by simp [m]; omega)]
        exact innerFace_succ_innerFace hc m f
      · rcases Nat.lt_or_ge j (k + 2) with hjk | hjk
        · -- `i + 2 ≤ j ≤ k + 1`
          let b : Fin k := ⟨j - 2, by omega⟩
          rw [coface_eq_inner c m (show m.val + 1 = i by simp [m]; omega),
            coface_eq_inner c b.succ (show b.succ.val + 1 = j by simp [b]; omega),
            coface_eq_inner c b (show b.val + 1 = j - 1 by simp [b]; omega),
            coface_eq_inner c m.castSucc (show m.castSucc.val + 1 = i by simp [m]; omega)]
          exact innerFace_innerFace m b (by simp [m, b]; omega) f
        · -- `j = k + 2`
          rw [coface_eq_inner c m (show m.val + 1 = i by simp [m]; omega),
            coface_eq_right c (show j = k + 1 + 1 by omega),
            coface_eq_right c (show j - 1 = k + 1 by omega),
            coface_eq_inner c m.castSucc (show m.castSucc.val + 1 = i by simp [m]; omega)]
          exact rightFace_innerFace m f
    · -- `i = k + 1`, `j = k + 2`
      rw [coface_eq_right c (show i = k + 1 by omega),
        coface_eq_right c (show j = k + 1 + 1 by omega),
        coface_eq_right c (show j - 1 = k + 1 by omega),
        coface_eq_inner c (Fin.last k) (show (Fin.last k).val + 1 = i by simp; omega)]
      exact rightFace_rightFace hc f

/-- `δ_{i+1}` is the `i`-th inner face. -/
theorem coface_inner (c : W → W → W → R) {k : ℕ} (i : Fin k) (f : (Fin k → W) → W → R) :
    coface c k (i.val + 1) f = innerFace c i f :=
  coface_eq_inner c i rfl f

/-- `δ_{k+1}` is the right face. -/
theorem coface_last (c : W → W → W → R) {k : ℕ} (f : (Fin k → W) → W → R) :
    coface c k (k + 1) f = rightFace c f :=
  coface_eq_right c rfl f

/-- The coordinate Hochschild coboundary is the alternating sum of the cofaces. -/
theorem coordDiff_eq_altSum (c : W → W → W → R) {k : ℕ} (f : (Fin k → W) → W → R) :
    coordDiff c f = cofaceAltSum (fun k j => cofaceHom c k j) k f := by
  funext x v
  unfold cofaceAltSum
  rw [Finset.sum_range_succ, Finset.sum_range_succ', Finset.sum_range]
  simp only [Pi.add_apply, Finset.sum_apply, Pi.smul_apply, cofaceHom, AddMonoidHom.coe_mk,
    ZeroHom.coe_mk, coface_zero, coface_last, coface_inner]
  simp only [zsmul_eq_mul, Int.cast_pow, Int.cast_neg, Int.cast_one, pow_zero, one_mul]
  unfold coordDiff leftFace innerFace rightFace
  ring

/-- **`d ∘ d = 0`** for the coordinate Hochschild coboundary of an associative table. -/
theorem coordDiff_coordDiff (hc : IsAssocTable c) {k : ℕ} (f : (Fin k → W) → W → R) :
    coordDiff c (coordDiff c f) = 0 := by
  rw [coordDiff_eq_altSum, coordDiff_eq_altSum]
  exact cofaceAltSum_cofaceAltSum _ (fun k i j x hij hj => coface_coface hc k i j x hij hj) k f

end Cofaces

/-! ## Associativity of the graded table, the Hecke table and the nil-Coxeter table -/

section Assoc

variable {R : Type*} [CommRing R] {W : Type*} [Fintype W]

/-- **The graded algebra of an associative length-filtered algebra is associative.** -/
theorem topPart_isAssoc {ℓ : W → ℤ} {c : W → W → W → R} (hf : IsLengthFiltered ℓ c)
    (hc : IsAssocTable c) : IsAssocTable (topPart ℓ c) := by
  intro a b e v
  by_cases hv : ℓ v = ℓ a + ℓ b + ℓ e
  · have hL : ∀ z, topPart ℓ c a b z * topPart ℓ c z e v = c a b z * c z e v := by
      intro z
      unfold topPart
      by_cases h1 : ℓ z = ℓ a + ℓ b
      · rw [if_pos h1, if_pos (by omega)]
      · rw [if_neg h1, zero_mul]
        rcases lt_or_gt_of_ne h1 with hlt | hgt
        · rw [hf z e v (by omega), mul_zero]
        · rw [hf a b z (by omega), zero_mul]
    have hR : ∀ z, topPart ℓ c b e z * topPart ℓ c a z v = c b e z * c a z v := by
      intro z
      unfold topPart
      by_cases h1 : ℓ z = ℓ b + ℓ e
      · rw [if_pos h1, if_pos (by omega)]
      · rw [if_neg h1, zero_mul]
        rcases lt_or_gt_of_ne h1 with hlt | hgt
        · rw [hf a z v (by omega), mul_zero]
        · rw [hf b e z (by omega), zero_mul]
    simp only [hL, hR]
    exact hc a b e v
  · have hL : ∀ z, topPart ℓ c a b z * topPart ℓ c z e v = 0 := by
      intro z
      unfold topPart
      by_cases h1 : ℓ z = ℓ a + ℓ b
      · rw [if_neg (show ¬ ℓ v = ℓ z + ℓ e by omega), mul_zero]
      · rw [if_neg h1, zero_mul]
    have hR : ∀ z, topPart ℓ c b e z * topPart ℓ c a z v = 0 := by
      intro z
      unfold topPart
      by_cases h1 : ℓ z = ℓ b + ℓ e
      · rw [if_neg (show ¬ ℓ v = ℓ a + ℓ z by omega), mul_zero]
      · rw [if_neg h1, zero_mul]
    simp only [hL, hR]

variable [DecidableEq W] {I : Type*} {D : CoxeterLengthData W I}

namespace HeckeExistenceData

variable (H : HeckeExistenceData D) (h : R)

/-- **`T_a T_b` acts as `Λ_a Λ_b`:** the operator `T_e ↦ (T_a T_b) T_e` is
`T_e ↦ T_a (T_b T_e)`. Both commute with every right operator `ρ_t` and agree on `T_1`
(`eq_of_comm_rho`). -/
theorem heckeC_assoc : IsAssocTable (heckeC H h) := by
  intro a b e v
  unfold heckeC
  let K : W → W → R := fun e v => ∑ z, heckeOp H h a b z * heckeOp H h z e v
  have hK : ∀ t, kcomp (rhoK D h t) K = kcomp K (rhoK D h t) := by
    intro t
    funext x y
    have key : ∀ z, ∑ w, rhoK D h t x w * heckeOp H h z w y
        = ∑ w, heckeOp H h z x w * rhoK D h t w y :=
      fun z => congrFun (congrFun (heckeOp_comm_rho H h _ z rfl t) x) y
    simp only [kcomp, K, Finset.mul_sum, Finset.sum_mul]
    rw [Finset.sum_comm]
    conv_rhs => rw [Finset.sum_comm]
    refine Finset.sum_congr rfl (fun z _ => ?_)
    calc ∑ w, rhoK D h t x w * (heckeOp H h a b z * heckeOp H h z w y)
        = heckeOp H h a b z * ∑ w, rhoK D h t x w * heckeOp H h z w y := by
          rw [Finset.mul_sum]; exact Finset.sum_congr rfl (fun _ _ => by ring)
      _ = heckeOp H h a b z * ∑ w, heckeOp H h z x w * rhoK D h t w y := by rw [key z]
      _ = _ := by rw [Finset.mul_sum]; exact Finset.sum_congr rfl (fun _ _ => by ring)
  have hG : ∀ t, kcomp (rhoK D h t) (kcomp (heckeOp H h b) (heckeOp H h a))
      = kcomp (kcomp (heckeOp H h b) (heckeOp H h a)) (rhoK D h t) := by
    intro t
    rw [← kcomp_assoc, heckeOp_comm_rho H h _ b rfl t, kcomp_assoc,
      heckeOp_comm_rho H h _ a rfl t, kcomp_assoc]
  have h1 : ∀ y, K D.one y = kcomp (heckeOp H h b) (heckeOp H h a) D.one y := by
    intro y
    simp only [K, kcomp, heckeOp_one_row H h _ _ rfl, dl, mul_ite, _root_.mul_one, mul_zero,
      ite_mul, one_mul, zero_mul, Finset.sum_ite_eq, Finset.sum_ite_eq', Finset.mem_univ,
      if_true]
  exact eq_of_comm_rho H h hK hG h1 _ e rfl v

include H in
/-- **The nil-Coxeter table is associative**, as the graded algebra of the Hecke table. -/
theorem nilCoxeter_assoc : IsAssocTable (nilCoxeterTable D : W → W → W → R) := by
  rw [← (isHeckeTable H (0 : R)).topPart_eq_nilCoxeter]
  exact topPart_isAssoc (isHeckeTable H (0 : R)).isLengthFiltered (heckeC_assoc H 0)

end HeckeExistenceData

end Assoc

/-! ## `E₁ = H(E₀)` without hypotheses -/

section Hochschild

variable {R : Type*} [CommRing R] {W : Type*} [Fintype W]

/-- **The first page is defined:** for an associative length-filtered algebra,
`B₀^p + Z₀^{p+1} ⊆ Z₁^p` in the Hochschild complex. -/
theorem hochschild_e1Denom_z1 {ℓ : W → ℤ} {c : W → W → W → R} (hf : IsLengthFiltered ℓ c)
    (hc : IsAssocTable c) {p : ℤ} {k : ℕ} {x : (Fin (k + 1) → W) → W → R}
    (hx : E1Denom ℓ c p k x) : Z1 ℓ c p (k + 1) x :=
  inE1Denom_zr (inFSub_coordDiff hf) (fun _ y => coordDiff_coordDiff hc y)
    (fun p k => inFSub_anti ℓ p k) hx

/-- **`E₁^{p,k}(A) ≅ HH^k(B)_p`, unconditional**, for an associative length-filtered algebra `A`
with graded algebra `B = gr_L A`: the denominator `B₀^p + Z₀^{p+1}` lies in `Z₁^p`, and the
weight-`p` projection induces a bijection from `E₁^{p,k}` onto the weight-`p` Hochschild
cohomology of `B` (parts as in `hochschild_e1_eq_hh`). Both complexes are complexes:
`d_A ∘ d_A = 0` and `d_B ∘ d_B = 0`. -/
theorem hochschild_e1_eq_h_e0 {ℓ : W → ℤ} {c : W → W → W → R} (hf : IsLengthFiltered ℓ c)
    (hc : IsAssocTable c) (p : ℤ) :
    (∀ k (f : (Fin k → W) → W → R), coordDiff c (coordDiff c f) = 0) ∧
    (∀ k (f : (Fin k → W) → W → R),
      coordDiff (topPart ℓ c) (coordDiff (topPart ℓ c) f) = 0) ∧
    (∀ k (x : (Fin (k + 1) → W) → W → R), E1Denom ℓ c p k x → Z1 ℓ c p (k + 1) x) ∧
    (∀ k (x : (Fin k → W) → W → R), Z1 ℓ c p k x →
      IsHomog ℓ p (proj ℓ p x) ∧ coordDiff (topPart ℓ c) (proj ℓ p x) = 0) ∧
    (∀ k (g : (Fin k → W) → W → R), IsHomog ℓ p g → coordDiff (topPart ℓ c) g = 0 →
      ∃ x, Z1 ℓ c p k x ∧ proj ℓ p x = g) ∧
    (∀ k (x : (Fin (k + 1) → W) → W → R), Z1 ℓ c p (k + 1) x →
      ((∃ g, proj ℓ p x = coordDiff (topPart ℓ c) g) ↔ E1Denom ℓ c p k x)) ∧
    (∀ x : (Fin 0 → W) → W → R, Z1 ℓ c p 0 x →
      (proj ℓ p x = 0 ↔
        Zr (fun k => coordDiffHom c k) (fun p k => inFSub ℓ p k) 0 (p + 1) 0 x)) :=
  ⟨fun _ f => coordDiff_coordDiff hc f,
   fun _ f => coordDiff_coordDiff (topPart_isAssoc hf hc) f,
   fun _ _ hx => hochschild_e1Denom_z1 hf hc hx,
   hochschild_e1_eq_hh hf p⟩

end Hochschild

/-! ## The length spectral sequence of `H_{n+1}(R, q)` -/

namespace PermLength

variable {R : Type*} [CommRing R]

/-- **The Hecke table of `H_{n+1}(R, q)` is associative.** -/
theorem permHeckeC_assoc (n : ℕ) (h : R) : IsAssocTable (permHeckeC n h) :=
  (permExistenceData n).heckeC_assoc h

/-- **The nil-Coxeter table of `NC_{n+1}` is associative.** -/
theorem nilCoxeter_assoc (n : ℕ) :
    IsAssocTable (nilCoxeterTable (permLengthData n) :
      Equiv.Perm (Fin (n + 1)) → Equiv.Perm (Fin (n + 1)) → Equiv.Perm (Fin (n + 1)) → R) :=
  (permExistenceData n).nilCoxeter_assoc

/-- **`d ∘ d = 0`** for the Hochschild complexes of `H_{n+1}(R, q)` and of `NC_{n+1}`. -/
theorem perm_hecke_coordDiff_coordDiff (n : ℕ) (h : R) {k : ℕ}
    (f : (Fin k → Equiv.Perm (Fin (n + 1))) → Equiv.Perm (Fin (n + 1)) → R) :
    coordDiff (permHeckeC n h) (coordDiff (permHeckeC n h) f) = 0 ∧
      coordDiff (nilCoxeterTable (permLengthData n))
        (coordDiff (nilCoxeterTable (permLengthData n)) f) = 0 :=
  ⟨coordDiff_coordDiff (permHeckeC_assoc n h) f, coordDiff_coordDiff (nilCoxeter_assoc n) f⟩

/-- **`E₁` of the length spectral sequence of `H_{n+1}(R, q)` is the weight-`p` Hochschild
cohomology of the nil-Coxeter algebra, for every `n`, with no hypothesis.** For the Hecke
structure constants `permHeckeC n h` of `H_{n+1}(R, q)` (`h = q − q⁻¹`) and the length
filtration, Weibel's first page `E₁^{p,k} = Z₁^{p,k} / (B₀^{p,k} + Z₀^{p+1,k})`:

0. is defined: `B₀^p + Z₀^{p+1} ⊆ Z₁^p` (from `d ∘ d = 0`, `perm_hecke_coordDiff_coordDiff`);
1. maps, by `π = proj p`, into the weight-`p` `d_{NC}`-cocycles;
2. onto them;
3. with kernel exactly `B₀^p + Z₀^{p+1}` (`proj p x` is a nil-Coxeter coboundary iff
   `x ∈ B₀^p + Z₀^{p+1}`);
4. and in degree `0`, `proj p x = 0` iff `x ∈ Z₀^{p+1}`.

So `π` induces the bijection `E₁^{p,k} ≅ HH^k(NC_{n+1})_p` ([weibel1994] §5.4). -/
theorem perm_hecke_e1_eq_hh_nilCoxeter_full (n : ℕ) (h : R) (p : ℤ) :
    let ℓ := (permLengthData n).zlen
    let c := permHeckeC n h
    let nc : Equiv.Perm (Fin (n + 1)) → Equiv.Perm (Fin (n + 1)) → Equiv.Perm (Fin (n + 1)) → R :=
      nilCoxeterTable (permLengthData n)
    (∀ k x, E1Denom ℓ c p k x → Z1 ℓ c p (k + 1) x) ∧
    (∀ k x, Z1 ℓ c p k x → IsHomog ℓ p (proj ℓ p x) ∧ coordDiff nc (proj ℓ p x) = 0) ∧
    (∀ k (g : (Fin k → Equiv.Perm (Fin (n + 1))) → Equiv.Perm (Fin (n + 1)) → R),
      IsHomog ℓ p g → coordDiff nc g = 0 → ∃ x, Z1 ℓ c p k x ∧ proj ℓ p x = g) ∧
    (∀ k x, Z1 ℓ c p (k + 1) x →
      ((∃ g, proj ℓ p x = coordDiff nc g) ↔ E1Denom ℓ c p k x)) ∧
    (∀ x, Z1 ℓ c p 0 x →
      (proj ℓ p x = 0 ↔
        Zr (fun k => coordDiffHom c k) (fun p k => inFSub ℓ p k) 0 (p + 1) 0 x)) :=
  ⟨fun _ _ hx => hochschild_e1Denom_z1 (perm_hecke_first_page_all n h).1
      (permHeckeC_assoc n h) hx,
   perm_hecke_e1_eq_hh_nilCoxeter n h p⟩

end PermLength

end FirstPage

/-! ## The proposition, both parts -/

universe u v w

open LengthFiltration FirstPage FirstPage.PermLength in
/-- **`prop:gb-spectral-sequence`, both parts.** Part (1), for any ring `A`
(`gb_spectral_sequence_filtration`): a filtration generated in degree one is multiplicative;
the Hochschild coboundary preserves the cochain filtration of a multiplicatively filtered ring;
an elementary cochain of the Coxeter length filtration has weight in `[-N, kN]`; and the page
differentials out of cochain degree `k` vanish for `r > (k + 2) N`. Part (2), for every `n`
(`perm_hecke_e1_eq_hh_nilCoxeter_full`): the first page
`E₁^{p,k} = Z₁^{p,k} / (B₀^{p,k} + Z₀^{p+1,k})` of the length spectral sequence of
`H_{n+1}(R, q)` (`h = q − q⁻¹`) is in bijection, through the weight-`p` projection, with the
weight-`p` Hochschild cohomology `HH^k(NC_{n+1})_p` of the nil-Coxeter algebra. -/
theorem gb_spectral_sequence_length (A : Type v) [Ring A] (R : Type w) [CommRing R] :
    ((∀ (L : ℕ → AddSubgroup A) (G : Set A),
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
          ∀ x : S.cell c, S.diff c x = 0)) ∧
    (∀ (n : ℕ) (h : R) (p : ℤ),
      let ℓ := (permLengthData n).zlen
      let c := permHeckeC n h
      let nc : Equiv.Perm (Fin (n + 1)) → Equiv.Perm (Fin (n + 1)) → Equiv.Perm (Fin (n + 1)) → R :=
        nilCoxeterTable (permLengthData n)
      (∀ k x, E1Denom ℓ c p k x → Z1 ℓ c p (k + 1) x) ∧
      (∀ k x, Z1 ℓ c p k x → IsHomog ℓ p (proj ℓ p x) ∧ coordDiff nc (proj ℓ p x) = 0) ∧
      (∀ k (g : (Fin k → Equiv.Perm (Fin (n + 1))) → Equiv.Perm (Fin (n + 1)) → R),
        IsHomog ℓ p g → coordDiff nc g = 0 → ∃ x, Z1 ℓ c p k x ∧ proj ℓ p x = g) ∧
      (∀ k x, Z1 ℓ c p (k + 1) x →
        ((∃ g, proj ℓ p x = coordDiff nc g) ↔ E1Denom ℓ c p k x)) ∧
      (∀ x, Z1 ℓ c p 0 x →
        (proj ℓ p x = 0 ↔
          Zr (fun k => coordDiffHom c k) (fun p k => inFSub ℓ p k) 0 (p + 1) 0 x))) :=
  ⟨gb_spectral_sequence_filtration.{u, v} A,
   fun n h p => perm_hecke_e1_eq_hh_nilCoxeter_full n h p⟩

end QOU.BraidKnot
