import MathlibExt.Tetrahedron.QuantumSL3

/-!
# The 3D R of Kuniba and Okado is the unique intertwiner of `A_q(SL₃)`

`A_q(SL₃)` acts on the Fock space of a `q`-oscillator by two representations `π₁`, `π₂` (`mat₁`,
`mat₂`), and through the coproduct on the triple Fock space `F3 K` by `π₂₁₂` and `π₁₂₁` (`pi₂₁₂`,
`pi₁₂₁`), one for each reduced word of the longest permutation of three letters. `theorem_2_3` is
Theorem 2.3 of Kuniba–Okado: the equation

  `π₂₁₂(Δ(f)) R = R π₁₂₁(P₁₃ Δ(f) P₁₃)` for all `f`, with `R^{000}_{000} = 1`,

has exactly one solution, whose matrix elements are `μ₁^{a-j+k} μ₂^{b-a-k}` times the closed
form (2.20) (`entry`).

**Proof.** Three of the nine generators raise the occupation numbers and generate everything from
the vacuum `|0, 0, 0⟩`. For these, the equation for the operator with the matrix elements (2.19) is
the recursion of the columns of the 3D R (`col_succ`, `col_succ₂`, `col_succ₃`). The relations
`R T T = T T R` move every other generator past the raising ones, so the equation for it follows by
induction from the vacuum (`inter_all`). For uniqueness, `t₁₃` and `t₃₁` are diagonal and force the
image of the vacuum to be a multiple of the vacuum.

## Base ring (§7c)

Existence holds over every commutative ring with a unit `q`. Uniqueness needs that no `qⁿ - 1` with
`n ≥ 1` is a zero divisor. The source works over `ℂ(q)`, where this is true. The proof uses it only
to see that a vector fixed by all `q^{b+c}` and `q^{a+b}` is a multiple of the vacuum. If `q` is a
root of unity, that step fails.

-- Ref: [kuniba-okado2012] §2.2–2.3, Thm 2.3.
-/

set_option autoImplicit false

namespace MathlibExt.Tetrahedron.QuantumR

open Finset

variable {K : Type*} [CommRing K] (q : Kˣ)

/-! ## The `q`-oscillators on the three slots -/

/-- The `q`-oscillator relations (2.4). -/
structure IsOsc {A : Type*} [Ring A] [Algebra K A] (q : Kˣ) (ap am k : A) : Prop where
  k_ap : k * ap = (q : K) • (ap * k)
  am_k : am * k = (q : K) • (k * am)
  am_ap : am * ap = 1 - ((q : K) * q) • (k * k)
  ap_am : ap * am = 1 - k * k

/-- The matrix `(μ a⁻, α k; β k, ν a⁺)` of (2.6), with `β = -q α⁻¹` and `ν = μ⁻¹` as in (2.10). -/
theorem IsOsc.isQSL2 {A : Type*} [Ring A] [Algebra K A] {q : Kˣ} {ap am k : A}
    (h : IsOsc q ap am k) (α μ : Kˣ) :
    IsQSL2 q ((μ : K) • am) ((α : K) • k) ((-(q * α⁻¹ : Kˣ) : K) • k) (((μ⁻¹ : Kˣ) : K) • ap) where
  ab := by simp only [smul_mul_smul_comm, h.am_k, smul_smul]; congr 1; ring
  ac := by simp only [smul_mul_smul_comm, h.am_k, smul_smul]; congr 1; ring
  bd := by simp only [smul_mul_smul_comm, h.k_ap, smul_smul]; congr 1; ring
  cd := by simp only [smul_mul_smul_comm, h.k_ap, smul_smul]; congr 1; ring
  cb := by simp only [smul_mul_smul_comm, mul_comm]
  ad := by
    have e : (α : K) * ((α⁻¹ : Kˣ) : K) = 1 := α.mul_inv
    simp only [smul_mul_smul_comm, h.am_ap, smul_smul, Units.mul_inv, one_smul, sub_eq_add_neg,
      ← neg_smul, Units.val_mul]
    congr 2
    linear_combination (q : K) * q * e
  da := by
    have e : (α : K) * ((α⁻¹ : Kˣ) : K) = 1 := α.mul_inv
    have e' : ((q⁻¹ : Kˣ) : K) * q = 1 := q.inv_mul
    simp only [smul_mul_smul_comm, h.ap_am, smul_smul, Units.inv_mul, one_smul, sub_eq_add_neg,
      Units.val_mul]
    rw [show ((q⁻¹ : Kˣ) : K) * (α * -(q * ((α⁻¹ : Kˣ) : K))) = -1 by
      linear_combination -(((q⁻¹ : Kˣ) : K) * q) * e - e', neg_one_smul]

variable (K) in
/-- `a⁺` on the first slot. -/
noncomputable def ap₁ : Module.End K (F3 K) := lift fun i j k => ket K (i + 1) j k
variable (K) in
/-- `a⁺` on the second slot. -/
noncomputable def ap₂ : Module.End K (F3 K) := lift fun i j k => ket K i (j + 1) k
variable (K) in
/-- `a⁺` on the third slot. -/
noncomputable def ap₃ : Module.End K (F3 K) := lift fun i j k => ket K i j (k + 1)
/-- `a⁻` on the first slot. -/
noncomputable def am₁ : Module.End K (F3 K) := lift fun i j k => (br q i : K) • ket K (i - 1) j k
/-- `a⁻` on the second slot. -/
noncomputable def am₂ : Module.End K (F3 K) := lift fun i j k => (br q j : K) • ket K i (j - 1) k
/-- `a⁻` on the third slot. -/
noncomputable def am₃ : Module.End K (F3 K) := lift fun i j k => (br q k : K) • ket K i j (k - 1)
/-- `k` on the first slot. -/
noncomputable def k₁ : Module.End K (F3 K) := lift fun i j k => (pw q i : K) • ket K i j k
/-- `k` on the second slot. -/
noncomputable def k₂ : Module.End K (F3 K) := lift fun i j k => (pw q j : K) • ket K i j k
/-- `k` on the third slot. -/
noncomputable def k₃ : Module.End K (F3 K) := lift fun i j k => (pw q k : K) • ket K i j k

local macro "slots" : tactic => `(tactic| simp only [ap₁, ap₂, ap₃, am₁, am₂, am₃, k₁, k₂, k₃,
  Module.End.mul_apply, LinearMap.smul_apply, LinearMap.sub_apply, Module.End.one_apply, lift_ket,
  map_smul, smul_smul])

theorem pw_succ (n : ℕ) : pw q (n + 1 : ℕ) = (q : K) * pw q n := by
  rw [← pw_one q, pw_mul]; congr 1; push_cast; ring

theorem br_eq (n : ℕ) : (br q n : K) = 1 - pw q n * pw q n := by rw [br, pw_mul]; congr 2; ring

theorem isOsc₁ : IsOsc q (ap₁ K) (am₁ q) (k₁ q) where
  k_ap := ext_ket fun i j k => by slots; rw [pw_succ]
  am_k := ext_ket fun i j k => by
    slots
    rcases i with _ | i
    · simp [br_zero]
    · rw [Nat.add_sub_cancel, pw_succ]; congr 1; ring
  am_ap := ext_ket fun i j k => by
    slots; rw [Nat.add_sub_cancel, br_eq, pw_succ]; module
  ap_am := ext_ket fun i j k => by
    slots
    rcases i with _ | i
    · simp [br_zero, pw_zero]
    · rw [Nat.add_sub_cancel, br_eq]; module

theorem isOsc₂ : IsOsc q (ap₂ K) (am₂ q) (k₂ q) where
  k_ap := ext_ket fun i j k => by slots; rw [pw_succ]
  am_k := ext_ket fun i j k => by
    slots
    rcases j with _ | j
    · simp [br_zero]
    · rw [Nat.add_sub_cancel, pw_succ]; congr 1; ring
  am_ap := ext_ket fun i j k => by
    slots; rw [Nat.add_sub_cancel, br_eq, pw_succ]; module
  ap_am := ext_ket fun i j k => by
    slots
    rcases j with _ | j
    · simp [br_zero, pw_zero]
    · rw [Nat.add_sub_cancel, br_eq]; module

theorem isOsc₃ : IsOsc q (ap₃ K) (am₃ q) (k₃ q) where
  k_ap := ext_ket fun i j k => by slots; rw [pw_succ]
  am_k := ext_ket fun i j k => by
    slots
    rcases k with _ | k
    · simp [br_zero]
    · rw [Nat.add_sub_cancel, pw_succ]; congr 1; ring
  am_ap := ext_ket fun i j k => by
    slots; rw [Nat.add_sub_cancel, br_eq, pw_succ]; module
  ap_am := ext_ket fun i j k => by
    slots
    rcases k with _ | k
    · simp [br_zero, pw_zero]
    · rw [Nat.add_sub_cancel, br_eq]; module

/-! ## The representations `π₁` and `π₂` on one slot, and their tensor products -/

section Arrays

variable {A : Type*} [Ring A] [Algebra K A]

/-- The array of `π₁(t_{ij})`, eq. (2.6) with the parameters (2.10). -/
def mat₁ (α μ : Kˣ) (ap am k : A) : Fin 3 → Fin 3 → A :=
  blk₁ ((μ : K) • am) ((α : K) • k) ((-(q * α⁻¹ : Kˣ) : K) • k) (((μ⁻¹ : Kˣ) : K) • ap)

/-- The array of `π₂(t_{ij})`, eq. (2.6) with the parameters (2.10). -/
def mat₂ (α μ : Kˣ) (ap am k : A) : Fin 3 → Fin 3 → A :=
  blk₂ ((μ : K) • am) ((α : K) • k) ((-(q * α⁻¹ : Kˣ) : K) • k) (((μ⁻¹ : Kˣ) : K) • ap)

/-- Each of the operators of one slot commutes with each of the operators of another one. -/
structure Slots (ap am k ap' am' k' : A) : Prop where
  pp : Commute ap ap'
  pm : Commute ap am'
  pk : Commute ap k'
  mp : Commute am ap'
  mm : Commute am am'
  mk' : Commute am k'
  kp : Commute k ap'
  km : Commute k am'
  kk : Commute k k'

variable {ap am k ap' am' k' : A} (h : Slots ap am k ap' am' k') (α μ α' μ' : Kˣ) (i j a b : Fin 3)
include h

theorem Slots.mat₁₂ : Commute (mat₁ q α μ ap am k i j) (mat₂ q α' μ' ap' am' k' a b) := by
  apply commute_blk₁ <;> refine Commute.symm ?_ <;> apply commute_blk₂ <;>
    refine Commute.smul_left (Commute.smul_right (Commute.symm ?_) _) _
  exacts [h.mm, h.mk', h.mk', h.mp, h.km, h.kk, h.kk, h.kp, h.km, h.kk, h.kk, h.kp, h.pm,
    h.pk, h.pk, h.pp]

theorem Slots.mat₂₁ : Commute (mat₂ q α μ ap am k i j) (mat₁ q α' μ' ap' am' k' a b) := by
  apply commute_blk₂ <;> refine Commute.symm ?_ <;> apply commute_blk₁ <;>
    refine Commute.smul_left (Commute.smul_right (Commute.symm ?_) _) _
  exacts [h.mm, h.mk', h.mk', h.mp, h.km, h.kk, h.kk, h.kp, h.km, h.kk, h.kk, h.kp, h.pm,
    h.pk, h.pk, h.pp]

theorem Slots.mat₁₁ : Commute (mat₁ q α μ ap am k i j) (mat₁ q α' μ' ap' am' k' a b) := by
  apply commute_blk₁ <;> refine Commute.symm ?_ <;> apply commute_blk₁ <;>
    refine Commute.smul_left (Commute.smul_right (Commute.symm ?_) _) _
  exacts [h.mm, h.mk', h.mk', h.mp, h.km, h.kk, h.kk, h.kp, h.km, h.kk, h.kk, h.kp, h.pm,
    h.pk, h.pk, h.pp]

theorem Slots.mat₂₂ : Commute (mat₂ q α μ ap am k i j) (mat₂ q α' μ' ap' am' k' a b) := by
  apply commute_blk₂ <;> refine Commute.symm ?_ <;> apply commute_blk₂ <;>
    refine Commute.smul_left (Commute.smul_right (Commute.symm ?_) _) _
  exacts [h.mm, h.mk', h.mk', h.mp, h.km, h.kk, h.kk, h.kp, h.km, h.kk, h.kk, h.kp, h.pm,
    h.pk, h.pk, h.pp]

end Arrays

local macro "slotcomm" : tactic => `(tactic|
  (refine ext_ket fun i j k => ?_; slots; try simp only [mul_comm]))

theorem slots₁₂ : Slots (ap₁ K) (am₁ q) (k₁ q) (ap₂ K) (am₂ q) (k₂ q) := by
  constructor <;> slotcomm
theorem slots₁₃ : Slots (ap₁ K) (am₁ q) (k₁ q) (ap₃ K) (am₃ q) (k₃ q) := by
  constructor <;> slotcomm
theorem slots₂₃ : Slots (ap₂ K) (am₂ q) (k₂ q) (ap₃ K) (am₃ q) (k₃ q) := by
  constructor <;> slotcomm

variable (α₁ μ₁ α₂ μ₂ : Kˣ)

/-- The array of `π₂₁₂(Δ(t_{ij}))`. -/
noncomputable def arr₂₁₂ : Fin 3 → Fin 3 → Module.End K (F3 K) :=
  arr (arr (mat₂ q α₂ μ₂ (ap₁ K) (am₁ q) (k₁ q)) (mat₁ q α₁ μ₁ (ap₂ K) (am₂ q) (k₂ q)))
    (mat₂ q α₂ μ₂ (ap₃ K) (am₃ q) (k₃ q))

/-- The array of `π₁₂₁(Δ(t_{ij}))`. -/
noncomputable def arr₁₂₁ : Fin 3 → Fin 3 → Module.End K (F3 K) :=
  arr (arr (mat₁ q α₁ μ₁ (ap₁ K) (am₁ q) (k₁ q)) (mat₂ q α₂ μ₂ (ap₂ K) (am₂ q) (k₂ q)))
    (mat₁ q α₁ μ₁ (ap₃ K) (am₃ q) (k₃ q))

theorem isQSL3_arr₂₁₂ : IsQSL3 q (arr₂₁₂ q α₁ μ₁ α₂ μ₂) := by
  have c₁ := fun i j a b => (slots₁₂ q).mat₂₁ q α₂ μ₂ α₁ μ₁ i j a b
  have c₂ : ∀ i j a b, Commute (arr (mat₂ q α₂ μ₂ (ap₁ K) (am₁ q) (k₁ q))
      (mat₁ q α₁ μ₁ (ap₂ K) (am₂ q) (k₂ q)) i j) (mat₂ q α₂ μ₂ (ap₃ K) (am₃ q) (k₃ q) a b) :=
    fun i j a b => Commute.sum_left _ _ _ fun m _ =>
      ((slots₁₃ q).mat₂₂ q _ _ _ _ _ _ _ _).mul_left ((slots₂₃ q).mat₁₂ q _ _ _ _ _ _ _ _)
  exact .of_epsInv
    (((rtt_blk₂ ((isOsc₁ q).isQSL2 _ _)).arr (rtt_blk₁ ((isOsc₂ q).isQSL2 _ _)) c₁).arr
      (rtt_blk₂ ((isOsc₃ q).isQSL2 _ _)) c₂)
    (((epsInv_blk₂ ((isOsc₁ q).isQSL2 _ _)).arr (epsInv_blk₁ ((isOsc₂ q).isQSL2 _ _)) c₁).arr
      (epsInv_blk₂ ((isOsc₃ q).isQSL2 _ _)) c₂)

theorem isQSL3_arr₁₂₁ : IsQSL3 q (arr₁₂₁ q α₁ μ₁ α₂ μ₂) := by
  have c₁ := fun i j a b => (slots₁₂ q).mat₁₂ q α₁ μ₁ α₂ μ₂ i j a b
  have c₂ : ∀ i j a b, Commute (arr (mat₁ q α₁ μ₁ (ap₁ K) (am₁ q) (k₁ q))
      (mat₂ q α₂ μ₂ (ap₂ K) (am₂ q) (k₂ q)) i j) (mat₁ q α₁ μ₁ (ap₃ K) (am₃ q) (k₃ q) a b) :=
    fun i j a b => Commute.sum_left _ _ _ fun m _ =>
      ((slots₁₃ q).mat₁₁ q _ _ _ _ _ _ _ _).mul_left ((slots₂₃ q).mat₂₁ q _ _ _ _ _ _ _ _)
  exact .of_epsInv
    (((rtt_blk₁ ((isOsc₁ q).isQSL2 _ _)).arr (rtt_blk₂ ((isOsc₂ q).isQSL2 _ _)) c₁).arr
      (rtt_blk₁ ((isOsc₃ q).isQSL2 _ _)) c₂)
    (((epsInv_blk₁ ((isOsc₁ q).isQSL2 _ _)).arr (epsInv_blk₂ ((isOsc₂ q).isQSL2 _ _)) c₁).arr
      (epsInv_blk₁ ((isOsc₃ q).isQSL2 _ _)) c₂)

/-- **The representation `π₂₁₂ ∘ Δ` of `A_q(SL₃)`** on the triple Fock space. -/
noncomputable def pi₂₁₂ : AqSL3 q →ₐ[K] Module.End K (F3 K) :=
  ofArray (isQSL3_arr₂₁₂ q α₁ μ₁ α₂ μ₂)

/-- **The representation `π₁₂₁ ∘ Δ` of `A_q(SL₃)`** on the triple Fock space. -/
noncomputable def pi₁₂₁ : AqSL3 q →ₐ[K] Module.End K (F3 K) :=
  ofArray (isQSL3_arr₁₂₁ q α₁ μ₁ α₂ μ₂)

/-! ## Consequences of `R T T = T T R` -/

section Relations

variable {q} {A : Type*} [Ring A] [Algebra K A] {t : Fin 3 → Fin 3 → A}

theorem RTT.explicit (h : RTT q t) (i j k l : Fin 3) :
    (if i = j then (q : K) else 1) • (t i k * t j l)
        + (if j < i then (q : K) - ((q⁻¹ : Kˣ) : K) else 0) • (t j k * t i l)
      = (if k = l then (q : K) else 1) • (t j l * t i k)
        + (if k < l then (q : K) - ((q⁻¹ : Kˣ) : K) else 0) • (t j k * t i l) := by
  have := h i j k l
  rwa [sum_rMat_left q (fun m p => t m k * t p l), sum_rMat_right q (fun m p => t j p * t i m)]
    at this

theorem RTT.col (h : RTT q t) {i j : Fin 3} (hij : i < j) (k : Fin 3) :
    t i k * t j k = (q : K) • (t j k * t i k) := by
  simpa [hij.ne, hij.not_gt] using h.explicit i j k k

theorem RTT.row (h : RTT q t) (i : Fin 3) {k l : Fin 3} (hkl : k < l) :
    t i k * t i l = (q : K) • (t i l * t i k) := by
  simpa [hkl.ne', hkl.not_gt] using (h.explicit i i l k).symm

theorem RTT.comm (h : RTT q t) {i j k l : Fin 3} (hij : i < j) (hkl : l < k) :
    t i k * t j l = t j l * t i k := by
  simpa [hij.ne, hij.not_gt, hkl.ne', hkl.not_gt] using h.explicit i j k l

theorem RTT.cross (h : RTT q t) {i j k l : Fin 3} (hij : i < j) (hkl : k < l) :
    t i k * t j l = t j l * t i k + ((q : K) - ((q⁻¹ : Kˣ) : K)) • (t j k * t i l) := by
  simpa [hij.ne, hij.not_gt, hkl.ne, hkl] using h.explicit i j k l

end Relations

/-! ## Generators acting on the vacuum -/

/-- `P₁₃ π₁₂₁(Δ(t_{ij})) P₁₃`, eq. (2.16). -/
noncomputable def arrT (i j : Fin 3) : Module.End K (F3 K) :=
  rev * arr₁₂₁ q α₁ μ₁ α₂ μ₂ i j * rev

theorem rev_mul_rev : (rev * rev : Module.End K (F3 K)) = 1 := LinearMap.ext rev_rev

theorem rev_conj_mul (f g : Module.End K (F3 K)) :
    rev * (f * g) * rev = (rev * f * rev) * (rev * g * rev) := by
  calc _ = rev * f * 1 * g * rev := by simp only [mul_one, mul_assoc]
    _ = _ := by rw [← rev_mul_rev]; simp only [mul_assoc]

/-- Conjugation of a relation by `P₁₃`. -/
noncomputable def revConj : Module.End K (F3 K) →ₐ[K] Module.End K (F3 K) :=
  AlgHom.ofLinearMap ((LinearMap.mulLeft K rev).comp (LinearMap.mulRight K rev))
    (by simp [rev_mul_rev]) (fun f g => by simpa [mul_assoc] using rev_conj_mul f g)

theorem revConj_apply (f : Module.End K (F3 K)) : revConj f = rev * f * rev := by
  simp [revConj, mul_assoc]

theorem IsQSL3.map {A B : Type*} [Ring A] [Algebra K A] [Ring B] [Algebra K B] {q : Kˣ}
    {t : Fin 3 → Fin 3 → A} (h : IsQSL3 q t) (φ : A →ₐ[K] B) : IsQSL3 q fun i j => φ (t i j) where
  rtt i j k l := by simpa using congrArg φ (h.rtt i j k l)
  det := by simpa using congrArg φ h.det

theorem isQSL3_arrT : IsQSL3 q (arrT q α₁ μ₁ α₂ μ₂) := by
  have h := (isQSL3_arr₁₂₁ q α₁ μ₁ α₂ μ₂).map revConj
  exact h

local macro "opket" : tactic => `(tactic| (simp [arrT, arr₁₂₁, arr₂₁₂, arr, Fin.sum_univ_three,
    mat₁, mat₂, blk₁, blk₂, rev, ap₁, ap₂, ap₃, am₁, am₂, am₃, k₁, k₂, k₃, lift_ket, smul_smul]))

theorem arrT_21 (i j k : ℕ) : arrT q α₁ μ₁ α₂ μ₂ 2 1 (ket K i j k)
    = (-(q * α₂⁻¹ : Kˣ) * ((μ₁⁻¹ : Kˣ) : K) * pw q j) • ket K (i + 1) j k := by
  opket; ring_nf

theorem arrT_22 (i j k : ℕ) : arrT q α₁ μ₁ α₂ μ₂ 2 2 (ket K i j k)
    = ((μ₂⁻¹ : Kˣ) : K) • ket K i (j + 1) k := by
  opket

theorem arrT_12 (i j k : ℕ) : arrT q α₁ μ₁ α₂ μ₂ 1 2 (ket K i j k)
    = (((μ₁⁻¹ : Kˣ) : K) * α₂ * pw q j) • ket K i j (k + 1) := by
  opket

theorem arr₂₁₂_21 (i j k : ℕ) : arr₂₁₂ q α₁ μ₁ α₂ μ₂ 2 1 (ket K i j k)
    = (-(q * α₂⁻¹ : Kˣ) * ((μ₁⁻¹ : Kˣ) : K) * μ₂ * pw q i * br q k) • ket K i (j + 1) (k - 1)
      + (-(q * α₂⁻¹ : Kˣ) * ((μ₂⁻¹ : Kˣ) : K) * pw q k) • ket K (i + 1) j k := by
  opket; ring_nf

theorem arr₂₁₂_22 (i j k : ℕ) : arr₂₁₂ q α₁ μ₁ α₂ μ₂ 2 2 (ket K i j k)
    = (-(q : K) * ((μ₁⁻¹ : Kˣ) : K) * pw q i * pw q k) • ket K i (j + 1) k
      + (((μ₂⁻¹ : Kˣ) : K) * ((μ₂⁻¹ : Kˣ) : K)) • ket K (i + 1) j (k + 1) := by
  have e : (α₂ : K) * ((α₂⁻¹ : Kˣ) : K) = 1 := α₂.mul_inv
  opket
  congr 1
  linear_combination ((q : K) * ((μ₁⁻¹ : Kˣ) : K) * pw q i * pw q k) * e

theorem arr₂₁₂_12 (i j k : ℕ) : arr₂₁₂ q α₁ μ₁ α₂ μ₂ 1 2 (ket K i j k)
    = (((μ₁⁻¹ : Kˣ) : K) * α₂ * μ₂ * pw q k * br q i) • ket K (i - 1) (j + 1) k
      + ((α₂ : K) * ((μ₂⁻¹ : Kˣ) : K) * pw q i) • ket K i j (k + 1) := by
  opket; ring_nf

theorem arr₂₁₂_02 (i j k : ℕ) : arr₂₁₂ q α₁ μ₁ α₂ μ₂ 0 2 (ket K i j k)
    = ((α₁ : K) * α₂ * pw q (j + k)) • ket K i j k := by
  opket; rw [← pw_mul]; ring_nf

theorem arr₂₁₂_20 (i j k : ℕ) : arr₂₁₂ q α₁ μ₁ α₂ μ₂ 2 0 (ket K i j k)
    = (((q * α₁⁻¹ : Kˣ) : K) * (q * α₂⁻¹ : Kˣ) * pw q (i + j)) • ket K i j k := by
  opket; rw [← pw_mul]; ring_nf

/-! ## The operator `R` with its parameters -/

theorem diag_ket (c : ℕ × ℕ × ℕ → K) (i j k : ℕ) :
    diag c (ket K i j k) = c (i, j, k) • ket K i j k := lift_ket _ _ _ _

/-- The dependence of `R^{abc}_{ijk}` on `a, b, c` through the parameters. -/
def wt (n : ℕ × ℕ × ℕ) : K := pw μ₁ n.1 * pw μ₂ (n.2.1 - n.1)

/-- **The operator `R` of Theorem 2.3**, with the matrix elements (2.19). -/
noncomputable def rPar : F3 K →ₗ[K] F3 K :=
  lift fun i j k => (pw μ₁ (k - j) * pw μ₂ (-k)) • diag (wt μ₁ μ₂) (col q i j k)

theorem rPar_ket (i j k : ℕ) : rPar q μ₁ μ₂ (ket K i j k)
    = (pw μ₁ (k - j) * pw μ₂ (-k)) • diag (wt μ₁ μ₂) (col q i j k) := lift_ket _ _ _ _

/-- The matrix elements of `R`, eq. (2.19). -/
theorem rPar_apply (a b c i j k : ℕ) : rPar q μ₁ μ₂ (ket K i j k) (a, b, c)
    = pw μ₁ (a - j + k) * pw μ₂ (b - a - k) * entry q a b c i j k := by
  rw [rPar_ket, Finsupp.smul_apply, diag_apply, col_apply, wt, smul_eq_mul]
  have e : pw μ₁ (a - j + k) = pw μ₁ (k - j) * pw μ₁ a := by rw [pw_mul]; congr 1; ring
  have e' : pw μ₂ (b - a - k) = pw μ₂ (-k) * pw μ₂ (b - a) := by rw [pw_mul]; congr 1; ring
  rw [e, e']
  ring

/-- The columns of `R` are homogeneous for `a + b`. -/
theorem weight₁₂_col (i j k : ℕ) :
    diag (fun n => pw q (n.1 + n.2.1)) (col q i j k) = pw q (i + j) • col q i j k := by
  ext ⟨a, b, c⟩
  rw [diag_apply, Finsupp.smul_apply, col_apply, smul_eq_mul, entry]
  split_ifs with h
  · congr 2; exact_mod_cast h.1.symm
  · simp

/-- The columns of `R` are homogeneous for `b + c`. -/
theorem weight₂₃_col (i j k : ℕ) :
    diag (fun n => pw q (n.2.1 + n.2.2)) (col q i j k) = pw q (j + k) • col q i j k := by
  ext ⟨a, b, c⟩
  rw [diag_apply, Finsupp.smul_apply, col_apply, smul_eq_mul, entry]
  split_ifs with h
  · congr 2; exact_mod_cast h.2.symm
  · simp

theorem bOp_cOp (v : F3 K) : bOp q (cOp q v) = cOp q (bOp q v) := by
  suffices h : (bOp q).comp (cOp q) = (cOp q).comp (bOp q) from LinearMap.congr_fun h v
  refine ext_ket fun i j k => ?_
  simp only [LinearMap.comp_apply, cOp_ket, bOp_ket, map_add, map_smul]
  rcases k with _ | k <;>
    simp only [Nat.add_sub_cancel, br, smul_add, smul_smul, mul_sub, sub_mul, mul_one,
      neg_mul, mul_neg, pw_mul] <;>
    push_cast <;> ring_nf <;> module

theorem bOp_pow_cOp (n : ℕ) (v : F3 K) : (bOp q ^ n) (cOp q v) = cOp q ((bOp q ^ n) v) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pow_succ', Module.End.mul_apply, Module.End.mul_apply, ih, bOp_cOp]

theorem col_succ₂ (a b c : ℕ) : col q a (b + 1) c = pw q (b + c) • cOp q (col q a b c) := by
  rw [← col_eq, ← col_eq, map_smul, smul_smul, pw_mul, ← bOp, ← cOp, pow_succ',
    Module.End.mul_apply, bOp_pow_cOp, tri_succ]
  congr 2
  push_cast
  ring

theorem col_succ₃ (a b c : ℕ) :
    col q a b (c + 1) = pw q c • rev (bOp q (rev (col q a b c))) := by
  rw [← rev_col, col_succ, map_smul, rev_col]

theorem col_zero : col q 0 0 0 = ket K 0 0 0 := by
  rw [← col_eq]; simp [tri_zero, pw_zero]

theorem rPar_vacuum : rPar q μ₁ μ₂ (ket K 0 0 0) = ket K 0 0 0 := by
  rw [rPar_ket, col_zero, diag_ket]
  simp [wt, pw_zero]

theorem pw_neg_one (u : Kˣ) : pw u (-1) = ((u⁻¹ : Kˣ) : K) := by simp [pw]

/-- `π₂₁₂(Δ(t₃₂))` on weighted vectors. -/
theorem arr₂₁₂_21_diag (v : F3 K) : arr₂₁₂ q α₁ μ₁ α₂ μ₂ 2 1 (diag (wt μ₁ μ₂) v)
    = (-(q * α₂⁻¹ : Kˣ) * ((μ₁⁻¹ : Kˣ) : K)) •
      diag (wt μ₁ μ₂) (bOp q (diag (fun n => pw q (n.1 + n.2.1)) v)) := by
  suffices h : (arr₂₁₂ q α₁ μ₁ α₂ μ₂ 2 1).comp (diag (wt μ₁ μ₂))
      = (-(q * α₂⁻¹ : Kˣ) * ((μ₁⁻¹ : Kˣ) : K)) • (diag (wt μ₁ μ₂)).comp ((bOp q).comp
        (diag fun n => pw q (n.1 + n.2.1))) from LinearMap.congr_fun h v
  refine ext_ket fun i j k => ?_
  simp only [LinearMap.comp_apply, LinearMap.smul_apply, diag_ket, map_smul, bOp_ket, map_add,
    arr₂₁₂_21, smul_add, smul_smul, wt, add_comm (_ • ket K (i + 1) j k)]
  have e₁ : pw μ₂ (((j + 1 : ℕ) : ℤ) - i) = μ₂ * pw μ₂ (j - i) := by
    rw [← pw_one μ₂, pw_mul]; congr 1; push_cast; ring
  have e₂ : pw μ₁ ((i + 1 : ℕ) : ℤ) = μ₁ * pw μ₁ i := pw_succ μ₁ i
  have e₃ : pw μ₂ ((j : ℤ) - (i + 1 : ℕ)) = ((μ₂⁻¹ : Kˣ) : K) * pw μ₂ (j - i) := by
    rw [← pw_neg_one μ₂, pw_mul]; congr 1; push_cast; ring
  have e₄ : pw q (i + j) * pw q (-j) = pw q i := by rw [pw_mul]; congr 1; ring
  have e₅ : pw q (i + j) * pw q (k - j - i) = pw q k := by rw [pw_mul]; congr 1; ring
  have e₆ : ((μ₁⁻¹ : Kˣ) : K) * μ₁ = 1 := μ₁.inv_mul
  rw [e₁, e₂, e₃, ← e₄, ← e₅]
  congr 2
  · ring
  · linear_combination (pw μ₁ i * pw μ₂ (j - i) * (((q * α₂⁻¹ : Kˣ) : K)) * ((μ₂⁻¹ : Kˣ) : K)
      * pw q (i + j) * pw q (k - j - i)) * e₆

/-- `π₂₁₂(Δ(t₃₃))` on weighted vectors. -/
theorem arr₂₁₂_22_diag (v : F3 K) : arr₂₁₂ q α₁ μ₁ α₂ μ₂ 2 2 (diag (wt μ₁ μ₂) v)
    = (((μ₁⁻¹ : Kˣ) : K) * ((μ₂⁻¹ : Kˣ) : K)) •
      diag (wt μ₁ μ₂) (cOp q (diag (fun n => pw q (n.2.1 + n.2.2)) v)) := by
  suffices h : (arr₂₁₂ q α₁ μ₁ α₂ μ₂ 2 2).comp (diag (wt μ₁ μ₂))
      = (((μ₁⁻¹ : Kˣ) : K) * ((μ₂⁻¹ : Kˣ) : K)) • (diag (wt μ₁ μ₂)).comp ((cOp q).comp
        (diag fun n => pw q (n.2.1 + n.2.2))) from LinearMap.congr_fun h v
  refine ext_ket fun i j k => ?_
  simp only [LinearMap.comp_apply, LinearMap.smul_apply, diag_ket, map_smul, cOp_ket, map_add,
    arr₂₁₂_22, smul_add, smul_smul, wt, add_comm (_ • ket K (i + 1) j (k + 1))]
  have e₁ : pw μ₂ (((j + 1 : ℕ) : ℤ) - i) = μ₂ * pw μ₂ (j - i) := by
    rw [← pw_one μ₂, pw_mul]; congr 1; push_cast; ring
  have e₂ : pw μ₁ ((i + 1 : ℕ) : ℤ) = μ₁ * pw μ₁ i := pw_succ μ₁ i
  have e₃ : pw μ₂ ((j : ℤ) - (i + 1 : ℕ)) = ((μ₂⁻¹ : Kˣ) : K) * pw μ₂ (j - i) := by
    rw [← pw_neg_one μ₂, pw_mul]; congr 1; push_cast; ring
  have e₄ : pw q (j + k) * pw q (i + 1 - j) = q * pw q i * pw q k := by
    rw [← pw_one q, pw_mul, pw_mul, pw_mul]; congr 1; ring
  have e₅ : pw q (j + k) * pw q (-j - k) = 1 := by
    rw [pw_mul, ← pw_zero q]; congr 1; ring
  have e₆ : ((μ₁⁻¹ : Kˣ) : K) * μ₁ = 1 := μ₁.inv_mul
  have e₇ : ((μ₂⁻¹ : Kˣ) : K) * μ₂ = 1 := μ₂.inv_mul
  rw [e₁, e₂, e₃]
  congr 2
  · linear_combination (pw μ₁ i * pw μ₂ (j - i) * ((μ₁⁻¹ : Kˣ) : K) * (((μ₂⁻¹ : Kˣ) : K) * μ₂)) * e₄
      + (pw μ₁ i * pw μ₂ (j - i) * ((μ₁⁻¹ : Kˣ) : K) * (q * pw q i * pw q k)) * e₇
  · linear_combination -(pw μ₁ i * pw μ₂ (j - i) * ((μ₂⁻¹ : Kˣ) : K) * ((μ₂⁻¹ : Kˣ) : K)) *
      (((μ₁⁻¹ : Kˣ) : K) * μ₁ * e₅ + e₆)

/-- `π₂₁₂(Δ(t₂₃))` on weighted vectors. -/
theorem arr₂₁₂_12_diag (v : F3 K) : arr₂₁₂ q α₁ μ₁ α₂ μ₂ 1 2 (diag (wt μ₁ μ₂) v)
    = ((α₂ : K) * ((μ₂⁻¹ : Kˣ) : K)) •
      diag (wt μ₁ μ₂) (rev (bOp q (rev (diag (fun n => pw q (n.2.1 + n.2.2)) v)))) := by
  suffices h : (arr₂₁₂ q α₁ μ₁ α₂ μ₂ 1 2).comp (diag (wt μ₁ μ₂))
      = ((α₂ : K) * ((μ₂⁻¹ : Kˣ) : K)) • (diag (wt μ₁ μ₂)).comp (rev.comp ((bOp q).comp
        (rev.comp (diag fun n => pw q (n.2.1 + n.2.2))))) from LinearMap.congr_fun h v
  refine ext_ket fun i j k => ?_
  simp only [LinearMap.comp_apply, LinearMap.smul_apply, diag_ket, map_smul, bOp_ket, map_add,
    rev_ket, arr₂₁₂_12, smul_add, smul_smul, wt, add_comm (_ • ket K i j (k + 1))]
  have e₄ : pw q (j + k) * pw q (-j) = pw q k := by rw [pw_mul]; congr 1; ring
  have e₅ : pw q (j + k) * pw q (i - j - k) = pw q i := by rw [pw_mul]; congr 1; ring
  have e₇ : ((μ₂⁻¹ : Kˣ) : K) * μ₂ = 1 := μ₂.inv_mul
  have e₆ : ((μ₁⁻¹ : Kˣ) : K) * μ₁ = 1 := μ₁.inv_mul
  rw [← e₄, ← e₅]
  congr 1
  · congr 1
    rcases i with _ | i
    · simp [br_zero]
    · have e₁ : pw μ₂ (((j + 1 : ℕ) : ℤ) - i) = μ₂ * μ₂ * pw μ₂ (j - (i + 1 : ℕ)) := by
        rw [← pw_one μ₂, pw_mul, pw_mul]; congr 1; push_cast; ring
      have e₂ : pw μ₁ ((i + 1 : ℕ) : ℤ) = μ₁ * pw μ₁ i := pw_succ μ₁ i
      rw [Nat.add_sub_cancel, e₁, e₂]
      linear_combination (pw μ₁ i * pw μ₂ (j - (i + 1 : ℕ)) * α₂ * μ₂ * pw q (j + k) * pw q (-j)
        * br q (i + 1)) * (e₆ - e₇)
  · congr 1
    ring

/-! ## Raising operators -/

theorem rPar_raise₁ (i j k : ℕ) :
    rPar q μ₁ μ₂ (arrT q α₁ μ₁ α₂ μ₂ 2 1 (ket K i j k))
      = arr₂₁₂ q α₁ μ₁ α₂ μ₂ 2 1 (rPar q μ₁ μ₂ (ket K i j k)) := by
  rw [arrT_21, map_smul, rPar_ket, rPar_ket, map_smul, arr₂₁₂_21_diag, weight₁₂_col, col_succ]
  simp only [map_smul, smul_smul]
  congr 1
  rw [← pw_mul q i j]
  ring

theorem rPar_raise₂ (i j k : ℕ) :
    rPar q μ₁ μ₂ (arrT q α₁ μ₁ α₂ μ₂ 2 2 (ket K i j k))
      = arr₂₁₂ q α₁ μ₁ α₂ μ₂ 2 2 (rPar q μ₁ μ₂ (ket K i j k)) := by
  rw [arrT_22, map_smul, rPar_ket, rPar_ket, map_smul, arr₂₁₂_22_diag, weight₂₃_col, col_succ₂]
  simp only [map_smul, smul_smul]
  congr 1
  have e : pw μ₁ (k - (j + 1 : ℕ)) = ((μ₁⁻¹ : Kˣ) : K) * pw μ₁ (k - j) := by
    rw [← pw_neg_one μ₁, pw_mul]; congr 1; push_cast; ring
  rw [e]
  ring

theorem rPar_raise₃ (i j k : ℕ) :
    rPar q μ₁ μ₂ (arrT q α₁ μ₁ α₂ μ₂ 1 2 (ket K i j k))
      = arr₂₁₂ q α₁ μ₁ α₂ μ₂ 1 2 (rPar q μ₁ μ₂ (ket K i j k)) := by
  rw [arrT_12, map_smul, rPar_ket, rPar_ket, map_smul, arr₂₁₂_12_diag, weight₂₃_col, col_succ₃]
  simp only [map_smul, smul_smul]
  congr 1
  have e : pw μ₁ ((k + 1 : ℕ) - j) = μ₁ * pw μ₁ (k - j) := by
    rw [← pw_one μ₁, pw_mul]; congr 1; push_cast; ring
  have e' : pw μ₂ (-(k + 1 : ℕ)) = ((μ₂⁻¹ : Kˣ) : K) * pw μ₂ (-k) := by
    rw [← pw_neg_one μ₂, pw_mul]; congr 1; push_cast; ring
  have e₆ : ((μ₁⁻¹ : Kˣ) : K) * μ₁ = 1 := μ₁.inv_mul
  rw [e, e', ← pw_mul q j k]
  linear_combination (α₂ * pw q j * pw q k * pw μ₁ (k - j) * ((μ₂⁻¹ : Kˣ) : K) * pw μ₂ (-k)) * e₆

/-- The vacuum generates the triple Fock space under the three raising operators. -/
theorem raise_induction (S : Submodule K (F3 K)) (h₀ : ket K 0 0 0 ∈ S)
    (h₁ : ∀ v ∈ S, arrT q α₁ μ₁ α₂ μ₂ 2 1 v ∈ S) (h₂ : ∀ v ∈ S, arrT q α₁ μ₁ α₂ μ₂ 2 2 v ∈ S)
    (h₃ : ∀ v ∈ S, arrT q α₁ μ₁ α₂ μ₂ 1 2 v ∈ S) (v : F3 K) : v ∈ S := by
  have hu : ∀ e : ℤ, IsUnit (pw q e : K) := fun e => Units.isUnit _
  have H₃ : ∀ k, ket K 0 0 k ∈ S := fun k => by
    induction k with
    | zero => exact h₀
    | succ k ih =>
      have := h₃ _ ih
      rw [arrT_12] at this
      exact (S.smul_mem_iff_of_isUnit (((Units.isUnit _).mul (Units.isUnit _)).mul (hu _))).1 this
  have H₂ : ∀ j k, ket K 0 j k ∈ S := fun j k => by
    induction j with
    | zero => exact H₃ k
    | succ j ih =>
      have := h₂ _ ih
      rw [arrT_22] at this
      exact (S.smul_mem_iff_of_isUnit (Units.isUnit _)).1 this
  have H₁ : ∀ i j k, ket K i j k ∈ S := fun i j k => by
    induction i with
    | zero => exact H₂ j k
    | succ i ih =>
      have := h₁ _ ih
      rw [arrT_21] at this
      exact (S.smul_mem_iff_of_isUnit (((Units.isUnit _).neg.mul (Units.isUnit _)).mul (hu _))).1
        this
  have : (S.mkQ : F3 K →ₗ[K] _) = 0 := ext_ket fun i j k => by simpa using H₁ i j k
  simpa using LinearMap.congr_fun this v

/-! The action on the vacuum of the generators that do not raise. -/

theorem arrT_00_vac : arrT q α₁ μ₁ α₂ μ₂ 0 0 (ket K 0 0 0) = (0 : K) • ket K 0 0 0 := by
  opket; simp [br_zero]

theorem arrT_01_vac : arrT q α₁ μ₁ α₂ μ₂ 0 1 (ket K 0 0 0) = (0 : K) • ket K 0 0 0 := by
  opket; simp [br_zero]

theorem arrT_02_vac : arrT q α₁ μ₁ α₂ μ₂ 0 2 (ket K 0 0 0) = (α₁ * α₂ : K) • ket K 0 0 0 := by
  opket; simp [pw_zero]

theorem arrT_10_vac : arrT q α₁ μ₁ α₂ μ₂ 1 0 (ket K 0 0 0) = (0 : K) • ket K 0 0 0 := by
  opket; simp [br_zero]

theorem arrT_11_vac : arrT q α₁ μ₁ α₂ μ₂ 1 1 (ket K 0 0 0) = (-q : K) • ket K 0 0 0 := by
  have e : (α₁ : K) * (q * ((α₁⁻¹ : Kˣ) : K)) = q := by linear_combination (q : K) * α₁.mul_inv
  opket; simp [br_zero, pw_zero, e]

theorem arrT_20_vac : arrT q α₁ μ₁ α₂ μ₂ 2 0 (ket K 0 0 0) =
    (q * ((α₁⁻¹ : Kˣ) : K) * (q * ((α₂⁻¹ : Kˣ) : K))) • ket K 0 0 0 := by
  opket; simp [pw_zero, mul_comm]

theorem arr₂₁₂_00_vac : arr₂₁₂ q α₁ μ₁ α₂ μ₂ 0 0 (ket K 0 0 0) = (0 : K) • ket K 0 0 0 := by
  opket; simp [br_zero]

theorem arr₂₁₂_01_vac : arr₂₁₂ q α₁ μ₁ α₂ μ₂ 0 1 (ket K 0 0 0) = (0 : K) • ket K 0 0 0 := by
  opket; simp [br_zero]

theorem arr₂₁₂_02_vac : arr₂₁₂ q α₁ μ₁ α₂ μ₂ 0 2 (ket K 0 0 0) = (α₁ * α₂ : K) • ket K 0 0 0 := by
  opket; simp [pw_zero, mul_comm]

theorem arr₂₁₂_10_vac : arr₂₁₂ q α₁ μ₁ α₂ μ₂ 1 0 (ket K 0 0 0) = (0 : K) • ket K 0 0 0 := by
  opket; simp [br_zero]

theorem arr₂₁₂_11_vac : arr₂₁₂ q α₁ μ₁ α₂ μ₂ 1 1 (ket K 0 0 0) = (-q : K) • ket K 0 0 0 := by
  have e : (α₂ : K) * (q * ((α₂⁻¹ : Kˣ) : K)) = q := by linear_combination (q : K) * α₂.mul_inv
  opket; simp [br_zero, pw_zero, e]

theorem arr₂₁₂_20_vac : arr₂₁₂ q α₁ μ₁ α₂ μ₂ 2 0 (ket K 0 0 0) =
    (q * ((α₁⁻¹ : Kˣ) : K) * (q * ((α₂⁻¹ : Kˣ) : K))) • ket K 0 0 0 := by
  opket; simp [pw_zero, mul_comm]

/-- The generators `t_{ij}` other than the raising ones act on the vacuum by the same scalars. -/
theorem vacuum : ∀ p ∈ [((0 : Fin 3), (0 : Fin 3)), (0, 1), (0, 2), (1, 0), (1, 1), (2, 0)],
    ∃ c : K, arrT q α₁ μ₁ α₂ μ₂ p.1 p.2 (ket K 0 0 0) = c • ket K 0 0 0 ∧
      arr₂₁₂ q α₁ μ₁ α₂ μ₂ p.1 p.2 (ket K 0 0 0) = c • ket K 0 0 0 := by
  simp only [List.forall_mem_cons, List.not_mem_nil, false_imp_iff, implies_true, and_true]
  exact ⟨⟨_, arrT_00_vac .., arr₂₁₂_00_vac ..⟩, ⟨_, arrT_01_vac .., arr₂₁₂_01_vac ..⟩,
    ⟨_, arrT_02_vac .., arr₂₁₂_02_vac ..⟩, ⟨_, arrT_10_vac .., arr₂₁₂_10_vac ..⟩,
    ⟨_, arrT_11_vac .., arr₂₁₂_11_vac ..⟩, ⟨_, arrT_20_vac .., arr₂₁₂_20_vac ..⟩⟩

/-! ## Theorem 2.3 -/

/-- `S` intertwines `f` and `g`. -/
def Inter (S f g : Module.End K (F3 K)) : Prop := ∀ v, S (f v) = g (S v)

section Inter

variable {S f₁ f₂ f₃ f₄ g₁ g₂ g₃ g₄ : Module.End K (F3 K)}

theorem inter_iff : Inter S f₁ g₁ ↔ g₁ ∘ₗ S = S ∘ₗ f₁ :=
  ⟨fun h => LinearMap.ext fun v => (h v).symm, fun h v => (LinearMap.congr_fun h v).symm⟩

/-- If `S` intertwines the raising operator `f₂`, a relation `f₁ f₂ = c f₂ f₁ + d f₃ f₄` carries the
intertwining property of `f₁` from `v` to `f₂ v`. -/
theorem Inter.step (h₂ : Inter S f₂ g₂) (c d : K) (h₃ : Inter S f₃ g₃) (h₄ : Inter S f₄ g₄)
    (hf : f₁ * f₂ = c • (f₂ * f₁) + d • (f₃ * f₄)) (hg : g₁ * g₂ = c • (g₂ * g₁) + d • (g₃ * g₄))
    {v : F3 K} (hv : S (f₁ v) = g₁ (S v)) : S (f₁ (f₂ v)) = g₁ (S (f₂ v)) := by
  have hf' := LinearMap.congr_fun hf v
  have hg' := LinearMap.congr_fun hg (S v)
  simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply] at hf' hg'
  rw [hf', h₂ v, hg', map_add, map_smul, map_smul, h₂, hv, h₃, h₄]

/-- The same for a relation `f₁ f₂ = c f₂ f₁`. -/
theorem Inter.step' (h₂ : Inter S f₂ g₂) (c : K) (hf : f₁ * f₂ = c • (f₂ * f₁))
    (hg : g₁ * g₂ = c • (g₂ * g₁)) {v : F3 K} (hv : S (f₁ v) = g₁ (S v)) :
    S (f₁ (f₂ v)) = g₁ (S (f₂ v)) :=
  h₂.step c 0 h₂ h₂ (by simpa using hf) (by simpa using hg) hv

end Inter

/-- The six other generators are reached from the raising ones: `ind` is the induction over the
vectors generated by the raising operators from the vacuum. -/
theorem inter_all {S : Module.End K (F3 K)} {t x : Fin 3 → Fin 3 → Module.End K (F3 K)}
    (hT : RTT q t) (hX : RTT q x) (h21 : Inter S (t 2 1) (x 2 1)) (h22 : Inter S (t 2 2) (x 2 2))
    (h12 : Inter S (t 1 2) (x 1 2))
    (ind : ∀ p ∈ [((0 : Fin 3), (0 : Fin 3)), (0, 1), (0, 2), (1, 0), (1, 1), (2, 0)],
      (∀ v, S (t p.1 p.2 v) = x p.1 p.2 (S v) →
        S (t p.1 p.2 (t 2 1 v)) = x p.1 p.2 (S (t 2 1 v)) ∧
        S (t p.1 p.2 (t 2 2 v)) = x p.1 p.2 (S (t 2 2 v)) ∧
        S (t p.1 p.2 (t 1 2 v)) = x p.1 p.2 (S (t 1 2 v))) → Inter S (t p.1 p.2) (x p.1 p.2))
    (i j : Fin 3) : Inter S (t i j) (x i j) := by
  have one : ∀ {x y : Module.End K (F3 K)}, x = y → x = (1 : K) • y := fun h => by rw [h, one_smul]
  have cr : ∀ {x y z : Module.End K (F3 K)} {d : K}, x = y + d • z → x = (1 : K) • y + d • z :=
    fun h => by rw [h, one_smul]
  have a01 : (0 : Fin 3) < 1 := by decide
  have a02 : (0 : Fin 3) < 2 := by decide
  have a12 : (1 : Fin 3) < 2 := by decide
  have h02 := ind (0, 2) (by simp) fun v hv =>
    ⟨h21.step' 1 (one (hT.comm a02 a12)) (one (hX.comm a02 a12)) hv,
      h22.step' _ (hT.col a02 2) (hX.col a02 2) hv, h12.step' _ (hT.col a01 2) (hX.col a01 2) hv⟩
  have h20 := ind (2, 0) (by simp) fun v hv =>
    ⟨h21.step' _ (hT.row 2 a01) (hX.row 2 a01) hv, h22.step' _ (hT.row 2 a02) (hX.row 2 a02) hv,
      h12.step' 1 (one (hT.comm a12 a02).symm) (one (hX.comm a12 a02).symm) hv⟩
  have h11 := ind (1, 1) (by simp) fun v hv =>
    ⟨h21.step' _ (hT.col a12 1) (hX.col a12 1) hv,
      h22.step _ _ h21 h12 (cr (hT.cross a12 a12)) (cr (hX.cross a12 a12)) hv,
      h12.step' _ (hT.row 1 a12) (hX.row 1 a12) hv⟩
  have h01 := ind (0, 1) (by simp) fun v hv =>
    ⟨h21.step' _ (hT.col a02 1) (hX.col a02 1) hv,
      h22.step _ _ h21 h02 (cr (hT.cross a02 a12)) (cr (hX.cross a02 a12)) hv,
      h12.step _ _ h11 h02 (cr (hT.cross a01 a12)) (cr (hX.cross a01 a12)) hv⟩
  have h10 := ind (1, 0) (by simp) fun v hv =>
    ⟨h21.step _ _ h20 h11 (cr (hT.cross a12 a01)) (cr (hX.cross a12 a01)) hv,
      h22.step _ _ h20 h12 (cr (hT.cross a12 a02)) (cr (hX.cross a12 a02)) hv,
      h12.step' _ (hT.row 1 a02) (hX.row 1 a02) hv⟩
  have h00 := ind (0, 0) (by simp) fun v hv =>
    ⟨h21.step _ _ h20 h01 (cr (hT.cross a02 a01)) (cr (hX.cross a02 a01)) hv,
      h22.step _ _ h20 h02 (cr (hT.cross a02 a02)) (cr (hX.cross a02 a02)) hv,
      h12.step _ _ h10 h02 (cr (hT.cross a01 a02)) (cr (hX.cross a01 a02)) hv⟩
  fin_cases i <;> fin_cases j
  exacts [h00, h01, h02, h10, h11, h12, h20, h21, h22]

theorem inter_of_ket {S f g : Module.End K (F3 K)}
    (h : ∀ i j k, S (f (ket K i j k)) = g (S (ket K i j k))) : Inter S f g := fun v =>
  LinearMap.congr_fun (ext_ket (f := S.comp f) (g := g.comp S) h) v

/-- **`R` intertwines all the generators.** -/
theorem rPar_inter : ∀ i j : Fin 3, Inter (rPar q μ₁ μ₂) (arrT q α₁ μ₁ α₂ μ₂ i j)
    (arr₂₁₂ q α₁ μ₁ α₂ μ₂ i j) := by
  refine inter_all q (isQSL3_arrT q α₁ μ₁ α₂ μ₂).rtt (isQSL3_arr₂₁₂ q α₁ μ₁ α₂ μ₂).rtt
    (inter_of_ket (rPar_raise₁ q α₁ μ₁ α₂ μ₂)) (inter_of_ket (rPar_raise₂ q α₁ μ₁ α₂ μ₂))
    (inter_of_ket (rPar_raise₃ q α₁ μ₁ α₂ μ₂)) fun p hp h v => ?_
  refine raise_induction q α₁ μ₁ α₂ μ₂
    (LinearMap.eqLocus ((rPar q μ₁ μ₂).comp (arrT q α₁ μ₁ α₂ μ₂ p.1 p.2))
      ((arr₂₁₂ q α₁ μ₁ α₂ μ₂ p.1 p.2).comp (rPar q μ₁ μ₂)))
    ?_ (fun v hv => (h v hv).1) (fun v hv => (h v hv).2.1) (fun v hv => (h v hv).2.2) v
  obtain ⟨c, h₁, h₂⟩ := vacuum q α₁ μ₁ α₂ μ₂ p hp
  rw [LinearMap.mem_eqLocus, LinearMap.comp_apply, LinearMap.comp_apply, rPar_vacuum, h₁, h₂,
    map_smul, rPar_vacuum]

/-- **The equation (2.15)** with the normalisation `R^{000}_{000} = 1`:
`π₂₁₂(Δ(f)) R = R π₁₂₁(Δ̃(f))` for all `f ∈ A_q(SL₃)`, where `Δ̃(f) = P₁₃ Δ(f) P₁₃`. -/
structure IsIntertwiner (R : F3 K →ₗ[K] F3 K) : Prop where
  inter : ∀ f : AqSL3 q, pi₂₁₂ q α₁ μ₁ α₂ μ₂ f ∘ₗ R
    = R ∘ₗ (rev ∘ₗ pi₁₂₁ q α₁ μ₁ α₂ μ₂ f ∘ₗ rev)
  norm : R (ket K 0 0 0) (0, 0, 0) = 1

theorem isIntertwiner_iff (R : F3 K →ₗ[K] F3 K) : IsIntertwiner q α₁ μ₁ α₂ μ₂ R ↔
    (∀ i j, Inter R (arrT q α₁ μ₁ α₂ μ₂ i j) (arr₂₁₂ q α₁ μ₁ α₂ μ₂ i j))
      ∧ R (ket K 0 0 0) (0, 0, 0) = 1 := by
  refine ⟨fun h => ⟨fun i j => ?_, h.norm⟩, fun h => ⟨fun f => ?_, h.2⟩⟩
  · rw [inter_iff]
    (have hsf := h.inter (tGen q i j); simp [pi₂₁₂, pi₁₂₁] at hsf ⊢; exact hsf)
  · suffices H : Inter R (revConj (pi₁₂₁ q α₁ μ₁ α₂ μ₂ f)) (pi₂₁₂ q α₁ μ₁ α₂ μ₂ f) by
      rw [inter_iff, revConj_apply] at H
      exact H
    induction f using aq_induction with
    | hs r => intro v; simp [Algebra.algebraMap_eq_smul_one]
    | ht i j => rw [revConj_apply]; (have hsf := h.1 i j; simp [pi₂₁₂, pi₁₂₁] at hsf ⊢; exact hsf)
    | hm a b ha hb =>
      intro v
      rw [map_mul, map_mul, map_mul, Module.End.mul_apply, Module.End.mul_apply, ha, hb]
    | ha a b ha hb =>
      intro v
      rw [map_add, map_add, map_add, LinearMap.add_apply, LinearMap.add_apply, map_add, ha, hb]

/-- **Existence**, for every unit `q` of a commutative ring. -/
theorem isIntertwiner_rPar : IsIntertwiner q α₁ μ₁ α₂ μ₂ (rPar q μ₁ μ₂) :=
  (isIntertwiner_iff q α₁ μ₁ α₂ μ₂ _).2
    ⟨rPar_inter q α₁ μ₁ α₂ μ₂, by rw [rPar_vacuum]; simp [ket]⟩

variable {q} in
/-- A vector on which `t₁₃` and `t₃₁` act as on the vacuum is a multiple of the vacuum. -/
theorem eq_vacuum (hq : ∀ n : ℕ, (q : K) ^ (n + 1) - 1 ∈ nonZeroDivisors K) {w : F3 K}
    (h₁ : ∀ a b c : ℕ, pw q (b + c) * w (a, b, c) = w (a, b, c))
    (h₂ : ∀ a b c : ℕ, pw q (a + b) * w (a, b, c) = w (a, b, c)) (h₀ : w (0, 0, 0) = 1) :
    w = ket K 0 0 0 := by
  have key : ∀ (n : ℕ) (x : K), n ≠ 0 → pw q n * x = x → x = 0 := fun n x hn hx => by
    obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn
    refine (mem_nonZeroDivisors_iff_right.1 (hq n)) x ?_
    have : pw q ((n + 1 : ℕ) : ℤ) = (q : K) ^ (n + 1) := by
      rw [pw, zpow_natCast, Units.val_pow_eq_pow_val]
    rw [← this]
    linear_combination hx
  ext ⟨a, b, c⟩
  by_cases h : a = 0 ∧ b = 0 ∧ c = 0
  · obtain ⟨rfl, rfl, rfl⟩ := h
    simpa [ket] using h₀
  · have : w (a, b, c) = 0 := by
      by_cases hb : b + c = 0
      · exact key (a + b) _ (by omega) (by exact_mod_cast h₂ a b c)
      · exact key (b + c) _ hb (by exact_mod_cast h₁ a b c)
    rw [this, ket, Finsupp.single_eq_of_ne]
    rintro ⟨⟩
    exact h ⟨rfl, rfl, rfl⟩

/-- **Uniqueness**, if no `qⁿ - 1` with `n ≥ 1` is a zero divisor. -/
theorem IsIntertwiner.eq_rPar (hq : ∀ n : ℕ, (q : K) ^ (n + 1) - 1 ∈ nonZeroDivisors K)
    {R : F3 K →ₗ[K] F3 K} (h : IsIntertwiner q α₁ μ₁ α₂ μ₂ R) : R = rPar q μ₁ μ₂ := by
  obtain ⟨hR, h₀⟩ := (isIntertwiner_iff q α₁ μ₁ α₂ μ₂ R).1 h
  have hv : R (ket K 0 0 0) = ket K 0 0 0 := by
    have d02 : arr₂₁₂ q α₁ μ₁ α₂ μ₂ 0 2
        = diag fun n => (α₁ : K) * α₂ * pw q (n.2.1 + n.2.2) :=
      ext_ket fun i j k => by rw [arr₂₁₂_02, diag_ket]
    have d20 : arr₂₁₂ q α₁ μ₁ α₂ μ₂ 2 0
        = diag fun n => ((q * α₁⁻¹ : Kˣ) : K) * (q * α₂⁻¹ : Kˣ) * pw q (n.1 + n.2.1) :=
      ext_ket fun i j k => by rw [arr₂₁₂_20, diag_ket]
    have hvac : ∀ i j : Fin 3,
        (i, j) ∈ [((0 : Fin 3), (0 : Fin 3)), (0, 1), (0, 2), (1, 0), (1, 1), (2, 0)] →
        arrT q α₁ μ₁ α₂ μ₂ i j (ket K 0 0 0) = arr₂₁₂ q α₁ μ₁ α₂ μ₂ i j (ket K 0 0 0) :=
      fun i j hm => by
        obtain ⟨c, h₁, h₂⟩ := vacuum q α₁ μ₁ α₂ μ₂ (i, j) hm
        exact h₁.trans h₂.symm
    refine eq_vacuum hq (fun a b c => ?_) (fun a b c => ?_) h₀
    · have := DFunLike.congr_fun (hR 0 2 (ket K 0 0 0)) (a, b, c)
      rw [hvac 0 2 (by simp), d02, diag_ket, map_smul, diag_apply,
        Finsupp.smul_apply, smul_eq_mul] at this
      refine ((α₁ * α₂).isUnit.mul_left_cancel ?_)
      simpa [pw_zero, mul_assoc] using this.symm
    · have := DFunLike.congr_fun (hR 2 0 (ket K 0 0 0)) (a, b, c)
      rw [hvac 2 0 (by simp), d20, diag_ket, map_smul, diag_apply,
        Finsupp.smul_apply, smul_eq_mul] at this
      refine ((q * α₁⁻¹ * (q * α₂⁻¹)).isUnit.mul_left_cancel ?_)
      simpa [pw_zero, mul_assoc] using this.symm
  have hr := rPar_inter q α₁ μ₁ α₂ μ₂
  refine LinearMap.ext fun v => raise_induction q α₁ μ₁ α₂ μ₂ (LinearMap.eqLocus R (rPar q μ₁ μ₂))
    ?_ ?_ ?_ ?_ v
  · rw [LinearMap.mem_eqLocus, hv, rPar_vacuum]
  all_goals
    intro v hv
    rw [LinearMap.mem_eqLocus] at hv ⊢
    rw [hR, hr, hv]

/-- **Theorem 2.3 of Kuniba and Okado.** The equation (2.15) with `R^{000}_{000} = 1` has a unique
solution, and it has the form (2.19):
`R^{abc}_{ijk} = μ₁^{a-j+k} μ₂^{b-a-k} · (the closed form (2.20))`.

It holds over every commutative ring and every unit `q` such that no `qⁿ - 1` with `n ≥ 1` is a zero
divisor, in particular for an indeterminate `q`. The solution itself exists for every unit `q`
(`isIntertwiner_rPar`).

Cited result: arxiv-1208.1586v4#theorem:2.3 -/
theorem theorem_2_3 (hq : ∀ n : ℕ, (q : K) ^ (n + 1) - 1 ∈ nonZeroDivisors K) :
    (∃! R : F3 K →ₗ[K] F3 K, IsIntertwiner q α₁ μ₁ α₂ μ₂ R) ∧
      ∀ R : F3 K →ₗ[K] F3 K, IsIntertwiner q α₁ μ₁ α₂ μ₂ R → ∀ a b c i j k : ℕ,
        R (ket K i j k) (a, b, c)
          = pw μ₁ (a - j + k) * pw μ₂ (b - a - k) * entry q a b c i j k :=
  ⟨⟨_, isIntertwiner_rPar q α₁ μ₁ α₂ μ₂, fun _ h => h.eq_rPar q α₁ μ₁ α₂ μ₂ hq⟩,
    fun R h a b c i j k => by rw [h.eq_rPar q α₁ μ₁ α₂ μ₂ hq, rPar_apply]⟩

end MathlibExt.Tetrahedron.QuantumR
