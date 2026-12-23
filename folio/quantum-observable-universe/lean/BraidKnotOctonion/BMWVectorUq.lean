import BraidKnotOctonion.BMWVectorWeights
import BraidKnotOctonion.BMWClassicalGenerators

/-!
# `so(N)` and `sp(N)`: the operators `e`, `f`, `K` satisfy the relations of `U_q(𝔤)`

The simple roots of `so(N)` and `sp(N)` are `ε_a - ε_b` for the simple pairs `(a, b)` (`SoSimple`,
`SpSimple`), and the Cartan matrix is that of their inner products (`soDatum`, `spDatum`; types
`B`, `D` and `C`). With `q = s²`, `q_i = s^{(α_i, α_i)}`, the operators

`e_ab = c X_ba`, `f_ab = X_ab`, `K_ab`, with `c = s + s⁻¹` if `ε_a - ε_b = ε_a` is short
(`b = b'`) and `c = 1` otherwise,

satisfy the defining relations `IsUq` of `U_q(𝔤)` on `K^N` (`so_isUq`, `sp_isUq`).

## Proof

For two different simple roots `α`, `γ` the inner product is `0`, or `|γ|² + m |α|² > 4` with
`m = 1 - 2 (α, γ) / |α|²`; then all products in question have a weight that does not occur
(`BMWVectorWeights`). In the case `0` the products of the operators are `0`, except for the two
roots `ε_a ± ε_b` at the end of the diagram of type `D`.

## Base ring (§7c)

Any commutative ring and any unit `s`.
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BMWTensor

open PairExtension RMatrixBraid Equiv QOU.QuantumSerre

universe u

variable {K : Type u} [CommRing K] {N : ℕ}

/-! ### The roots -/

lemma wtForm_symm (a b c d : Fin N) : wtForm a b c d = wtForm c d a b := by
  simp only [wtForm, wt]
  rw [wt₁_symm a c, wt₁_symm a d, wt₁_symm b c, wt₁_symm b d]; ring

/-- `m = 1 - 2 (α, γ) / |α|²`. -/
def serreNum (a b c d : Fin N) : ℕ := (1 - 2 * wtForm a b c d / wtForm a b a b).toNat

/-- Two different simple pairs: orthogonal, or at an angle that makes `m α + γ` long. -/
def Angle (a b c d : Fin N) : Prop :=
  (wtForm a b c d = 0 ∧ ((a ≠ c ∧ a ≠ d ∧ a ≠ c.rev ∧ a ≠ d.rev ∧ b ≠ c ∧ b ≠ d ∧ b ≠ c.rev ∧
      b ≠ d.rev) ∨ (c = a ∧ d = b.rev ∧ a ≠ a.rev ∧ b ≠ b.rev ∧ a ≠ b ∧ b ≠ a.rev))) ∨
    (wtForm a b c d < 0 ∧ 2 * wtForm a b c d = wtForm a b a b * (1 - serreNum a b c d) ∧
      4 < wtForm c d c d + serreNum a b c d * wtForm a b a b)

lemma wt₁_spec (a c : Fin N) : (a : ℕ) < N ∧ (a.rev : ℕ) = N - (a + 1) ∧
    (((a : ℕ) = c ∧ (a : ℕ) + c + 1 ≠ N ∧ wt₁ a c = 1) ∨
      ((a : ℕ) ≠ c ∧ (a : ℕ) + c + 1 = N ∧ wt₁ a c = -1) ∨
      ((a : ℕ) = c ∧ (a : ℕ) + c + 1 = N ∧ wt₁ a c = 0) ∨
      ((a : ℕ) ≠ c ∧ (a : ℕ) + c + 1 ≠ N ∧ wt₁ a c = 0)) := by
  have ha := a.isLt
  have hc := c.isLt
  have hr := Fin.val_rev a
  refine ⟨ha, hr, ?_⟩
  rw [wt₁]
  simp only [Fin.ext_iff, hr]
  split_ifs with h1 h2 h2
  · right; right; left; refine ⟨by omega, by omega, rfl⟩
  · left; refine ⟨by omega, by omega, rfl⟩
  · right; left; refine ⟨by omega, by omega, rfl⟩
  · right; right; right; refine ⟨by omega, by omega, rfl⟩

lemma so_norm {a b : Fin N} (h : SoSimple a b) :
    wtForm a b a b = if b = b.rev then 1 else 2 := by
  rw [SoSimple, Fin.le_def] at h
  have h1 := wt₁_spec a a
  have h2 := wt₁_spec a b
  have h3 := wt₁_spec b b
  rw [wtForm, wt, wt, wt₁_symm b a]
  split_ifs with hb <;> rw [Fin.ext_iff] at hb <;> omega

lemma sp_norm (hN : Even N) {a b : Fin N} (h : SpSimple a b) :
    wtForm a b a b = if b = a.rev then 4 else 2 := by
  obtain ⟨m, hm⟩ := hN
  rw [SpSimple, Fin.lt_def] at h
  have h1 := wt₁_spec a a
  have h2 := wt₁_spec a b
  have h3 := wt₁_spec b b
  rw [wtForm, wt, wt, wt₁_symm b a]
  split_ifs with hb <;> rw [Fin.ext_iff] at hb <;> omega

lemma serreNum_eq {a b c d : Fin N} {p r : ℤ} (h1 : wtForm a b c d = p)
    (h2 : wtForm a b a b = r) {m : ℕ} (h : (1 - 2 * p / r).toNat = m) : serreNum a b c d = m := by
  rw [serreNum, h1, h2, h]

/-- The angle from the values of the inner products. -/
lemma angle_of_values {a b c d : Fin N}
    (h : (wtForm a b a b = 2 ∧ wtForm a b c d = -1 ∧ (wtForm c d c d = 2 ∨ wtForm c d c d = 1)) ∨
      (wtForm a b a b = 1 ∧ wtForm a b c d = -1 ∧ wtForm c d c d = 2) ∨
      (wtForm a b a b = 2 ∧ wtForm a b c d = -2 ∧ wtForm c d c d = 4) ∨
      (wtForm a b a b = 4 ∧ wtForm a b c d = -2 ∧ wtForm c d c d = 2)) : Angle a b c d := by
  refine Or.inr ?_
  rcases h with ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩
  · rw [serreNum_eq h2 h1 (m := 2) rfl, h1, h2]
    rcases h3 with h3 | h3 <;> rw [h3] <;> norm_num
  · rw [serreNum_eq h2 h1 (m := 3) rfl, h1, h2, h3]; norm_num
  · rw [serreNum_eq h2 h1 (m := 3) rfl, h1, h2, h3]; norm_num
  · rw [serreNum_eq h2 h1 (m := 2) rfl, h1, h2, h3]; norm_num

set_option maxHeartbeats 1000000 in
/-- The first alternative of `Angle`, or a negative inner product. -/
private lemma so_angle_aux {a b c d : Fin N} (h : SoSimple a b) (h' : SoSimple c d)
    (hne : ¬(a = c ∧ b = d)) :
    (wtForm a b c d = 0 ∧ ((a ≠ c ∧ a ≠ d ∧ a ≠ c.rev ∧ a ≠ d.rev ∧ b ≠ c ∧ b ≠ d ∧ b ≠ c.rev ∧
      b ≠ d.rev) ∨ (c = a ∧ d = b.rev ∧ a ≠ a.rev ∧ b ≠ b.rev ∧ a ≠ b ∧ b ≠ a.rev))) ∨
    (wtForm a b c d = -1 ∧ ¬(b = b.rev ∧ d = d.rev)) := by
  rw [SoSimple, Fin.le_def] at h h'
  obtain ⟨-, ha, h1⟩ := wt₁_spec a c
  obtain ⟨-, -, h2⟩ := wt₁_spec a d
  obtain ⟨-, hb, h3⟩ := wt₁_spec b c
  obtain ⟨-, -, h4⟩ := wt₁_spec b d
  have h5 := Fin.val_rev c
  have h6 := Fin.val_rev d
  have h7 := c.isLt
  have h8 := d.isLt
  simp only [Fin.ext_iff, wtForm, wt, ne_eq] at *
  rcases h1 with h1 | h1 | h1 | h1 <;> rcases h2 with h2 | h2 | h2 | h2 <;>
    first
    | (exfalso; clear h3 h4; omega)
    | (rcases h3 with h3 | h3 | h3 | h3 <;>
        first
        | (exfalso; clear h4; omega)
        | (rcases h4 with h4 | h4 | h4 | h4 <;>
            first
            | (exfalso; omega)
            | (right; omega)
            | (left; refine ⟨by omega, Or.inl ?_⟩; omega)
            | (left; refine ⟨by omega, Or.inr ?_⟩; omega)))

theorem so_angle {a b c d : Fin N} (h : SoSimple a b) (h' : SoSimple c d)
    (hne : ¬(a = c ∧ b = d)) : Angle a b c d := by
  rcases so_angle_aux h h' hne with h1 | ⟨h1, h2⟩
  · exact Or.inl h1
  · refine angle_of_values ?_
    rw [h1, so_norm h, so_norm h']
    by_cases hb : b = b.rev <;> by_cases hd : d = d.rev
    · exact absurd ⟨hb, hd⟩ h2
    · rw [if_pos hb, if_neg hd]; norm_num
    · rw [if_neg hb, if_pos hd]; norm_num
    · rw [if_neg hb, if_neg hd]; norm_num

private lemma sp_angle_aux (hN : Even N) {a b c d : Fin N} (h : SpSimple a b)
    (h' : SpSimple c d) (hne : ¬(a = c ∧ b = d)) :
    (wtForm a b c d = 0 ∧ a ≠ c ∧ a ≠ d ∧ a ≠ c.rev ∧ a ≠ d.rev ∧ b ≠ c ∧ b ≠ d ∧ b ≠ c.rev ∧
      b ≠ d.rev) ∨ (wtForm a b c d = -1 ∧ b ≠ a.rev ∧ d ≠ c.rev) ∨
    (wtForm a b c d = -2 ∧ (b = a.rev ∧ d ≠ c.rev ∨ b ≠ a.rev ∧ d = c.rev)) := by
  obtain ⟨m, hm⟩ := hN
  rw [SpSimple, Fin.lt_def] at h h'
  obtain ⟨-, ha, h1⟩ := wt₁_spec a c
  obtain ⟨-, -, h2⟩ := wt₁_spec a d
  obtain ⟨-, hb, h3⟩ := wt₁_spec b c
  obtain ⟨-, -, h4⟩ := wt₁_spec b d
  have h5 := Fin.val_rev c
  have h6 := Fin.val_rev d
  have h7 := c.isLt
  have h8 := d.isLt
  simp only [Fin.ext_iff, wtForm, wt, ne_eq] at *
  rcases h1 with h1 | h1 | h1 | h1 <;> rcases h2 with h2 | h2 | h2 | h2 <;>
    first
    | (exfalso; clear h3 h4; omega)
    | (rcases h3 with h3 | h3 | h3 | h3 <;>
        first
        | (exfalso; clear h4; omega)
        | (rcases h4 with h4 | h4 | h4 | h4 <;>
            first
            | (exfalso; omega)
            | (left; omega)
            | (right; left; omega)
            | (right; right; omega)))

theorem sp_angle (hN : Even N) {a b c d : Fin N} (h : SpSimple a b) (h' : SpSimple c d)
    (hne : ¬(a = c ∧ b = d)) : Angle a b c d := by
  rcases sp_angle_aux hN h h' hne with h1 | ⟨h1, h2, h3⟩ | ⟨h1, ⟨h2, h3⟩ | ⟨h2, h3⟩⟩
  · exact Or.inl ⟨h1.1, Or.inl h1.2⟩
  all_goals
    refine angle_of_values ?_
    rw [h1, sp_norm hN h, sp_norm hN h']
  · rw [if_neg h2, if_neg h3]; norm_num
  · rw [if_pos h2, if_neg h3]; norm_num
  · rw [if_neg h2, if_pos h3]; norm_num

/-! ### The relations on `K^N` -/

/-- `m = 1 - a_ij` for simple pairs. -/
lemma Angle.cartan {a b c d : Fin N} (h : Angle a b c d) :
    2 * wtForm a b c d = wtForm a b a b * (1 - serreNum a b c d) := by
  rcases h with ⟨h, -⟩ | ⟨-, h, -⟩
  · rw [serreNum, h]; norm_num
  · exact h

/-- The q-Serre relation, for `f`. -/
lemma Angle.serre {a b c d : Fin N} (h : Angle a b c d) (u : Kˣ) (x y : K) :
    qSerre u (serreNum a b c d) (x • root K a b) (y • root K c d) = 0 := by
  rcases h with ⟨h0, h⟩ | ⟨-, h1, h2⟩
  · have h1 : serreNum a b c d = 1 := by rw [serreNum, h0]; norm_num
    have h2 : root K a b * root K c d = root K c d * root K a b := by
      rcases h with ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩ | ⟨rfl, rfl, h1, h2, h3, h4⟩
      · rw [root_mul_eq_zero h2 h3 (fun h => h8 (by rw [← h, Fin.rev_rev])) h5,
          root_mul_eq_zero h5.symm (fun h => h3 (by rw [h, Fin.rev_rev])) (Ne.symm h8) h2.symm]
      · exact (root_commute_rev h1 h2 h3 h4).1
    rw [h1, qSerre_one, smul_mul_smul_comm, smul_mul_smul_comm, h2, mul_comm x, sub_self]
  · exact qSerre_root_eq_zero u h1 h2 x y

/-- `ε_b - ε_a` is minus the root `ε_a - ε_b`. -/
lemma wtForm_swap (a b c d : Fin N) : wtForm b a d c = wtForm a b c d := by
  simp only [wtForm, wt]; ring

/-- The q-Serre relation, for `e`. -/
lemma Angle.serre' {a b c d : Fin N} (h : Angle a b c d) (u : Kˣ) (x y : K) :
    qSerre u (serreNum a b c d) (x • root K b a) (y • root K d c) = 0 := by
  have hm : serreNum a b c d = serreNum b a d c := by
    rw [serreNum, serreNum, wtForm_swap a b c d, wtForm_swap a b a b]
  rw [hm]
  rcases h with ⟨h0, h⟩ | ⟨-, h1, h2⟩
  · have h1 : serreNum b a d c = 1 := by rw [← hm, serreNum, h0]; norm_num
    have h2 : root K b a * root K d c = root K d c * root K b a := by
      rcases h with ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩ | ⟨rfl, rfl, h1, h2, h3, h4⟩
      · rw [root_mul_eq_zero h5 h8 (fun h => h3 (by rw [← h, Fin.rev_rev])) h2,
          root_mul_eq_zero h2.symm (fun h => h8 (by rw [h, Fin.rev_rev])) (Ne.symm h3) h5.symm]
      · exact (root_commute_rev h1 h2 h3 h4).2.1
    rw [h1, qSerre_one, smul_mul_smul_comm, smul_mul_smul_comm, h2, mul_comm x, sub_self]
  · rw [hm] at h1 h2
    refine qSerre_root_eq_zero u ?_ ?_ x y
    · rw [wtForm_swap a b c d, wtForm_swap a b a b]; exact h1
    · rw [wtForm_swap c d c d, wtForm_swap a b a b]; exact h2

/-- `e_i f_j = f_j e_i`. -/
lemma Angle.commute {a b c d : Fin N} (h : Angle a b c d) (x : K) :
    x • root K b a * root K c d = root K c d * x • root K b a := by
  rw [smul_mul_assoc, mul_smul_comm]
  congr 1
  rcases h with ⟨-, ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩ | ⟨rfl, rfl, h1, h2, h3, h4⟩⟩ | ⟨-, h1, h2⟩
  · rw [root_mul_eq_zero h6 h7 (fun h => h4 (by rw [← h, Fin.rev_rev])) h1,
      root_mul_eq_zero h1.symm (fun h => h7 (by rw [h, Fin.rev_rev])) (Ne.symm h4) h6.symm]
  · exact (root_commute_rev h1 h2 h3 h4).2.2
  · have hw : 4 < -1 * -1 * wtForm a b a b + 2 * (-1 * 1 * wtForm a b c d) +
        1 * 1 * wtForm c d c d := by linarith
    rw [((hasWt_root b a).mul (hasWt_root c d)).eq_zero (fun i => ?_) hw,
      ((hasWt_root c d).mul (hasWt_root b a)).eq_zero (fun i => ?_) hw]
    all_goals rw [Pi.add_apply]; ring

/-! ### The torus and the relation of `e_i` and `f_i` -/

lemma kOp_mul_inv (s : Kˣ) (a b : Fin N) : kOp s a b * kOp s⁻¹ a b = 1 :=
  end_ext fun k => by
    rw [kOp, kOp, diagOp_mul, diagOp_e, Pi.mul_apply, ← Units.val_mul, ← mul_zpow, mul_inv_cancel,
      one_zpow, Units.val_one, one_smul]; rfl

lemma kOp_inv_mul (s : Kˣ) (a b : Fin N) : kOp s⁻¹ a b * kOp s a b = 1 := by
  have := kOp_mul_inv s⁻¹ a b
  rwa [inv_inv] at this

/-- `K_ab X_cd = s^{-(α, γ)} X_cd K_ab`, `α = ε_a - ε_b`, `γ = ε_c - ε_d`. -/
lemma kOp_mul_root (s : Kˣ) (a b c d : Fin N) :
    kOp s a b * root K c d =
      ((s ^ (-wtForm a b c d) : Kˣ) : K) • (root K c d * kOp s a b) := by
  have hr (k : Fin N) : wt a b k.rev = -wt a b k := by rw [wt, wt, wt₁_rev, wt₁_rev]; ring
  have h (y x : Fin N) (hyx : wt a b y - wt a b x = -wtForm a b c d) :
      kOp s a b * unitOp y x =
        ((s ^ (-wtForm a b c d) : Kˣ) : K) • (unitOp y x * kOp s a b) := by
    refine end_ext fun k => ?_
    rw [LinearMap.smul_apply, Module.End.mul_apply, Module.End.mul_apply, kOp, diagOp_e, map_smul,
      unitOp_e]
    by_cases hk : k = x
    · rw [if_pos hk, diagOp_e, smul_smul, ← Units.val_mul, ← zpow_add, ← hyx, hk, sub_add_cancel]
    · rw [if_neg hk, map_zero, smul_zero, smul_zero]
  have h1 := h d c (by rw [wtForm]; ring)
  have h2 := h c.rev d.rev (by rw [hr, hr, wtForm]; ring)
  rw [root]
  split_ifs
  · exact h1
  · rw [mul_sub, h1, h2, sub_mul, smul_sub]

/-- The scalar of `e`: `[2]_s = s + s⁻¹` for a short root `ε_a`, and `1` otherwise. -/
def shortFactor (s : Kˣ) (b : Fin N) : K := if b = b.rev then (s : K) + (s⁻¹ : Kˣ) else 1

/-- **`(q_i - q_i⁻¹) (e_i f_i - f_i e_i) = K_i² - K_i⁻²`.** -/
lemma root_ef (s : Kˣ) {a b : Fin N} (hab : a ≠ b) (ha : a ≠ a.rev)
    (hn : wtForm a b a b = if b = b.rev then 1 else if b = a.rev then 4 else 2) :
    (((s ^ wtForm a b a b : Kˣ) : K) - ((s ^ (-wtForm a b a b) : Kˣ) : K)) •
      (shortFactor s b • root K b a * root K a b - root K a b * shortFactor s b • root K b a) =
    kOp s a b * kOp s a b - kOp s⁻¹ a b * kOp s⁻¹ a b := by
  have hs : (s : K) * (s⁻¹ : Kˣ) = 1 := s.mul_inv
  have hz (n : ℕ) : ((s ^ (n : ℤ) : Kˣ) : K) = (s : K) ^ n := by norm_cast
  have hz' (n : ℕ) : ((s ^ (-(n : ℤ)) : Kˣ) : K) = ((s⁻¹ : Kˣ) : K) ^ n := by
    rw [zpow_neg, ← inv_zpow]; norm_cast
  have hk (k : Fin N) : (kOp s a b * kOp s a b - kOp s⁻¹ a b * kOp s⁻¹ a b) (e k) =
      (((s ^ (2 * wt a b k) : Kˣ) : K) - ((s ^ (-(2 * wt a b k)) : Kˣ) : K)) •
        (e k : Fin N → K) := by
    rw [LinearMap.sub_apply, kOp, kOp, diagOp_mul, diagOp_mul, diagOp_e, diagOp_e, sub_smul,
      Pi.mul_apply, Pi.mul_apply, ← Units.val_mul, ← Units.val_mul, ← zpow_add, ← zpow_add,
      inv_zpow, ← zpow_neg, two_mul]
  have h0 {M : Type u} [AddCommGroup M] [Module K M] (r t : K) (x y : M) :
      r • (t • x - t • y) = (r * t) • (x - y) := by rw [← smul_sub, smul_smul]
  rw [smul_mul_assoc, mul_smul_comm]
  refine (h0 _ _ _ _).trans ?_
  refine end_ext fun k => ?_
  rw [hk, LinearMap.smul_apply]
  by_cases hb : b = a.rev
  · have h2 : b ≠ b.rev := by rw [hb, Fin.rev_rev]; exact ha.symm
    rw [if_neg h2, if_pos hb] at hn
    rw [root_bracket_rev hb, hn, shortFactor, if_neg h2, mul_one, LinearMap.sub_apply, unitOp_e,
      unitOp_e]
    have hw : wt a b k = 2 * wt₁ a k := by rw [wt, hb, wt₁_symm a.rev, wt₁_rev, wt₁_symm k]; ring
    rw [hw]
    by_cases h3 : k = a
    · have h4 : k ≠ b := fun h => hab (h3.symm.trans h)
      have h5 : wt₁ a k = 1 := by rw [wt₁, if_pos h3, if_neg (hb ▸ h4), sub_zero]
      rw [if_pos h3, if_neg h4, sub_zero, h5, h3]; rfl
    · by_cases h4 : k = b
      · have h5 : wt₁ a k = -1 := by rw [wt₁, if_neg h3, if_pos (h4.trans hb), zero_sub]
        rw [if_neg h3, if_pos h4, h5, h4, zero_sub, smul_neg, ← neg_smul, neg_sub]; rfl
      · have h5 : wt₁ a k = 0 := by rw [wt₁, if_neg h3, if_neg (hb ▸ h4), sub_zero]
        rw [if_neg h3, if_neg h4, h5, sub_zero, smul_zero, mul_zero, mul_zero, neg_zero, sub_self,
          zero_smul]
  · rw [if_neg hb] at hn
    rw [root_bracket hab ha hb, diagOp_e, smul_smul]
    congr 1
    have hw : wt a b k = 1 ∨ wt a b k = 0 ∨ wt a b k = -1 := by
      have h1 := wt₁_spec a k
      have h2 := wt₁_spec b k
      rw [ne_eq, Fin.ext_iff] at hab ha
      rw [Fin.ext_iff] at hb
      rw [wt]; omega
    have hd : (((s ^ wtForm a b a b : Kˣ) : K) - ((s ^ (-wtForm a b a b) : Kˣ) : K)) *
        shortFactor s b = (s : K) ^ 2 - ((s⁻¹ : Kˣ) : K) ^ 2 := by
      rw [hn, shortFactor]
      split_ifs
      · rw [zpow_neg, zpow_one]; ring
      · rw [mul_one]; exact congrArg₂ (· - ·) (hz 2) (hz' 2)
    rw [hd]
    rcases hw with h | h | h <;> rw [h]
    · rw [Int.cast_one, mul_one]; exact (congrArg₂ (· - ·) (hz 2) (hz' 2)).symm
    · simp
    · rw [Int.cast_neg, Int.cast_one, mul_neg, mul_one, neg_sub]
      exact (congrArg₂ (· - ·) (hz' 2) (hz 2)).symm

/-! ### The relations -/

/-- The Cartan datum of the simple pairs. -/
def pairDatum (simple : Fin N → Fin N → Prop)
    (h : ∀ a b c d, simple a b → simple c d → ¬(a = c ∧ b = d) → Angle a b c d) :
    CartanDatum {x : Fin N × Fin N // simple x.1 x.2} where
  p i j := wtForm i.1.1 i.1.2 j.1.1 j.1.2
  m i j := serreNum i.1.1 i.1.2 j.1.1 j.1.2
  symm _ _ := wtForm_symm _ _ _ _
  cartan i j hij := (h _ _ _ _ i.2 j.2 fun h' => hij (Subtype.ext (Prod.ext h'.1 h'.2))).cartan

/-- The relations of `U_q(𝔤)` for a set of simple pairs. -/
theorem isUq_of_angle {simple : Fin N → Fin N → Prop}
    (h : ∀ a b c d, simple a b → simple c d → ¬(a = c ∧ b = d) → Angle a b c d)
    (hs : ∀ a b, simple a b → a ≠ b ∧ a ≠ a.rev ∧
      wtForm a b a b = if b = b.rev then 1 else if b = a.rev then 4 else 2) (s : Kˣ) :
    IsUq s (pairDatum simple h) (fun i => shortFactor s i.1.2 • root K i.1.2 i.1.1)
      (fun i => root K i.1.1 i.1.2) (fun i => kOp s i.1.1 i.1.2)
      (fun i => kOp s⁻¹ i.1.1 i.1.2) := by
  have h' (i j : {x : Fin N × Fin N // simple x.1 x.2}) (hij : i ≠ j) :
      Angle i.1.1 i.1.2 j.1.1 j.1.2 :=
    h _ _ _ _ i.2 j.2 fun h' => hij (Subtype.ext (Prod.ext h'.1 h'.2))
  refine ⟨fun i => kOp_mul_inv _ _ _, fun i => kOp_inv_mul _ _ _, fun i j => ?_, fun i j => ?_,
    fun i j => kOp_mul_root _ _ _ _ _, fun i => ?_, fun i j hij => ?_, fun i j hij => ?_,
    fun i j hij => ?_⟩
  · rw [kOp, kOp, diagOp_mul, diagOp_mul, mul_comm]
  · rw [mul_smul_comm, kOp_mul_root, smul_mul_assoc, smul_comm]
    congr 3
    simp only [pairDatum, wtForm]; ring
  · obtain ⟨h1, h2, h3⟩ := hs _ _ i.2
    exact root_ef s h1 h2 h3
  · exact (h' i j hij).commute _
  · exact (h' i j hij).serre' _ _ _
  · have := (h' i j hij).serre (s ^ wtForm i.1.1 i.1.2 i.1.1 i.1.2) (1 : K) (1 : K)
    rwa [one_smul, one_smul] at this

/-- The Cartan datum of `so(N)`, of type `B` or `D`. -/
def soDatum (N : ℕ) : CartanDatum {x : Fin N × Fin N // SoSimple x.1 x.2} :=
  pairDatum SoSimple fun _ _ _ _ h h' hne => so_angle h h' hne

/-- The Cartan datum of `sp(N)`, `N` even, of type `C`. -/
def spDatum {N : ℕ} (hN : Even N) : CartanDatum {x : Fin N × Fin N // SpSimple x.1 x.2} :=
  pairDatum SpSimple fun _ _ _ _ h h' hne => sp_angle hN h h' hne

/-- **`so(N)`, every `N`: the relations of `U_q(so_N)` on the vector representation.** -/
theorem so_isUq (s : Kˣ) :
    IsUq s (soDatum N) (fun i => shortFactor s i.1.2 • root K i.1.2 i.1.1)
      (fun i => root K i.1.1 i.1.2) (fun i => kOp s i.1.1 i.1.2)
      (fun i => kOp s⁻¹ i.1.1 i.1.2) := by
  refine isUq_of_angle _ (fun a b h => ?_) s
  have h1 := so_norm h
  rw [SoSimple, Fin.le_def] at h
  have h2 := Fin.val_rev a
  have h3 := Fin.val_rev b
  have h4 := a.isLt
  have h5 := b.isLt
  have h6 : b ≠ a.rev := by rw [ne_eq, Fin.ext_iff]; omega
  refine ⟨by rw [ne_eq, Fin.ext_iff]; omega, by rw [ne_eq, Fin.ext_iff]; omega, ?_⟩
  rw [h1, if_neg h6]

/-- **`sp(N)`, every even `N`: the relations of `U_q(sp_N)` on the vector representation.** Here
`shortFactor` is `1`. -/
theorem sp_isUq (hN : Even N) (s : Kˣ) :
    IsUq s (spDatum hN) (fun i => root K i.1.2 i.1.1)
      (fun i => root K i.1.1 i.1.2) (fun i => kOp s i.1.1 i.1.2)
      (fun i => kOp s⁻¹ i.1.1 i.1.2) := by
  have h0 (b : Fin N) : b ≠ b.rev := by
    obtain ⟨m, hm⟩ := hN
    have := Fin.val_rev b
    have := b.isLt
    rw [ne_eq, Fin.ext_iff]; omega
  have h := isUq_of_angle (K := K) (simple := SpSimple (N := N))
    (fun _ _ _ _ h h' hne => sp_angle hN h h' hne) (fun a b h => ?_) s
  · simp only [shortFactor, if_neg (h0 _), one_smul] at h
    exact h
  · have h1 := sp_norm hN h
    rw [SpSimple] at h
    refine ⟨by rw [ne_eq, Fin.ext_iff]; omega, h0 a, ?_⟩
    rw [h1, if_neg (h0 b)]

end QOU.KohnoBCD.BMWTensor
