import MathlibExt.PBWCrystal.TypeG2Relations
import MathlibExt.PBWCrystal.TypeG2Serre

/-!
# The PBW bases of `U_q^-` of type `G₂`

`α₁` is the long simple root and `α₂` the short one: `a₁₂ = −1`, `a₂₁ = −3`, `d₁ = 3`, `d₂ = 1`. The root vectors of the word `(1,2,1,2,1,2)` are,
in this order,

  `F₁`,  `F₁₂ = F₂F₁ − q³F₁F₂`,  `F₁₁₂₂₂ = (F₁₂₂F₁₂ − q⁻¹F₁₂F₁₂₂)/[3]`,  `F₁₂₂ = F₂^{(2)}F₁ − q²F₂F₁F₂ + q⁴F₁F₂^{(2)}`,
  `F₁₂₂₂ = F₂^{(3)}F₁ − qF₂^{(2)}F₁F₂ + q²F₂F₁F₂^{(2)} − q³F₁F₂^{(3)}`,  `F₂`,

of weights `α₁, α₁+α₂, 2α₁+3α₂, α₁+2α₂, α₁+3α₂, α₂`. Those of the word `(2,1,2,1,2,1)` are their images under the anti-automorphism `σ`
that fixes `F₁` and `F₂`, in the opposite order.

**Theorem** (`coords`, `coords'`). Let `q` be a unit of a commutative ring `K` in which `q − q⁻¹` and the quantum integers `[n]_q`, `n ≥ 1`, are
units. For each of the two words, the PBW monomials form a basis of `U_q^-(G₂)`.

*Spanning* is `Rels.ordered_stable`.

*Independence.* `U_q^-` acts on the functions on `ℤ⁶` (`ρ`, from the operators of `TypeG2Action` and `TypeG2Serre`). The values of `ρ(x)f` on `ℕ⁶` depend only on those of
`f` on `ℕ⁶` (`Loc`), and there the monomial of label `c` sends the delta function at `0` to a unit times the one at `c` (`ρ_B`). ∎

-- Ref: Lusztig, *Introduction to quantum groups*, 40.2; *Quantum groups at roots of 1*, 5.2
-/

namespace QuantumWeight.PBWCrystal.G2

open UqMinus UqSl2Mod

/-- The Cartan matrix of type `G₂`, `α₁` long. -/
def cartan : SymmCartan (Fin 2) where
  A i j := if i = j then 2 else if i = 0 then -1 else -3
  d := ![3, 1]
  d_pos i := by fin_cases i <;> simp
  diag i := by fin_cases i <;> simp
  offDiag i j h := by fin_cases i <;> fin_cases j <;> simp_all
  symm i j := by fin_cases i <;> fin_cases j <;> simp

variable {K : Type*} [CommRing K] (q : Kˣ)

local notation "𝐪" => ((q : Kˣ) : K)
local notation "𝐩" => (((q⁻¹ : Kˣ)) : K)

theorem q3p3 : 𝐪 ^ 3 * 𝐩 ^ 3 = 1 := by rw [← mul_pow, qp, one_pow]
theorem val_cube : ((q ^ 3 : Kˣ) : K) = 𝐪 ^ 3 := by simp
theorem val_cube_inv : (((q ^ 3)⁻¹ : Kˣ) : K) = 𝐩 ^ 3 := by simp
theorem qInt_two : qInt q 2 = 𝐪 + 𝐩 := by simp [qInt_succ]
theorem qInt_three : qInt q 3 = 𝐪 ^ 2 + 1 + 𝐩 ^ 2 := by simp [qInt_succ]; linear_combination qp q

theorem v_one : v q 1 = 𝐪 := by simp [v]
theorem v_neg_one : v q (-1) = 𝐩 := by simp [v]
theorem v_three : v q 3 = 𝐪 ^ 3 := by simp [v, zpow_ofNat]
theorem v_neg_three : v q (-3) = 𝐩 ^ 3 := by simp [v, zpow_neg, zpow_ofNat]

/-- `U_q^-(G₂)`. -/
abbrev Uq : Type _ := UqMinus cartan q
/-- `F₁`, the long root. -/
noncomputable abbrev x1 : Uq q := F cartan q 0
/-- `F₂`, the short root. -/
noncomputable abbrev x2 : Uq q := F cartan q 1

theorem serre01 : serre (q ^ 3) 2 (x1 q) (x2 q) = 0 := UqMinus.serre cartan q (i := 0) (j := 1) (by decide)
theorem serre10 : serre q 4 (x2 q) (x1 q) = 0 := by
  have h := UqMinus.serre cartan q (i := 1) (j := 0) (by decide)
  have hd : q ^ cartan.d 1 = q := pow_one q
  have hl : cartan.serreLen 1 0 = 4 := by decide
  rwa [serreElt, hd, hl] at h

theorem serre_four {A : Type*} [Ring A] [Algebra K A] (x y : A) :
    serre q 4 x y = x * x * x * x * y - (𝐪 ^ 3 + 𝐪 + 𝐩 + 𝐩 ^ 3) • (x * x * x * y * x)
      + (𝐪 ^ 4 + 𝐪 ^ 2 + 2 + 𝐩 ^ 2 + 𝐩 ^ 4) • (x * x * y * (x * x))
      - (𝐪 ^ 3 + 𝐪 + 𝐩 + 𝐩 ^ 3) • (x * y * (x * x * x)) + y * (x * x * x * x) := by
  have h := qp q
  have h0 : qBinom q 4 0 = 1 := rfl
  have h4 : qBinom q 4 4 = 1 := by simp [qBinom]
  have h1 : qBinom q 4 1 = 𝐪 ^ 3 + 𝐪 + 𝐩 + 𝐩 ^ 3 := by
    simp [qBinom]; linear_combination (𝐪 + 𝐩) * h
  have h3 : qBinom q 4 3 = 𝐪 ^ 3 + 𝐪 + 𝐩 + 𝐩 ^ 3 := by
    simp [qBinom]; linear_combination (𝐪 + 𝐩) * h
  have h2 : qBinom q 4 2 = 𝐪 ^ 4 + 𝐪 ^ 2 + 2 + 𝐩 ^ 2 + 𝐩 ^ 4 := by
    simp [qBinom]; linear_combination (𝐪 ^ 2 + 𝐩 ^ 2 + 2 * 𝐪 * 𝐩 + 2) * h
  simp only [serre, Finset.sum_range_succ, Finset.sum_range_zero, h0, h1, h2, h3, h4, pow_succ, pow_zero,
    mul_assoc, one_mul, mul_one, zero_add, Nat.sub_zero, Nat.sub_self, Nat.reduceSub]
  module

/-! ### The Serre relations in terms of `q`-commutators -/

section Rel

variable {A : Type*} [Ring A] [Algebra K A] (x y : A)

/-- `z = yx − q³xy`. -/
def rt1 : A := y * x - 𝐪 ^ 3 • (x * y)
/-- `Q = yz − qzy`. -/
def rt2 : A := y * rt1 q x y - 𝐪 • (rt1 q x y * y)
/-- `P = qyQ − Qy`. -/
def rt3 : A := 𝐪 • (y * rt2 q x y) - rt2 q x y * y
/-- `T = qQz − zQ`. -/
def rt4 : A := 𝐪 • (rt2 q x y * rt1 q x y) - rt1 q x y * rt2 q x y

variable {x y}

theorem serre_iff₁ : serre (q ^ 3) 2 x y = 0 ↔ 𝐪 ^ 3 • (rt1 q x y * x) - x * rt1 q x y = 0 := by
  have : 𝐪 ^ 3 • serre (q ^ 3) 2 x y = 𝐪 ^ 3 • (rt1 q x y * x) - x * rt1 q x y := by
    rw [serre_two, val_cube, val_cube_inv]
    simp only [rt1, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_assoc]
    linear_combination (norm := module) (-q3p3 q) • (x * (y * x))
  rw [← this, (q.isUnit.pow 3).smul_eq_zero]

theorem serre_iff₂ : serre q 4 y x = 0 ↔ 𝐪 ^ 3 • (y * rt3 q x y) - rt3 q x y * y = 0 := by
  have hq := qp q
  have : 𝐪 ^ 4 • serre q 4 y x = 𝐪 ^ 3 • (y * rt3 q x y) - rt3 q x y * y := by
    rw [serre_four]
    simp only [rt3, rt2, rt1, sub_mul, mul_sub, smul_sub, smul_mul_assoc, mul_smul_comm, mul_assoc]
    linear_combination (norm := module) (-𝐩 ^ 2 * 𝐪 ^ 3 - 𝐩 * 𝐪 ^ 2 - 𝐪 ^ 3 - 𝐪) • (hq • (y * (y * (y * (x * y)))))
      + (𝐩 ^ 3 * 𝐪 ^ 3 + 𝐩 ^ 2 * 𝐪 ^ 2 + 𝐩 * 𝐪 ^ 3 + 𝐩 * 𝐪 + 𝐪 ^ 2 + 1) • (hq • (y * (y * (x * (y * y)))))
      + (-𝐩 ^ 2 * 𝐪 ^ 3 - 𝐩 * 𝐪 ^ 2 - 𝐪 ^ 3 - 𝐪) • (hq • (y * (x * (y * (y * y)))))
  rw [← this, (q.isUnit.pow 4).smul_eq_zero]

theorem rels (h1 : serre (q ^ 3) 2 x y = 0) (h2 : serre q 4 y x = 0) :
    Rels 𝐪 x y (rt1 q x y) (rt2 q x y) (rt3 q x y) (rt4 q x y) where
  yx := by rw [rt1]; abel
  yz := by rw [rt2]; abel
  yQ := by rw [rt3]; abel
  Qz := by rw [rt4]; abel
  zx := (serre_iff₁ q).1 h1
  yP := (serre_iff₂ q).1 h2

end Rel

/-! ### The action of `U_q^-` on functions on `ℤ⁶` -/

theorem rt1_T : rt1 q (T1 q) (T2 q) = br q 3 • W q := by rw [rt1, ← v_three, T2_T1]; abel

theorem rt2_T : rt2 q (T1 q) (T2 q) = (br q 3 * br q 1 * two q) • V q := by
  rw [rt2, rt1_T, ← v_one, mul_smul_comm, smul_mul_assoc, T2_W]; module

theorem rt3_T : rt3 q (T1 q) (T2 q) = (𝐪 * br q 3 * br q 1 ^ 2 * two q) • U q := by
  rw [rt3, rt2_T, mul_smul_comm, smul_mul_assoc, T2_V, v_neg_one]
  linear_combination (norm := module) (br q 3 * br q 1 * two q) • (qp q • (V q * T2 q))

theorem rt4_T : rt4 q (T1 q) (T2 q) = (𝐪 * br q 3 ^ 2 * br q 1 ^ 2 * two q) • Y q := by
  rw [rt4, rt2_T, rt1_T]
  simp only [mul_smul_comm, smul_mul_assoc]
  rw [V_W, v_neg_one]
  linear_combination (norm := module) (br q 3 ^ 2 * br q 1 * two q) • (qp q • (W q * V q))

/-- The representation: `F₁`, `F₂` act by `T1`, `T2`. -/
noncomputable def ρ : Uq q →ₐ[K] Module.End K (Z → K) :=
  UqMinus.lift cartan q ![T1 q, T2 q] fun i j h => by
    fin_cases i <;> fin_cases j
    · exact absurd rfl h
    · refine (serre_iff₁ q (x := T1 q) (y := T2 q)).2 ?_
      rw [rt1_T, smul_mul_assoc, mul_smul_comm, W_T1, v_neg_three]
      linear_combination (norm := module) br q 3 • (q3p3 q • (T1 q * W q))
    · have hd : q ^ cartan.d 1 = q := pow_one q
      have hl : cartan.serreLen 1 0 = 4 := by decide
      have := (serre_iff₂ q (x := T1 q) (y := T2 q)).2 (by
        rw [rt3_T, smul_mul_assoc, mul_smul_comm, T2_U, v_neg_three]
        linear_combination (norm := module)
          (𝐪 * br q 3 * br q 1 ^ 2 * two q) • (q3p3 q • (U q * T2 q)))
      rw [← hl] at this
      change QuantumWeight.serre (q ^ cartan.d 1) _ (T2 q) (T1 q) = 0
      rw [hd]; exact this
    · exact absurd rfl h

@[simp] theorem ρ_x1 : ρ q (x1 q) = T1 q := by simp [ρ]
@[simp] theorem ρ_x2 : ρ q (x2 q) = T2 q := by simp [ρ]

theorem map_rt1 : ρ q (rt1 q (x1 q) (x2 q)) = br q 3 • W q := by rw [← rt1_T]; simp [rt1]
theorem map_rt2 : ρ q (rt2 q (x1 q) (x2 q)) = (br q 3 * br q 1 * two q) • V q := by
  rw [← rt2_T, rt2, rt2, map_sub, map_smul, map_mul, map_mul, map_rt1, rt1_T, ρ_x2]
theorem map_rt3 : ρ q (rt3 q (x1 q) (x2 q)) = (𝐪 * br q 3 * br q 1 ^ 2 * two q) • U q := by
  rw [← rt3_T, rt3, rt3, map_sub, map_smul, map_mul, map_mul, map_rt2, rt2_T, ρ_x2]
theorem map_rt4 : ρ q (rt4 q (x1 q) (x2 q)) = (𝐪 * br q 3 ^ 2 * br q 1 ^ 2 * two q) • Y q := by
  rw [← rt4_T, rt4, rt4, map_sub, map_smul, map_mul, map_mul, map_rt2, map_rt1, rt2_T, rt1_T]

/-! ### Values at nonnegative arguments -/

/-- All entries are nonnegative. -/
def Nn (m : Z) : Prop :=
  0 ≤ m.1 ∧ 0 ≤ m.2.1 ∧ 0 ≤ m.2.2.1 ∧ 0 ≤ m.2.2.2.1 ∧ 0 ≤ m.2.2.2.2.1 ∧ 0 ≤ m.2.2.2.2.2

/-- `f` and `g` agree on `ℕ⁶`. -/
def Ag (f g : Z → K) : Prop := ∀ m, Nn m → f m = g m

/-- The value of `Tf` on `ℕ⁶` depends only on the values of `f` on `ℕ⁶`. -/
def Loc (T : Module.End K (Z → K)) : Prop := ∀ f g, Ag f g → Ag (T f) (T g)

theorem Loc.smul {T : Module.End K (Z → K)} (h : Loc T) (r : K) : Loc (r • T) := fun f g hfg m hm => by
  simp only [LinearMap.smul_apply, Pi.smul_apply, h f g hfg m hm]

theorem loc_term {f g : Z → K} (h : Ag f g) {κ : K} {s : Z} (hs : Nn s ∨ κ = 0) : κ * f s = κ * g s := by
  rcases hs with hs | hs
  · rw [h s hs]
  · rw [hs, zero_mul, zero_mul]

theorem cases3 {n : ℤ} (h : 0 ≤ n) : n = 0 ∨ n = 1 ∨ n = 2 ∨ 3 ≤ n := by omega

/-- Each summand has a nonnegative argument or the coefficient zero. -/
macro "loc_tac" : tactic => `(tactic|
  first
    | (left; refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp only <;> omega)
    | (right; simp [br]))

theorem loc_T1 : Loc (T1 q) := by
  rintro f g h ⟨a, b, c, d, e, n⟩ ⟨ha, hb, hc, hd, he, hn⟩
  simp only at ha hb hc hd he hn
  rw [T1_apply, T1_apply]
  refine loc_term h ?_
  rcases cases3 ha with rfl | rfl | rfl | ha' <;> loc_tac

theorem loc_W : Loc (W q) := by
  rintro f g h ⟨a, b, c, d, e, n⟩ ⟨ha, hb, hc, hd, he, hn⟩
  simp only at ha hb hc hd he hn
  rw [W_apply, W_apply]
  refine loc_term h ?_
  rcases cases3 hb with rfl | rfl | rfl | hb' <;> loc_tac

theorem loc_V : Loc (V q) := by
  rintro f g h ⟨a, b, c, d, e, n⟩ ⟨ha, hb, hc, hd, he, hn⟩
  simp only at ha hb hc hd he hn
  rw [V_apply, V_apply]
  refine congrArg₂ (· + ·) (congrArg₂ (· + ·) (loc_term h ?_) (loc_term h ?_)) (loc_term h ?_)
  · rcases cases3 hd with rfl | rfl | rfl | hd' <;> loc_tac
  · rcases cases3 hc with rfl | rfl | rfl | hc' <;> loc_tac
  · rcases cases3 hb with rfl | rfl | rfl | hb' <;> loc_tac

theorem loc_Y : Loc (Y q) := by
  rintro f g h ⟨a, b, c, d, e, n⟩ ⟨ha, hb, hc, hd, he, hn⟩
  simp only at ha hb hc hd he hn
  rw [Y_apply, Y_apply]
  refine congrArg₂ (· + ·) (loc_term h ?_) (loc_term h ?_)
  · rcases cases3 hc with rfl | rfl | rfl | hc' <;> loc_tac
  · rcases cases3 hb with rfl | rfl | rfl | hb' <;> loc_tac

theorem loc_T2 : Loc (T2 q) := by
  rintro f g h ⟨a, b, c, d, e, n⟩ ⟨ha, hb, hc, hd, he, hn⟩
  simp only at ha hb hc hd he hn
  rw [T2_apply, T2_apply]
  refine congrArg₂ (· + ·) (congrArg₂ (· + ·) (congrArg₂ (· + ·) (congrArg₂ (· + ·) (congrArg₂ (· + ·)
    (loc_term h ?_) (loc_term h ?_)) (loc_term h ?_)) (loc_term h ?_)) (loc_term h ?_)) (loc_term h ?_)
  · rcases cases3 hb with rfl | rfl | rfl | hb' <;> loc_tac
  · rcases cases3 hd with rfl | rfl | rfl | hd' <;> loc_tac
  · rcases cases3 hc with rfl | rfl | rfl | hc' <;> loc_tac
  · rcases cases3 hd with rfl | rfl | rfl | hd' <;> loc_tac
  · rcases cases3 he with rfl | rfl | rfl | he' <;> loc_tac
  · rcases cases3 hn with rfl | rfl | rfl | hn' <;> loc_tac

theorem loc_U : Loc (U q) := by
  rintro f g h ⟨a, b, c, d, e, n⟩ ⟨ha, hb, hc, hd, he, hn⟩
  simp only at ha hb hc hd he hn
  rw [U_apply, U_apply]
  refine congrArg₂ (· + ·) (congrArg₂ (· + ·) (congrArg₂ (· + ·) (congrArg₂ (· + ·) (congrArg₂ (· + ·)
    (congrArg₂ (· + ·) (congrArg₂ (· + ·) (loc_term h ?_) (loc_term h ?_)) (loc_term h ?_)) (loc_term h ?_))
    (loc_term h ?_)) (loc_term h ?_)) (loc_term h ?_)) (loc_term h ?_)
  · rcases cases3 he with rfl | rfl | rfl | he' <;> loc_tac
  · rcases cases3 hd with rfl | rfl | rfl | hd' <;> loc_tac
  · rcases cases3 hd with rfl | rfl | rfl | hd' <;> loc_tac
  · rcases cases3 hd with rfl | rfl | rfl | hd' <;> rcases cases3 hc with rfl | rfl | rfl | hc' <;> loc_tac
  · rcases cases3 hc with rfl | rfl | rfl | hc' <;> loc_tac
  · rcases cases3 hd with rfl | rfl | rfl | hd' <;> rcases cases3 hb with rfl | rfl | rfl | hb' <;> loc_tac
  · rcases cases3 hc with rfl | rfl | rfl | hc' <;> loc_tac
  · rcases cases3 hb with rfl | rfl | rfl | hb' <;> loc_tac

/-- The delta function at `m`. -/
def dl (m : Z) : Z → K := fun x => if x = m then 1 else 0

variable {q}

/-- Divided powers of an operator that raises a family by quantum integers. -/
theorem tower {p : Kˣ} (hu : ∀ n, IsUnit (qInt p (n + 1))) {T : Module.End K (Z → K)} (hT : Loc T)
    {δ : ℕ → Z → K} {r : K} (h : ∀ n, Ag (T (δ n)) ((r * qInt p (n + 1)) • δ (n + 1))) {f : Z → K} {κ : K}
    (hf : Ag f (κ • δ 0)) (n : ℕ) : Ag (dp p T n f) ((r ^ n * κ) • δ n) := by
  induction n with
  | zero => simpa using hf
  | succ n ih =>
    intro m hm
    apply (hu n).mul_left_cancel
    have e1 : qInt p (n + 1) * dp p T (n + 1) f m = T (dp p T n f) m := by
      have := congrArg (fun S : Module.End K (Z → K) => S f m) (qInt_smul_dp hu T n)
      simpa using this
    rw [e1, hT _ _ ih m hm, map_smul, Pi.smul_apply, h n m hm]
    simp only [Pi.smul_apply, smul_eq_mul]; ring

variable (q)

theorem br_nat (n : ℕ) : br q n = br q 1 * qInt q n := by
  induction n with
  | zero => simp [br]
  | succ n ih =>
    have e1 : v q ((n : ℤ) + 1) = v q n * 𝐪 := by rw [← v_one, v_mul]
    have e2 : v q (-((n : ℤ) + 1)) = v q (-n) * 𝐩 := by rw [← v_neg_one, v_mul]; congr 1; ring
    have e3 : v q (-(n : ℤ)) = 𝐩 ^ n := by simp [v, zpow_neg]
    have h := qInt_succ' q n
    rw [br] at ih ⊢
    push_cast
    rw [e1, e2, h, br, v_one, v_neg_one, ← e3]
    rw [br, v_one, v_neg_one] at ih
    linear_combination 𝐪 * ih

theorem br_three_nat (n : ℕ) : br q (3 * n) = br q 3 * qInt (q ^ 3) n := by
  have h := br_nat (q ^ 3) n
  have e : ∀ m : ℤ, v (q ^ 3) m = v q (3 * m) := fun m => by simp only [v]; rw [zpow_mul]; rfl
  simp only [br, e] at h ⊢
  simpa only [mul_neg, mul_one] using h

section Delta

variable (a b c d e g : ℕ)

theorem T1_dl (n : ℕ) : Ag (T1 q (dl (n, b, c, d, e, g))) ((br q 3 * qInt (q ^ 3) (n + 1)) • dl (↑(n + 1), b, c, d, e, g)) := by
  rintro ⟨a', b', c', d', e', g'⟩ ⟨ha, hb, hc, hd, he, hg⟩
  rw [T1_apply, ← br_three_nat]
  simp only [dl, Pi.smul_apply, smul_eq_mul, Prod.mk.injEq]
  split_ifs with h1 h2 h2
  · rw [h2.1]
  · push_cast at h2; omega
  · push_cast at h2; omega
  · simp

theorem W_dl (n : ℕ) : Ag (W q (dl (0, n, c, d, e, g))) ((br q 1 * qInt q (n + 1)) • dl (0, ↑(n + 1), c, d, e, g)) := by
  rintro ⟨a', b', c', d', e', g'⟩ ⟨ha, hb, hc, hd, he, hg⟩
  rw [W_apply, ← br_nat]
  simp only [dl, Pi.smul_apply, smul_eq_mul, Prod.mk.injEq]
  split_ifs with h1 h2 h2
  · rw [h2.1, h2.2.1]; simp [v_zero]
  · push_cast at h2; omega
  · push_cast at h2; omega
  · simp

theorem Y_dl (n : ℕ) : Ag (Y q (dl (0, 0, n, d, e, g))) ((br q 3 * qInt (q ^ 3) (n + 1)) • dl (0, 0, ↑(n + 1), d, e, g)) := by
  rintro ⟨a', b', c', d', e', g'⟩ ⟨ha, hb, hc, hd, he, hg⟩
  simp only at ha hb hc hd he hg
  have k1 : ¬ a' + 1 = 0 := by omega
  rw [Y_apply, ← br_three_nat]
  simp only [dl, Pi.smul_apply, smul_eq_mul, Prod.mk.injEq, k1, false_and, if_false, mul_zero, add_zero]
  split_ifs with h1 h2 h2
  · rw [h2.1, h2.2.1, h2.2.2.1]; simp [v_zero]
  · push_cast at h2; omega
  · push_cast at h2; omega
  · simp

theorem V_dl (n : ℕ) : Ag (V q (dl (0, 0, 0, n, e, g))) ((br q 1 * qInt q (n + 1)) • dl (0, 0, 0, ↑(n + 1), e, g)) := by
  rintro ⟨a', b', c', d', e', g'⟩ ⟨ha, hb, hc, hd, he, hg⟩
  simp only at ha hb hc hd he hg
  have k1 : ¬ a' + 1 = 0 := by omega
  have k2 : ¬ b' + 1 = 0 := by omega
  rw [V_apply, ← br_nat]
  simp only [dl, Pi.smul_apply, smul_eq_mul, Prod.mk.injEq, k1, k2, false_and, and_false, if_false, mul_zero, add_zero]
  split_ifs with h1 h2 h2
  · rw [h2.2.1, h2.2.2.1, h2.2.2.2.1]; simp [v_zero]
  · push_cast at h2; omega
  · push_cast at h2; omega
  · simp

theorem U_dl (n : ℕ) : Ag (U q (dl (0, 0, 0, 0, n, g))) ((br q 3 * qInt (q ^ 3) (n + 1)) • dl (0, 0, 0, 0, ↑(n + 1), g)) := by
  rintro ⟨a', b', c', d', e', g'⟩ ⟨ha, hb, hc, hd, he, hg⟩
  simp only at ha hb hc hd he hg
  have k1 : ¬ a' + 1 = 0 := by omega
  have k2 : ¬ a' + 2 = 0 := by omega
  have k3 : ¬ b' + 1 = 0 := by omega
  have k4 : ¬ b' + 2 = 0 := by omega
  have k5 : ¬ b' + 3 = 0 := by omega
  have k6 : ¬ c' + 1 = 0 := by omega
  rw [U_apply, ← br_three_nat]
  simp only [dl, Pi.smul_apply, smul_eq_mul, Prod.mk.injEq, k1, k2, k3, k4, k5, k6, false_and, and_false, if_false,
    mul_zero, add_zero]
  split_ifs with h1 h2 h2
  · rw [h2.1, h2.2.2.1, h2.2.2.2.1, h2.2.2.2.2.1]; simp [v_zero]
  · push_cast at h2; omega
  · push_cast at h2; omega
  · simp

theorem T2_dl (n : ℕ) : Ag (T2 q (dl (0, 0, 0, 0, 0, n))) ((br q 1 * qInt q (n + 1)) • dl (0, 0, 0, 0, 0, ↑(n + 1))) := by
  rintro ⟨a', b', c', d', e', g'⟩ ⟨ha, hb, hc, hd, he, hg⟩
  simp only at ha hb hc hd he hg
  have k1 : ¬ a' + 1 = 0 := by omega
  have k3 : ¬ b' + 1 = 0 := by omega
  have k4 : ¬ b' + 2 = 0 := by omega
  have k6 : ¬ c' + 1 = 0 := by omega
  have k7 : ¬ d' + 1 = 0 := by omega
  rw [T2_apply, ← br_nat]
  simp only [dl, Pi.smul_apply, smul_eq_mul, Prod.mk.injEq, k1, k3, k4, k6, k7, false_and, and_false, if_false,
    mul_zero, zero_add]
  split_ifs with h1 h2 h2
  · rw [h2.1, h2.2.1, h2.2.2.2.1, h2.2.2.2.2.1, h2.2.2.2.2.2]; simp [v_zero]
  · push_cast at h2; omega
  · push_cast at h2; omega
  · simp

end Delta

/-! ### The root vectors -/

/-- `F₁₂ = F₂F₁ − q³F₁F₂`. -/
noncomputable def x12 : Uq q := x2 q * x1 q - 𝐪 ^ 3 • (x1 q * x2 q)
/-- `F₁₂₂ = F₂^{(2)}F₁ − q²F₂F₁F₂ + q⁴F₁F₂^{(2)}`. -/
noncomputable def x122 : Uq q :=
  dp q (x2 q) 2 * x1 q - 𝐪 ^ 2 • (x2 q * x1 q * x2 q) + 𝐪 ^ 4 • (x1 q * dp q (x2 q) 2)
/-- `F₁₂₂₂ = F₂^{(3)}F₁ − qF₂^{(2)}F₁F₂ + q²F₂F₁F₂^{(2)} − q³F₁F₂^{(3)}`. -/
noncomputable def x1222 : Uq q :=
  dp q (x2 q) 3 * x1 q - 𝐪 • (dp q (x2 q) 2 * x1 q * x2 q) + 𝐪 ^ 2 • (x2 q * x1 q * dp q (x2 q) 2)
    - 𝐪 ^ 3 • (x1 q * dp q (x2 q) 3)
/-- `F₁₁₂₂₂ = (F₁₂₂F₁₂ − q⁻¹F₁₂F₁₂₂)/[3]`. -/
noncomputable def x11222 : Uq q := Ring.inverse (qInt q 3) • (x122 q * x12 q - 𝐩 • (x12 q * x122 q))

/-- `F₂₁ = F₁F₂ − q³F₂F₁`. -/
noncomputable def x12' : Uq q := x1 q * x2 q - 𝐪 ^ 3 • (x2 q * x1 q)
/-- `F₂₂₁ = F₁F₂^{(2)} − q²F₂F₁F₂ + q⁴F₂^{(2)}F₁`. -/
noncomputable def x122' : Uq q :=
  x1 q * dp q (x2 q) 2 - 𝐪 ^ 2 • (x2 q * x1 q * x2 q) + 𝐪 ^ 4 • (dp q (x2 q) 2 * x1 q)
/-- `F₂₂₂₁ = F₁F₂^{(3)} − qF₂F₁F₂^{(2)} + q²F₂^{(2)}F₁F₂ − q³F₂^{(3)}F₁`. -/
noncomputable def x1222' : Uq q :=
  x1 q * dp q (x2 q) 3 - 𝐪 • (x2 q * x1 q * dp q (x2 q) 2) + 𝐪 ^ 2 • (dp q (x2 q) 2 * x1 q * x2 q)
    - 𝐪 ^ 3 • (dp q (x2 q) 3 * x1 q)
/-- `F₂₂₂₁₁ = (F₂₁F₂₂₁ − q⁻¹F₂₂₁F₂₁)/[3]`. -/
noncomputable def x11222' : Uq q := Ring.inverse (qInt q 3) • (x12' q * x122' q - 𝐩 • (x122' q * x12' q))

theorem sig_x12 : sig cartan q (x12 q) = x12' q := by simp [x12, x12', sig_mul]
theorem sig_x122 : sig cartan q (x122 q) = x122' q := by simp [x122, x122', sig_mul, sig_dp, mul_assoc]
theorem sig_x1222 : sig cartan q (x1222 q) = x1222' q := by simp [x1222, x1222', sig_mul, sig_dp, mul_assoc]
theorem sig_x11222 : sig cartan q (x11222 q) = x11222' q := by
  simp [x11222, x11222', sig_mul, sig_x12, sig_x122]

/-- Labels `(c₁, c₁₂, c₁₁₂₂₂, c₁₂₂, c₁₂₂₂, c₂)`. -/
abbrev Dat : Type := ℕ × ℕ × ℕ × ℕ × ℕ × ℕ

/-- `F₁^{(c₁)} F₁₂^{(c₁₂)} F₁₁₂₂₂^{(c₁₁₂₂₂)} F₁₂₂^{(c₁₂₂)} F₁₂₂₂^{(c₁₂₂₂)} F₂^{(c₂)}`, the PBW monomial of the word
`(1,2,1,2,1,2)`; the divided powers of the long root vectors are taken at `q³`. -/
noncomputable def B (c : Dat) : Uq q :=
  dp (q ^ 3) (x1 q) c.1 * (dp q (x12 q) c.2.1 * (dp (q ^ 3) (x11222 q) c.2.2.1 * (dp q (x122 q) c.2.2.2.1 *
    (dp (q ^ 3) (x1222 q) c.2.2.2.2.1 * dp q (x2 q) c.2.2.2.2.2))))

/-- `F₂^{(c₂)} F₂₂₂₁^{(c₁₂₂₂)} F₂₂₁^{(c₁₂₂)} F₂₂₂₁₁^{(c₁₁₂₂₂)} F₂₁^{(c₁₂)} F₁^{(c₁)}`, the PBW monomial of the word
`(2,1,2,1,2,1)`. -/
noncomputable def B' (c : Dat) : Uq q :=
  dp q (x2 q) c.2.2.2.2.2 * (dp (q ^ 3) (x1222' q) c.2.2.2.2.1 * (dp q (x122' q) c.2.2.2.1 *
    (dp (q ^ 3) (x11222' q) c.2.2.1 * (dp q (x12' q) c.2.1 * dp (q ^ 3) (x1 q) c.1))))

theorem sig_B (c : Dat) : sig cartan q (B q c) = B' q c := by
  simp [B, B', sig_mul, sig_dp, sig_x12, sig_x122, sig_x1222, sig_x11222, mul_assoc]

/-- The weight `(c₁ + c₁₂ + 2c₁₁₂₂₂ + c₁₂₂ + c₁₂₂₂) α₁ + (c₁₂ + 3c₁₁₂₂₂ + 2c₁₂₂ + 3c₁₂₂₂ + c₂) α₂`. -/
def wt (c : Dat) : ℕ × ℕ := (c.1 + c.2.1 + 2 * c.2.2.1 + c.2.2.2.1 + c.2.2.2.2.1,
  c.2.1 + 3 * c.2.2.1 + 2 * c.2.2.2.1 + 3 * c.2.2.2.2.1 + c.2.2.2.2.2)

/-- The scale of the action: `(q³ − q⁻³)^m (q − q⁻¹)^n` in weight `mα₁ + nα₂`. -/
def scale (c : Dat) : K := br q 3 ^ (wt c).1 * br q 1 ^ (wt c).2

/-- A label as an argument in `ℤ⁶`. -/
def toZ (c : Dat) : Z := (c.1, c.2.1, c.2.2.1, c.2.2.2.1, c.2.2.2.2.1, c.2.2.2.2.2)

/-- The coordinates of an element. -/
noncomputable def co : Uq q →ₗ[K] (Dat → K) where
  toFun x c := Ring.inverse (scale q c) * ρ q x (dl 0) (toZ c)
  map_add' x y := by funext c; simp [mul_add]
  map_smul' r x := by funext c; simp only [map_smul, LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

variable {q} (hu : ∀ n, IsUnit (qInt q (n + 1)))

section Rel
include hu

theorem dp_two (x : Uq q) : qInt q 2 • dp q x 2 = x * x := by
  have h := qInt_smul_dp hu x 0
  simp only [zero_add, UqSl2Mod.qInt_one, one_smul, dp_zero, mul_one] at h
  rw [qInt_smul_dp hu, h]

theorem dp_three (x : Uq q) : qInt q 3 • dp q x 3 = x * dp q x 2 := qInt_smul_dp hu x 2

omit hu in
theorem dp_comm (x : Uq q) (n : ℕ) : dp q x n * x = x * dp q x n := by
  simpa using (dp_comm_of (q := q) (x := x) (y := x) (l := (1 : K)) (by simp) n).symm

theorem two_smul_x122 : qInt q 2 • x122 q = rt2 q (x1 q) (x2 q) := by
  have e : qInt q 2 • x122 q = (qInt q 2 • dp q (x2 q) 2) * x1 q
      - (𝐪 ^ 2 * qInt q 2) • (x2 q * x1 q * x2 q) + 𝐪 ^ 4 • (x1 q * (qInt q 2 • dp q (x2 q) 2)) := by
    simp only [x122, smul_mul_assoc, mul_smul_comm]; module
  rw [e, dp_two hu, rt2, rt1, qInt_two]
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_assoc]
  linear_combination (norm := module) (-𝐪) • (qp q • (x2 q * (x1 q * x2 q)))

theorem three_smul_x1222 : qInt q 3 • x1222 q = x2 q * x122 q - 𝐩 • (x122 q * x2 q) := by
  have e : qInt q 3 • x1222 q = (qInt q 3 • dp q (x2 q) 3) * x1 q
      - (𝐪 * qInt q 3) • (dp q (x2 q) 2 * x1 q * x2 q) + (𝐪 ^ 2 * qInt q 3) • (x2 q * x1 q * dp q (x2 q) 2)
      - 𝐪 ^ 3 • (x1 q * (qInt q 3 • dp q (x2 q) 3)) := by
    simp only [x1222, smul_mul_assoc, mul_smul_comm]; module
  have h2 := dp_two hu (x2 q)
  have a1 : x2 q * x1 q * (x2 q * x2 q) = qInt q 2 • (x2 q * x1 q * dp q (x2 q) 2) := by
    rw [← h2, mul_smul_comm]
  have a2 : x2 q * (x2 q * (x1 q * x2 q)) = qInt q 2 • (dp q (x2 q) 2 * (x1 q * x2 q)) := by
    rw [← mul_assoc, ← h2, smul_mul_assoc]
  have a3 := dp_comm (x2 q) 2
  rw [e, dp_three hu, x122, qInt_three]
  rw [qInt_two] at a1 a2
  simp only [sub_mul, mul_sub, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, mul_assoc, smul_sub, smul_add] at a1 a2 ⊢
  rw [a1, a2, a3]
  have hq := qp q
  linear_combination (norm := module) (𝐪 - 𝐩) • (hq • (dp q (x2 q) 2 * (x1 q * x2 q)))
    - 𝐪 ^ 2 • (hq • (x2 q * (x1 q * dp q (x2 q) 2))) + 𝐪 ^ 3 • (hq • (x1 q * (x2 q * dp q (x2 q) 2)))

theorem three_smul_x11222 : qInt q 3 • x11222 q = x122 q * x12 q - 𝐩 • (x12 q * x122 q) := by
  rw [x11222, smul_smul, Ring.mul_inverse_cancel _ (hu 2), one_smul]

theorem rt3_eq : rt3 q (x1 q) (x2 q) = (𝐪 * qInt q 2 * qInt q 3) • x1222 q := by
  rw [rt3, ← two_smul_x122 hu, mul_smul, three_smul_x1222 hu]
  simp only [mul_smul_comm, smul_mul_assoc, smul_sub]
  linear_combination (norm := module) qInt q 2 • (qp q • (x122 q * x2 q))

theorem rt4_eq : rt4 q (x1 q) (x2 q) = (𝐪 * qInt q 2 * qInt q 3) • x11222 q := by
  rw [rt4, ← two_smul_x122 hu, mul_smul, three_smul_x11222 hu]
  change 𝐪 • (qInt q 2 • x122 q * x12 q) - x12 q * qInt q 2 • x122 q = _
  simp only [mul_smul_comm, smul_mul_assoc, smul_sub]
  linear_combination (norm := module) qInt q 2 • (qp q • (x12 q * x122 q))

end Rel

/-! ### The action of the root vectors -/

theorem two_eq : two q = qInt q 2 := by rw [two, v_one, v_neg_one, qInt_two]

theorem br_three : br q 3 = qInt q 3 * br q 1 := by
  have := br_nat q 3
  rw [mul_comm]; exact_mod_cast this

theorem ρ_x12 : ρ q (x12 q) = br q 3 • W q := map_rt1 q

section Units
include hu

theorem ρ_x122 : ρ q (x122 q) = (br q 3 * br q 1) • V q := by
  apply (hu 1).smul_left_cancel.1
  rw [← map_smul, two_smul_x122 hu, map_rt2, two_eq, smul_smul]; congr 1; ring

theorem ρ_x1222 : ρ q (x1222 q) = (Ring.inverse (qInt q 3) * (br q 3 * br q 1 ^ 2)) • U q := by
  apply ((q.isUnit.mul (hu 1)).mul (hu 2)).smul_left_cancel.1
  have h := Ring.mul_inverse_cancel _ (hu 2)
  rw [← map_smul]
  refine (congrArg (ρ q) (rt3_eq hu)).symm.trans ?_
  rw [map_rt3, two_eq, smul_smul]; congr 1
  linear_combination (-(𝐪 * qInt q 2 * (br q 3 * br q 1 ^ 2))) * h

theorem ρ_x11222 : ρ q (x11222 q) = (Ring.inverse (qInt q 3) * (br q 3 ^ 2 * br q 1 ^ 2)) • Y q := by
  apply ((q.isUnit.mul (hu 1)).mul (hu 2)).smul_left_cancel.1
  have h := Ring.mul_inverse_cancel _ (hu 2)
  rw [← map_smul]
  refine (congrArg (ρ q) (rt4_eq hu)).symm.trans ?_
  rw [map_rt4, two_eq, smul_smul]; congr 1
  linear_combination (-(𝐪 * qInt q 2 * (br q 3 ^ 2 * br q 1 ^ 2))) * h

theorem pow_eq_dp {A : Type*} [Ring A] [Algebra K A] {y z : A} {r : K} (h : z = r • y) (n : ℕ) :
    ∃ s : K, z ^ n = s • dp q y n :=
  ⟨r ^ n * qFac q n, by
    rw [h, dp, smul_smul, mul_assoc, Ring.mul_inverse_cancel _ (isUnit_qFac hu n), mul_one, smul_pow]⟩

variable (hn : IsUnit (br q 1))
include hn

theorem unit_br3 : IsUnit (br q 3) := by rw [br_three]; exact (hu 2).mul hn

/-- `[n]_{q³}` is a unit. -/
theorem hu3 (n : ℕ) : IsUnit (qInt (q ^ 3) (n + 1)) := by
  have h := br_three_nat q (n + 1)
  have h2 := br_nat q (3 * (n + 1))
  have h3 : IsUnit (br q (3 * ((n + 1 : ℕ) : ℤ))) := by
    have : (3 * ((n + 1 : ℕ) : ℤ)) = ((3 * (n + 1) : ℕ) : ℤ) := by push_cast; ring
    rw [this, h2]
    exact hn.mul (hu (3 * n + 2))
  rw [h] at h3
  exact isUnit_of_mul_isUnit_right h3

theorem unit_scale (c : Dat) : IsUnit (scale q c) :=
  ((unit_br3 hu hn).pow _).mul (hn.pow _)

theorem ρ_B (c : Dat) : Ag (ρ q (B q c) (dl 0)) (scale q c • dl (toZ c)) := by
  obtain ⟨a, b, c, d, e, g⟩ := c
  have h3 := hu3 hu hn
  have hi := Ring.inverse_mul_cancel _ (hu 2)
  have s6 := tower hu (loc_T2 q) (r := br q 1) (T2_dl q) (f := dl 0) (κ := 1) (by simp only [one_smul]; exact fun m _ => rfl) g
  have s5 := tower h3 ((loc_U q).smul (Ring.inverse (qInt q 3) * (br q 3 * br q 1 ^ 2)))
    (r := br q 3 * br q 1 ^ 3) (δ := fun n => dl (0, 0, 0, 0, n, g)) (fun n m hm => by
      rw [LinearMap.smul_apply, Pi.smul_apply, U_dl q g n m hm]
      simp only [Pi.smul_apply, smul_eq_mul]
      rw [br_three (q := q)]
      linear_combination (qInt q 3 * br q 1 ^ 4 * qInt (q ^ 3) (n + 1) * dl (0, 0, 0, 0, ↑(n + 1), g) m) * hi) s6 e
  have s4 := tower hu ((loc_V q).smul (br q 3 * br q 1)) (r := br q 3 * br q 1 ^ 2)
    (δ := fun n => dl (0, 0, 0, n, e, g)) (fun n m hm => by
      rw [LinearMap.smul_apply, Pi.smul_apply, V_dl q e g n m hm]
      simp only [Pi.smul_apply, smul_eq_mul]; ring) s5 d
  have s3 := tower h3 ((loc_Y q).smul (Ring.inverse (qInt q 3) * (br q 3 ^ 2 * br q 1 ^ 2)))
    (r := br q 3 ^ 2 * br q 1 ^ 3) (δ := fun n => dl (0, 0, n, d, e, g)) (fun n m hm => by
      rw [LinearMap.smul_apply, Pi.smul_apply, Y_dl q d e g n m hm]
      simp only [Pi.smul_apply, smul_eq_mul]
      linear_combination (br q 3 ^ 2 * br q 1 ^ 2 * qInt (q ^ 3) (n + 1) * dl (0, 0, ↑(n + 1), d, e, g) m) *
        (br q 1 * hi + Ring.inverse (qInt q 3) * br_three (q := q))) s4 c
  have s2 := tower hu ((loc_W q).smul (br q 3)) (r := br q 3 * br q 1)
    (δ := fun n => dl (0, n, c, d, e, g)) (fun n m hm => by
      rw [LinearMap.smul_apply, Pi.smul_apply, W_dl q c d e g n m hm]
      simp only [Pi.smul_apply, smul_eq_mul]; ring) s3 b
  have s1 := tower h3 (loc_T1 q) (r := br q 3)
    (δ := fun n => dl (n, b, c, d, e, g)) (T1_dl q b c d e g) s2 a
  intro m hm
  have := s1 m hm
  simp only [B, map_mul, dp_map, ρ_x1, ρ_x2, ρ_x12, ρ_x122 hu, ρ_x1222 hu, ρ_x11222 hu, Module.End.mul_apply]
  rw [this]
  simp only [Pi.smul_apply, smul_eq_mul, scale, wt, toZ]
  ring

theorem co_B (c : Dat) : co q (B q c) = Pi.single c 1 := by
  funext c'
  change Ring.inverse (scale q c') * ρ q (B q c) (dl 0) (toZ c') = _
  rw [ρ_B hu hn c (toZ c') (by simp [Nn, toZ]), Pi.single_apply, Pi.smul_apply, smul_eq_mul, dl]
  have : toZ c' = toZ c ↔ c' = c := by
    obtain ⟨a, b, c, d, e, g⟩ := c; obtain ⟨a', b', c', d', e', g'⟩ := c'
    simp [toZ]
  by_cases h : c' = c
  · rw [if_pos (this.2 h), if_pos h, h, mul_one, Ring.inverse_mul_cancel _ (unit_scale hu hn c)]
  · rw [if_neg (fun h' => h (this.1 h')), if_neg h]; ring

/-! ### Spanning -/

theorem ordered_le :
    ordered (K := K) (x1 q) (x2 q) (rt1 q (x1 q) (x2 q)) (rt2 q (x1 q) (x2 q)) (rt3 q (x1 q) (x2 q)) (rt4 q (x1 q) (x2 q))
      ≤ Submodule.span K (Set.range (B q)) := by
  have h3 := hu3 hu hn
  have o : ∀ x : Uq q, x = (1 : K) • x := fun x => (one_smul _ _).symm
  have s0 : Submodule.span K {(1 : Uq q)} ≤ Submodule.span K (Set.range fun _ : Unit => (1 : Uq q)) := by simp
  have s6 := pw_le_span s0 (pow_eq_dp hu (o (x2 q)))
  have s5 := pw_le_span s6 (pow_eq_dp h3 (rt3_eq hu))
  have s4 := pw_le_span s5 (pow_eq_dp hu (two_smul_x122 hu).symm)
  have s3 := pw_le_span s4 (pow_eq_dp h3 (rt4_eq hu))
  have s2 := pw_le_span s3 (pow_eq_dp hu (o (x12 q)))
  have s1 := pw_le_span s2 (pow_eq_dp h3 (o (x1 q)))
  refine s1.trans (Submodule.span_mono ?_)
  rintro _ ⟨⟨a, b, c, d, e, g, _⟩, rfl⟩
  exact ⟨(a, b, c, d, e, g), by simp [B]⟩

/-- **The PBW basis of `U_q^-(G₂)`** for the word `(1,2,1,2,1,2)`, with its coordinates. -/
theorem coords : Coords (B q) (co q) where
  co_B := co_B hu hn
  spans := by
    refine top_le_iff.1 (le_trans (top_le_iff.2 ?_) (ordered_le hu hn))
    have R := rels q (serre01 q) (serre10 q)
    have h2 : IsUnit (𝐪 ^ 2 + 1) := by
      have : 𝐪 ^ 2 + 1 = 𝐪 * qInt q 2 := by rw [qInt_two]; linear_combination -qp q
      rw [this]; exact q.isUnit.mul (hu 1)
    have hk : ∀ k : ℕ, IsUnit (𝐪 ^ (k + 1) - 𝐩 ^ (k + 1)) := fun k => by
      have h := br_nat q (k + 1)
      have : br q ((k + 1 : ℕ) : ℤ) = 𝐪 ^ (k + 1) - 𝐩 ^ (k + 1) := by
        simp only [br, v, zpow_neg, zpow_natCast]; rw [← inv_pow]; simp
      rw [← this, h]; exact hn.mul (hu k)
    have pw1 : ∀ k : ℕ, 𝐪 ^ k * 𝐩 ^ k = 1 := fun k => by rw [← mul_pow, qp, one_pow]
    have h4 : IsUnit (𝐪 ^ 4 + 1) := by
      have : (𝐪 ^ 4 + 1) * (𝐪 ^ 4 - 1) = 𝐪 ^ 4 * (𝐪 ^ 4 - 𝐩 ^ 4) := by linear_combination pw1 4
      exact isUnit_of_mul_isUnit_left (this ▸ (q.isUnit.pow 4).mul (hk 3))
    have h6 : IsUnit (𝐪 ^ 6 + 1) := by
      have : (𝐪 ^ 6 + 1) * (𝐪 ^ 6 - 1) = 𝐪 ^ 6 * (𝐪 ^ 6 - 𝐩 ^ 6) := by linear_combination pw1 6
      exact isUnit_of_mul_isUnit_left (this ▸ (q.isUnit.pow 6).mul (hk 5))
    refine top_of_stable cartan q _ ?_ fun i x hx => ?_
    · exact le_pw _ (le_pw _ (le_pw _ (le_pw _ (le_pw _ (le_pw _ (Submodule.mem_span_singleton_self 1))))))
    · have := R.ordered_stable h2 h4 h6 hx
      fin_cases i
      · exact this.1
      · exact this.2

/-- The PBW basis of the word `(2,1,2,1,2,1)`. -/
theorem coords' : Coords (B' q) (co q ∘ₗ sig cartan q) :=
  Coords.sig cartan q (coords hu hn) (sig_B q)

end Units

end QuantumWeight.PBWCrystal.G2
