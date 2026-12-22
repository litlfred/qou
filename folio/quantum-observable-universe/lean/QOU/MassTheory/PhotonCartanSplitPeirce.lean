import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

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

end QOU.MassTheory.PhotonCartanSplitPeirce
