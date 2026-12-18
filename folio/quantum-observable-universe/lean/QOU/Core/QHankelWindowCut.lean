/-
Copyright (c) 2026 litlfred. Released under CC BY 4.0.
-/
import QOU.Core.QHankelLatticeDarbouxCut
import QOU.Nuclear.QHankelGreenIdentity

/-!
# The q-Hankel window identity on cuts (QHankel cut chain, stage 4a)

Stage 4a of the cut-form rewrite of `QOU.Transcendental.Nuclear.QHankelOrthogonalityAndInversionReal`
(owner card 2026-12-11, "Cut forms, chain by chain"). Over an ordered commutative ring `K` with
`[Archimedean K]`, positive elements units (`hU`). No `tsum`, no real number.

`QOU.Nuclear.QHankel.qhankel_window` is exact for exact solutions of the lattice Jacobi
equation. The square partial sums `latticeBox p t k n` solve it only up to a null defect
(`null_latticeBox_jacobi`). The Green identity keeps track of the defects:

* `green_window_defect`: for any `F, G` with Jacobi defects `dF, dG`,
  `(μ − λ) Σ_{i<N} w F G = t (D_top − D_bottom) + Σ_{i<N} (F dG − G dF)`.
  No hypothesis: the defects are defined as what is left over.
* `exists_phiBox_bound`, `exists_latticeBox_bound`: for fixed arguments the square partial
  sums are bounded uniformly in the stage `n`.
* `Null.mul_bounded`: a bounded sequence times a null sequence is null.
* `null_latticeBox_window`: for fixed dilates `r, s`, window start `a` and length `N`,
  `(Q^s − Q^r) Σ_{i<N} Q^{a+i} G(a+i+r) G(a+i+s) − t (D_top − D_bottom)` is null in the stage.
  This is the cut form of the window step of `qhankel_orthogonality_int`.

No `sorry`, no axiom, no empirical input.
-/

noncomputable section

namespace QOU.Core.QHankelWindowCut

open Finset QOU.Transcendental.Nuclear.QHankelReal QOU.Core.QHankelEulerCut
  QOU.Core.QHankelPhiCut QOU.Core.QHankelLatticeBoundsCut QOU.Core.QHankelLatticeDarbouxCut
  QOU.Nuclear.QHankel

/-! ## The Green identity with defects (any commutative ring) -/

section Algebra

variable {K : Type*} [CommRing K]

/-- The Jacobi defect `t (F_{k+1} + F_{k−1}) − (1 + t²) F_k + λ w_k F_k`. -/
def jacobiDefect (t lam : K) (w F : ℤ → K) (k : ℤ) : K :=
  t * (F (k + 1) + F (k - 1)) - (1 + t ^ 2) * F k + lam * w k * F k

/-- **Discrete Green identity with defects.** No hypothesis on `F, G`: the defects record
how far each is from solving the lattice equation. -/
theorem green_window_defect (t lam mu : K) (w F G : ℤ → K) (m : ℤ) (N : ℕ) :
    (mu - lam) * ∑ i ∈ range N, w (m + i) * F (m + i) * G (m + i) =
      t * (casoratian F G (m + N - 1) - casoratian F G (m - 1)) +
        ∑ i ∈ range N, (F (m + i) * jacobiDefect t mu w G (m + i) -
          G (m + i) * jacobiDefect t lam w F (m + i)) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [sum_range_succ, mul_add, ih, sum_range_succ]
    simp only [casoratian, jacobiDefect, Nat.cast_succ]
    rw [show m + (N + 1 : ℤ) - 1 + 1 = m + N + 1 by ring, show m + (N + 1 : ℤ) - 1 = m + N by ring,
      show m + (N : ℤ) - 1 + 1 = m + N by ring]
    ring

end Algebra

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-! ## Bounded times null -/

/-- **A bounded sequence times a null sequence is null.** -/
theorem Null.mul_bounded (hU : ∀ x : K, 0 < x → IsUnit x) {a u : ℕ → K} {B : K}
    (hB : 0 ≤ B) (ha : ∀ n, |a n| ≤ B) (hu : Null u) : Null (fun n => a n * u n) := by
  intro ε hε
  obtain ⟨M, hM⟩ := hu.const_mul hU B ε hε
  refine ⟨M, fun n hn => ?_⟩
  have h := hM n hn
  simp only at h
  rw [abs_mul] at h ⊢
  rw [abs_of_nonneg hB] at h
  exact (mul_le_mul_of_nonneg_right (ha n) (abs_nonneg _)).trans h

/-! ## Stage bounds for fixed arguments -/

/-- **For fixed `b, z` the square partial sums `Φ_n(b, z)` are bounded in `n`.** -/
theorem exists_phiBox_bound [Archimedean K] {Q : K} (hU : ∀ x : K, 0 < x → IsUnit x)
    (hQ0 : 0 < Q) (hQ1 : Q < 1) (b z : K) :
    ∃ B : K, 0 ≤ B ∧ ∀ n, |phiBox Q b z n| ≤ B := by
  obtain ⟨A, hA0, hA⟩ := exists_sum_eAbs_bound hU hQ0 hQ1 b
  obtain ⟨C, hC0, hC⟩ := exists_sum_eAbs_bound hU hQ0 hQ1 z
  refine ⟨A * C, mul_nonneg hA0 hC0, fun n => ?_⟩
  rw [phiBox_eq_double]
  have hsz : 0 ≤ ∑ j ∈ range n, eAbs Q z j := Finset.sum_nonneg (fun j _ => eAbs_nonneg Q z j)
  calc |∑ j ∈ range n, ∑ i ∈ range n, phiTerm Q b z i j|
      ≤ ∑ j ∈ range n, ∑ i ∈ range n, |phiTerm Q b z i j| :=
        (Finset.abs_sum_le_sum_abs _ _).trans
          (Finset.sum_le_sum (fun j _ => Finset.abs_sum_le_sum_abs _ _))
    _ ≤ ∑ j ∈ range n, ∑ i ∈ range n, eAbs Q b i * eAbs Q z j :=
        Finset.sum_le_sum (fun j _ => Finset.sum_le_sum
          (fun i _ => abs_phiTerm_le hQ0 hQ1 b z i j))
    _ = (∑ i ∈ range n, eAbs Q b i) * ∑ j ∈ range n, eAbs Q z j := by
        rw [Finset.sum_mul_sum, Finset.sum_comm]
    _ ≤ A * C := mul_le_mul (hA n) (hC n) hsz hA0

/-- **For fixed `k` the lattice boxes `G_t(k)` are bounded in the stage.** -/
theorem exists_latticeBox_bound [Archimedean K] (hU : ∀ x : K, 0 < x → IsUnit x)
    {p : Kˣ} (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1) (t : Kˣ) (k : ℤ) :
    ∃ B : K, 0 ≤ B ∧ ∀ n, |latticeBox p t k n| ≤ B := by
  have hQ0 : 0 < (p : K) ^ 2 := by positivity
  have hQ1 : (p : K) ^ 2 < 1 := by nlinarith
  obtain ⟨B, hB0, hB⟩ := exists_phiBox_bound hU hQ0 hQ1 ((p : K) ^ 2 * (t : K) ^ 2)
    (((p ^ 2) ^ (k + 1) : Kˣ) : K)
  refine ⟨|((t ^ k : Kˣ) : K)| * B, mul_nonneg (abs_nonneg _) hB0, fun n => ?_⟩
  unfold latticeBox
  rw [abs_mul]
  exact mul_le_mul_of_nonneg_left (hB n) (abs_nonneg _)

/-! ## The window identity on cuts -/

/-- **The q-Hankel window identity on cuts.** For fixed dilates `r, s`, window start `a` and
length `N`, the window identity of `qhankel_window` holds for the lattice boxes up to a null
sequence in the stage `n`. -/
theorem null_latticeBox_window [Archimedean K] (hU : ∀ x : K, 0 < x → IsUnit x)
    {p : Kˣ} (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1) (t : Kˣ) (r s a : ℤ) (N : ℕ) :
    Null (fun n =>
      ((((p ^ 2) ^ s : Kˣ) : K) - (((p ^ 2) ^ r : Kˣ) : K)) *
          ∑ i ∈ range N, (((p ^ 2) ^ (a + i) : Kˣ) : K) * latticeBox p t (a + i + r) n *
            latticeBox p t (a + i + s) n -
        (t : K) * (casoratian (fun k => latticeBox p t (k + r) n)
            (fun k => latticeBox p t (k + s) n) (a + N - 1) -
          casoratian (fun k => latticeBox p t (k + r) n)
            (fun k => latticeBox p t (k + s) n) (a - 1))) := by
  have key : ∀ n,
      ((((p ^ 2) ^ s : Kˣ) : K) - (((p ^ 2) ^ r : Kˣ) : K)) *
          ∑ i ∈ range N, (((p ^ 2) ^ (a + i) : Kˣ) : K) * latticeBox p t (a + i + r) n *
            latticeBox p t (a + i + s) n -
        (t : K) * (casoratian (fun k => latticeBox p t (k + r) n)
            (fun k => latticeBox p t (k + s) n) (a + N - 1) -
          casoratian (fun k => latticeBox p t (k + r) n)
            (fun k => latticeBox p t (k + s) n) (a - 1)) =
      ∑ i ∈ range N,
        (latticeBox p t (a + i + r) n *
            jacobiDefect (t : K) (((p ^ 2) ^ s : Kˣ) : K) (fun k => (((p ^ 2) ^ k : Kˣ) : K))
              (fun k => latticeBox p t (k + s) n) (a + i) -
          latticeBox p t (a + i + s) n *
            jacobiDefect (t : K) (((p ^ 2) ^ r : Kˣ) : K) (fun k => (((p ^ 2) ^ k : Kˣ) : K))
              (fun k => latticeBox p t (k + r) n) (a + i)) := by
    intro n
    rw [green_window_defect (t : K) (((p ^ 2) ^ r : Kˣ) : K) (((p ^ 2) ^ s : Kˣ) : K)
      (fun k => (((p ^ 2) ^ k : Kˣ) : K)) (fun k => latticeBox p t (k + r) n)
      (fun k => latticeBox p t (k + s) n) a N]
    ring
  simp only [key]
  -- each defect is a shifted Jacobi defect of the lattice boxes
  have hdef : ∀ (d k : ℤ), Null (fun n => jacobiDefect (t : K) (((p ^ 2) ^ d : Kˣ) : K)
      (fun k => (((p ^ 2) ^ k : Kˣ) : K)) (fun k => latticeBox p t (k + d) n) k) := by
    intro d k
    have h := null_latticeBox_jacobi hU hp0 hp1 t (k + d)
    have e : (((p ^ 2) ^ d : Kˣ) : K) * (((p ^ 2) ^ k : Kˣ) : K) =
        (((p ^ 2) ^ (k + d) : Kˣ) : K) := by
      rw [← Units.val_mul, ← zpow_add, add_comm d k]
    have hfun : (fun n => jacobiDefect (t : K) (((p ^ 2) ^ d : Kˣ) : K)
        (fun k => (((p ^ 2) ^ k : Kˣ) : K)) (fun k => latticeBox p t (k + d) n) k) =
        (fun n => (t : K) * (latticeBox p t (k + d + 1) n + latticeBox p t (k + d - 1) n) -
          (1 + (t : K) ^ 2) * latticeBox p t (k + d) n +
          (((p ^ 2) ^ (k + d) : Kˣ) : K) * latticeBox p t (k + d) n) := by
      funext n
      simp only [jacobiDefect]
      rw [show k + 1 + d = k + d + 1 by ring, show k - 1 + d = k + d - 1 by ring, ← e]
    rw [hfun]
    exact h
  refine null_sum hU N (fun i _ => ?_)
  have hsub : ∀ u v : ℕ → K, Null u → Null v → Null (fun n => u n - v n) := by
    intro u v hu hv
    have := hu.add hU (hv.const_mul hU (-1))
    simpa [sub_eq_add_neg] using this
  obtain ⟨B₁, hB₁, hb₁⟩ := exists_latticeBox_bound hU hp0 hp1 t (a + i + r)
  obtain ⟨B₂, hB₂, hb₂⟩ := exists_latticeBox_bound hU hp0 hp1 t (a + i + s)
  exact hsub _ _ (Null.mul_bounded hU hB₁ hb₁ (hdef s (a + i)))
    (Null.mul_bounded hU hB₂ hb₂ (hdef r (a + i)))

end QOU.Core.QHankelWindowCut
