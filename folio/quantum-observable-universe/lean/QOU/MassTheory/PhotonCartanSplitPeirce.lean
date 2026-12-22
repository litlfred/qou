import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import QOU.MassTheory.PhotonCartanSplit

/-!
# The photon Cartan split without a flag: the Peirce decomposition of `σ₀`

Bean `qou-ug27`. `PhotonCartanSplit.lean` defines the split `𝔨 ⊕ 𝔭` of `End V_[2,1]` as the
diagonal and off-diagonal matrices in the Gelfand–Tsetlin basis, the `±1` eigenspaces of
`Ad diag(1, −1)`. This file states the same split with no basis and no flag, inside any
`R`-algebra `A` and for any element `s` with `s² = h·s + 1`:

* `𝔨 = {X | s·X = X·s}`, the centraliser of `s`;
* `𝔭 = {X | s·X + X·s = h·X}`.

In `V_[2,1]` with `s = σ₀` these are the diagonal and off-diagonal matrices, because the Gelfand–Tsetlin
involution is the element `J = [2]⁻¹(2σ₀ − h)` of `H₂ ⊂ H₃` itself (`J = diag(1, −1)` there). In
general the split is the Peirce decomposition of `A` for the idempotent `e = [2]⁻¹(s + q⁻¹)`:
`𝔨 = eAe ⊕ (1−e)A(1−e)`, `𝔭 = eA(1−e) ⊕ (1−e)Ae`.

## Proved (ring-first: `[CommRing R] [Ring A] [Algebra R A]`)

* `comm_k_p`, `comm_p_p`: `[𝔨, 𝔭] ⊆ 𝔭` and `[𝔭, 𝔭] ⊆ 𝔨`. These need no hypothesis on `s`.
* `e_idem`: `e² = e`, given `s² = h s + 1`, `q u = 1`, `h = q − u` and `(q + u) b = 1`.
* `kpart_mem`, `ppart_mem`, `decomp`: every `X` is `X_𝔨 + X_𝔭`, with the Peirce parts.
* `k_inf_p`: `𝔨 ∩ 𝔭 = 0`, because `2s − h` is a unit (its square is `[2]²`).

So the split depends only on `σ₀`, an element of the algebra, and not on a basis. Another flag
replaces `σ₀` by a conjugate, for example `σ₁ = (σ₀σ₁)σ₀(σ₀σ₁)⁻¹`, and moves the split by that
conjugation.

No `sorry`, no axiom, no class, no division: the units `q` and `[2]_q` enter as inverse witnesses.
-/

namespace QOU.MassTheory.PhotonCartanSplitPeirce

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- `𝔨`: the centraliser of `s`. -/
def InK (s X : A) : Prop := s * X = X * s

/-- `𝔭`: the `X` with `s X + X s = h X`. -/
def InP (h : R) (s X : A) : Prop := s * X + X * s = h • X

/-- `[𝔨, 𝔭] ⊆ 𝔭`, for any `s`. -/
theorem comm_k_p (h : R) (s X Y : A) (hX : InK s X) (hY : InP h s Y) :
    InP h s (X * Y - Y * X) := by
  unfold InK InP at *
  have h1 : s * (X * Y) + (X * Y) * s = X * (h • Y) := by
    rw [← hY, mul_add, ← mul_assoc s X Y, hX]; simp only [mul_assoc]
  have h2 : s * (Y * X) + (Y * X) * s = (h • Y) * X := by
    rw [← hY, add_mul, mul_assoc Y X s, ← hX]; simp only [mul_assoc]
  calc s * (X * Y - Y * X) + (X * Y - Y * X) * s
      = (s * (X * Y) + (X * Y) * s) - (s * (Y * X) + (Y * X) * s) := by noncomm_ring
    _ = X * (h • Y) - (h • Y) * X := by rw [h1, h2]
    _ = h • (X * Y - Y * X) := by rw [mul_smul_comm, smul_mul_assoc, smul_sub]

/-- `[𝔭, 𝔭] ⊆ 𝔨`, for any `s`: `s (X Y) = (X Y) s` when `X, Y ∈ 𝔭`. -/
theorem mul_p_p (h : R) (s X Y : A) (hX : InP h s X) (hY : InP h s Y) :
    InK s (X * Y) := by
  unfold InK InP at *
  have hX' : s * X = h • X - X * s := eq_sub_of_add_eq hX
  have hY' : s * Y = h • Y - Y * s := eq_sub_of_add_eq hY
  calc s * (X * Y) = (s * X) * Y := (mul_assoc _ _ _).symm
    _ = (h • X - X * s) * Y := by rw [hX']
    _ = h • (X * Y) - X * (s * Y) := by rw [sub_mul, smul_mul_assoc, mul_assoc]
    _ = h • (X * Y) - X * (h • Y - Y * s) := by rw [hY']
    _ = X * Y * s := by rw [mul_sub, mul_smul_comm, ← mul_assoc]; abel

theorem comm_p_p (h : R) (s X Y : A) (hX : InP h s X) (hY : InP h s Y) :
    InK s (X * Y - Y * X) := by
  have h1 := mul_p_p h s X Y hX hY
  have h2 := mul_p_p h s Y X hY hX
  unfold InK at *
  rw [mul_sub, sub_mul, h1, h2]

section Peirce

variable {q u b : R} {s : A}

/-- The Peirce idempotent `e = [2]⁻¹ (s + q⁻¹)`: the projector onto the `q`-eigenspace of `s`.
`u = q⁻¹`, `b = [2]⁻¹` are inverse witnesses. -/
def e (u b : R) (s : A) : A := b • (s + u • (1 : A))

/-- Hypotheses carried by every statement below: `q u = 1`, `(q + u) b = 1`, `s² = (q − u) s + 1`. -/
structure Hyp (q u b : R) (s : A) : Prop where
  hu : q * u = 1
  hb : (q + u) * b = 1
  hs : s * s = (q - u) • s + 1

/-- `s (s + u) = q (s + u)`: from `s² = (q − u) s + 1` and `q u = 1`. -/
theorem s_mul_shift (H : Hyp q u b s) : s * (s + u • (1 : A)) = q • (s + u • (1 : A)) := by
  rw [mul_add, H.hs, mul_smul_comm, mul_one, smul_add, smul_smul, H.hu, one_smul, sub_smul]
  abel

/-- `s` commutes with `s + u`. -/
theorem shift_mul_s (u : R) (s : A) : (s + u • (1 : A)) * s = s * (s + u • (1 : A)) := by
  rw [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]

theorem s_mul_e (H : Hyp q u b s) : s * e u b s = q • e u b s := by
  unfold e
  rw [mul_smul_comm, s_mul_shift H, smul_comm b q]

theorem e_mul_s (H : Hyp q u b s) : e u b s * s = q • e u b s := by
  unfold e
  rw [smul_mul_assoc, shift_mul_s, s_mul_shift H, smul_comm b q]

theorem e_idem (H : Hyp q u b s) : e u b s * e u b s = e u b s := by
  have hse := s_mul_e H
  nth_rewrite 1 [e]
  rw [smul_mul_assoc, add_mul, hse, smul_mul_assoc, one_mul, ← add_smul, smul_smul,
    mul_comm b, H.hb, one_smul]

/-- `s = q e − u (1 − e)`: the spectral decomposition of `s`, from `(q + u) b = 1`. -/
theorem s_decomp (H : Hyp q u b s) : s = q • e u b s - u • (1 - e u b s) := by
  have h1 : (q + u) • e u b s = s + u • (1 : A) := by
    unfold e; rw [smul_smul, H.hb, one_smul]
  have h2 : q • e u b s - u • (1 - e u b s) = (q + u) • e u b s - u • (1 : A) := by module
  rw [h2, h1, add_sub_cancel_right]

/-- If `s P = c P` and `Q s = d Q`, then `s (P X Q) = c (P X Q)` and `(P X Q) s = d (P X Q)`. -/
theorem sandwich (s P Q X : A) (c d : R) (hP : s * P = c • P) (hQ : Q * s = d • Q) :
    s * (P * X * Q) = c • (P * X * Q) ∧ P * X * Q * s = d • (P * X * Q) := by
  constructor
  · rw [← mul_assoc, ← mul_assoc, hP, smul_mul_assoc, smul_mul_assoc]
  · rw [mul_assoc (P * X) Q s, hQ, mul_smul_comm]

/-- `s (1 − e) = −u (1 − e)` and `(1 − e) s = −u (1 − e)`. -/
theorem s_mul_compl (H : Hyp q u b s) :
    s * (1 - e u b s) = (-u) • (1 - e u b s) ∧ (1 - e u b s) * s = (-u) • (1 - e u b s) := by
  have hse := s_mul_e H
  have hes := e_mul_s H
  have hdec := s_decomp H
  generalize e u b s = E at hse hes hdec ⊢
  have key : s - q • E = (-u) • (1 - E) := by rw [hdec]; module
  constructor
  · rw [mul_sub, mul_one, hse, key]
  · rw [sub_mul, one_mul, hes, key]

/-- The `𝔨` part: the Peirce diagonal `eXe + (1−e)X(1−e)`. -/
def kpart (u b : R) (s X : A) : A :=
  e u b s * X * e u b s + (1 - e u b s) * X * (1 - e u b s)

/-- The `𝔭` part: the Peirce off-diagonal `eX(1−e) + (1−e)Xe`. -/
def ppart (u b : R) (s X : A) : A :=
  e u b s * X * (1 - e u b s) + (1 - e u b s) * X * e u b s

theorem decomp (u b : R) (s X : A) : X = kpart u b s X + ppart u b s X := by
  unfold kpart ppart; noncomm_ring

theorem kpart_mem (H : Hyp q u b s) (X : A) : InK s (kpart u b s X) := by
  unfold InK kpart
  obtain ⟨hsf, hfs⟩ := s_mul_compl H
  obtain ⟨l1, r1⟩ := sandwich s (e u b s) (e u b s) X q q (s_mul_e H) (e_mul_s H)
  obtain ⟨l2, r2⟩ := sandwich s (1 - e u b s) (1 - e u b s) X (-u) (-u) hsf hfs
  rw [mul_add, add_mul, l1, r1, l2, r2]

theorem ppart_mem (H : Hyp q u b s) (X : A) : InP (q - u) s (ppart u b s X) := by
  unfold InP ppart
  obtain ⟨hsf, hfs⟩ := s_mul_compl H
  obtain ⟨l1, r1⟩ := sandwich s (e u b s) (1 - e u b s) X q (-u) (s_mul_e H) hfs
  obtain ⟨l2, r2⟩ := sandwich s (1 - e u b s) (e u b s) X (-u) q hsf (e_mul_s H)
  rw [mul_add, add_mul, l1, r1, l2, r2]
  module

/-- `𝔨 ∩ 𝔭 = 0`: from `s X = X s` and `s X + X s = h X`, `X (2s − h) = 0`, and `2s − h` is a
unit because `(2s − h)² = (q + u)² = [2]²`. -/
theorem k_inf_p (H : Hyp q u b s) (X : A) (hk : InK s X) (hp : InP (q - u) s X) : X = 0 := by
  unfold InK at hk
  unfold InP at hp
  rw [hk] at hp
  have hXT : X * ((2 : R) • s - (q - u) • (1 : A)) = 0 := by
    rw [mul_sub, mul_smul_comm, mul_smul_comm, mul_one, two_smul, hp, sub_self]
  have hTT : ((2 : R) • s - (q - u) • (1 : A)) * ((2 : R) • s - (q - u) • (1 : A)) =
      ((q + u) * (q + u)) • (1 : A) := by
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, H.hs]
    match_scalars
    · ring
    · linear_combination (-4 : R) * H.hu
  calc X = (((q + u) * b) * ((q + u) * b)) • X := by rw [H.hb, mul_one, one_smul]
    _ = (b * b) • (X * (((q + u) * (q + u)) • (1 : A))) := by
        rw [mul_smul_comm, mul_one, smul_smul]; congr 1; ring
    _ = (b * b) • (X * (((2 : R) • s - (q - u) • (1 : A)) *
          ((2 : R) • s - (q - u) • (1 : A)))) := by rw [hTT]
    _ = 0 := by rw [← mul_assoc, hXT, zero_mul, smul_zero]

end Peirce

section Block

open Matrix QOU.MassTheory.PhotonCartanSplit

variable {q u b : R}

/-- `σ₀ = diag(q, −q⁻¹)` on `V_[2,1]` satisfies the hypotheses. -/
theorem hyp_s1 (hu : q * u = 1) (hb : (q + u) * b = 1) : Hyp q u b (s1 q u) :=
  ⟨hu, hb, s1_quad hu⟩

/-- On the block, `J = [2]⁻¹(2σ₀ − h)` is `diag(1, −1)`. -/
theorem J_s1 (hb : (q + u) * b = 1) :
    b • ((2 : R) • s1 q u - (q - u) • (1 : Matrix (Fin 2) (Fin 2) R)) = !![1, 0; 0, -1] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [s1] <;> first | linear_combination hb | linear_combination -hb

/-- On the block, `𝔨` (centraliser of `σ₀`) is the diagonal matrices. -/
theorem inK_s1_iff (hb : (q + u) * b = 1) (X : Matrix (Fin 2) (Fin 2) R) :
    InK (s1 q u) X ↔ IsK X := by
  constructor
  · intro hX
    have h01 := congrFun (congrFun hX 0) 1
    have h10 := congrFun (congrFun hX 1) 0
    simp [s1, Matrix.mul_apply, Fin.sum_univ_two] at h01 h10
    refine ⟨?_, ?_⟩
    · linear_combination (-X 0 1) * hb + b * h01
    · linear_combination (-X 1 0) * hb - b * h10
  · rintro ⟨h01, h10⟩
    ext i j
    fin_cases i <;> fin_cases j <;> simp [s1, Matrix.mul_apply, Fin.sum_univ_two, h01, h10] <;> ring

/-- On the block, `𝔭` (the `h`-anticommutant of `σ₀`) is the off-diagonal matrices. -/
theorem inP_s1_iff (hb : (q + u) * b = 1) (X : Matrix (Fin 2) (Fin 2) R) :
    InP (q - u) (s1 q u) X ↔ IsP X := by
  constructor
  · intro hX
    have h00 := congrFun (congrFun hX 0) 0
    have h11 := congrFun (congrFun hX 1) 1
    simp [s1, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_two] at h00 h11
    refine ⟨?_, ?_⟩
    · linear_combination (-X 0 0) * hb + b * h00
    · linear_combination (-X 1 1) * hb - b * h11
  · rintro ⟨h00, h11⟩
    ext i j
    fin_cases i <;> fin_cases j <;> simp [s1, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_two, h00, h11] <;> ring

end Block

open Matrix QOU.MassTheory.PhotonCartanSplit in
/-- **The photon Cartan split, without a basis** (`prop:photon-cartan-split`). Its first conjunct is
`PhotonCartanSplit.photon_cartan_split` (the matrices; items 1, 2, 4, 5 and the block part of item 3). The flag-free part of item 3: in any
`R`-algebra, for `s` with `s² = hs + 1`, `𝔨 = {X | sX = Xs}` and `𝔭 = {X | sX + Xs = hX}` satisfy
`[𝔨, 𝔭] ⊆ 𝔭` and `[𝔭, 𝔭] ⊆ 𝔨`; every `X` is its Peirce parts for `e = [2]⁻¹(s + q⁻¹)`, and `𝔨 ∩ 𝔭 = 0`.
On the block, `J = [2]⁻¹(2σ₀ − h)` is `diag(1, −1)` and `𝔨`, `𝔭` are the diagonal and
off-diagonal matrices. -/
theorem photon_cartan_split_flag_free {q u b : R} (hu : q * u = 1) (hb : (q + u) * b = 1)
    (s : A) (hs : s * s = (q - u) • s + 1) :
    ((s1 q u * s1 q u = (q - u) • s1 q u + 1 ∧
      s2 q u b * s2 q u b = (q - u) • s2 q u b + 1 ∧
      s1 q u * s2 q u b * s1 q u = s2 q u b * s1 q u * s2 q u b ∧
      trace (s2 q u b) = q - u ∧ det (s2 q u b) = -1) ∧
    (s2 q u b * s2inv q u b = 1 ∧ s1 q u * s2inv q u b = V q u b ∧
      trace (V q u b) = -(1 + (q - u) ^ 2) ∧ det (V q u b) = 1) ∧
    ((∀ X Y : Matrix (Fin 2) (Fin 2) R, IsP X → IsP Y → IsK (X * Y - Y * X)) ∧
      (∀ D X : Matrix (Fin 2) (Fin 2) R, IsK D → IsP X → IsP (D * X - X * D)) ∧
      (∀ X Y Z : Matrix (Fin 2) (Fin 2) R, IsP X → IsP Y → IsP Z →
        IsP ((X * Y - Y * X) * Z - Z * (X * Y - Y * X))) ∧
      IsK (s1 q u) ∧ s2 q u b 1 0 = b ∧ V q u b 1 0 = -u * b ∧
      (∀ φ0 φ1 φ01 : R,
        photon (q := q) (u := u) (b := b) φ0 φ1 φ01 0 1 =
            (φ1 + φ01 * q) * ((q ^ 2 + 1 + u ^ 2) * b) ∧
          photon (q := q) (u := u) (b := b) φ0 φ1 φ01 1 0 = (φ1 - φ01 * u) * b)) ∧
    (V q u b 0 1 * V q u b 1 0 = -(1 - b ^ 2) ∧
      V q u b 0 1 * V q u b 1 0 = -(b * ((q - b) + u)) ∧
      V q u b 0 1 * V q u b 1 0 = ((q - b) - q) * (q * (q - b) + 1) * u) ∧
    (trace (s1 q u - s2 q u b) = 0 ∧
      ∀ x y : R, IsUnit x → IsUnit y → x * y * x = y * x * y → x = y)) ∧
    ((∀ X Y : A, InK s X → InP (q - u) s Y → InP (q - u) s (X * Y - Y * X)) ∧
      (∀ X Y : A, InP (q - u) s X → InP (q - u) s Y → InK s (X * Y - Y * X)) ∧
      (∀ X : A, X = kpart u b s X + ppart u b s X ∧ InK s (kpart u b s X) ∧
        InP (q - u) s (ppart u b s X)) ∧
      (∀ X : A, InK s X → InP (q - u) s X → X = 0)) ∧
    (b • ((2 : R) • QOU.MassTheory.PhotonCartanSplit.s1 q u
        - (q - u) • (1 : Matrix (Fin 2) (Fin 2) R)) = !![1, 0; 0, -1] ∧
      (∀ X, InK (QOU.MassTheory.PhotonCartanSplit.s1 q u) X ↔
        QOU.MassTheory.PhotonCartanSplit.IsK X) ∧
      (∀ X, InP (q - u) (QOU.MassTheory.PhotonCartanSplit.s1 q u) X ↔
        QOU.MassTheory.PhotonCartanSplit.IsP X)) := by
  have H : Hyp q u b s := ⟨hu, hb, hs⟩
  exact ⟨QOU.MassTheory.PhotonCartanSplit.photon_cartan_split hu hb, ⟨fun X Y hX hY => comm_k_p _ s X Y hX hY, fun X Y hX hY => comm_p_p _ s X Y hX hY,
    fun X => ⟨decomp u b s X, kpart_mem H X, ppart_mem H X⟩, fun X hk hp => k_inf_p H X hk hp⟩,
    ⟨J_s1 hb, inK_s1_iff hb, inP_s1_iff hb⟩⟩

end QOU.MassTheory.PhotonCartanSplitPeirce
