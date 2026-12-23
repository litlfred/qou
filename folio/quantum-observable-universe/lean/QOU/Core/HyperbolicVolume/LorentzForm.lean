import Mathlib.LinearAlgebra.Complex.Module
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# The Lorentz form on Hermitian `2 × 2` matrices

A Hermitian matrix `[[a, w], [w̄, c]]` is the triple `(a, w, c) : ℝ × ℂ × ℝ`. Its determinant
`Q = a c − |w|²` (with `|w|² = Complex.normSq w`) is the Lorentz form of signature `(1, 3)`,
`Bf` is its polarisation, and the future causal cone is `Q ≥ 0`, `a, c ≥ 0`. Everything here
is polynomial in the coordinates: no norm, root, limit or measure.
-/

namespace QOU.HyperbolicVolume

/-- The Lorentz form `a c − |w|²` (the determinant). -/
def Q (X : ℝ × ℂ × ℝ) : ℝ := X.1 * X.2.2 - Complex.normSq X.2.1

/-- Its polarisation. -/
noncomputable def Bf (X Y : ℝ × ℂ × ℝ) : ℝ :=
  (X.1 * Y.2.2 + Y.1 * X.2.2) / 2 - (X.2.1.re * Y.2.1.re + X.2.1.im * Y.2.1.im)

/-- Future causal: `Q ≥ 0` with both diagonal entries `≥ 0`. -/
def Causal (X : ℝ × ℂ × ℝ) : Prop := 0 ≤ Q X ∧ 0 ≤ X.1 ∧ 0 ≤ X.2.2

theorem Q_eq (X : ℝ × ℂ × ℝ) :
    Q X = X.1 * X.2.2 - (X.2.1.re ^ 2 + X.2.1.im ^ 2) := by
  rw [Q, Complex.normSq_apply]; ring

theorem Q_sub_smul (X Y : ℝ × ℂ × ℝ) (s : ℝ) :
    Q (X - s • Y) = Q X - 2 * s * Bf X Y + s ^ 2 * Q Y := by
  simp only [Q_eq, Bf, Prod.fst_sub, Prod.snd_sub, Prod.smul_fst, Prod.smul_snd, smul_eq_mul,
    Complex.sub_re, Complex.sub_im, Complex.smul_re, Complex.smul_im]
  ring

theorem Q_add (X Y : ℝ × ℂ × ℝ) : Q (X + Y) = Q X + Q Y + 2 * Bf X Y := by
  simp only [Q_eq, Bf, Prod.fst_add, Prod.snd_add, Complex.add_re, Complex.add_im]
  ring

theorem Q_smul (r : ℝ) (X : ℝ × ℂ × ℝ) : Q (r • X) = r ^ 2 * Q X := by
  simp only [Q_eq, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Complex.smul_re, Complex.smul_im]
  ring

theorem Bf_smul (r r' : ℝ) (X Y : ℝ × ℂ × ℝ) : Bf (r • X) (r' • Y) = r * r' * Bf X Y := by
  simp only [Bf, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Complex.smul_re, Complex.smul_im]
  ring

theorem Bf_polar (X Y : ℝ × ℂ × ℝ) : Bf X Y = (Q (X + Y) - Q X - Q Y) / 2 := by
  rw [Q_add]; ring

theorem Bf_nonneg {X Y : ℝ × ℂ × ℝ} (hX : Causal X) (hY : Causal Y) : 0 ≤ Bf X Y := by
  obtain ⟨hq, ha, hc⟩ := hX
  obtain ⟨hq', ha', hc'⟩ := hY
  rw [Q_eq] at hq hq'
  set a := X.1; set c := X.2.2; set x := X.2.1.re; set y := X.2.1.im
  set a' := Y.1; set c' := Y.2.2; set x' := Y.2.1.re; set y' := Y.2.1.im
  show 0 ≤ (a * c' + a' * c) / 2 - (x * x' + y * y')
  have h1 : (x * x' + y * y') ^ 2 ≤ (x ^ 2 + y ^ 2) * (x' ^ 2 + y' ^ 2) := by
    nlinarith [sq_nonneg (x * y' - y * x')]
  have h2 : (x ^ 2 + y ^ 2) * (x' ^ 2 + y' ^ 2) ≤ (a * c) * (a' * c') :=
    mul_le_mul (by linarith) (by linarith) (by positivity) (by nlinarith)
  have h3 : (a * c) * (a' * c') ≤ ((a * c' + a' * c) / 2) ^ 2 := by
    nlinarith [sq_nonneg (a * c' - a' * c)]
  have h4 : 0 ≤ (a * c' + a' * c) / 2 := by positivity
  nlinarith [abs_le_of_sq_le_sq' (h1.trans (h2.trans h3)) h4]

theorem Causal.add {X Y : ℝ × ℂ × ℝ} (hX : Causal X) (hY : Causal Y) : Causal (X + Y) := by
  refine ⟨?_, add_nonneg hX.2.1 hY.2.1, add_nonneg hX.2.2 hY.2.2⟩
  rw [Q_add]; nlinarith [hX.1, hY.1, Bf_nonneg hX hY]

theorem Q_add_ge {X Y : ℝ × ℂ × ℝ} (hX : Causal X) (hY : Causal Y) : Q X ≤ Q (X + Y) := by
  rw [Q_add]; nlinarith [hY.1, Bf_nonneg hX hY]

theorem Causal.smul {X : ℝ × ℂ × ℝ} (hX : Causal X) {s : ℝ} (hs : 0 ≤ s) : Causal (s • X) :=
  ⟨by rw [Q_smul]; exact mul_nonneg (sq_nonneg _) hX.1, mul_nonneg hs hX.2.1,
    mul_nonneg hs hX.2.2⟩

theorem causal_zero : Causal 0 := ⟨by simp [Q], le_refl _, le_refl _⟩

theorem causal_fsum {ι : Type*} (s : Finset ι) (X : ι → ℝ × ℂ × ℝ) (hX : ∀ i ∈ s, Causal (X i)) :
    Causal (∑ i ∈ s, X i) := by
  induction s using Finset.cons_induction with
  | empty => simpa using causal_zero
  | cons a s ha ih =>
    rw [Finset.sum_cons]
    exact (hX a (Finset.mem_cons_self a s)).add (ih fun i hi => hX i (Finset.mem_cons_of_mem hi))

theorem Q_finset_sum_ge {ι : Type*} (s : Finset ι) (X : ι → ℝ × ℂ × ℝ)
    (hX : ∀ i ∈ s, Causal (X i)) {k : ι} (hk : k ∈ s) : Q (X k) ≤ Q (∑ i ∈ s, X i) := by
  induction s using Finset.cons_induction with
  | empty => exact absurd hk (Finset.notMem_empty k)
  | cons a s ha ih =>
    have hs : ∀ i ∈ s, Causal (X i) := fun i hi => hX i (Finset.mem_cons_of_mem hi)
    have hXa : Causal (X a) := hX a (Finset.mem_cons_self a s)
    rw [Finset.sum_cons]
    rcases Finset.mem_cons.1 hk with rfl | hk'
    · exact Q_add_ge hXa (causal_fsum s X hs)
    · refine (ih hs hk').trans ?_
      rw [add_comm]; exact Q_add_ge (causal_fsum s X hs) hXa

theorem Q_fsum_ge {ι : Type*} [Fintype ι] (X : ι → ℝ × ℂ × ℝ)
    (hX : ∀ i, Causal (X i)) (k : ι) : Q (X k) ≤ Q (∑ i, X i) :=
  Q_finset_sum_ge _ X (fun i _ => hX i) (Finset.mem_univ k)

/-- The discriminant of `s ↦ Q (X − s O)`. -/
noncomputable def disc (X O : ℝ × ℂ × ℝ) : ℝ := Bf X O ^ 2 - Q X * Q O

theorem Q_push_mul (X O : ℝ × ℂ × ℝ) (s : ℝ) :
    Q O * Q (X - s • O) = (Q O * s - Bf X O) ^ 2 - disc X O := by
  rw [Q_sub_smul, disc]; ring

/-- A sum of combinations: `Σ (mₖ + t λₖ) Xₖ = Y` when `Σ mₖ Xₖ = Y` and `Σ λₖ Xₖ = 0`. -/
theorem sum_add_mul_smul {ι : Type*} [Fintype ι] (X : ι → ℝ × ℂ × ℝ) {m l : ι → ℝ}
    {Y : ℝ × ℂ × ℝ} (hm : ∑ k, m k • X k = Y) (hl : ∑ k, l k • X k = 0) (t : ℝ) :
    ∑ k, (m k + t * l k) • X k = Y := by
  simp only [add_smul, Finset.sum_add_distrib, mul_smul, ← Finset.smul_sum, hm, hl, smul_zero,
    add_zero]

theorem causal_sum (X : Fin 4 → ℝ × ℂ × ℝ) (hX : ∀ i, Causal (X i)) (s : Finset (Fin 4)) :
    Causal (∑ i ∈ s, X i) := causal_fsum s X fun i _ => hX i

theorem pos_of_Q_pos {O : ℝ × ℂ × ℝ} (hOc : Causal O) (hO : 0 < Q O) : 0 < O.1 ∧ 0 < O.2.2 := by
  constructor
  · rcases hOc.2.1.lt_or_eq with h | h
    · exact h
    · rw [Q, ← h, zero_mul] at hO; nlinarith [Complex.normSq_nonneg O.2.1]
  · rcases hOc.2.2.lt_or_eq with h | h
    · exact h
    · rw [Q, ← h, mul_zero] at hO; nlinarith [Complex.normSq_nonneg O.2.1]

end QOU.HyperbolicVolume
