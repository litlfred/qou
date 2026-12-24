import QOU.Gravity.PalatiniTraceReversal

/-!
# The frame variation of the Palatini four-form

Owner, relayed by the M_tower lead (2026-12-01): *"Lean the variation"*. This file proves that the
first-order variation of the Palatini four-form `¼ ε_{abcd} e^a ∧ e^b ∧ R^{cd}` in the frame, with
the connection (hence each curvature two-form `R^{cd}`) held fixed, is
`−Σ_{a,f} h^a_f (Ric^f_a − ½ δ^f_a Scal) · vol` when `δe^a = Σ_f h^a_f e^f`. It removes the
variation hypothesis from item 2 of `prop:palatini-trace-reversal`. No physics claim: taking the
Palatini four-form as the gravity term is register entry N27.

## Model of the exterior algebra
The frame `e^0, …, e^3` is a basis of one-forms with central (scalar) coefficients in a commutative
ring `R`. A four-form is recorded by its coefficient on `vol = e^0 ∧ e^1 ∧ e^2 ∧ e^3`, and the wedge of
four one-forms with frame components `u, v, w, x : Fin 4 → R` has coefficient
`wedge4 u v w x = Σ ε^{ijkl} u_i v_j w_k x_l` (the determinant). In particular
`e^i ∧ e^j ∧ e^k ∧ e^l = ε^{ijkl} vol` (`wedge4_basis`). The curvature two-form is
`R^{cd} = ½ Σ_{m,n} R^{cd}_{mn} e^m ∧ e^n` with components in an `R`-module `A`.

## Results
* `palatini_expand`: `P(e + δθ) = P(e) + D(δθ) + Q(δθ)`, where `D` is linear in `δθ` (one `δθ`
  slot) and `Q` uses two (`Q (t • δθ) = t² • Q δθ`, `quadratic_homogeneous`). So `D` is the
  first-order variation.
* `first_variation_slots_equal`: the two slots of `D` contribute equally (relabelling `a ↔ b`).
* `palatini_first_variation`: with `δθ^a = Σ_f h^a_f e^f`,
  `D(δθ) = −Σ_{a,f} h^a_f • (Ric^f_a − ½ δ^f_a Scal)`.

No `sorry`, no axiom.
-/

namespace QOU.Gravity.PalatiniFrameVariation

open scoped BigOperators
open QOU.Gravity.PalatiniTraceReversal

variable {R : Type*} [CommRing R]

/-- Coefficient on `vol` of the wedge of four one-forms given by their frame components. -/
def wedge4 (u v w x : Fin 4 → R) : R :=
  ∑ i, ∑ j, ∑ k, ∑ l, (eps4 i j k l : R) * u i * v j * w k * x l

/-- The frame one-form `e^a`. -/
def frameVec (a : Fin 4) : Fin 4 → R := Pi.single a 1

theorem sum_single_mul {M : Type*} [AddCommMonoid M] [Module R M] (a : Fin 4) (g : Fin 4 → M) :
    ∑ i, (Pi.single a (1 : R) : Fin 4 → R) i • g i = g a := by
  rw [Finset.sum_eq_single a]
  · simp
  · intro b _ hb; simp [hb]
  · simp

/-- Coefficient on `vol` of `θ^a ∧ θ^b ∧ e^m ∧ e^n`, for one-forms with frame components `u, v`. -/
def pair (u v : Fin 4 → R) (m n : Fin 4) : R := ∑ i, ∑ j, (eps4 i j m n : R) * u i * v j

theorem single_eq_ite (a i : Fin 4) :
    (Pi.single a (1 : R) : Fin 4 → R) i = if i = a then 1 else 0 := by
  simp [Pi.single_apply]

theorem wedge4_frame_last (u v : Fin 4 → R) (m n : Fin 4) :
    wedge4 u v (frameVec m) (frameVec n) = pair u v m n := by
  unfold wedge4 pair frameVec
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  rw [Finset.sum_eq_single m]
  · rw [Finset.sum_eq_single n]
    · simp
    · intro c _ hc; simp [hc]
    · simp
  · intro c _ hc; simp [Pi.single_apply, hc]
  · simp

/-- `e^i ∧ e^j ∧ e^m ∧ e^n` has coefficient `ε^{ijmn}`. -/
theorem pair_frame (i j m n : Fin 4) :
    pair (frameVec (R := R) i) (frameVec j) m n = (eps4 i j m n : R) := by
  unfold pair frameVec
  rw [Finset.sum_eq_single i]
  · rw [Finset.sum_eq_single j]
    · simp
    · intro c _ hc; simp [hc]
    · simp
  · intro c _ hc; simp [hc]
  · simp

/-- `e^i ∧ e^j ∧ e^k ∧ e^l = ε^{ijkl} vol`. -/
theorem wedge4_basis (i j k l : Fin 4) :
    wedge4 (frameVec (R := R) i) (frameVec j) (frameVec k) (frameVec l) = (eps4 i j k l : R) := by
  rw [wedge4_frame_last, pair_frame]

/-- The first slot a combination `Σ_f h_f e^f`: `pair h e^b m n = Σ_f h_f ε^{fbmn}`. -/
theorem pair_comb_left (h : Fin 4 → R) (b m n : Fin 4) :
    pair h (frameVec b) m n = ∑ f, h f * (eps4 f b m n : R) := by
  unfold pair frameVec
  refine Finset.sum_congr rfl fun f _ => ?_
  rw [Finset.sum_eq_single b]
  · simp; ring
  · intro c _ hc; simp [hc]
  · simp

theorem pair_comb_right (h : Fin 4 → R) (a m n : Fin 4) :
    pair (frameVec a) h m n = ∑ f, h f * (eps4 a f m n : R) := by
  unfold pair frameVec
  rw [Finset.sum_eq_single a]
  · simp only [Pi.single_eq_same, mul_one]
    refine Finset.sum_congr rfl fun f _ => ?_
    ring
  · intro c _ hc; simp [hc]
  · simp

variable {A : Type*} [AddCommGroup A] [Module R A]
variable (ρ : Fin 4 → Fin 4 → Fin 4 → Fin 4 → A)

variable [Invertible (2 : R)]

/-- The Palatini four-form `¼ ε_{abcd} θ^a ∧ θ^b ∧ R^{cd}`, `R^{cd} = ½ Σ ρ^{cd}_{mn} e^m ∧ e^n`,
as its coefficient on `vol`, for a frame `θ` (`θ a` = frame components of `θ^a`). -/
def palatini (θ : Fin 4 → Fin 4 → R) : A :=
  ∑ a, ∑ b, ∑ c, ∑ d, ∑ m, ∑ n,
    ((⅟2 : R) * ⅟2 * ⅟2 * (eps4 a b c d : R) * pair (θ a) (θ b) m n) • ρ c d m n

/-- First-order part: one slot carries `δθ`. -/
def firstVar (δθ : Fin 4 → Fin 4 → R) : A :=
  ∑ a, ∑ b, ∑ c, ∑ d, ∑ m, ∑ n,
    ((⅟2 : R) * ⅟2 * ⅟2 * (eps4 a b c d : R)
      * (pair (δθ a) (frameVec b) m n + pair (frameVec a) (δθ b) m n)) • ρ c d m n

/-- Second-order part: both slots carry `δθ`. -/
def secondVar (δθ : Fin 4 → Fin 4 → R) : A :=
  ∑ a, ∑ b, ∑ c, ∑ d, ∑ m, ∑ n,
    ((⅟2 : R) * ⅟2 * ⅟2 * (eps4 a b c d : R) * pair (δθ a) (δθ b) m n) • ρ c d m n

omit [Invertible (2 : R)] in
theorem pair_add (u u' v v' : Fin 4 → R) (m n : Fin 4) :
    pair (u + u') (v + v') m n = pair u v m n + (pair u' v m n + pair u v' m n) + pair u' v' m n := by
  unfold pair
  simp only [Pi.add_apply, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  ring

/-- **Expansion.** `P(e + δθ) = P(e) + D(δθ) + Q(δθ)`. -/
theorem palatini_expand (δθ : Fin 4 → Fin 4 → R) :
    palatini ρ (fun a => frameVec a + δθ a) =
      palatini ρ (frameVec (R := R)) + firstVar ρ δθ + secondVar ρ δθ := by
  unfold palatini firstVar secondVar
  simp only [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
    Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun d _ =>
    Finset.sum_congr rfl fun m _ => Finset.sum_congr rfl fun n _ => ?_
  rw [pair_add, ← add_smul, ← add_smul]
  congr 1
  ring

omit [Invertible (2 : R)] in
theorem pair_smul (t : R) (u v : Fin 4 → R) (m n : Fin 4) :
    pair (t • u) (t • v) m n = t ^ 2 * pair u v m n := by
  unfold pair
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  simp only [Pi.smul_apply, smul_eq_mul]; ring

/-- `Q` is quadratic: `Q(t • δθ) = t² • Q(δθ)`, so `D` is the first-order variation. -/
theorem quadratic_homogeneous (t : R) (δθ : Fin 4 → Fin 4 → R) :
    secondVar ρ (fun a => t • δθ a) = (t ^ 2) • secondVar ρ δθ := by
  unfold secondVar
  simp only [Finset.smul_sum, smul_smul, pair_smul]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
    Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun d _ =>
    Finset.sum_congr rfl fun m _ => Finset.sum_congr rfl fun n _ => ?_
  congr 1; ring

omit [Invertible (2 : R)] in
theorem eps_swap12 : ∀ a b c d : Fin 4, eps4 b a c d = -eps4 a b c d := by decide

/-- The first slot's contribution, with `δθ^a = Σ_f h^a_f e^f`. -/
def slotOne (h : Fin 4 → Fin 4 → R) : A :=
  ∑ a, ∑ b, ∑ c, ∑ d, ∑ m, ∑ n,
    ((⅟2 : R) * ⅟2 * ⅟2 * (eps4 a b c d : R) * pair (h a) (frameVec b) m n) • ρ c d m n

def slotTwo (h : Fin 4 → Fin 4 → R) : A :=
  ∑ a, ∑ b, ∑ c, ∑ d, ∑ m, ∑ n,
    ((⅟2 : R) * ⅟2 * ⅟2 * (eps4 a b c d : R) * pair (frameVec a) (h b) m n) • ρ c d m n

theorem firstVar_eq_slots (h : Fin 4 → Fin 4 → R) :
    firstVar ρ h = slotOne ρ h + slotTwo ρ h := by
  unfold firstVar slotOne slotTwo
  simp only [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
    Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun d _ =>
    Finset.sum_congr rfl fun m _ => Finset.sum_congr rfl fun n _ => ?_
  rw [← add_smul]; congr 1; ring

/-- **The two slots contribute equally** (relabel `a ↔ b`; both `ε` change sign). -/
theorem first_variation_slots_equal (h : Fin 4 → Fin 4 → R) :
    slotTwo ρ h = slotOne ρ h := by
  unfold slotOne slotTwo
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
    Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun d _ =>
    Finset.sum_congr rfl fun m _ => Finset.sum_congr rfl fun n _ => ?_
  rw [pair_comb_right, pair_comb_left]
  congr 1
  rw [eps_swap12 b a c d]
  simp only [Finset.mul_sum]
  refine Finset.sum_congr rfl fun f _ => ?_
  rw [eps_swap12 f b m n]
  push_cast; ring

omit [Invertible (2 : R)] [Module R A] in
/-- Reorder a six-fold sum: the last index to the front. -/
theorem move_last_first (g : Fin 4 → Fin 4 → Fin 4 → Fin 4 → Fin 4 → Fin 4 → A) :
    ∑ b, ∑ c, ∑ d, ∑ m, ∑ n, ∑ f, g b c d m n f
      = ∑ f, ∑ b, ∑ c, ∑ d, ∑ m, ∑ n, g b c d m n f := by
  calc ∑ b, ∑ c, ∑ d, ∑ m, ∑ n, ∑ f, g b c d m n f
      = ∑ b, ∑ c, ∑ d, ∑ m, ∑ f, ∑ n, g b c d m n f :=
        Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun c _ =>
          Finset.sum_congr rfl fun d _ => Finset.sum_congr rfl fun m _ => Finset.sum_comm
    _ = ∑ b, ∑ c, ∑ d, ∑ f, ∑ m, ∑ n, g b c d m n f :=
        Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun c _ =>
          Finset.sum_congr rfl fun d _ => Finset.sum_comm
    _ = ∑ b, ∑ c, ∑ f, ∑ d, ∑ m, ∑ n, g b c d m n f :=
        Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun c _ => Finset.sum_comm
    _ = ∑ b, ∑ f, ∑ c, ∑ d, ∑ m, ∑ n, g b c d m n f :=
        Finset.sum_congr rfl fun b _ => Finset.sum_comm
    _ = ∑ f, ∑ b, ∑ c, ∑ d, ∑ m, ∑ n, g b c d m n f := Finset.sum_comm

/-- Slot one in terms of the contraction `epsEpsR`. -/
theorem slotOne_eq (h : Fin 4 → Fin 4 → R) :
    slotOne ρ h = ∑ a, ∑ f, ((⅟2 : R) * ⅟2 * ⅟2 * h a f) • epsEpsR ρ a f := by
  unfold slotOne epsEpsR
  refine Finset.sum_congr rfl fun a _ => ?_
  simp only [pair_comb_left, Finset.mul_sum, Finset.sum_smul, Finset.smul_sum]
  rw [move_last_first]
  refine Finset.sum_congr rfl fun f _ => Finset.sum_congr rfl fun b _ =>
    Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun d _ =>
    Finset.sum_congr rfl fun m _ => Finset.sum_congr rfl fun n _ => ?_
  rw [← Int.cast_smul_eq_zsmul R, smul_smul]
  congr 1
  push_cast; ring

/-- **The frame variation.** With `δθ^a = Σ_f h^a_f e^f` and the curvature two-forms fixed, the
first-order variation of `¼ ε_{abcd} θ^a ∧ θ^b ∧ R^{cd}` is
`−Σ_{a,f} h^a_f (Ric^f_a − ½ δ^f_a Scal)` times `vol`. -/
theorem palatini_first_variation
    (hA : ∀ c d m n, ρ d c m n = -ρ c d m n)
    (hB : ∀ c d m n, ρ c d n m = -ρ c d m n) (h : Fin 4 → Fin 4 → R) :
    firstVar ρ h = -∑ a, ∑ f, h a f • (ric ρ f a - ((⅟2 : R) * (kron f a : R)) • scal ρ) := by
  rw [firstVar_eq_slots, first_variation_slots_equal, slotOne_eq, ← Finset.sum_add_distrib,
    ← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [← Finset.sum_add_distrib, ← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun f _ => ?_
  rw [← smul_neg, ← palatini_trace_reversal ρ R hA hB a f, smul_smul, ← add_smul]
  congr 1
  have h2 : (2 : R) * ⅟2 = 1 := mul_invOf_self 2
  linear_combination (⅟2 * ⅟2 * h a f) * h2

/-- **Bundled statement of `prop:palatini-trace-reversal`.** For curvature components `ρ`
antisymmetric in both index pairs: (item 1) the contraction identity and its trace-reversed form,
for every pair of free indices; (item 2) the expansion of the Palatini four-form under a frame
perturbation into the unperturbed form, a part with one perturbed slot, and a part that scales
quadratically, together with the value of the one-slot (first-order) part. -/
theorem palatini_trace_reversal_statement
    (hA : ∀ c d m n, ρ d c m n = -ρ c d m n)
    (hB : ∀ c d m n, ρ c d n m = -ρ c d m n) :
    (∀ a f : Fin 4,
      epsEpsR ρ a f = (2 * kron f a) • scal ρ - (4 : ℤ) • ric ρ f a ∧
      ((⅟2 : R) * ⅟2) • epsEpsR ρ a f
        = -(ric ρ f a - ((⅟2 : R) * (kron f a : R)) • scal ρ)) ∧
    (∀ δθ : Fin 4 → Fin 4 → R,
      palatini ρ (fun a => frameVec a + δθ a) =
        palatini ρ (frameVec (R := R)) + firstVar ρ δθ + secondVar ρ δθ) ∧
    (∀ (t : R) (δθ : Fin 4 → Fin 4 → R),
      secondVar ρ (fun a => t • δθ a) = (t ^ 2) • secondVar ρ δθ) ∧
    (∀ h : Fin 4 → Fin 4 → R,
      firstVar ρ h = -∑ a, ∑ f, h a f • (ric ρ f a - ((⅟2 : R) * (kron f a : R)) • scal ρ)) :=
  ⟨fun a f => ⟨palatini_contraction ρ R hA hB a f, palatini_trace_reversal ρ R hA hB a f⟩,
    palatini_expand ρ, quadratic_homogeneous ρ, palatini_first_variation ρ hA hB⟩

end QOU.Gravity.PalatiniFrameVariation
