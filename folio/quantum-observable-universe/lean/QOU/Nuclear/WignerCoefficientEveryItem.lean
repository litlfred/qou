import BraidKnotOctonion.SpechtStates
import QOU.Nuclear.WignerCoefficientFromChannelSplit

/-!
# The Wigner coefficient from the channel split, item by item

One theorem for the whole page. The states are functions of the spins, isospins and positions of `A` nucleons, with values
in an integral domain that contains the rationals. "Shape" means the Young shape of the joint permutations of spin and
isospin labels (`SpechtStates.HasShape`).
-/

set_option autoImplicit false

namespace QOU.Nuclear.WignerEveryItem

open Finset Equiv QOU.BraidKnot QOU.BraidKnot.Specht QOU.Nuclear.NucleonPairSums QOU.Nuclear.SpechtStates
open QOU.Nuclear.EvenPairCount (defect twiceContent)

/-- The content sum of a shape. -/
def content (lam : YoungDiagram) : ℤ := ∑ x ∈ lam.cells, JucysMurphy.cellContent x

/-- The defect of a shape from four equal rows. -/
def shapeDefect (lam : YoungDiagram) : ℤ :=
  defect (lam.rowLen 0 : ℤ) (lam.rowLen 1) (lam.rowLen 2) (lam.rowLen 3)

section

variable {R : Type*} [CommRing R] [IsDomain R] [Algebra ℚ R] {A : ℕ} {X : Type*} {lam : YoungDiagram}

omit [IsDomain R] in
theorem ratCast_smul (c : ℤ) (ψ : State A (X → R)) : (c : ℚ) • ψ = (c : R) • ψ := by
  funext x y r
  simp [Algebra.smul_def]

omit [IsDomain R] [Algebra ℚ R] in
theorem zsmul_eq (c : ℤ) (ψ : State A (X → R)) : c • ψ = (c : R) • ψ := by
  funext x y r
  simp

omit [IsDomain R] in
/-- Division by an integer in a module over the rationals. -/
theorem of_zsmul {n : ℤ} (hn : n ≠ 0) {ψ χ : State A (X → R)} (h : n • ψ = n • χ) : ψ = χ := by
  have h1 := congrArg (((n : ℚ)⁻¹) • ·) h
  simp only [← Int.cast_smul_eq_zsmul ℚ n, smul_smul, inv_mul_cancel₀ (show (n : ℚ) ≠ 0 by exact_mod_cast hn), one_smul] at h1
  exact h1

omit [Algebra ℚ R] in
theorem smul_cancel {a b : R} {ψ : State A (X → R)} (h0 : ψ ≠ 0) (h : a • ψ = b • ψ) : a = b := by
  obtain ⟨x, hx⟩ := Function.ne_iff.1 h0
  obtain ⟨y, hy⟩ := Function.ne_iff.1 hx
  obtain ⟨r, hr⟩ := Function.ne_iff.1 hy
  exact mul_right_cancel₀ hr (congrFun (congrFun (congrFun h x) y) r)

omit [IsDomain R] in
theorem sum_exchange {h : nOf lam = A} {ψ : State A (X → R)} (hψ : HasShape lam h ψ) :
    ∑ p ∈ pairs A, spinEx p (isoEx p ψ) = ((content lam : ℤ) : R) • ψ := by
  rw [hψ.sum_exchange]; exact ratCast_smul _ ψ

/-- The content sum and the defect of a shape with at most four rows. -/
theorem four_mul_content (h : nOf lam = A) (h4 : lam.colLen 0 ≤ 4) :
    8 * content lam + 16 * A - A ^ 2 = shapeDefect lam := by
  have h1 := two_mul_sum_content h4
  have h2 : (A : ℤ) = lam.rowLen 0 + lam.rowLen 1 + lam.rowLen 2 + lam.rowLen 3 := by
    rw [← h, size_rows h4]; push_cast; ring
  have h3 : 2 * content lam = _ := h1
  simp only [shapeDefect, defect, h2]
  simp only [twiceContent] at h3
  linear_combination 4 * h3

theorem defect_facts (lam : YoungDiagram) : 0 ≤ shapeDefect lam ∧ (shapeDefect lam = 0 ↔
    lam.rowLen 0 = lam.rowLen 1 ∧ lam.rowLen 1 = lam.rowLen 2 ∧ lam.rowLen 2 = lam.rowLen 3) := by
  have h1 : (lam.rowLen 1 : ℤ) ≤ lam.rowLen 0 := by exact_mod_cast lam.rowLen_anti 0 1 (by norm_num)
  have h2 : (lam.rowLen 2 : ℤ) ≤ lam.rowLen 1 := by exact_mod_cast lam.rowLen_anti 1 2 (by norm_num)
  have h3 : (lam.rowLen 3 : ℤ) ≤ lam.rowLen 2 := by exact_mod_cast lam.rowLen_anti 2 3 (by norm_num)
  refine ⟨EvenPairCount.defect_nonneg h1 h2 h3, (EvenPairCount.defect_eq_zero_iff h1 h2 h3).trans ?_⟩
  norm_cast

/-- A state of `A` nucleons with total spin `S`, isospin `T` and shape `λ`, on which half the sum of `1 - st` is `N`. -/
structure IsNuclear (lam : YoungDiagram) (h : nOf lam = A) (S T N : R) (ψ : State A (X → R)) : Prop where
  ne_zero : ψ ≠ 0
  spin : fourS ψ = (4 * (S * (S + 1))) • ψ
  iso : fourT ψ = (4 * (T * (T + 1))) • ψ
  shape : HasShape lam h ψ
  even : ∑ p ∈ pairs A, (1 / 2 : ℚ) • (ψ - spinEx p (isoEx p ψ)) = N • ψ

/-- Contact counting: the `zA/2` contacts are spread evenly over the `N` even pairs, each with the mean force of its pair.
Here `Σ_p (1 - st)/2` of four times the force `Σ(1 - st) + Δ(s - t)` is `F` on `ψ`, so `4E = (zA/2)·F/N`. -/
structure IsContact (z Sig Del N E : R) (ψ : State A (X → R)) : Prop where
  mean : ∃ F : R, ∑ p ∈ pairs A, (1 / 2 : ℚ) • (force4 Sig Del p ψ - spinEx p (isoEx p (force4 Sig Del p ψ))) = F • ψ ∧
    8 * N * E = z * A * F

variable {h : nOf lam = A} {S T N : R} {ψ : State A (X → R)}

omit [IsDomain R] in
theorem half_sum {ι : Type*} (s : Finset ι) (f : ι → State A (X → R)) {c : R}
    (h : ∑ p ∈ s, (1 / 2 : ℚ) • f p = c • ψ) : ∑ p ∈ s, f p = (2 * c) • ψ := by
  have e : ∑ p ∈ s, f p = ((2 : ℤ) : ℚ) • ∑ p ∈ s, (1 / 2 : ℚ) • f p := by
    rw [← smul_sum, smul_smul]; norm_num
  rw [e, h, ratCast_smul, smul_smul]; norm_num

theorem two_regular : IsLeftRegular (2 : R) := by
  have : CharZero R := algebraRat.charZero R
  exact fun a b h => mul_left_cancel₀ (two_ne_zero (α := R)) h

omit [IsDomain R] in
/-- The pair sums of `s` and of `t`. -/
theorem pair_sums (hψ : IsNuclear lam h S T N ψ) :
    (4 : ℤ) • ∑ p ∈ pairs A, spinEx p ψ = (4 * (S * (S + 1)) + A * (A - 4)) • ψ ∧
    (4 : ℤ) • ∑ p ∈ pairs A, isoEx p ψ = (4 * (T * (T + 1)) + A * (A - 4)) • ψ := by
  have e : ((A : ℤ) * (A - 4)) • ψ = ((A : R) * (A - 4)) • ψ := by rw [zsmul_eq]; push_cast; rfl
  constructor
  · rw [four_smul_sum_spinEx, hψ.spin, e, add_smul]
  · rw [four_smul_sum_isoEx, hψ.iso, e, add_smul]

omit [IsDomain R] in
theorem quarter {ψ χ : State A (X → R)} {c : R} (h : (4 : ℤ) • χ = c • ψ) :
    χ = (algebraMap ℚ R (1 / 4) * c) • ψ := by
  refine of_zsmul (n := 4) (by norm_num) ?_
  rw [h, zsmul_eq, smul_smul, ← mul_assoc, show (((4 : ℤ) : R)) = algebraMap ℚ R 4 by rw [map_ofNat]; norm_num, ← map_mul]
  norm_num

/-- The number of even pairs, and the contact energy. -/
theorem count_and_energy (hψ : IsNuclear lam h S T N ψ) :
    4 * N = A * (A - 1) - 2 * (content lam : R) ∧
    ∀ z Sig Del E : R, IsContact z Sig Del N E ψ →
      32 * N * E = 8 * z * A * Sig * N + z * A * Del * (4 * (S * (S + 1)) - 4 * (T * (T + 1))) := by
  have hN := half_sum _ _ hψ.even
  have hS := quarter (pair_sums hψ).1
  have hT := quarter (pair_sums hψ).2
  have hl : IsLevel (4 * (S * (S + 1))) (4 * (T * (T + 1))) (content lam : R) ψ :=
    ⟨hψ.spin, hψ.iso, sum_exchange hψ.shape⟩
  refine ⟨(pairSums_of_state hψ.ne_zero hl hS hT hl.shape hN).even_count, fun z Sig Del E hc => ?_⟩
  obtain ⟨F, hF, hE⟩ := hc.mean
  exact contact_energy_of_state two_regular hψ.ne_zero hl hS hT hN (half_sum _ _ hF) hE

/-- The exact count and the exact energy, for every shape. -/
theorem exact_count_and_energy (hψ : IsNuclear lam h S T N ψ) :
    16 * N = 3 * A * (A + 4) - (shapeDefect lam : R) ∧
    ∀ z Sig Del E kW : R, IsContact z Sig Del N E ψ → 3 * kW = 2 * z * Del →
      (3 * A * (A + 4) - (shapeDefect lam : R)) * (4 * E - z * A * Sig)
        = 3 * A * kW * (4 * (S * (S + 1)) - 4 * (T * (T + 1))) := by
  obtain ⟨h1, h2⟩ := count_and_energy hψ
  have h4 := congrArg (Int.cast (R := R)) (four_mul_content h (hψ.shape.rows hψ.ne_zero))
  push_cast at h4
  have h5 : 16 * N = 3 * A * (A + 4) - (shapeDefect lam : R) := by linear_combination 4 * h1 - h4
  refine ⟨h5, fun z Sig Del E kW hc hk => ?_⟩
  rw [← h5]
  linear_combination 2 * h2 z Sig Del E hc - A * (4 * (S * (S + 1)) - 4 * (T * (T + 1))) * hk

omit [IsDomain R] in
/-- Four times the `su(4)` Casimir operator is the defect. -/
theorem fourCasimir_shape (hψ : IsNuclear lam h S T N ψ) : fourCasimir ψ = (shapeDefect lam : R) • ψ := by
  have h4 := congrArg (Int.cast (R := R)) (four_mul_content h (hψ.shape.rows hψ.ne_zero))
  rw [fourCasimir_eq, sum_exchange hψ.shape, zsmul_eq, zsmul_eq, smul_smul, ← add_smul, ← h4]
  congr 1; push_cast; ring

/-- Four equal rows. -/
theorem equal_rows (hψ : IsNuclear lam h S T N ψ) (h1 : lam.rowLen 0 = lam.rowLen 1) (h2 : lam.rowLen 1 = lam.rowLen 2)
    (h3 : lam.rowLen 2 = lam.rowLen 3) :
    S * (S + 1) = 0 ∧ T * (T + 1) = 0 ∧ ∀ z Sig Del E : R, A ≠ 0 → IsContact z Sig Del N E ψ → 4 * E = z * A * Sig := by
  have : CharZero R := algebraRat.charZero R
  have h4 := hψ.shape.rows hψ.ne_zero
  have hD : shapeDefect lam = 0 := (defect_facts lam).2.2 ⟨h1, h2, h3⟩
  have hA : A = 4 * lam.rowLen 3 := by rw [← h, size_rows h4]; omega
  have hc := four_mul_content h h4
  rw [hD] at hc
  have : IsAddTorsionFree (X → R) := ⟨fun n hn a b _ h => funext fun x => by
    have h1 := congrFun h x
    simp only [Pi.smul_apply, nsmul_eq_mul] at h1
    exact mul_left_cancel₀ (Nat.cast_ne_zero.2 hn) h1⟩
  have h5 : fourS ψ = 0 ∧ fourT ψ = 0 := by
    refine four_rows_spin_isospin hA ψ ?_
    rw [sum_exchange hψ.shape, zsmul_eq, zsmul_eq, smul_smul]
    congr 1
    have h6 : 2 * content lam = 4 * (lam.rowLen 3 : ℤ) ^ 2 - 16 * lam.rowLen 3 := by
      have h7 : (A : ℤ) = 4 * lam.rowLen 3 := by exact_mod_cast hA
      rw [h7] at hc; linarith
    exact_mod_cast congrArg (Int.cast (R := R)) h6
  have hz : ∀ a : R, (4 * a) • ψ = 0 → a = 0 := fun a ha => by
    have := smul_cancel hψ.ne_zero (ha.trans (zero_smul R ψ).symm)
    exact (mul_eq_zero.1 this).resolve_left (by norm_num)
  have hS := hz _ (hψ.spin.symm.trans h5.1)
  have hT := hz _ (hψ.iso.symm.trans h5.2)
  refine ⟨hS, hT, fun z Sig Del E hA0 hE => ?_⟩
  have h8 := (count_and_energy hψ).2 z Sig Del E hE
  have h9 := (exact_count_and_energy hψ).1
  rw [hD, Int.cast_zero, sub_zero] at h9
  rw [hS, hT] at h8
  have h10 : (3 * A * (A + 4) : R) ≠ 0 := by exact_mod_cast (by positivity : 3 * A * (A + 4) ≠ 0)
  refine mul_left_cancel₀ h10 ?_
  rw [← h9]; linear_combination 2 * h8

/-- The defect of the shape with rows `(m + T, m + T, m, m)`. -/
theorem defect_pair {m k : ℕ} (h0 : lam.rowLen 0 = m + k) (h1 : lam.rowLen 1 = m + k) (h2 : lam.rowLen 2 = m)
    (h3 : lam.rowLen 3 = m) : shapeDefect lam = 4 * (k * (k + 4)) := by
  rw [shapeDefect, h0, h1, h2, h3]; push_cast; exact EvenPairCount.defect_two_pairs _ _

theorem exists_diagram (m k : ℕ) : ∃ lam : YoungDiagram, nOf lam = 4 * m + 2 * k ∧ lam.colLen 0 ≤ 4 ∧
    lam.rowLen 0 = m + k ∧ lam.rowLen 1 = m + k ∧ lam.rowLen 2 = m ∧ lam.rowLen 3 = m := by
  have hs : [m + k, m + k, m, m].SortedGE := by simp [List.sortedGE_cons, List.sortedGE_nil]
  let lam := YoungDiagram.ofRowLens [m + k, m + k, m, m] hs
  have hr : ∀ i : Fin 4, lam.rowLen i = [m + k, m + k, m, m].get i := fun i =>
    YoungDiagram.rowLen_ofRowLens (w := [m + k, m + k, m, m]) (hw := hs) i
  have h4 : lam.colLen 0 ≤ 4 := by
    by_contra hlt
    obtain ⟨hl, -⟩ := YoungDiagram.mem_ofRowLens.1 (YoungDiagram.mem_iff_lt_colLen.2 (not_le.1 hlt) : ((4 : ℕ), 0) ∈ lam)
    exact absurd hl (by simp)
  have h := size_rows h4
  have r0 : lam.rowLen 0 = m + k := hr 0
  have r1 : lam.rowLen 1 = m + k := hr 1
  have r2 : lam.rowLen 2 = m := hr 2
  have r3 : lam.rowLen 3 = m := hr 3
  exact ⟨lam, by rw [h, r0, r1, r2, r3]; ring, h4, r0, r1, r2, r3⟩

/-- The state with rows `(m + T, m + T, m, m)`, spin `0` and isospin `T`, and its energy. -/
theorem pair_rows {m k : ℕ} (hψ : IsNuclear lam h 0 (k : R) N ψ) (h0 : lam.rowLen 0 = m + k) (h1 : lam.rowLen 1 = m + k)
    (h2 : lam.rowLen 2 = m) (h3 : lam.rowLen 3 = m) (hA0 : A ≠ 0) (z Sig Del E kW : R) (hE : IsContact z Sig Del N E ψ)
    (hk : 3 * kW = 2 * z * Del) :
    (3 * A * (A + 4) - 4 * (k * (k + 4)) : R) ≠ 0 ∧
    (3 * A * (A + 4) - 4 * (k * (k + 4)) : R) * (4 * E - z * A * Sig) = -(4 * (3 * A * kW * (k * (k + 1)))) ∧
    (A + 4) * (3 * A * (A + 4) - 4 * (k * (k + 4)) : R) * (4 * E - z * A * Sig)
      = -(4 * kW * (k * (k + 1)) * ((3 * A * (A + 4) - 4 * (k * (k + 4))) + 4 * (k * (k + 4)))) := by
  have : CharZero R := algebraRat.charZero R
  have hA : A = 4 * m + 2 * k := by rw [← h, size_rows (hψ.shape.rows hψ.ne_zero), h0, h1, h2, h3]; ring
  have h5 := (exact_count_and_energy hψ).2 z Sig Del E kW hE hk
  rw [defect_pair h0 h1 h2 h3] at h5
  push_cast at h5
  have h6 : (3 * A * (A + 4) - 4 * (k * (k + 4)) : R) * (4 * E - z * A * Sig) = -(4 * (3 * A * kW * (k * (k + 1)))) := by
    linear_combination h5
  refine ⟨?_, h6, by linear_combination (A + 4 : R) * h6⟩
  have e : (3 * A * (A + 4) - 4 * (k * (k + 4)) : R)
      = ((8 * (k * (k + 1)) + 48 * (m * (m + k + 1)) : ℕ) : R) := by rw [hA]; push_cast; ring
  rw [e, Nat.cast_ne_zero]
  rcases Nat.eq_zero_or_pos k with hk0 | hk0
  · have : 0 < m := by omega
    positivity
  · positivity

end

/-- **The Wigner coefficient from the channel split, every item.** `R` is an integral domain that contains the rationals.

1. For commuting involutions `(1 - st)(s - t) = 2(s - t)`, also summed over any pairs.
2. For a nonzero state with spin `S`, isospin `T`, shape `λ`: the three pair sums and `4N = A(A - 1) - 2c(λ)`. If the state
   changes sign when two nucleons are exchanged, the exchange of their positions is `-st`.
3. The contact energy.
4. `κ_W` from the edge weights, and its value at `z = 12`.
5. At most four rows; the exact count; the defect is non-negative and vanishes only for four equal rows;
   `D` is four times the Casimir operator of `su(4)`; the exact energy.
6. Four equal rows force `S = T = 0`, and then `4E = zAΣ`.
7. For all `m` and `T` there is a state with rows `(m + T, m + T, m, m)`, spin `0`, isospin `T`; there `D = 4T(T + 4)`, and
   the energy is as stated. -/
theorem wigner_coefficient_every_item {R : Type*} [CommRing R] [IsDomain R] [Algebra ℚ R] {Q : Type*} [Infinite Q]
    [DecidableEq Q] :
    (∀ (B : Type*) [Ring B], (∀ s t : B, s * s = 1 → t * t = 1 → s * t = t * s → (1 - s * t) * (s - t) = 2 * (s - t)) ∧
      ∀ (ι : Type*) (P : Finset ι) (s t : ι → B), (∀ p, s p * s p = 1 ∧ t p * t p = 1 ∧ s p * t p = t p * s p) →
        ∑ p ∈ P, (1 - s p * t p) * (s p - t p) = 2 * ∑ p ∈ P, (s p - t p)) ∧
    (∀ (z Del kW wPn wLike : R), 3 * kW = 2 * z * Del → 12 * Del = 16 * (wPn - wLike) →
      36 * kW = 32 * z * (wPn - wLike) ∧ (z = 12 → 3 * kW = 32 * (wPn - wLike))) ∧
    (∀ (A : ℕ) (lam : YoungDiagram) (h : nOf lam = A) (S T N : R) (ψ : State A ((Fin A → Q) → R)),
      IsNuclear lam h S T N ψ →
      ((4 : ℤ) • ∑ p ∈ pairs A, spinEx p ψ = (4 * (S * (S + 1)) + A * (A - 4)) • ψ ∧
        (4 : ℤ) • ∑ p ∈ pairs A, isoEx p ψ = (4 * (T * (T + 1)) + A * (A - 4)) • ψ ∧
        ∑ p ∈ pairs A, spinEx p (isoEx p ψ) = (content lam : R) • ψ ∧
        4 * N = A * (A - 1) - 2 * (content lam : R)) ∧
      (∀ i j, (∀ x y r, ψ (x ∘ swap i j) (y ∘ swap i j) (r ∘ swap i j) = -ψ x y r) →
        (fun x y r => ψ x y (r ∘ swap i j)) = -spinEx (i, j) (isoEx (i, j) ψ)) ∧
      (∀ z Sig Del E : R, IsContact z Sig Del N E ψ →
        32 * N * E = 8 * z * A * Sig * N + z * A * Del * (4 * (S * (S + 1)) - 4 * (T * (T + 1)))) ∧
      lam.colLen 0 ≤ 4 ∧
      (16 * N = 3 * A * (A + 4) - (shapeDefect lam : R) ∧ fourCasimir ψ = (shapeDefect lam : R) • ψ) ∧
      (∀ z Sig Del E kW : R, IsContact z Sig Del N E ψ → 3 * kW = 2 * z * Del →
        (3 * A * (A + 4) - (shapeDefect lam : R)) * (4 * E - z * A * Sig)
          = 3 * A * kW * (4 * (S * (S + 1)) - 4 * (T * (T + 1)))) ∧
      (lam.rowLen 0 = lam.rowLen 1 → lam.rowLen 1 = lam.rowLen 2 → lam.rowLen 2 = lam.rowLen 3 →
        S * (S + 1) = 0 ∧ T * (T + 1) = 0 ∧
          ∀ z Sig Del E : R, A ≠ 0 → IsContact z Sig Del N E ψ → 4 * E = z * A * Sig)) ∧
    (∀ lam : YoungDiagram, 0 ≤ shapeDefect lam ∧ (shapeDefect lam = 0 ↔
      lam.rowLen 0 = lam.rowLen 1 ∧ lam.rowLen 1 = lam.rowLen 2 ∧ lam.rowLen 2 = lam.rowLen 3)) ∧
    ∀ m k A : ℕ, A = 4 * m + 2 * k → ∃ (lam : YoungDiagram) (h : nOf lam = A),
      lam.colLen 0 ≤ 4 ∧ lam.rowLen 0 = m + k ∧ lam.rowLen 1 = m + k ∧ lam.rowLen 2 = m ∧ lam.rowLen 3 = m ∧
      shapeDefect lam = 4 * (k * (k + 4)) ∧
      (∃ (N : R) (ψ : State A ((Fin A → Q) → R)), IsNuclear lam h 0 (k : R) N ψ ∧
        ∀ (g : Perm (Fin A)) x y r, ψ (x ∘ g) (y ∘ g) (r ∘ g) = ((Perm.sign g : ℤ) : R) * ψ x y r) ∧
      ∀ (N : R) (ψ : State A ((Fin A → Q) → R)), IsNuclear lam h 0 (k : R) N ψ → A ≠ 0 →
        ∀ z Sig Del E kW : R, IsContact z Sig Del N E ψ → 3 * kW = 2 * z * Del →
          (3 * A * (A + 4) - 4 * (k * (k + 4)) : R) ≠ 0 ∧
          (3 * A * (A + 4) - 4 * (k * (k + 4)) : R) * (4 * E - z * A * Sig) = -(4 * (3 * A * kW * (k * (k + 1)))) ∧
          (A + 4) * (3 * A * (A + 4) - 4 * (k * (k + 4)) : R) * (4 * E - z * A * Sig)
            = -(4 * kW * (k * (k + 1)) * ((3 * A * (A + 4) - 4 * (k * (k + 4))) + 4 * (k * (k + 4)))) := by
  have : CharZero R := algebraRat.charZero R
  refine ⟨fun B _ => ⟨WignerCoefficientFromChannelSplit.even_projector_split, fun ι P s t hst => ?_⟩, ?_, ?_, defect_facts, ?_⟩
  · rw [mul_sum]
    exact sum_congr rfl fun p _ =>
      WignerCoefficientFromChannelSplit.even_projector_split _ _ (hst p).1 (hst p).2.1 (hst p).2.2
  · intro z Del kW wPn wLike hk hs
    have h1 := WignerCoefficientFromChannelSplit.kappa_W_from_edge_weights z Del kW wPn wLike hk hs
    refine ⟨h1, fun hz => mul_left_cancel₀ (show (12 : R) ≠ 0 by norm_num) ?_⟩
    rw [hz] at h1; linear_combination h1
  · intro A lam h S T N ψ hψ
    exact ⟨⟨(pair_sums hψ).1, (pair_sums hψ).2, sum_exchange hψ.shape, (count_and_energy hψ).1⟩,
      fun i j => position_exchange i j, (count_and_energy hψ).2, hψ.shape.rows hψ.ne_zero,
      ⟨(exact_count_and_energy hψ).1, fourCasimir_shape hψ⟩, (exact_count_and_energy hψ).2,
      equal_rows hψ⟩
  · rintro m k A rfl
    obtain ⟨lam, h, h4, r0, r1, r2, r3⟩ := exists_diagram m k
    refine ⟨lam, h, h4, r0, r1, r2, r3, defect_pair r0 r1 r2 r3, ?_, fun N ψ hψ hA z Sig Del E kW hE hk =>
      pair_rows hψ r0 r1 r2 r3 hA z Sig Del E kW hE hk⟩
    obtain ⟨ψ, h0, hf, hs, hS, hT⟩ := exists_state (lam := lam) (R := R) (Q := Q) h h4
    refine ⟨algebraMap ℚ R (1 / 2) * ((pairs (4 * m + 2 * k)).card - (content lam : R)), ψ, ⟨h0, ?_, ?_, hs, ?_⟩, hf⟩
    · have e : twoS lam = 0 := by rw [twoS, r0, r1, r2, r3]; ring
      rw [hS, e, zsmul_eq]; congr 1; push_cast; ring
    · have e : twoT lam = 2 * k := by rw [twoT, r0, r1, r2, r3]; push_cast; ring
      rw [hT, e, zsmul_eq]; congr 1; push_cast; ring
    · rw [← smul_sum, sum_sub_distrib, sum_exchange hs, sum_const]
      funext x y r
      simp only [Pi.smul_apply, Pi.sub_apply, Algebra.smul_def]
      simp
      ring

end QOU.Nuclear.WignerEveryItem
