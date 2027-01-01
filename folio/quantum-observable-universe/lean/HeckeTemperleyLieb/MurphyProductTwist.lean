import HeckeTemperleyLieb.QJucysMurphyEigen

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `HeckeTemperleyLieb.MurphyProductTwist` — the Murphy product acts by `q^{2 c(λ)}`

Research file for bean `qou-ezhl` (the hydrogen `1/n²` ladder).

The ordered product of the Murphy elements

    `Θ_× := L_0 · L_1 ⋯ L_n  ∈ H_{n+1}(q)`,   `L_0 = 1`, `L_{k+1} = σ_k L_k σ_k`

acts on the seminormal representation `ρ_μ` of every Young diagram `μ` with `n + 1` cells by
the **scalar** `q^{2 c(μ)}`, where `c(μ) = Σ_{□ ∈ μ} content(□)` (`seminormalRep_murphyProd`).

Ingredients, both already proved in this library:
* `seminormalRep_qJM` (Ram 1997, Thm 3.22, proved here): `L_k` is diagonal with entry
  `q^{2·content}` at the cell holding the value `k + 1`;
* `sum_cellOf_range`: summing over the values sweeps every cell once, so the total is the
  same for every tableau.

**Why this matters for `1/n²`.**  The exponent `2 c(μ)` is an integer, so it does not deform
with `q`.  For a two-row diagram `(a, b)` it gives Pauli's `4C + 1 = (a − b + 1)²`
(`QOU.Observations.RydbergContentLadder.four_contentSum_two_row`).

**The Murphy product is the full twist.**  `fullTwist_eq_murphyProd` proves
`Δ_k² = L_0 L_1 ⋯ L_k` in `H_{n+1}(q)`, with `Δ_k` the positive half-twist word, so
`seminormalRep_fullTwist` states the result for the full twist itself.
-/

namespace QOU.SchurWeyl

open TableauCells Seminormal

/-- The ordered Murphy product `L_0 L_1 ⋯ L_k`. -/
noncomputable def murphyProd (K : Type*) [CommRing K] (q qi : K) (n : ℕ) : ℕ → Hecke K q qi n
  | 0 => qJM K q qi n 0
  | (k + 1) => murphyProd K q qi n k * qJM K q qi n (k + 1)

namespace SeminormalRep

open QOU.Mathlib (StandardYoungTableau)

variable {μ : YoungDiagram}

/-- **The partial Murphy product is diagonal**, with entry `rzpow q (2 Σ_{j ≤ k} content)` read
along the tableau, over any commutative ring `K` with `q * qi = 1` and `GenericUnits q`. -/
theorem seminormalRep_murphyProd_partial {K : Type*} [CommRing K] (q qi : K) (hqi : q * qi = 1)
    (hq2 : QOU.SchurWeyl.GenericParameter.GenericUnits q) (n : ℕ)
    (hN : μ.cells.card = n + 1) :
    ∀ k : ℕ, k ≤ n →
      seminormalRepOf q qi hqi hq2 n hN (murphyProd K q qi n k)
        = Matrix.diagonal (fun T : StandardYoungTableau μ =>
            QOU.SchurWeyl.GenericParameter.rzpow q
              (2 * ∑ j ∈ Finset.range (k + 1), cellContent (cellOf T (j + 1))))
  | 0, _ => by
      rw [murphyProd, seminormalRepOf_qJM q qi hqi hq2 n hN 0 (Nat.zero_le _), jmDiagValR]
      simp
  | (k + 1), hk => by
      have hqu : IsUnit q := IsUnit.of_mul_eq_one qi hqi
      rw [murphyProd, map_mul, seminormalRep_murphyProd_partial q qi hqi hq2 n hN k (by omega),
        seminormalRepOf_qJM q qi hqi hq2 n hN (k + 1) hk, jmDiagValR, Matrix.diagonal_mul_diagonal]
      congr 1
      funext T
      rw [← QOU.SchurWeyl.GenericParameter.rzpow_add hqu,
        Finset.sum_range_succ (n := k + 1), mul_add]

/-- **The Murphy product acts by the scalar `rzpow q (2 c(μ))`** on the seminormal representation,
with `c(μ) = Σ_{□ ∈ μ} content(□)`. Independent of the tableau: the representation sees one
number per diagram. -/
theorem seminormalRep_murphyProd {K : Type*} [CommRing K] (q qi : K) (hqi : q * qi = 1)
    (hq2 : QOU.SchurWeyl.GenericParameter.GenericUnits q) (n : ℕ)
    (hN : μ.cells.card = n + 1) :
    seminormalRepOf q qi hqi hq2 n hN (murphyProd K q qi n n)
      = (QOU.SchurWeyl.GenericParameter.rzpow q (2 * ∑ c ∈ μ.cells, cellContent c))
          • (1 : Matrix (StandardYoungTableau μ) (StandardYoungTableau μ) K) := by
  rw [seminormalRep_murphyProd_partial q qi hqi hq2 n hN n le_rfl]
  ext T U
  by_cases h : T = U
  · subst h
    simp only [Matrix.diagonal_apply_eq, Matrix.smul_apply, Matrix.one_apply_eq, smul_eq_mul,
      mul_one]
    rw [sum_cellOf_range T hN (fun c => cellContent c)]
  · simp [Matrix.diagonal_apply_ne _ h, Matrix.one_apply_ne h]

end SeminormalRep

end QOU.SchurWeyl

/-! ## The Murphy product is the full twist `Δ²`

`Δ_m` is the positive half twist on the generators `σ_0, …, σ_{m-1}`, written as
`Δ_{m+1} = Δ_m · (σ_m σ_{m-1} ⋯ σ_0)`.  Using only far commutation it also factors as
`Δ_{m+1} = (σ_0 σ_1 ⋯ σ_m) · Δ_m` (`half_succ_left`).  Then
`Δ_{m+1}² = Δ_m (σ_m ⋯ σ_0)(σ_0 ⋯ σ_m) Δ_m = Δ_m L_{m+1} Δ_m = Δ_m² L_{m+1}`,
because `L_{m+1}` commutes with every `σ_i`, `i < m` (`qJM_comm_sigma_high`).  By induction
`Δ_k² = L_0 L_1 ⋯ L_k`. -/

namespace QOU.SchurWeyl.FullTwist

open QOU.SchurWeyl Hecke

variable (K : Type*) [CommRing K] (q qi : K) (n : ℕ)

/-- The generator `σ_m`, or `1` when `m ≥ n` (no such generator). -/
noncomputable def g (m : ℕ) : Hecke K q qi n := if h : m < n then σ K q qi n ⟨m, h⟩ else 1

theorem g_of_lt {m : ℕ} (h : m < n) : g K q qi n m = σ K q qi n ⟨m, h⟩ := dif_pos h

theorem g_comm_far {i j : ℕ} (h : i + 2 ≤ j) : Commute (g K q qi n j) (g K q qi n i) := by
  unfold g
  by_cases hj : j < n
  · have hi : i < n := by omega
    rw [dif_pos hj, dif_pos hi]
    exact σ_commute K q qi n ⟨j, hj⟩ ⟨i, hi⟩ (by simpa using h)
  · rw [dif_neg hj]; exact Commute.one_left _

/-- `σ_0 σ_1 ⋯ σ_{m-1}`. -/
noncomputable def up : ℕ → Hecke K q qi n
  | 0 => 1
  | (m + 1) => up m * g K q qi n m

/-- `σ_{m-1} ⋯ σ_1 σ_0`. -/
noncomputable def down : ℕ → Hecke K q qi n
  | 0 => 1
  | (m + 1) => g K q qi n m * down m

/-- The positive half twist `Δ_m = (σ_0)(σ_1σ_0)⋯(σ_{m-1}⋯σ_0)`. -/
noncomputable def half : ℕ → Hecke K q qi n
  | 0 => 1
  | (m + 1) => half m * down K q qi n (m + 1)

/-- The full twist `Δ_m²`. -/
noncomputable def fullTwist (m : ℕ) : Hecke K q qi n := half K q qi n m * half K q qi n m

theorem g_comm_down {j : ℕ} : ∀ m : ℕ, m + 1 ≤ j → Commute (g K q qi n j) (down K q qi n m)
  | 0, _ => Commute.one_right _
  | (m + 1), h => by
      rw [down]
      exact (g_comm_far K q qi n (by omega)).mul_right (g_comm_down m (by omega))

theorem g_comm_half {j : ℕ} : ∀ m : ℕ, m + 1 ≤ j → Commute (g K q qi n j) (half K q qi n m)
  | 0, _ => Commute.one_right _
  | (m + 1), h => by
      rw [half]
      exact (g_comm_half m (by omega)).mul_right (g_comm_down K q qi n (m + 1) (by omega))

/-- **The second factorisation of the half twist**, from far commutation alone. -/
theorem half_succ_left : ∀ m : ℕ,
    half K q qi n (m + 1) = up K q qi n (m + 1) * half K q qi n m
  | 0 => by simp [half, up, down]
  | (m + 1) => by
      have hc := (g_comm_half K q qi n (j := m + 1) m (by omega)).eq
      show half K q qi n (m + 1) * (g K q qi n (m + 1) * down K q qi n (m + 1))
        = (up K q qi n (m + 1) * g K q qi n (m + 1)) * (half K q qi n m * down K q qi n (m + 1))
      rw [half_succ_left m]
      calc up K q qi n (m + 1) * half K q qi n m * (g K q qi n (m + 1) * down K q qi n (m + 1))
          = up K q qi n (m + 1) * (half K q qi n m * g K q qi n (m + 1)) * down K q qi n (m + 1) := by
            simp only [mul_assoc]
        _ = up K q qi n (m + 1) * (g K q qi n (m + 1) * half K q qi n m) * down K q qi n (m + 1) := by
            rw [hc]
        _ = up K q qi n (m + 1) * g K q qi n (m + 1) * (half K q qi n m * down K q qi n (m + 1)) := by
            simp only [mul_assoc]

/-- `(σ_{k-1} ⋯ σ_0)(σ_0 ⋯ σ_{k-1}) = L_k`. -/
theorem down_mul_up : ∀ k : ℕ, k ≤ n → down K q qi n k * up K q qi n k = qJM K q qi n k
  | 0, _ => by simp [down, up]
  | (k + 1), hk => by
      rw [down, up, qJM_succ K q qi n (by omega), ← down_mul_up k (by omega), g_of_lt K q qi n (by omega)]
      simp only [mul_assoc]

theorem qJM_comm_down {k : ℕ} (hk : k ≤ n) : ∀ m : ℕ, m + 1 ≤ k →
    Commute (qJM K q qi n k) (down K q qi n m)
  | 0, _ => Commute.one_right _
  | (m + 1), h => by
      rw [down]
      refine Commute.mul_right ?_ (qJM_comm_down hk m (by omega))
      rw [g_of_lt K q qi n (by omega)]
      exact (qJM_comm_sigma_high K q qi n ⟨m, by omega⟩ (by simp; omega) k (by simp; omega)).symm

theorem qJM_comm_half {k : ℕ} (hk : k ≤ n) : ∀ m : ℕ, m + 1 ≤ k →
    Commute (qJM K q qi n k) (half K q qi n m)
  | 0, _ => Commute.one_right _
  | (m + 1), h => by
      rw [half]
      exact (qJM_comm_half hk m (by omega)).mul_right (qJM_comm_down K q qi n hk (m + 1) h)

/-- **`Δ_{m+1}² = Δ_m² · L_{m+1}`.** -/
theorem fullTwist_succ {m : ℕ} (hm : m + 1 ≤ n) :
    fullTwist K q qi n (m + 1) = fullTwist K q qi n m * qJM K q qi n (m + 1) := by
  unfold fullTwist
  have hL := (qJM_comm_half K q qi n hm m (by omega)).eq
  calc half K q qi n (m + 1) * half K q qi n (m + 1)
      = half K q qi n m * (down K q qi n (m + 1) * up K q qi n (m + 1)) * half K q qi n m := by
        conv_lhs => arg 2; rw [half_succ_left]
        rw [half]; simp only [mul_assoc]
    _ = half K q qi n m * (qJM K q qi n (m + 1) * half K q qi n m) := by
        rw [down_mul_up K q qi n (m + 1) hm, mul_assoc]
    _ = half K q qi n m * half K q qi n m * qJM K q qi n (m + 1) := by
        rw [hL, mul_assoc]

/-- **The full twist is the Murphy product**: `Δ_k² = L_0 L_1 ⋯ L_k` for `k ≤ n`. -/
theorem fullTwist_eq_murphyProd : ∀ k : ℕ, k ≤ n → fullTwist K q qi n k = murphyProd K q qi n k
  | 0, _ => by simp [fullTwist, half, murphyProd]
  | (k + 1), hk => by
      rw [fullTwist_succ K q qi n hk, fullTwist_eq_murphyProd k (by omega), murphyProd]

/-! ## The full twist is central

The half twist conjugates `σ_i` to `σ_{m-1-i}`, so its square commutes with every generator. -/

theorem g_comm_up {j : ℕ} : ∀ m : ℕ, m + 1 ≤ j → Commute (g K q qi n j) (up K q qi n m)
  | 0, _ => Commute.one_right _
  | (m + 1), h => by
      rw [up]
      exact (g_comm_up m (by omega)).mul_right (g_comm_far K q qi n (by omega))

theorem g_braid {j : ℕ} (h : j + 1 < n) :
    g K q qi n j * g K q qi n (j + 1) * g K q qi n j
      = g K q qi n (j + 1) * g K q qi n j * g K q qi n (j + 1) := by
  rw [g_of_lt K q qi n (by omega : j < n), g_of_lt K q qi n h]
  exact σ_braid K q qi n ⟨j, by omega⟩ h

/-- `σ_{i+1} (σ_0 ⋯ σ_{m-1}) = (σ_0 ⋯ σ_{m-1}) σ_i`. -/
theorem g_succ_mul_up : ∀ m : ℕ, m ≤ n → ∀ i : ℕ, i + 1 < m →
    g K q qi n (i + 1) * up K q qi n m = up K q qi n m * g K q qi n i
  | 0, _, _, h => absurd h (by omega)
  | (m + 1), hm, i, h => by
      rcases Nat.lt_or_ge (i + 1) m with h' | h'
      · have hc := (g_comm_far K q qi n (i := i) (j := m) (by omega)).eq
        rw [up, ← mul_assoc, g_succ_mul_up m (by omega) i h', mul_assoc, ← hc, mul_assoc]
      · obtain rfl : m = i + 1 := by omega
        have hc := (g_comm_up K q qi n (j := i + 1) i (by omega)).eq
        have hb := g_braid K q qi n (j := i) (by omega)
        simp only [up]
        calc g K q qi n (i + 1) * (up K q qi n i * g K q qi n i * g K q qi n (i + 1))
            = (g K q qi n (i + 1) * up K q qi n i) * (g K q qi n i * g K q qi n (i + 1)) := by
              simp only [mul_assoc]
          _ = up K q qi n i * (g K q qi n (i + 1) * g K q qi n i * g K q qi n (i + 1)) := by
              rw [hc]; simp only [mul_assoc]
          _ = up K q qi n i * g K q qi n i * g K q qi n (i + 1) * g K q qi n i := by
              rw [← hb]; simp only [mul_assoc]

/-- `(σ_{m-1} ⋯ σ_0) σ_{i+1} = σ_i (σ_{m-1} ⋯ σ_0)`. -/
theorem down_mul_g_succ : ∀ m : ℕ, m ≤ n → ∀ i : ℕ, i + 1 < m →
    down K q qi n m * g K q qi n (i + 1) = g K q qi n i * down K q qi n m
  | 0, _, _, h => absurd h (by omega)
  | (m + 1), hm, i, h => by
      rcases Nat.lt_or_ge (i + 1) m with h' | h'
      · have hc := (g_comm_far K q qi n (i := i) (j := m) (by omega)).eq
        rw [down, mul_assoc, down_mul_g_succ m (by omega) i h', ← mul_assoc, hc, mul_assoc]
      · obtain rfl : m = i + 1 := by omega
        have hc := (g_comm_down K q qi n (j := i + 1) i (by omega)).eq
        have hb := g_braid K q qi n (j := i) (by omega)
        simp only [down]
        calc g K q qi n (i + 1) * (g K q qi n i * down K q qi n i) * g K q qi n (i + 1)
            = g K q qi n (i + 1) * g K q qi n i * (down K q qi n i * g K q qi n (i + 1)) := by
              simp only [mul_assoc]
          _ = (g K q qi n (i + 1) * g K q qi n i * g K q qi n (i + 1)) * down K q qi n i := by
              rw [← hc]; simp only [mul_assoc]
          _ = g K q qi n i * (g K q qi n (i + 1) * (g K q qi n i * down K q qi n i)) := by
              rw [← hb]; simp only [mul_assoc]

/-- **The half twist reverses the generators**: `σ_i Δ_m = Δ_m σ_{m-1-i}` for `i < m`. -/
theorem g_mul_half : ∀ m : ℕ, m ≤ n → ∀ i : ℕ, i < m →
    g K q qi n i * half K q qi n m = half K q qi n m * g K q qi n (m - 1 - i)
  | 0, _, _, h => absurd h (by omega)
  | (m + 1), hm, i, h => by
      rcases i with _ | i
      · rcases Nat.eq_zero_or_pos m with rfl | hm0
        · simp [half, down]
        · rw [half, ← mul_assoc, g_mul_half m (by omega) 0 hm0, mul_assoc]
          have hd := down_mul_g_succ K q qi n (m + 1) hm (m - 1) (by omega)
          rw [show m - 1 + 1 = m by omega] at hd
          simp only [Nat.sub_zero, Nat.add_sub_cancel]
          rw [← hd, mul_assoc]
      · rw [half_succ_left, ← mul_assoc, g_succ_mul_up K q qi n (m + 1) hm i (by omega),
          mul_assoc, g_mul_half m (by omega) i (by omega), ← mul_assoc,
          show m + 1 - 1 - (i + 1) = m - 1 - i by omega]

/-- The full twist `Δ_m²` commutes with `σ_i` for every `i ≠ m`. -/
theorem g_comm_fullTwist {m : ℕ} (hm : m ≤ n) {i : ℕ} (hi : i ≠ m) :
    Commute (g K q qi n i) (fullTwist K q qi n m) := by
  rcases Nat.lt_or_gt_of_ne hi with h | h
  · show g K q qi n i * (half K q qi n m * half K q qi n m)
      = half K q qi n m * half K q qi n m * g K q qi n i
    rw [← mul_assoc, g_mul_half K q qi n m hm i h, mul_assoc,
      g_mul_half K q qi n m hm (m - 1 - i) (by omega), ← mul_assoc,
      show m - 1 - (m - 1 - i) = i by omega]
  · exact (g_comm_half K q qi n m (by omega)).mul_right (g_comm_half K q qi n m (by omega))

/-- **The full twist `Δ_n²` is central in `H_n(q)`.** -/
theorem fullTwist_central (x : Hecke K q qi n) : Commute (fullTwist K q qi n n) x := by
  obtain ⟨y, rfl⟩ := RingQuot.mkAlgHom_surjective (S := K) (s := HeckeRel K q qi n) x
  induction y using FreeAlgebra.induction with
  | grade0 r => rw [AlgHom.commutes]; exact Algebra.commute_algebraMap_right r _
  | grade1 i =>
      have := (g_comm_fullTwist K q qi n (m := n) le_rfl (i := i) (by omega)).symm
      rw [g_of_lt K q qi n i.isLt] at this
      exact this
  | mul a b ha hb => rw [map_mul]; exact ha.mul_right hb
  | add a b ha hb => rw [map_add]; exact ha.add_right hb


end QOU.SchurWeyl.FullTwist

namespace QOU.SchurWeyl.SeminormalRep

open QOU.Mathlib (StandardYoungTableau)
open TableauCells

/-- **The full twist `Δ²` acts on every seminormal representation by `rzpow q (2c(μ))`** over
any commutative ring `K` with `q * qi = 1` and `GenericUnits q`. -/
theorem seminormalRep_fullTwist {μ : YoungDiagram} {K : Type*} [CommRing K] (q qi : K)
    (hqi : q * qi = 1) (hq2 : QOU.SchurWeyl.GenericParameter.GenericUnits q) (n : ℕ)
    (hN : μ.cells.card = n + 1) :
    seminormalRepOf q qi hqi hq2 n hN (QOU.SchurWeyl.FullTwist.fullTwist K q qi n n)
      = (QOU.SchurWeyl.GenericParameter.rzpow q (2 * ∑ c ∈ μ.cells, cellContent c))
          • (1 : Matrix (StandardYoungTableau μ) (StandardYoungTableau μ) K) := by
  rw [QOU.SchurWeyl.FullTwist.fullTwist_eq_murphyProd K q qi n n le_rfl]
  exact seminormalRep_murphyProd q qi hqi hq2 n hN

end QOU.SchurWeyl.SeminormalRep

/-! ## The two-row content sum -/

namespace QOU.SchurWeyl.MurphyTwoRow

/-- Shifted content sum over `cellsOfRowLens w`, rows counted from offset `r`. -/
theorem sum_cellsOfRowLens (w : List ℕ) (r : ℤ) :
    ∑ c ∈ YoungDiagram.cellsOfRowLens w, ((c.2 : ℤ) - c.1 - r)
      = (w.mapIdx fun i l => ∑ j ∈ Finset.range l, ((j : ℤ) - i - r)).sum := by
  induction w generalizing r with
  | nil => simp [YoungDiagram.cellsOfRowLens]
  | cons l ws ih =>
    rw [YoungDiagram.cellsOfRowLens, Finset.sum_union]
    · rw [Finset.sum_map, Finset.singleton_product, Finset.sum_map]
      have h := ih (r + 1)
      simp only [Function.Embedding.coeFn_mk, Function.Embedding.prodMap,
        Function.Embedding.refl_apply, Prod.map, Nat.cast_succ] at h ⊢
      rw [List.mapIdx_cons, List.sum_cons]
      congr 1
      rw [show (∑ x ∈ YoungDiagram.cellsOfRowLens ws, ((x.2 : ℤ) - ((x.1 : ℤ) + 1) - r))
          = ∑ x ∈ YoungDiagram.cellsOfRowLens ws, ((x.2 : ℤ) - x.1 - (r + 1)) from
          Finset.sum_congr rfl (fun _ _ => by ring), h]
      congr 1
      apply List.ext_getElem (by simp)
      intro i h1 h2
      simp only [List.getElem_mapIdx]
      apply Finset.sum_congr rfl; intro j _; push_cast; ring
    · rw [Finset.disjoint_left]
      rintro ⟨x, y⟩ h1 h2
      simp only [Finset.mem_product, Finset.mem_singleton] at h1
      simp only [Finset.mem_map, Function.Embedding.prodMap] at h2
      obtain ⟨⟨x', y'⟩, _, he⟩ := h2
      simp only [Function.Embedding.coeFn_mk, Prod.map, Prod.mk.injEq] at he
      omega

/-- **The cells of the two-row diagram `(a, b)` have content sum `contentSum a b`.** -/
theorem twoRow_content_sum (a b : ℕ) :
    ∑ c ∈ YoungDiagram.cellsOfRowLens [a, b], cellContent c
      = (∑ i ∈ Finset.range a, (i : ℤ)) + ∑ i ∈ Finset.range b, ((i : ℤ) - 1) := by
  have h := sum_cellsOfRowLens [a, b] 0
  simp only [sub_zero] at h
  rw [show (∑ c ∈ YoungDiagram.cellsOfRowLens [a, b], cellContent c)
      = ∑ c ∈ YoungDiagram.cellsOfRowLens [a, b], ((c.2 : ℤ) - c.1) from rfl, h]
  simp [List.mapIdx_cons]

end QOU.SchurWeyl.MurphyTwoRow
