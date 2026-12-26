/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.SeriesCoefficients
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometric
import QOU.Transcendental.QCalculus.GaroufalidisWheelerSlashReal

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: the period lattice and the parameters

Points off the lattice `ℤ + ℤ τ`, parameters off the resonances, and their behaviour under
`(z, p, τ) ↦ (z / τ, p / τ, -1 / τ)`, under the involution of the parameters and under `SL(2, ℤ)`. The
statements about the inversion hold over any commutative ring, with `u τ = 1` in place of a division
by `τ`; over `ℂ` they are restated with `-1 / τ`.

-- Ref: [garoufalidis-wheeler-modular] §3, Theorem 1.4.
-/
open Set
open scoped MatrixGroups

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e
open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_one jfac nfac actT entries_det latticeTranslates cutPlane)
open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b InLattice Resonant qPochFin)

section Ring

variable {R : Type*} [CommRing R] {n : ℕ}

/-- `y ∈ ℕ + ℕ τ` -/
def LatCone (τ y : R) : Prop := ∃ m n : ℕ, y = m + n * τ

/-- `z` is off the lattice -/
def OffLattice (z τ : R) : Prop := ∀ m k : ℤ, z ≠ m + k * τ

/-- generic lower parameters: no two differ by a lattice point -/
def GenericLower {ι : Type*} (B : ι → R) (τ : R) : Prop := ∀ i j, i ≠ j → ∀ m n : ℤ, B i - B j ≠ m + n * τ

/-- first pole of the `j`-th family -/
def polePoint {ι : Type*} (B : ι → R) (τ : R) (j : ι) : R := 1 + τ - B j

/-- parameters of the hypergeometric equation, over a ring -/
abbrev RingParam (R : Type*) (n : ℕ) := (Fin (n + 1) → R) × (Fin n → R)

/-- the parameters of the state integral: numerator shifts -/
def shiftA (p : RingParam R n) (i : Fin (n + 1)) : R := p.1 i - 1

/-- denominator shifts -/
def shiftB (τ : R) (p : RingParam R n) : Fin (n + 1) → R := Fin.cons (τ - 1) p.2

/-- off the resonances, in the coordinates of the state integral -/
structure OffResonant (p : RingParam R n) (τ : R) : Prop where
  al : ∀ i, ∀ m k : ℤ, p.1 i ≠ m + k * τ
  bl : ∀ i, ∀ m k : ℤ, p.2 i ≠ m + k * τ
  ab : ∀ i j, ∀ m k : ℤ, shiftA p i - shiftB τ p j ≠ m + k * τ
  bb : GenericLower (shiftB τ p) τ

/-- the second lattice form in `z` -/
def secondForm (τ : R) (p : RingParam R n) : R := ∑ i, (shiftA p i - shiftB τ p i)

/-- regular points -/
structure RegularStrip (z : R) (p : RingParam R n) (τ : R) : Prop where
  nr : OffResonant p τ
  zl : OffLattice z τ
  s : OffLattice (z + secondForm τ p) τ

/-- the dual parameters -/
def dualParam (τ : R) (p : RingParam R n) : RingParam R n := (fun i => τ - 1 - p.1 i, fun i => 2 * (τ - 1) - p.2 i)

/-- the dual argument -/
def dualArg (τ : R) (p : RingParam R n) (z : R) : R := z + ∑ i, (shiftA p i - shiftB τ p i) + (n + 1) * (1 + τ)

theorem shiftA_dualParam (τ : R) (p : RingParam R n) (i : Fin (n + 1)) : shiftA (dualParam τ p) i = τ - 3 - shiftA p i := by simp only [shiftA, dualParam]; ring

theorem shiftB_dualParam (τ : R) (p : RingParam R n) (i : Fin (n + 1)) : shiftB τ (dualParam τ p) i = 2 * (τ - 1) - shiftB τ p i := by
  refine Fin.cases ?_ (fun i => ?_) i
  · simp only [shiftB, Fin.cons_zero]; ring
  · simp only [shiftB, dualParam, Fin.cons_succ]

theorem secondForm_dualParam (τ : R) (p : RingParam R n) : secondForm τ (dualParam τ p) = -secondForm τ p - (n + 1) * (1 + τ) := by
  have : ((n : R) + 1) * (1 + τ) = ∑ _i : Fin (n + 1), (1 + τ) := by rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]; push_cast; rfl
  rw [this, secondForm, secondForm, ← Finset.sum_neg_distrib, ← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun i _ => by rw [shiftA_dualParam, shiftB_dualParam]; ring

theorem OffLattice.shift {z τ : R} (h : OffLattice z τ) (m k : ℤ) : OffLattice (z + m + k * τ) τ := fun m' k' hk => h (m' - m) (k' - k) (by push_cast; linear_combination hk)

theorem RegularStrip.shift {z τ : R} {p : RingParam R n} (h : RegularStrip z p τ) (m k : ℤ) : RegularStrip (z + m + k * τ) p τ :=
  ⟨h.nr, h.zl.shift m k, by have := h.s.shift m k; rwa [show z + m + k * τ + secondForm τ p = z + secondForm τ p + m + k * τ by ring]⟩

theorem OffResonant.res {p : RingParam R n} {τ : R} (h : OffResonant p τ) : (∀ i, ∀ m k : ℤ, shiftB τ p i = m + k * τ → i = 0) := fun i => by
  refine Fin.cases (fun _ _ _ => rfl) (fun i m k hk => ?_) i
  exact absurd (by simpa [shiftB] using hk) (h.bl i m k)

theorem not_cone_of {τ y : R} (h : ∀ m k : ℤ, y ≠ m + k * τ) : ¬ LatCone τ y := fun ⟨m, k, hk⟩ => h m k (by rw [hk]; push_cast; rfl)

theorem OffResonant.dual {p : RingParam R n} {τ : R} (h : OffResonant p τ) : OffResonant (dualParam τ p) τ := by
  refine ⟨fun i m k hk => ?_, fun i m k hk => ?_, fun i j m k hk => ?_, fun i j hij m k hk => ?_⟩
  · exact h.al i (-1 - m) (1 - k) (by simp only [dualParam] at hk; push_cast; linear_combination -hk)
  · exact h.bl i (-2 - m) (2 - k) (by simp only [dualParam] at hk; push_cast; linear_combination -hk)
  · rw [shiftA_dualParam, shiftB_dualParam] at hk
    exact h.ab i j (-1 - m) (-1 - k) (by push_cast; linear_combination -hk)
  · rw [shiftB_dualParam, shiftB_dualParam] at hk
    exact h.bb j i (Ne.symm hij) m k (by linear_combination hk)

/-- the involution preserves regular points -/
theorem RegularStrip.dual {z τ : R} {p : RingParam R n} (h : RegularStrip z p τ) : RegularStrip (dualArg τ p z) (dualParam τ p) τ := by
  refine ⟨⟨fun i m k hk => ?_, fun i m k hk => ?_, fun i j m k hk => ?_, fun i j hij m k hk => ?_⟩, ?_, ?_⟩
  · exact h.nr.al i (-1 - m) (1 - k) (by simp only [dualParam] at hk; push_cast; linear_combination -hk)
  · exact h.nr.bl i (-2 - m) (2 - k) (by simp only [dualParam] at hk; push_cast; linear_combination -hk)
  · rw [shiftA_dualParam, shiftB_dualParam] at hk
    exact h.nr.ab i j (-1 - m) (-1 - k) (by push_cast; linear_combination -hk)
  · rw [shiftB_dualParam, shiftB_dualParam] at hk
    exact h.nr.bb j i (Ne.symm hij) m k (by linear_combination hk)
  · have := h.s.shift (n + 1) (n + 1)
    convert this using 1; rw [dualArg, ← secondForm]; push_cast; ring
  · convert h.zl using 1; rw [secondForm_dualParam, dualArg, ← secondForm]; ring

/-- exchange of the two periods -/
theorem cone_inv {u τ y : R} (h : u * τ = 1) : LatCone u (u * y) ↔ LatCone τ y := by
  constructor
  · rintro ⟨m, n, hk⟩; exact ⟨n, m, by linear_combination τ * hk - (y - n) * h⟩
  · rintro ⟨m, n, rfl⟩; exact ⟨n, m, by linear_combination (n : R) * h⟩

theorem OffLattice.inv {u τ z : R} (h : u * τ = 1) (H : OffLattice z τ) : OffLattice (u * z) (-u) := fun m k hk =>
  H (-k) m (by push_cast; linear_combination τ * hk - (z + k) * h)

theorem shiftA_smul (u : R) (p : RingParam R n) (i : Fin (n + 1)) : shiftA (u • p) i = u * (shiftA p i + 1) - 1 := by simp [shiftA]

theorem shiftB_smul {u τ : R} (h : u * τ = 1) (p : RingParam R n) (i : Fin (n + 1)) : shiftB (-u) (u • p) i = u * shiftB τ p i - if i = 0 then 2 else 0 := by
  refine Fin.cases ?_ (fun i => ?_) i
  · simp only [shiftB, Fin.cons_zero, if_true]; linear_combination -h
  · simp [shiftB, Fin.succ_ne_zero]

theorem OffResonant.inv {u τ : R} {p : RingParam R n} (h : u * τ = 1) (H : OffResonant p τ) : OffResonant (u • p) (-u) := by
  refine ⟨fun i => OffLattice.inv h (H.al i), fun i => OffLattice.inv h (H.bl i), fun i j m k hk => ?_, fun i j hij m k hk => ?_⟩
  · rw [shiftA_smul, shiftB_smul h] at hk
    split_ifs at hk
    · exact H.ab i j (-k - 1) (m - 1) (by push_cast; linear_combination τ * hk - (shiftA p i + 1 - shiftB τ p j + k) * h)
    · exact H.ab i j (-k - 1) (m + 1) (by push_cast; linear_combination τ * hk - (shiftA p i + 1 - shiftB τ p j + k) * h)
  · rw [shiftB_smul h, shiftB_smul h] at hk
    split_ifs at hk
    · rename_i h1 h2; exact hij (h1.trans h2.symm)
    · exact H.bb i j hij (-k) (m + 2) (by push_cast; linear_combination τ * hk - (shiftB τ p i - shiftB τ p j + k) * h)
    · exact H.bb i j hij (-k) (m - 2) (by push_cast; linear_combination τ * hk - (shiftB τ p i - shiftB τ p j + k) * h)
    · exact H.bb i j hij (-k) m (by push_cast; linear_combination τ * hk - (shiftB τ p i - shiftB τ p j + k) * h)

theorem secondForm_inv {u τ : R} (h : u * τ = 1) (p : RingParam R n) : secondForm (-u) (u • p) = u * (secondForm τ p + (n + 1)) + (1 - n) := by
  simp only [secondForm, shiftA_smul, shiftB_smul h]
  have : ∀ i : Fin (n + 1), u * (shiftA p i + 1) - 1 - (u * shiftB τ p i - if i = 0 then 2 else 0) =
      u * (shiftA p i - shiftB τ p i) + (u - 1) + if i = 0 then 2 else 0 := fun i => by split_ifs <;> ring
  rw [Finset.sum_congr rfl fun i _ => this i, Finset.sum_add_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    Finset.sum_ite_eq' Finset.univ (0 : Fin (n + 1)), if_pos (Finset.mem_univ _), nsmul_eq_mul]
  push_cast; ring

theorem RegularStrip.inv {u τ z : R} {p : RingParam R n} (h : u * τ = 1) (H : RegularStrip z p τ) : RegularStrip (u * z) (u • p) (-u) := by
  refine ⟨H.nr.inv h, H.zl.inv h, ?_⟩
  rw [secondForm_inv h]
  have := (H.s.inv h).shift (1 - n) (-(n + 1))
  convert this using 1
  push_cast; ring

/-- the action of an integral matrix on the lattice, without division -/
theorem lat_act_ring {j τ σ x y : R} {a' b' c' d' : ℤ} (hj : j = c' * τ + d') (hσ : j * σ = a' * τ + b') (hx : x = j * y) (h : ∃ m k : ℤ, y = m + k * σ) :
    ∃ m k : ℤ, x = m + k * τ := by
  obtain ⟨m, k, h⟩ := h
  exact ⟨m * d' + k * b', m * c' + k * a', by push_cast; linear_combination hx + j * h + (m : R) * hj + (k : R) * hσ⟩

end Ring

section Complex

variable {n : ℕ}

theorem cone_swapPeriods {τ y : ℂ} (hτ : τ ≠ 0) : LatCone τ⁻¹ (y / τ) ↔ LatCone τ y := by
  rw [div_eq_inv_mul]; exact cone_inv (inv_mul_cancel₀ hτ)

theorem neg_one_div' (τ : ℂ) : -1 / τ = -τ⁻¹ := by rw [neg_div, one_div]

theorem OffLattice.sw {z τ : ℂ} (h0 : τ ≠ 0) (h : OffLattice z τ) : OffLattice (z / τ) (-1 / τ) := by
  rw [div_eq_inv_mul, neg_one_div']; exact h.inv (inv_mul_cancel₀ h0)

theorem OffResonant.sw {p : Param n} {τ : ℂ} (h0 : τ ≠ 0) (h : OffResonant p τ) : OffResonant (τ⁻¹ • p) (-1 / τ) := by
  rw [neg_one_div']; exact h.inv (inv_mul_cancel₀ h0)

theorem secondForm_swapPeriods {τ : ℂ} (h0 : τ ≠ 0) (p : Param n) : secondForm (-1 / τ) (τ⁻¹ • p) = (secondForm τ p + (n + 1)) / τ + (1 - n) := by
  rw [neg_one_div', secondForm_inv (inv_mul_cancel₀ h0), div_eq_inv_mul]

theorem RegularStrip.sw {z τ : ℂ} {p : Param n} (h0 : τ ≠ 0) (h : RegularStrip z p τ) : RegularStrip (z / τ) (τ⁻¹ • p) (-1 / τ) := by
  rw [div_eq_inv_mul, neg_one_div']; exact h.inv (inv_mul_cancel₀ h0)

theorem im_swapPeriods {τ : ℂ} (h : 0 < τ.im) : τ ≠ 0 := by rintro rfl; rw [Complex.zero_im] at h; exact lt_irrefl _ h

theorem inLattice_swapPeriods {x τ : ℂ} (h0 : τ ≠ 0) (h : InLattice (τ⁻¹ * x) (-1 / τ)) : InLattice x τ := by
  by_contra hc
  rw [neg_one_div'] at h
  obtain ⟨m, k, hk⟩ := h
  exact OffLattice.inv (inv_mul_cancel₀ h0) (fun m k hk => hc ⟨m, k, hk⟩) m k hk

/-- the weights of the diagonal matrix -/
def diagWeight (τ : ℂ) (j : Fin (n + 1)) : ℂ := if j = 0 then 1 else τ

theorem diagWeight_ne {τ : ℂ} (h : τ ≠ 0) (j : Fin (n + 1)) : diagWeight τ j ≠ 0 := by unfold diagWeight; split_ifs; exacts [one_ne_zero, h]

theorem OffResonant.of {p : Param n} {τ : ℂ} (h : τ ∉ Resonant p) : OffResonant p τ := by
  simp only [Resonant, mem_setOf_eq, not_or, not_exists, InLattice, not_and] at h
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  refine ⟨h1, h2, fun i j => ?_, fun i j => ?_⟩
  · refine Fin.cases (fun m k hk => ?_) (fun j m k hk => ?_) j
    · simp only [shiftA, shiftB, Fin.cons_zero] at hk
      exact h1 i m (k + 1) (by push_cast; linear_combination hk)
    · simp only [shiftA, shiftB, Fin.cons_succ] at hk
      exact h3 i j (m + 1) k (by push_cast; linear_combination hk)
  · refine Fin.cases ?_ (fun i => ?_) i <;> refine Fin.cases ?_ (fun j => ?_) j
    · intro h; exact absurd rfl h
    · intro _ m k hk
      simp only [shiftB, Fin.cons_zero, Fin.cons_succ] at hk
      exact h2 j (-1 - m) (1 - k) (by push_cast; linear_combination -hk)
    · intro _ m k hk
      simp only [shiftB, Fin.cons_zero, Fin.cons_succ] at hk
      exact h2 i (m - 1) (k + 1) (by push_cast; linear_combination hk)
    · intro hij m k hk
      simp only [shiftB, Fin.cons_succ] at hk
      exact h5 i j (fun h => hij (by rw [h])) m k hk

theorem e_shiftB (τ : ℂ) (p : Param n) (i : Fin (n + 1)) : e (shiftB τ p i) = b τ p i := by
  refine Fin.cases ?_ (fun i => ?_) i
  · simp only [shiftB, b, Fin.cons_zero]; have h := e_add (τ - 1) 1; rw [e_one, mul_one, sub_add_cancel] at h; exact h.symm
  · simp only [shiftB, b, Fin.cons_succ]

theorem a_ne (p : Param n) (i : Fin (n + 1)) : a p i ≠ 0 := e_ne_zero _

theorem b_ne (τ : ℂ) (p : Param n) (i : Fin (n + 1)) : b τ p i ≠ 0 := by rw [← e_shiftB]; exact e_ne_zero _

theorem prod_qPochFin (x q : ℂ) (k : ℕ) : qPochFin x q k = ∏ i ∈ Finset.range k, (1 - x * q ^ i) := rfl

/-! ### The action of `SL(2, ℤ)` -/

theorem lat_act (γ : SL(2, ℤ)) {τ x : ℂ} (hj : jfac γ τ ≠ 0) (h : InLattice (x / jfac γ τ) (actT γ τ)) : InLattice x τ :=
  lat_act_ring (j := jfac γ τ) (σ := actT γ τ) (a' := γ 0 0) (b' := γ 0 1) (c' := γ 1 0) (d' := γ 1 1) rfl
    (by rw [actT, mul_div_cancel₀ _ hj]; rfl) (mul_div_cancel₀ _ hj).symm h

/-- the linear form of the second family of poles -/
noncomputable def formShift (p : Param n) : ℂ := ∑ i, p.1 i - ∑ i, p.2 i

theorem formShift_smul (c : ℂ) (p : Param n) : formShift (c • p) = c * formShift p := by
  simp only [formShift, Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, smul_eq_mul, Finset.mul_sum, mul_sub]

/-- regular points, in the coordinates of the theorem -/
structure RegularPoint (z : ℂ) (p : Param n) (τ : ℂ) : Prop where
  nr : τ ∉ Resonant p
  zl : ¬ InLattice z τ
  s : ¬ InLattice (z + formShift p) τ

/-- no zero of the prefactors -/
def PrefactorRegular (z : ℂ) (p : Param n) (τ : ℂ) : Prop := ∀ j, ¬ InLattice (z + p.2 j) τ

theorem res_act (γ : SL(2, ℤ)) {τ : ℂ} (hj : jfac γ τ ≠ 0) {p : Param n} (h : τ ∉ Resonant p) : actT γ τ ∉ Resonant ((jfac γ τ)⁻¹ • p) := by
  have k : ∀ x y : ℂ, InLattice ((jfac γ τ)⁻¹ * x - (jfac γ τ)⁻¹ * y) (actT γ τ) → InLattice (x - y) τ := fun x y h =>
    lat_act γ hj (by rwa [← mul_sub, ← div_eq_inv_mul] at h)
  have k0 : ∀ x : ℂ, InLattice ((jfac γ τ)⁻¹ * x) (actT γ τ) → InLattice x τ := fun x h => lat_act γ hj (by rwa [← div_eq_inv_mul] at h)
  intro hr
  refine h ?_
  simp only [Resonant, mem_setOf_eq, Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, smul_eq_mul] at hr ⊢
  rcases hr with ⟨i, h1⟩ | ⟨i, h1⟩ | ⟨i, j, h1⟩ | ⟨i, j, h2, h1⟩ | ⟨i, j, h2, h1⟩
  · exact .inl ⟨i, k0 _ h1⟩
  · exact .inr (.inl ⟨i, k0 _ h1⟩)
  · exact .inr (.inr (.inl ⟨i, j, k _ _ h1⟩))
  · exact .inr (.inr (.inr (.inl ⟨i, j, h2, k _ _ h1⟩)))
  · exact .inr (.inr (.inr (.inr ⟨i, j, h2, k _ _ h1⟩)))

theorem RegularPoint.act (γ : SL(2, ℤ)) {z τ : ℂ} (hj : jfac γ τ ≠ 0) {p : Param n} (h : RegularPoint z p τ) :
    RegularPoint (z / jfac γ τ) ((jfac γ τ)⁻¹ • p) (actT γ τ) := by
  refine ⟨res_act γ hj h.nr, fun h1 => h.zl (lat_act γ hj h1), fun h1 => h.s (lat_act γ hj ?_)⟩
  rwa [formShift_smul, ← div_eq_inv_mul, ← add_div] at h1

theorem PrefactorRegular.act (γ : SL(2, ℤ)) {z τ : ℂ} (hj : jfac γ τ ≠ 0) {p : Param n} (h : PrefactorRegular z p τ) :
    PrefactorRegular (z / jfac γ τ) ((jfac γ τ)⁻¹ • p) (actT γ τ) := fun j h1 => h j (lat_act γ hj (by
  rwa [Prod.smul_snd, Pi.smul_apply, smul_eq_mul, ← div_eq_inv_mul, ← add_div] at h1))

theorem secondForm_eq (τ : ℂ) (p : Param n) : secondForm τ p = formShift p - n - τ := by
  simp only [secondForm, formShift, shiftA, shiftB, Finset.sum_sub_distrib, Fin.sum_univ_succ (f := fun i => (Fin.cons (τ - 1) p.2 : Fin (n + 1) → ℂ) i), Fin.cons_zero, Fin.cons_succ,
    Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  push_cast; ring

theorem RegularPoint.rp {z τ : ℂ} {p : Param n} (h : RegularPoint z p τ) : RegularStrip z p τ := by
  refine ⟨OffResonant.of h.nr, fun m k hk => h.zl ⟨m, k, hk⟩, fun m k hk => h.s ⟨m + n, k + 1, ?_⟩⟩
  rw [secondForm_eq] at hk; push_cast; linear_combination hk

theorem lat_add {x τ : ℂ} (k : ℤ) (h : InLattice x (τ + k)) : InLattice x τ := by
  obtain ⟨m, l, h⟩ := h; exact ⟨m + l * k, l, by rw [h]; push_cast; ring⟩

theorem res_add {p : Param n} {τ : ℂ} (k : ℤ) (h : τ ∉ Resonant p) : τ + k ∉ Resonant p := by
  intro hr
  refine h ?_
  simp only [Resonant, mem_setOf_eq] at hr ⊢
  rcases hr with ⟨i, h1⟩ | ⟨i, h1⟩ | ⟨i, j, h1⟩ | ⟨i, j, h2, h1⟩ | ⟨i, j, h2, h1⟩
  · exact .inl ⟨i, lat_add k h1⟩
  · exact .inr (.inl ⟨i, lat_add k h1⟩)
  · exact .inr (.inr (.inl ⟨i, j, lat_add k h1⟩))
  · exact .inr (.inr (.inr (.inl ⟨i, j, h2, lat_add k h1⟩)))
  · exact .inr (.inr (.inr (.inr ⟨i, j, h2, lat_add k h1⟩)))

theorem RegularPoint.add {z τ : ℂ} {p : Param n} (k : ℤ) (h : RegularPoint z p τ) : RegularPoint z p (τ + k) :=
  ⟨res_add k h.nr, fun h1 => h.zl (lat_add k h1), fun h1 => h.s (lat_add k h1)⟩

theorem off_lat {z τ : ℂ} {p : Param n} (hr : τ ∉ Resonant p) (hz : z ∉ latticeTranslates {0, -formShift p} τ) : RegularPoint z p τ := by
  refine ⟨hr, fun ⟨m, k, h⟩ => hz ⟨0, by simp, m, k, by rw [h, zero_add]⟩, fun ⟨m, k, h⟩ => hz ⟨-formShift p, by simp, m, k, by linear_combination h⟩⟩

end Complex

section Parameters

variable {ι : Type*} [Fintype ι]

/-- all parameters: `((z, A, B), τ)` -/
abbrev StateParam (ι : Type*) := (ℂ × (ι → ℂ) × (ι → ℂ)) × ℂ

/-- parameters `(z, A, B)` -/
abbrev LineParam (ι : Type*) := ℂ × (ι → ℂ) × (ι → ℂ)

/-- exchange of the two periods `1` and `τ` -/
noncomputable def swapPeriods (p : StateParam ι) : StateParam ι := ((p.1.1 / p.2, fun i => p.1.2.1 i / p.2, fun i => p.1.2.2 i / p.2), p.2⁻¹)

theorem swapPeriods_sum (p : StateParam ι) : (swapPeriods p).1.1 + ∑ i, ((swapPeriods p).1.2.1 i - (swapPeriods p).1.2.2 i) = (p.1.1 + ∑ i, (p.1.2.1 i - p.1.2.2 i)) / p.2 := by
  simp only [swapPeriods, add_div, Finset.sum_div, sub_div]

/-- parameters off the true poles -/
structure OffTruePoles (p : StateParam ι) : Prop where
  z : ¬ LatCone p.2 (-p.1.1)
  w : ¬ LatCone p.2 (p.1.1 + ∑ i, (p.1.2.1 i - p.1.2.2 i))
  ab : ∀ i j, ¬ LatCone p.2 (-(1 + p.2 + p.1.2.1 i - p.1.2.2 j))

theorem diff_swapPeriods {τ : ℂ} (hτ : τ ≠ 0) (x y : ℂ) : -(1 + τ⁻¹ + x / τ - y / τ) = -(1 + τ + x - y) / τ := by
  linear_combination mul_inv_cancel₀ hτ

theorem OffTruePoles.sw {p : StateParam ι} (h : OffTruePoles p) (hτ : p.2 ≠ 0) : OffTruePoles (swapPeriods p) := by
  refine ⟨?_, ?_, fun i j => ?_⟩
  · have := h.z; rw [← cone_swapPeriods hτ, neg_div] at this; exact this
  · have := h.w; rw [← cone_swapPeriods hτ] at this; rw [swapPeriods_sum]; exact this
  · have := h.ab i j; rw [← cone_swapPeriods hτ, ← diff_swapPeriods hτ] at this; exact this

/-- the second form in `z` -/
noncomputable def secondArg (p : StateParam ι) : ℂ := p.1.1 + ∑ i, (p.1.2.1 i - p.1.2.2 i)

/-- a product that vanishes on the first poles in `z` -/
noncomputable def poleKiller (N : ℕ) (p : StateParam ι) : ℂ :=
  (∏ k ∈ Finset.range (N + 1), (1 - e (p.1.1 + k * p.2))) * (∏ k ∈ Finset.range (N + 1), (1 - e ((secondArg p - k) / p.2))) *
    ((∏ k ∈ Finset.range (N + 1), (1 - e ((p.1.1 + k) / p.2))) * ∏ k ∈ Finset.range (N + 1), (1 - e (secondArg p - k * p.2)))

theorem secondArg_swapPeriods (p : StateParam ι) : secondArg (swapPeriods p) = secondArg p / p.2 := swapPeriods_sum p

/-- parameters off the poles that `poleKiller N` does not remove -/
structure OffTruePolesN (N : ℕ) (p : StateParam ι) : Prop where
  z : ∀ m n : ℕ, -p.1.1 = m + n * p.2 → m ≤ N ∧ n ≤ N
  w : ∀ m n : ℕ, secondArg p = m + n * p.2 → m ≤ N ∧ n ≤ N
  ab : ∀ i j, ¬ LatCone p.2 (-(1 + p.2 + p.1.2.1 i - p.1.2.2 j))

theorem lat_swapPeriods {τ x : ℂ} (hτ : τ ≠ 0) {m n : ℕ} (h : x / τ = m + n * τ⁻¹) : x = n + m * τ := by
  linear_combination τ * h + (n - x) * (mul_inv_cancel₀ hτ)

theorem OffTruePolesN.sw {N : ℕ} {p : StateParam ι} (h : OffTruePolesN N p) (hτ : p.2 ≠ 0) : OffTruePolesN N (swapPeriods p) := by
  refine ⟨fun m n hm => ?_, fun m n hm => ?_, fun i j => ?_⟩
  · exact (h.z n m (lat_swapPeriods hτ (by rw [neg_div]; exact hm))).symm
  · rw [secondArg_swapPeriods] at hm; exact (h.w n m (lat_swapPeriods hτ hm)).symm
  · have := h.ab i j; rw [← cone_swapPeriods hτ, ← diff_swapPeriods hτ] at this; exact this

theorem poleKiller_swapPeriods (N : ℕ) {p : StateParam ι} (hτ : p.2 ≠ 0) : poleKiller N (swapPeriods p) = poleKiller N p := by
  have e1 : ∀ k : ℕ, (swapPeriods p).1.1 + k * (swapPeriods p).2 = (p.1.1 + k) / p.2 := fun k => by simp only [swapPeriods]; ring
  have e2 : ∀ k : ℕ, (secondArg (swapPeriods p) - k) / (swapPeriods p).2 = secondArg p - k * p.2 := fun k => by
    rw [secondArg_swapPeriods]; simp only [swapPeriods]; rw [div_inv_eq_mul, sub_mul, div_mul_cancel₀ _ hτ]
  have e3 : ∀ k : ℕ, ((swapPeriods p).1.1 + k) / (swapPeriods p).2 = p.1.1 + k * p.2 := fun k => by
    simp only [swapPeriods]; rw [div_inv_eq_mul, add_mul, div_mul_cancel₀ _ hτ]
  have e4 : ∀ k : ℕ, secondArg (swapPeriods p) - k * (swapPeriods p).2 = (secondArg p - k) / p.2 := fun k => by rw [secondArg_swapPeriods]; simp only [swapPeriods]; ring
  simp only [poleKiller, e1, e2, e3, e4]; ring

/-- the parameters off the poles in `A_i - B_j` -/
def DiffRegular (p : StateParam ι) : Prop := ∀ i j, ¬ LatCone p.2 (-(1 + p.2 + p.1.2.1 i - p.1.2.2 j))

end Parameters

variable {n : ℕ}

/-- the point at which the state integral is taken -/
noncomputable def integralPoint (z : ℂ) (p : Param n) (τ : ℂ) : StateParam (Fin (n + 1)) := ((z, shiftA p, shiftB τ p), τ)

theorem RegularStrip.good {z τ : ℂ} {p : Param n} (h : RegularStrip z p τ) : OffTruePoles (integralPoint z p τ) := by
  refine ⟨fun ⟨m, k, hk⟩ => h.zl (-m) (-k) ?_, fun ⟨m, k, hk⟩ => h.s m k ?_, fun i j ⟨m, k, hk⟩ => h.nr.ab i j (-(m + 1)) (-(k + 1)) ?_⟩
  · simp only [integralPoint] at hk; push_cast; linear_combination -hk
  · simp only [integralPoint] at hk; rw [secondForm, hk]; push_cast; rfl
  · simp only [integralPoint] at hk; push_cast; linear_combination -hk

theorem RegularStrip.abok {z τ : ℂ} {p : Param n} (h : OffResonant p τ) : DiffRegular (integralPoint z p τ) := fun i j ⟨m, k, hk⟩ => h.ab i j (-(m + 1)) (-(k + 1)) (by
  simp only [integralPoint] at hk; push_cast; linear_combination -hk)

/-! ### The indices of the hyperplanes -/

section Planes

variable {ι : Type*} [LinearOrder ι]

/-- the linear forms whose values at lattice points give the poles: `B_i - B_j`, `z`, `z + ∑ (A_i - B_i)`, and `A_i - B_j` -/
abbrev LinForm (ι : Type*) [LinearOrder ι] := ({q : ι × ι // q.1 < q.2} ⊕ Bool) ⊕ (ι × ι)

/-- indices of the hyperplanes -/
abbrev PlaneIdx (ι : Type*) [LinearOrder ι] := (({q : ι × ι // q.1 < q.2} ⊕ Bool) × ℤ × ℤ) ⊕ ((ι × ι) × ℕ × ℕ)

def planeForm : PlaneIdx ι → LinForm ι
  | .inl k => .inl k.1
  | .inr k => .inr k.1

def planeM : PlaneIdx ι → ℤ
  | .inl k => k.2.1
  | .inr k => -(k.2.1 + 1)

def planeN : PlaneIdx ι → ℤ
  | .inl k => k.2.2
  | .inr k => -(k.2.2 + 1)

/-- the hyperplanes on which the state integral is truly singular -/
def TruePole : PlaneIdx ι → Prop
  | .inl (.inl _, _, _) => False
  | .inl (.inr false, m, n) => m ≤ 0 ∧ n ≤ 0
  | .inl (.inr true, m, n) => 0 ≤ m ∧ 0 ≤ n
  | .inr _ => True

theorem planeMap_ext {k k' : PlaneIdx ι} (h1 : planeForm k = planeForm k') (h2 : planeM k = planeM k') (h3 : planeN k = planeN k') : k = k' := by
  rcases k with ⟨f, m, n⟩ | ⟨f, m, n⟩ <;> rcases k' with ⟨f', m', n'⟩ | ⟨f', m', n'⟩ <;> simp [planeForm, planeM, planeN] at h1 h2 h3 ⊢
  · exact ⟨h1, h2, h3⟩
  · exact ⟨h1, h2, h3⟩

theorem not_tr_planeForm {k : PlaneIdx ι} (h : ¬ TruePole k) : ∃ f, planeForm k = .inl f := by
  rcases k with k | k
  · exact ⟨k.1, rfl⟩
  · exact absurd trivial h

/-- the poles between two lines -/
def poleSet {ι : Type*} [Fintype ι] (f : ι → ℤ) (M : ℕ) : Finset (ι × ℕ × ℕ) :=
  (Finset.univ ×ˢ (Finset.range M ×ˢ Finset.range M)).filter fun t => (2 + t.2.1 + t.2.2 : ℤ) ≤ M + f t.1

end Planes

theorem sum_poleSet {ι : Type*} [Fintype ι] (f : ι → ℤ) (M : ℕ) (g : ι × ℕ × ℕ → ℂ) : ∑ t ∈ poleSet f M, g t =
    ∑ j, ∑ p ∈ (Finset.range M ×ˢ Finset.range M).filter (fun p => (2 + p.1 + p.2 : ℤ) ≤ M + f j), g (j, p) := by
  rw [poleSet, Finset.sum_filter, Finset.sum_product]
  exact Finset.sum_congr rfl fun j _ => (Finset.sum_filter _ _).symm



end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
