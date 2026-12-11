import Mathlib.Tactic

/-!
# Searching for a neutral line of `V` (named choice N42)

Bean `qou-v42n` (parent `qou-h0zz`). `QuarkHyperchargeFromDeterminant` reduces the quark
hypercharge to named choice N42: electric charge vanishes on one line of `V`. This file records
what the corpus objects searched for such a line do and do not supply.

## Setting

Matter is a half of `Λ(V ⊕ W*)`. A `U(1)` acts on it as the derivation induced by charges on the
five lines: `± h + yV` on the two lines of `V` (`h` the isospin weight) and `yW` on each of the
three lines of `W*`. The charge of a wedge of a set `S` of lines is the sum over `S`
(`setCharge`). The axiom data `Λ²V ≅ 𝟙`, `Λ³W ≅ 𝟙` make the charge of all five lines zero.

## What is proved

* `vacuum_neutral`: the empty wedge `Λ⁰` (the right-handed neutrino of `Λ^even`) has charge zero
  for every choice of line charges. This is the mechanism of Furey's minimal left ideal
  (`furey2016`, §6.8): charge acts as a derivation, so it kills the vacuum. It is **not** a line of
  `V`: `Λ⁰` is a weak singlet, and its neutrality holds for every `yV`. So it does not fix N42.
* `omit_line_charge`: with the determinant trivial, the wedge of the four lines other than `k` has
  charge `−(charge of line k)`. The lepton doublet `L` is the two such wedges with `k` a `V` line.
* `dirac_nu_iff_neutral_vLine`: `Λ⁰` and a member of `L` have opposite charges if and only if a
  line of `V` is neutral. N42 is the statement that the always-neutral vacuum is the conjugate of a
  doublet lepton.
* `dirac_e_iff_neutral_vLine`: `Λ²V` (the charged weak singlet) and a member of `L` have opposite
  charges if and only if a line of `V` is neutral. N42 is equally the statement that the charged
  singlet is the antiparticle of a doublet lepton.
* `integral_singlets_without_neutral_line`: integrality is not enough. At `h = 1/2`, `yV = 3/2`,
  `yW = −1` the determinant is trivial, every colour-singlet wedge has integer charge, and no line
  of `V` is neutral. So charge quantisation on colour singlets does not imply N42.

## Scope

These are reformulations and one counterexample; none derives N42. Each reformulation names a
pairing of a weak singlet with a doublet member as charge conjugates, which is what a lepton mass
term through a doublet in `V` needs. Whether the corpus forces that pairing is open (bean
`qou-v42n`). Furey's choice `Q = N/3` (`furey2016`, (6.3)) is the same choice: the generator
commuting with `su(3)` on the colour ladder is fixed only up to scale and the `V` part is absent.

-- Ref: [furey2016] C. Furey, Standard model physics from an algebra?, PhD thesis (2016),
--   arXiv:1611.09182, §6.8, table (6.29).
-/

namespace QOU.StandardModel.NeutralVLineSearch

variable {K : Type*} [CommRing K]

/-- Electric charges of the five lines: two `V` lines `± h + yV`, three `W*` lines `yW`. -/
def eLine (yV yW h : K) : Fin 5 → K := ![h + yV, -h + yV, yW, yW, yW]

/-- Charge of the wedge of a set of lines: the derivation sums the line charges. -/
def setCharge (yV yW h : K) (S : Finset (Fin 5)) : K := ∑ i ∈ S, eLine yV yW h i

/-- The trivialised determinant: the five line charges sum to zero (`h` cancels). -/
def DetTrivial (yV yW : K) : Prop := 2 * yV + 3 * yW = 0

theorem setCharge_univ (yV yW h : K) :
    setCharge yV yW h Finset.univ = 2 * yV + 3 * yW := by
  simp [setCharge, eLine, Fin.sum_univ_five]; ring

/-- **The vacuum is neutral for every line charge** (Furey's mechanism). -/
theorem vacuum_neutral (yV yW h : K) : setCharge yV yW h ∅ = 0 := by
  simp [setCharge]

/-- The charged weak singlet `Λ²V` has charge `2 yV`. -/
theorem lambda2V_charge (yV yW h : K) : setCharge yV yW h {0, 1} = 2 * yV := by
  simp [setCharge, eLine]; ring

/-- **The wedge omitting one line has minus that line's charge** when the determinant is trivial. -/
theorem omit_line_charge {yV yW : K} (hdet : DetTrivial yV yW) (h : K) (k : Fin 5) :
    setCharge yV yW h (Finset.univ.erase k) = -eLine yV yW h k := by
  have hsum := Finset.sum_erase_add Finset.univ (eLine yV yW h) (Finset.mem_univ k)
  have huniv := setCharge_univ yV yW h
  rw [setCharge] at huniv ⊢
  rw [DetTrivial] at hdet
  linear_combination hsum + huniv + hdet

/-- The two members of the lepton doublet `L`: the wedges omitting `V` line `0` or `1`. -/
def lepton (yV yW h : K) : Fin 2 → K :=
  ![setCharge yV yW h (Finset.univ.erase 0), setCharge yV yW h (Finset.univ.erase 1)]

theorem lepton_zero {yV yW : K} (hdet : DetTrivial yV yW) (h : K) :
    lepton yV yW h 0 = -(h + yV) := by
  simp only [lepton, Matrix.cons_val_zero, omit_line_charge hdet]; simp [eLine]

theorem lepton_one {yV yW : K} (hdet : DetTrivial yV yW) (h : K) :
    lepton yV yW h 1 = -(-h + yV) := by
  simp only [lepton, Matrix.cons_val_one, Matrix.cons_val_zero, omit_line_charge hdet]; simp [eLine]

theorem eLine_zero (yV yW h : K) : eLine yV yW h 0 = h + yV := by simp [eLine]

theorem eLine_one (yV yW h : K) : eLine yV yW h 1 = -h + yV := by simp [eLine]

/-- **N42 is a Dirac neutrino pairing.** The always-neutral vacuum `Λ⁰` and a member of `L` have
opposite charges iff a line of `V` is neutral. -/
theorem dirac_nu_iff_neutral_vLine {yV yW : K} (hdet : DetTrivial yV yW) (h : K) :
    (∃ k, setCharge yV yW h ∅ + lepton yV yW h k = 0) ↔
      (eLine yV yW h 0 = 0 ∨ eLine yV yW h 1 = 0) := by
  rw [eLine_zero, eLine_one]
  constructor
  · rintro ⟨k, hk⟩
    rw [vacuum_neutral, zero_add] at hk
    match k, hk with
    | 0, hk => left; rw [lepton_zero hdet] at hk; exact neg_eq_zero.mp hk
    | 1, hk => right; rw [lepton_one hdet] at hk; exact neg_eq_zero.mp hk
  · rintro (h0 | h1)
    · exact ⟨0, by rw [vacuum_neutral, lepton_zero hdet, h0]; ring⟩
    · exact ⟨1, by rw [vacuum_neutral, lepton_one hdet, h1]; ring⟩

/-- **N42 is a charged-lepton pairing.** `Λ²V` and a member of `L` have opposite charges iff a line
of `V` is neutral: the member omitting line `k` pairs with `Λ²V` exactly when the other line is
neutral. -/
theorem dirac_e_iff_neutral_vLine {yV yW : K} (hdet : DetTrivial yV yW) (h : K) :
    (∃ k, setCharge yV yW h {0, 1} + lepton yV yW h k = 0) ↔
      (eLine yV yW h 0 = 0 ∨ eLine yV yW h 1 = 0) := by
  rw [eLine_zero, eLine_one, lambda2V_charge]
  constructor
  · rintro ⟨k, hk⟩
    match k, hk with
    | 0, hk => right; rw [lepton_zero hdet] at hk; linear_combination hk
    | 1, hk => left; rw [lepton_one hdet] at hk; linear_combination hk
  · rintro (h0 | h1)
    · exact ⟨1, by rw [lepton_one hdet]; linear_combination h0⟩
    · exact ⟨0, by rw [lepton_zero hdet]; linear_combination h1⟩

/-- **Integrality on colour singlets does not give N42.** At `h = 1/2`, `yV = 3/2`, `yW = −1`:
the determinant is trivial; the colour-singlet wedges `Λ⁰`, `Λ²V`, the two members of `L` have
integer charges `0, 3, −2, −1`; and neither line of `V` is neutral (charges `2`, `1`). -/
theorem integral_singlets_without_neutral_line :
    DetTrivial (3 / 2 : ℚ) (-1) ∧
      setCharge (3 / 2 : ℚ) (-1) (1 / 2) ∅ = 0 ∧
      setCharge (3 / 2 : ℚ) (-1) (1 / 2) {0, 1} = 3 ∧
      lepton (3 / 2 : ℚ) (-1) (1 / 2) 0 = -2 ∧
      lepton (3 / 2 : ℚ) (-1) (1 / 2) 1 = -1 ∧
      eLine (3 / 2 : ℚ) (-1) (1 / 2) 0 = 2 ∧ eLine (3 / 2 : ℚ) (-1) (1 / 2) 1 = 1 := by
  have hdet : DetTrivial (3 / 2 : ℚ) (-1) := by norm_num [DetTrivial]
  refine ⟨hdet, vacuum_neutral _ _ _, ?_, ?_, ?_, ?_, ?_⟩
  · rw [lambda2V_charge]; norm_num
  · rw [lepton_zero hdet]; norm_num
  · rw [lepton_one hdet]; norm_num
  · rw [eLine_zero]; norm_num
  · rw [eLine_one]; norm_num

end QOU.StandardModel.NeutralVLineSearch
