import Mathlib.Tactic
import QOU.StandardModel.QuarkTopRowFromWeightSymmetry

/-!
# `T₃` is a weight state of the fibre `V`, not a line tensored onto the strand

**Tier: standard.** Bean `qou-3aii` (strong CP). `QuarkMassWeightFactorisation.lean`
(on branch `claude/colour-w-level3-condensation-2026-12-18`) derives
`det M_u · det M_d ≥ 0`, and so `θ̄ = 0`, on the *slot reading*: a quark strand
is `V ⊠ L_x` with `T₃ = x` carried by an invertible line `L_x`. This file settles which
reading the corpus definitions give, and what the other reading does to the sign.

## What the definitions say

* `def:quark`: a quark is a strand of `𝓑₃ = (σ₀σ₁⁻¹)³` carrying "a strand weight
  `2T₃ = ±1` in the fibre `V`".
* `def:labelled-mass-trace`: a quark strand is labelled `W ⊠ V`, and "the weak factor of a
  quark strand carries one of the two weights `T₃ = ±½` of `V`".
* `def:sector-labelled-mass`, `def:up-quark`, `def:down-quark`: `u` and `d` are the two
  weights of the rank-two fibre; "the `K = q` line" is the `K`-eigenline of `V` in the
  pivotal trace `Tr(K^{⊗n} ·)`.

No strand label contains a further object `L_x`. So `T₃` is a weight **state** of `V`,
and "line" means a weight line (eigenline) of `V`. That line is not a sub-object:

* `down_line_not_E_stable` (already on file) and `up_line_not_F_stable` (here): neither
  weight line is a sub-representation of `V`. A state cannot label a strand of a
  ribbon category, so on the definitions `T₃` is not carried by any tensor factor.

## What the state reading gives

* `pivotal_entry_factorises`: for one full state `s` of `V^{⊗n}`, the pivotal weight is a
  scalar, `(K^{⊗n} X)_{ss} = q^{wt s} X_{ss}`. So a word × weight split holds **per full
  state**, but the word part `X_{ss}` depends on the state.
* On the Borromean word at `q = 2` (integral rescaling, signs kept), the weight-resolved
  masses of a single strand, `a_±(j) = Σ_{s_j = ±} (K^{⊗3} ρ(𝓑₃))_{ss}`:
  - `strand_zero_ratio`: on strand 0, `a₊ = q² a₋` (here `4 a₋`), a line-like ratio;
  - `no_common_line_scalar`: no single scalar `c` has `a₊(j) = c · a₋(j)` on strands 0
    and 1, so the split is not the line factor of the slot reading;
  - `strand_one_sign_flip`: on strand 1, `a₊ · a₋ < 0`.

So on the state reading, `det M_u · det M_d ≥ 0` is **not** a consequence of ring
arithmetic over an ordered ring: it fails at `q = 2`. (At `q = 1` the pure braid acts
trivially and `a₊ = a₋`, so the sign is positive near `q = 1`; this file proves the
failure only at `q = 2`, and nothing here uses a value of `q₀`.) `θ̄ = 0` therefore rests on
the slot reading, which the definitions do not contain: adopting it is a change to
`def:labelled-mass-trace` (an added line factor), not a derivation.

## Conventions

`Ř` on `V ⊗ V` in the basis `++, +−, −+, −−` is `q` on `++`, `−−` and
`[[0, 1], [1, q − q⁻¹]]` on the middle block; the pivotal element is `K = diag(q, q⁻¹)`.
At `q = 2` we use `2Ř` and `2Ř⁻¹`, and weights `8 K^{⊗3}`: integral, with positive
scale factors, so every sign is the sign of the unscaled quantity. Ring-first: an operator
on `V^{⊗3}` is its kernel `Fin 8 → Fin 8 → ℤ`, composed by `kmul`; a line `R·v` is stable
under an operator `A` exactly when `A v = c • v` for some scalar `c`. States of `V^{⊗3}`
are `k = 4 s₀ + 2 s₁ + s₂` with `sᵢ = 0` for `+`.
-/

namespace QOU.StandardModel.QuarkWeightStateReading

open QOU.StandardModel.QuarkWords

section Definitions
variable {R : Type*} [CommRing R]

/-- The up line alone is not `F`-stable: `F v₊ = v₋` is no multiple of `v₊` when `1 ≠ 0`. -/
theorem up_line_not_F_stable [Nontrivial R] :
    ¬ ∃ c : R, opF.mulVec (vPlus : Fin 2 → R) = c • vPlus := by
  rintro ⟨c, hc⟩
  rw [F_vPlus] at hc
  have h1 := congrFun hc 1
  simp [vMinus, vPlus] at h1

/-- The down line alone is not `E`-stable: `E v₋ = v₊` is no multiple of `v₋`. -/
theorem down_line_not_E_stable' [Nontrivial R] :
    ¬ ∃ c : R, opE.mulVec (vMinus : Fin 2 → R) = c • vMinus := by
  rintro ⟨c, hc⟩
  rw [E_vMinus] at hc
  have h0 := congrFun hc 0
  simp [vMinus, vPlus] at h0

/-- **Neither weight line of `V` is a sub-representation**, so a value of `T₃` is a
    state of `V`, not an object that could label a strand. -/
theorem weight_lines_not_subrep [Nontrivial R] :
    (¬ ∃ c : R, opF.mulVec (vPlus : Fin 2 → R) = c • vPlus) ∧
    (¬ ∃ c : R, opE.mulVec (vMinus : Fin 2 → R) = c • vMinus) :=
  ⟨up_line_not_F_stable, down_line_not_E_stable'⟩

/-- **Per-state factorisation.** A diagonal pivotal weight `k` factors out of one diagonal
    entry of `K X`: weight part times word entry. -/
theorem pivotal_entry_factorises {ι : Type*} [Fintype ι] [DecidableEq ι]
    (k : ι → R) (X : ι → ι → R) (s : ι) :
    ∑ j, (if s = j then k s else 0) * X j s = k s * X s s := by
  simp

/-- If one line scalar `c` gave both strands' weight split, the cross products agree. -/
theorem cross_eq_of_line (ap0 am0 ap1 am1 c : R) (h0 : ap0 = c * am0) (h1 : ap1 = c * am1) :
    ap0 * am1 = ap1 * am0 := by
  rw [h0, h1]; ring

end Definitions

section Borromean

/-- Composition of integer kernels on `V^{⊗3}`. -/
def kmul (A B : Fin 8 → Fin 8 → ℤ) : Fin 8 → Fin 8 → ℤ := fun i j => ∑ k, A i k * B k j

/-- The identity kernel. -/
def kone : Fin 8 → Fin 8 → ℤ := fun i j => if i = j then 1 else 0

/-- `2Ř` at `q = 2` on strands 0,1 of `V^{⊗3}`. -/
def s1 : Fin 8 → Fin 8 → ℤ :=
  ![![4, 0, 0, 0, 0, 0, 0, 0],
    ![0, 4, 0, 0, 0, 0, 0, 0],
    ![0, 0, 0, 0, 2, 0, 0, 0],
    ![0, 0, 0, 0, 0, 2, 0, 0],
    ![0, 0, 2, 0, 3, 0, 0, 0],
    ![0, 0, 0, 2, 0, 3, 0, 0],
    ![0, 0, 0, 0, 0, 0, 4, 0],
    ![0, 0, 0, 0, 0, 0, 0, 4]]

/-- `2Ř` at `q = 2` on strands 1,2. -/
def s2 : Fin 8 → Fin 8 → ℤ :=
  ![![4, 0, 0, 0, 0, 0, 0, 0],
    ![0, 0, 2, 0, 0, 0, 0, 0],
    ![0, 2, 3, 0, 0, 0, 0, 0],
    ![0, 0, 0, 4, 0, 0, 0, 0],
    ![0, 0, 0, 0, 4, 0, 0, 0],
    ![0, 0, 0, 0, 0, 0, 2, 0],
    ![0, 0, 0, 0, 0, 2, 3, 0],
    ![0, 0, 0, 0, 0, 0, 0, 4]]

/-- `2Ř⁻¹` at `q = 2` on strands 1,2. -/
def s2i : Fin 8 → Fin 8 → ℤ :=
  ![![1, 0, 0, 0, 0, 0, 0, 0],
    ![0, -3, 2, 0, 0, 0, 0, 0],
    ![0, 2, 0, 0, 0, 0, 0, 0],
    ![0, 0, 0, 1, 0, 0, 0, 0],
    ![0, 0, 0, 0, 1, 0, 0, 0],
    ![0, 0, 0, 0, 0, -3, 2, 0],
    ![0, 0, 0, 0, 0, 2, 0, 0],
    ![0, 0, 0, 0, 0, 0, 0, 1]]

/-- Sanity: `(2Ř)(2Ř⁻¹) = 4`. -/
theorem s2_mul_s2i : kmul s2 s2i = fun i j => 4 * kone i j := by decide

/-- Sanity: the braid relation (scaled by `2³` on both sides). -/
theorem braid_relation : kmul (kmul s1 s2) s1 = kmul (kmul s2 s1) s2 := by decide

/-- The Borromean word `(σ₀σ₁⁻¹)³`, scaled by `2⁶`. -/
def borromean : Fin 8 → Fin 8 → ℤ := kmul (kmul (kmul s1 s2i) (kmul s1 s2i)) (kmul s1 s2i)

/-- Pivotal weights `8 K^{⊗3}` at `q = 2`. -/
def wt : Fin 8 → ℤ := ![64, 16, 16, 4, 16, 4, 4, 1]

/-- The weight bit (`0 = +`) of strand `j` in state `k`. -/
def bit (j : Fin 3) (k : Fin 8) : ℕ := (k.val / 2 ^ (2 - j.val)) % 2

/-- Weight-resolved mass of strand `j` with weight bit `b`. -/
def aRes (j : Fin 3) (b : ℕ) : ℤ :=
  ∑ k ∈ Finset.univ.filter (fun k => bit j k = b), wt k * borromean k k

theorem aRes_values :
    aRes 0 0 = -20816 ∧ aRes 0 1 = -5204 ∧ aRes 1 0 = -26324 ∧ aRes 1 1 = 304 := by
  decide

/-- On strand 0 the split is the line-like ratio `q² = 4`. -/
theorem strand_zero_ratio : aRes 0 0 = 4 * aRes 0 1 := by
  rw [aRes_values.1, aRes_values.2.1]; norm_num

/-- **No common line scalar.** -/
theorem no_common_line_scalar :
    ¬ ∃ c : ℤ, aRes 0 0 = c * aRes 0 1 ∧ aRes 1 0 = c * aRes 1 1 := by
  rintro ⟨c, h0, h1⟩
  have := cross_eq_of_line _ _ _ _ c h0 h1
  obtain ⟨e1, e2, e3, e4⟩ := aRes_values
  rw [e1, e2, e3, e4] at this; norm_num at this

/-- **Sign flip on the state reading.** -/
theorem strand_one_sign_flip : aRes 1 0 * aRes 1 1 < 0 := by
  rw [aRes_values.2.2.1, aRes_values.2.2.2]; norm_num

end Borromean

end QOU.StandardModel.QuarkWeightStateReading
