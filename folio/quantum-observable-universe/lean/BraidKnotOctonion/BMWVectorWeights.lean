import BraidKnotOctonion.BMWChevalley
import BraidKnotOctonion.QuantumSerreTensor

/-!
# Weights of operators on the vector representation of `so(N)` and `sp(N)`

`wt₁ c k` is the coordinate `c` of the weight `ε_k` of the basis vector `e_k`, with `ε_{k'} = -ε_k`.
An operator `x` on `K^N` has weight `β` (`HasWt`) if `x e_k` is a combination of the `e_l` with
`ε_l = ε_k + β`. A difference `ε_l - ε_k` has square length at most `4`, so an operator whose weight
is longer is `0` (`HasWt.eq_zero`).

For the operators `root a b`, of weight `ε_b - ε_a`, this gives the q-Serre relation without
computing a product: the weight of `qSerre u m (root a b) (root c d)` is `m α + γ`,
`α = ε_b - ε_a`, `γ = ε_d - ε_c`, and `|m α + γ|² = |γ|² + m |α|²` if
`2 (α, γ) = (1 - m) |α|²` (`qSerre_root_eq_zero`).

## Base ring (§7c)

Any commutative ring.
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BMWTensor

open PairExtension RMatrixBraid Equiv QOU.QuantumSerre

universe u

variable {K : Type u} [CommRing K] {N : ℕ}

lemma wt₁_symm (a k : Fin N) : wt₁ a k = wt₁ k a := by
  have h : k = a.rev ↔ a = k.rev :=
    ⟨fun h => by rw [h, Fin.rev_rev], fun h => by rw [h, Fin.rev_rev]⟩
  simp only [wt₁, h, eq_comm (a := k) (b := a)]

lemma wt₁_rev (a k : Fin N) : wt₁ a k.rev = -wt₁ a k := by
  simp only [wt₁, Fin.rev_inj, show k.rev = a ↔ k = a.rev from
    ⟨fun h => by rw [← h, Fin.rev_rev], fun h => by rw [h, Fin.rev_rev]⟩]; ring

lemma wt₁_le (a k : Fin N) : -1 ≤ wt₁ a k ∧ wt₁ a k ≤ 1 := by
  rw [wt₁]; split_ifs <;> constructor <;> norm_num

/-- `x` maps `e_k` into the span of the `e_l` of weight `ε_k + β`. -/
def HasWt (β : Fin N → ℤ) (x : Module.End K (Fin N → K)) : Prop :=
  ∀ k l, x (e k) l ≠ 0 → ∀ c, wt₁ c l = wt₁ c k + β c

namespace HasWt

variable {β γ : Fin N → ℤ} {x y : Module.End K (Fin N → K)}

lemma smul (h : HasWt β x) (c : K) : HasWt β (c • x) := fun k l hl =>
  h k l fun h0 => hl (by rw [LinearMap.smul_apply, Pi.smul_apply, h0, smul_zero])

lemma sub (h : HasWt β x) (h' : HasWt β y) : HasWt β (x - y) := fun k l hl => by
  by_cases h0 : x (e k) l = 0
  · exact h' k l fun h1 => hl (by rw [LinearMap.sub_apply, Pi.sub_apply, h0, h1, sub_zero])
  · exact h k l h0

lemma mul (h : HasWt β x) (h' : HasWt γ y) : HasWt (β + γ) (x * y) := fun k l hl c => by
  have h1 : (x * y) (e k) l = ∑ j, y (e k) j * x (e j) l := by
    have h2 : y (e k) = ∑ j, y (e k) j • (e j : Fin N → K) :=
      ((Pi.basisFun K (Fin N)).sum_repr (y (e k))).symm
    rw [Module.End.mul_apply]
    conv_lhs => rw [h2]
    rw [map_sum, Finset.sum_apply]
    simp only [map_smul, Pi.smul_apply, smul_eq_mul]
  obtain ⟨j, -, hj⟩ := Finset.exists_ne_zero_of_sum_ne_zero (h1 ▸ hl)
  rw [h j l (right_ne_zero_of_mul hj) c, h' k j (left_ne_zero_of_mul hj) c, Pi.add_apply]
  ring

lemma qProd (hx : HasWt β x) (hy : HasWt γ y) (c : ℕ → K) :
    ∀ n : ℕ, HasWt (n • β + γ) (qProd x c n y)
  | 0 => by rw [zero_smul, zero_add]; exact hy
  | n + 1 => by
    have h := qProd hx hy c n
    have e : (n + 1) • β + γ = β + (n • β + γ) := by rw [add_smul, one_smul]; abel
    rw [e]
    exact (hx.mul h).sub (((add_comm β _).symm ▸ h.mul hx).smul _)

end HasWt

/-- `(ε_a - ε_b, ε_c - ε_d)`. -/
def wtForm (a b c d : Fin N) : ℤ := wt a b c - wt a b d

/-- An operator whose weight `u (ε_b - ε_a) + v (ε_d - ε_c)` has square length more than `4` is
`0`. -/
lemma HasWt.eq_zero {β : Fin N → ℤ} {x : Module.End K (Fin N → K)} (h : HasWt β x)
    {a b c d : Fin N} {u v : ℤ}
    (hβ : ∀ i, β i = u * (wt₁ i b - wt₁ i a) + v * (wt₁ i d - wt₁ i c))
    (hn : 4 < u * u * wtForm a b a b + 2 * (u * v * wtForm a b c d) + v * v * wtForm c d c d) :
    x = 0 := by
  refine end_ext fun k => funext fun l => ?_
  by_contra h0
  have h1 := h k l h0
  have ha := h1 a
  have hb := h1 b
  have hc := h1 c
  have hd := h1 d
  have hk := h1 k
  have hl := h1 l
  rw [hβ] at ha hb hc hd hk hl
  have b1 := (wt₁_le l l).2
  have b2 := (wt₁_le l k).1
  have b3 := (wt₁_le k l).1
  have b4 := (wt₁_le k k).2
  simp only [wtForm, wt] at hn
  rw [wt₁_symm b a, wt₁_symm c a, wt₁_symm c b, wt₁_symm d a, wt₁_symm d b, wt₁_symm d c] at *
  rw [wt₁_symm a l, wt₁_symm a k] at ha
  rw [wt₁_symm b l, wt₁_symm b k] at hb
  rw [wt₁_symm c l, wt₁_symm c k] at hc
  rw [wt₁_symm d l, wt₁_symm d k] at hd
  have key : (wt₁ l l - wt₁ l k) - (wt₁ k l - wt₁ k k) =
      u * u * (wt₁ a a - wt₁ a b - (wt₁ a b - wt₁ b b)) +
      2 * (u * v * (wt₁ a c - wt₁ b c - (wt₁ a d - wt₁ b d))) +
      v * v * (wt₁ c c - wt₁ c d - (wt₁ c d - wt₁ d d)) := by
    linear_combination hl - hk + u * (hb - ha) + v * (hd - hc)
  linarith

/-- `root a b` has weight `ε_b - ε_a`. -/
lemma hasWt_root (a b : Fin N) : HasWt (fun c => wt₁ c b - wt₁ c a) (root K a b) := by
  have h (y x : Fin N) : HasWt (fun c => wt₁ c y - wt₁ c x) (unitOp (K := K) y x) := by
    intro k l hl c
    rw [unitOp_e] at hl
    by_cases hk : k = x
    · rw [if_pos hk, e_apply] at hl
      rw [hk, of_not_not fun h' => hl (if_neg h')]; ring
    · rw [if_neg hk] at hl; exact absurd rfl hl
  rw [root]
  split_ifs
  · exact h b a
  · refine (h b a).sub ?_
    have := h a.rev b.rev
    simp only [wt₁_rev] at this
    convert this using 2
    ring

/-- **The q-Serre relation of two root operators**, when `m ≥ 2`. -/
theorem qSerre_root_eq_zero (u : Kˣ) {m : ℕ} {a b c d : Fin N}
    (h : 2 * wtForm a b c d = wtForm a b a b * (1 - m))
    (hn : 4 < wtForm c d c d + m * wtForm a b a b) (x y : K) :
    qSerre u m (x • root K a b) (y • root K c d) = 0 := by
  refine (((hasWt_root a b).smul x).qProd ((hasWt_root c d).smul y) _ m).eq_zero
    (a := a) (b := b) (c := c) (d := d) (u := m) (v := 1) (fun i => ?_) ?_
  · change m • (wt₁ i b - wt₁ i a) + (wt₁ i d - wt₁ i c) = _
    rw [nsmul_eq_mul, one_mul]
  · have : (m : ℤ) * m * wtForm a b a b + 2 * (m * 1 * wtForm a b c d) + 1 * 1 * wtForm c d c d =
        wtForm c d c d + m * wtForm a b a b := by linear_combination (m : ℤ) * h
    rwa [this]

/-! ### Products of two root operators -/

lemma unitOp_mul (a b c d : Fin N) :
    unitOp (K := K) a b * unitOp c d = if b = c then unitOp a d else 0 :=
  end_ext fun k => by
    rw [Module.End.mul_apply, unitOp_e]
    by_cases h : b = c
    · rw [if_pos h, unitOp_e]
      split_ifs with h1
      · rw [unitOp_e, if_pos h.symm]
      · exact map_zero _
    · rw [if_neg h]
      split_ifs
      · rw [unitOp_e, if_neg (Ne.symm h)]; rfl
      · exact map_zero _

lemma root_mul_eq_zero {a b c d : Fin N} (h1 : a ≠ d) (h2 : a ≠ c.rev) (h3 : b.rev ≠ d)
    (h4 : b ≠ c) : root K a b * root K c d = 0 := by
  have h5 : b.rev ≠ c.rev := fun h => h4 (Fin.rev_inj.1 h)
  rw [root, root]
  split_ifs <;>
  simp only [sub_mul, mul_sub, unitOp_mul, if_neg h1, if_neg h2, if_neg h3, if_neg h5, sub_zero]

set_option linter.unusedSimpArgs false in
/-- The two roots `ε_a - ε_b` and `ε_a + ε_b` of `so(N)` give commuting operators. -/
lemma root_commute_rev {a b : Fin N} (ha : a ≠ a.rev) (hb : b ≠ b.rev) (h1 : a ≠ b)
    (h2 : b ≠ a.rev) :
    root K a b * root K a b.rev = root K a b.rev * root K a b ∧
    root K b a * root K b.rev a = root K b.rev a * root K b a ∧
    root K b a * root K a b.rev = root K a b.rev * root K b a := by
  have h3 : a ≠ b.rev := fun h => h2 (by rw [h, Fin.rev_rev])
  have h4 : b.rev ≠ a.rev := fun h => h1 (Fin.rev_inj.1 h).symm
  have h5 : a.rev ≠ b := h2.symm
  refine ⟨?_, ?_, ?_⟩ <;>
  · simp only [root, Fin.rev_rev, Fin.rev_inj, if_neg h1, if_neg h2, if_neg h3, if_neg h4,
      if_neg h1.symm, sub_mul, mul_sub, unitOp_mul, if_neg h5, if_neg h3.symm, if_neg h4.symm,
      if_neg ha, if_neg ha.symm, if_neg hb, if_neg hb.symm, if_true, sub_zero, zero_sub, neg_neg]

end QOU.KohnoBCD.BMWTensor
