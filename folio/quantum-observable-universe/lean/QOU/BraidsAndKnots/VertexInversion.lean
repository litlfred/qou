import QOU.MassTheory.BraidThreeSL2ZKernel
import QOU.StandardModel.PhotonElectronDuality

set_option autoImplicit false

/-!
# Which three-strand braids invert the photon vertex

In `B₃` let `V = σ₀σ₁⁻¹` and `Δ = σ₀σ₁σ₀`, the electron word.

* `commutes_vertex_iff`: the braids commuting with `V` are the `Vⁿ Δ^{2k}`.
* `inverts_vertex_iff`: `x V x⁻¹ = V⁻¹` exactly when `x = Δ Vⁿ Δ^{2k}` for some integers `n`, `k`.
* `inverts_vertex_conj`: such an `x` is conjugate to the odd power `Δ^{2k+1}`.
* `inverts_vertex_writhe`: its writhe is `3 + 6k`; so its writhe has absolute value at least `3`
  (`three_le_abs_writhe`).
* `minimal_inverts_vertex`: when that absolute value is `3`, `x` is conjugate to `Δ` or `Δ⁻¹`,
  the electron word or its mirror.
* `three_le_length`, `shortest_inverts_vertex`: the same for the number of letters of a word.

Proof. `B₃ → SL(2, ℤ)` sends `V` to `A = [[2,1],[1,1]]`. A matrix commuting with `A` has the form
`[[d+b, b],[b, d]]` with `d² + bd - b² = 1`. Multiplying by `A^{±1}` lowers `|b|`, so the matrix is
`±Aⁿ`. Since `Δ² ↦ -1` and the kernel is `⟨Δ⁴⟩` (`kernelIsDeltaFour`), the braid is `Vⁿ Δ^{2k}`.

The centraliser of a pseudo-Anosov braid is free abelian of rank two in general
(González-Meneses and Wiest 2004); classes of `PSL(2, ℤ)` conjugate to their inverse are the
reciprocal classes of Sarnak (2007).

-- Ref: [kassel2008] C. Kassel, V. Turaev, Braid Groups, GTM 247 (2008), §1.5
-/

namespace QOU.BraidsAndKnots.VertexInversion

open QOU.MathlibExt.Braid QOU.Mass.BorromeanWordForcing
open Matrix (SpecialLinearGroup det_fin_two adjugate_fin_two)
open QOU.StandardModel.PhotonElectronDuality

/-- The photon vertex `σ₀σ₁⁻¹` as a braid. -/
def vertex : BraidGroup 2 := σ 0 * (σ 1)⁻¹

/-! ### The centraliser of `[[2,1],[1,1]]` in `SL(2, ℤ)` -/

/-- The image of the vertex. -/
def A : SpecialLinearGroup (Fin 2) ℤ := ⟨!![2, 1; 1, 1], by simp [det_fin_two]⟩

theorem burauNeg_vertex : burauNeg vertex = A := by
  simp only [vertex, map_mul, map_inv, burauNeg_σ]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [A, burauGen, SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_inv, Matrix.mul_apply,
      Fin.sum_univ_two, adjugate_fin_two]

/-- Descent: a commuting matrix is `±Aⁿ`. -/
theorem centraliser_A (N : ℕ) : ∀ M : SpecialLinearGroup (Fin 2) ℤ, Commute M A →
    (M.1 0 1).natAbs ≤ N → ∃ n : ℤ, M = A ^ n ∨ M = -A ^ n := by
  have shape : ∀ M : SpecialLinearGroup (Fin 2) ℤ, Commute M A →
      M.1 1 0 = M.1 0 1 ∧ M.1 0 0 = M.1 1 1 + M.1 0 1 ∧
        M.1 1 1 ^ 2 + M.1 0 1 * M.1 1 1 - M.1 0 1 ^ 2 = 1 := by
    intro M hM
    have h := congrArg Subtype.val hM.eq
    have h00 := congrFun (congrFun h 0) 0
    have h01 := congrFun (congrFun h 0) 1
    have hd := M.2
    simp [A, SpecialLinearGroup.coe_mul, Matrix.mul_apply, Fin.sum_univ_two] at h00 h01
    rw [det_fin_two] at hd
    have e1 : M.1 1 0 = M.1 0 1 := by linarith
    have e2 : M.1 0 0 = M.1 1 1 + M.1 0 1 := by linarith
    refine ⟨e1, e2, ?_⟩
    rw [e1, e2] at hd; linear_combination hd
  induction N with
  | zero =>
    intro M hM hN
    obtain ⟨h1, h2, h3⟩ := shape M hM
    have hb : M.1 0 1 = 0 := by omega
    rw [hb] at h1 h2 h3
    have hd : M.1 1 1 = 1 ∨ M.1 1 1 = -1 := mul_self_eq_one_iff.mp (by linear_combination h3)
    refine ⟨0, ?_⟩
    rcases hd with hd | hd
    · left; ext i j; fin_cases i <;> fin_cases j <;> simp [h1, h2, hb, hd]
    · right; ext i j; fin_cases i <;> fin_cases j <;> simp [h1, h2, hb, hd]
  | succ N ih =>
    intro M hM hN
    obtain ⟨h1, h2, h3⟩ := shape M hM
    set b := M.1 0 1 with hb
    set d := M.1 1 1 with hd
    by_cases hb0 : b = 0
    · exact ih M hM (by rw [← hb, hb0]; simp)
    have hAA : Commute A A := Commute.refl A
    have e1 : (M * A⁻¹).1 0 1 = b - d := by
      simp [A, SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_inv, Matrix.mul_apply,
        Fin.sum_univ_two, adjugate_fin_two, h2, ← hb]; ring
    have e2 : (M * A).1 0 1 = d + 2 * b := by
      simp [A, SpecialLinearGroup.coe_mul, Matrix.mul_apply, Fin.sum_univ_two, h2, ← hb]
      ring
    have hd0 : d ≠ 0 := by rintro h; rw [h] at h3; nlinarith [sq_nonneg b]
    have hcase : (b - d).natAbs < b.natAbs ∨ (d + 2 * b).natAbs < b.natAbs := by
      rcases lt_or_gt_of_ne hb0 with hb' | hb' <;> rcases lt_or_gt_of_ne hd0 with hd' | hd'
      · left
        have : b ≤ d := by by_contra hc; push_neg at hc; nlinarith
        omega
      · right
        have l1 : -b < d := by by_contra hc; push_neg at hc; nlinarith
        have l2 : d < -3 * b := by by_contra hc; push_neg at hc; nlinarith
        omega
      · right
        have l1 : d < -b := by by_contra hc; push_neg at hc; nlinarith
        have l2 : -3 * b < d := by by_contra hc; push_neg at hc; nlinarith
        omega
      · left
        have : d ≤ b := by by_contra hc; push_neg at hc; nlinarith
        omega
    rcases hcase with hc | hc
    · obtain ⟨n, hn⟩ := ih (M * A⁻¹) (hM.mul_left hAA.inv_left) (by rw [e1]; omega)
      refine ⟨n + 1, ?_⟩
      rw [zpow_add_one, ← neg_mul]
      exact hn.imp mul_inv_eq_iff_eq_mul.mp mul_inv_eq_iff_eq_mul.mp
    · obtain ⟨n, hn⟩ := ih (M * A) (hM.mul_left hAA) (by rw [e2]; omega)
      refine ⟨n - 1, ?_⟩
      rw [zpow_sub_one, ← neg_mul]
      exact hn.imp eq_mul_inv_of_mul_eq eq_mul_inv_of_mul_eq

/-! ### Lifting to `B₃` -/

theorem burauNeg_delta_sq : burauNeg (delta ^ 2) = -1 := by
  rw [map_pow, burauNeg_delta]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [ModularGroup.S, sq, SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_inv,
      Matrix.mul_apply, Fin.sum_univ_two, adjugate_fin_two]

theorem delta_conj_vertex : delta * vertex * delta⁻¹ = vertex⁻¹ :=
  electron_conj_vertex braid_rel

theorem commute_delta_sq_vertex : Commute (delta ^ 2) vertex := by
  have h : delta * vertex = vertex⁻¹ * delta := mul_inv_eq_iff_eq_mul.mp delta_conj_vertex
  have h' : delta * vertex⁻¹ = vertex * delta := by
    have := congrArg (·⁻¹) delta_conj_vertex
    simp only [mul_inv_rev, inv_inv] at this
    rw [← mul_assoc] at this
    exact mul_inv_eq_iff_eq_mul.mp this
  show delta ^ 2 * vertex = vertex * delta ^ 2
  rw [sq, mul_assoc, h, ← mul_assoc, h', mul_assoc]

/-- **The centraliser of the vertex** is generated by the vertex and the full twist. -/
theorem commutes_vertex_iff (x : BraidGroup 2) :
    Commute x vertex ↔ ∃ n k : ℤ, x = vertex ^ n * (delta ^ 2) ^ k := by
  constructor
  · intro h
    have hM : Commute (burauNeg x) A := by rw [← burauNeg_vertex]; exact h.map burauNeg
    obtain ⟨n, hn | hn⟩ := centraliser_A _ _ hM le_rfl
    · obtain ⟨k, hk⟩ := kernelIsDeltaFour ((vertex ^ n)⁻¹ * x) (by
        rw [map_mul, map_inv, map_zpow, burauNeg_vertex, hn, inv_mul_cancel])
      refine ⟨n, 2 * k, ?_⟩
      rw [inv_mul_eq_iff_eq_mul] at hk
      rw [hk, zpow_mul]; norm_cast
    · obtain ⟨k, hk⟩ := kernelIsDeltaFour ((vertex ^ n * delta ^ 2)⁻¹ * x) (by
        rw [map_mul, map_inv, map_mul, map_zpow, burauNeg_vertex, hn, burauNeg_delta_sq,
          mul_neg_one, inv_mul_cancel])
      refine ⟨n, 1 + 2 * k, ?_⟩
      rw [inv_mul_eq_iff_eq_mul] at hk
      rw [hk, zpow_add, zpow_one, zpow_mul, mul_assoc]; norm_cast
  · rintro ⟨n, k, rfl⟩
    exact ((Commute.refl vertex).zpow_left n).mul_left (commute_delta_sq_vertex.zpow_left k)

/-- **The braids that invert the photon vertex** are the electron word times powers of the vertex
and full twists. -/
theorem inverts_vertex_iff (x : BraidGroup 2) :
    x * vertex * x⁻¹ = vertex⁻¹ ↔ ∃ n k : ℤ, x = delta * vertex ^ n * (delta ^ 2) ^ k := by
  have key : x * vertex * x⁻¹ = vertex⁻¹ ↔ Commute (delta⁻¹ * x) vertex := by
    rw [← delta_conj_vertex, commute_iff_eq]
    constructor
    · intro h
      have h1 : x * vertex = delta * vertex * delta⁻¹ * x := mul_inv_eq_iff_eq_mul.mp h
      rw [mul_assoc, h1]; group
    · intro h
      rw [mul_inv_eq_iff_eq_mul]
      calc x * vertex = delta * (delta⁻¹ * x * vertex) := by group
        _ = _ := by rw [h]; group
  rw [key, commutes_vertex_iff]
  constructor
  · rintro ⟨n, k, h⟩; exact ⟨n, k, by rw [mul_assoc, ← h, mul_inv_cancel_left]⟩
  · rintro ⟨n, k, h⟩; exact ⟨n, k, by rw [h]; group⟩

/-- The full twist is central. -/
theorem delta_sq_central (g : BraidGroup 2) : Commute (delta ^ 2) g := by
  have hx : Commute (delta ^ 2) delta := (Commute.refl delta).pow_left 2
  have hy : Commute (delta ^ 2) KernelProof.yy := KernelProof.comm_y.symm
  have h0 : Commute (delta ^ 2) (σ 0) := by
    rw [KernelProof.σ0_eq]; exact hy.inv_right.mul_right hx
  have h1 : Commute (delta ^ 2) (σ 1) := by
    rw [KernelProof.σ1_eq]; exact hx.mul_right hy.inv_right
  have hg : g ∈ Subgroup.closure (Set.range (PresentedGroup.of :
      Fin 2 → PresentedGroup (braidRelators 2))) := by
    rw [PresentedGroup.closure_range_of]; exact Subgroup.mem_top g
  have hle : Subgroup.closure (Set.range (PresentedGroup.of :
      Fin 2 → PresentedGroup (braidRelators 2))) ≤ Subgroup.centralizer {delta ^ 2} := by
    rw [Subgroup.closure_le]
    rintro _ ⟨i, rfl⟩
    rw [SetLike.mem_coe, Subgroup.mem_centralizer_singleton_iff]
    fin_cases i
    · exact h0.eq.symm
    · exact h1.eq.symm
  exact (Subgroup.mem_centralizer_singleton_iff.mp (hle hg)).symm

/-- **Up to conjugation and full twists the electron is the only braid that inverts the photon
vertex**: every such braid is conjugate to an odd power of the half twist. -/
theorem inverts_vertex_conj {x : BraidGroup 2} (h : x * vertex * x⁻¹ = vertex⁻¹) :
    ∃ k : ℤ, IsConj (delta ^ (2 * k + 1)) x ∧
      exponentSum 2 x = Multiplicative.ofAdd (3 + 6 * k) := by
  obtain ⟨n, k, rfl⟩ := (inverts_vertex_iff x).mp h
  refine ⟨k, ?_, ?_⟩
  · obtain ⟨c, hc⟩ := isConj_iff.mp (isConj_electron_mul_zpow (s := σ 0) (t := σ 1) braid_rel n)
    have hz : ∀ g : BraidGroup 2, Commute (delta ^ 2) g := by
      intro g
      exact delta_sq_central g
    rw [isConj_iff]
    refine ⟨c, ?_⟩
    have hc' : c * delta * c⁻¹ = delta * vertex ^ n := hc
    rw [← hc', add_comm, zpow_add, zpow_one, zpow_mul]
    have := ((hz c⁻¹).zpow_left k).eq
    norm_cast at this ⊢
    simp only [mul_assoc]
    rw [this]
  · have hd : exponentSum 2 delta = Multiplicative.ofAdd (3 : ℤ) := by
      simp only [delta, map_mul, exponentSum_σ]; rfl
    have hv : exponentSum 2 vertex = 1 := by
      simp only [vertex, map_mul, map_inv, exponentSum_σ, mul_inv_cancel]
    rw [map_mul, map_mul, map_zpow, map_zpow, map_pow, hd, hv, one_zpow, mul_one]
    rw [← ofAdd_nsmul, ← ofAdd_zsmul, ← ofAdd_add]
    congr 1
    simp only [nsmul_eq_mul, smul_eq_mul]; push_cast; ring

/-- **At least three crossings.** The writhe of a braid that inverts the vertex is at least `3` in
absolute value. -/
theorem three_le_abs_writhe {x : BraidGroup 2} (h : x * vertex * x⁻¹ = vertex⁻¹) :
    3 ≤ |Multiplicative.toAdd (exponentSum 2 x)| := by
  obtain ⟨k, -, hk⟩ := inverts_vertex_conj h
  rw [hk, toAdd_ofAdd, le_abs]; omega

/-- **The minimum is the electron or its mirror**, up to conjugation. -/
theorem minimal_inverts_vertex {x : BraidGroup 2} (h : x * vertex * x⁻¹ = vertex⁻¹)
    (h3 : |Multiplicative.toAdd (exponentSum 2 x)| = 3) :
    IsConj delta x ∨ IsConj delta⁻¹ x := by
  obtain ⟨k, hc, hk⟩ := inverts_vertex_conj h
  rw [hk, toAdd_ofAdd] at h3
  have : k = 0 ∨ k = -1 := by
    rcases abs_eq (by norm_num : (0 : ℤ) ≤ 3) |>.mp h3 with h | h <;> omega
  rcases this with rfl | rfl
  · left; simpa using hc
  · right; simpa using hc

/-- The braid of a word: a letter is a generator with a sign. -/
def ofWord (w : List (Fin 2 × Bool)) : BraidGroup 2 :=
  (w.map fun l => if l.2 then σ l.1 else (σ l.1)⁻¹).prod

/-- The writhe of a word is at most its number of letters. -/
theorem abs_writhe_le_length (w : List (Fin 2 × Bool)) :
    |Multiplicative.toAdd (exponentSum 2 (ofWord w))| ≤ w.length := by
  induction w with
  | nil => simp [ofWord]
  | cons l w ih =>
    have hl : |Multiplicative.toAdd (exponentSum 2 (if l.2 then σ l.1 else (σ l.1)⁻¹))| = 1 := by
      split <;> simp
    have : ofWord (l :: w) = (if l.2 then σ l.1 else (σ l.1)⁻¹) * ofWord w := by simp [ofWord]
    rw [this, map_mul, toAdd_mul, List.length_cons]
    push_cast
    linarith [abs_add_le (Multiplicative.toAdd (exponentSum 2 (if l.2 then σ l.1 else (σ l.1)⁻¹)))
      (Multiplicative.toAdd (exponentSum 2 (ofWord w)))]

/-- **A word that inverts the photon vertex has at least three letters.** -/
theorem three_le_length {w : List (Fin 2 × Bool)}
    (h : ofWord w * vertex * (ofWord w)⁻¹ = vertex⁻¹) : 3 ≤ w.length := by
  exact_mod_cast (three_le_abs_writhe h).trans (abs_writhe_le_length w)

/-- **The shortest words that invert the photon vertex** are, up to conjugation, the electron word
and its mirror. -/
theorem shortest_inverts_vertex {w : List (Fin 2 × Bool)}
    (h : ofWord w * vertex * (ofWord w)⁻¹ = vertex⁻¹) (h3 : w.length = 3) :
    IsConj delta (ofWord w) ∨ IsConj delta⁻¹ (ofWord w) := by
  refine minimal_inverts_vertex h (le_antisymm ?_ (three_le_abs_writhe h))
  exact (abs_writhe_le_length w).trans_eq (by rw [h3]; rfl)

end QOU.BraidsAndKnots.VertexInversion
