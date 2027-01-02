/-
# Lepton number is not a Markov-class invariant: the electron and the Hopf meson share a closure

Bean `qou-kl39` (front `8f-ew`, sibling S4 of the stability epic, 2026-12-04).
Audit: `docs/audits/2026-12-04-electroweak-gap-map.md` §3.

`Y = B − L` on the left-handed sector (`HyperchargeBatteryReduction`) needs a state → `L` map.
The 2026-08-10 candidate `L = sign(writhe)` failed because the writhe is not Markov invariant
(`ChiralFermionBraidWords.leptonNumber_not_markov_invariant`). The natural repair is the linking
number: it is a link invariant, the lepton ledger already reads the generation from it
(`rem:lepton-word-gauge-ledger`), and the mirror negates it. This file shows what that repair can
and cannot do with the words now ruled in the corpus.

* **§1 (any group, no relations used).** `σ₀ · (σ₀σ₁σ₀) · σ₀⁻¹ = σ₀²σ₁`. So the ruled electron word
  `σ₀σ₁σ₀ ∈ B₃` is conjugate to the Markov stabilisation of the ruled Hopf meson `σ₀² ∈ B₂`
  (`def:categorical-meson`, named choice N26). The same holds for the mirrors and `σ₀⁻²`.
  Hence every Markov-invariant pair `(f₂, f₃)` takes the same value on the electron and on the
  meson (`markov_electron_eq_meson`). In particular **no Markov-invariant `L` has `L(e) = 1` and
  `L(M₊) = 0`** (`no_markov_lepton_number`). This is a scope-(b) exclusion of one construction:
  `L` as a function of the oriented closure link. It does not exclude `L` itself.
* **§2 (the linking sum on three strands).** With `linkSum = 2·lk` of
  `QOU.Observations.RingMassLinkingThreeStrand`, the mirror negates `linkSum` on every
  three-strand word (`linkSum_mirror`). On the ruled charged-lepton words `linkSum = 2, 4, 6`
  (`e`, `μ`, both `τ` words), on their mirrors `−2, −4, −6`, on the proton and the gluon unit `0`.
  So on two-component closures of three-strand words, `lk = L · generation` is consistent with
  the ledger. But the stabilised meson `σ₀²σ₁` has `linkSum = 2` as well
  (`meson_stab_linkSum`), as §1 forces.

* **§3 (path A probe).** `L_A = sign(linkSum)` on three-strand two-component words, `0` else,
  reproduces the ledger rows and is, as §1 forces, not stabilisation invariant.
* **§4 (neutrino).** The neutrino is the empty word, its own antiparticle, so every
  antiparticle-odd function of the word vanishes on it (`no_wordlevel_neutrino_lepton_number`).

**What this leaves open.** `L` must read presentation data that the closure forgets: the strand
count (the tower level `n` of `A_n`) or a fixed normal form. Which datum is a choice for the owner;
nothing here selects one. Every statement is over a general group or over `ℤ`; no measured value
enters.

-- Ref: [markov1936] A. A. Markov, Über die freie Äquivalenz der geschlossenen Zöpfe,
--   Rec. Math. Moscou 1 (1936) 73–78.
-- Ref: [birman1974] J. S. Birman, Braids, Links, and Mapping Class Groups, Ann. of Math.
--   Studies 82, Princeton (1974), Thm 2.3 (Markov's theorem).
-- Ref: [rolfsen] D. Rolfsen, Knots and Links, Publish or Perish (1976), §5.D (linking number).
-/
import QOU.Observations.RingMassLinkingThreeStrand

namespace QOU.StandardModel.LeptonNumberBraidLevel

/-! ## §1 The electron word is conjugate to the stabilised Hopf meson -/

section Group

variable {G : Type*} [Group G]

/-- `σ₀ · (σ₀σ₁σ₀) · σ₀⁻¹ = σ₀σ₀σ₁`. No braid relation is used: it holds in any group. -/
theorem electron_conj_eq_meson_stab (s0 s1 : G) :
    s0 * (s0 * s1 * s0) * s0⁻¹ = s0 * s0 * s1 := by
  group

/-- Mirror form: `σ₀⁻¹ · (σ₀⁻¹σ₁⁻¹σ₀⁻¹) · σ₀ = σ₀⁻¹σ₀⁻¹σ₁⁻¹`. -/
theorem positron_conj_eq_antimeson_stab (s0 s1 : G) :
    s0⁻¹ * (s0⁻¹ * s1⁻¹ * s0⁻¹) * s0 = s0⁻¹ * s0⁻¹ * s1⁻¹ := by
  group

end Group

/-- A Markov-invariant pair of functions on two consecutive levels of a braid tower. `G₂`, `G₃`
are any groups, `ι : G₂ →* G₃` is the inclusion of the lower level and `t` is the new generator
(`σ₁` for `B₂ ⊂ B₃`). Markov's theorem (Birman 1974, Thm 2.3) says a function of the oriented
closure link has exactly these two properties on these two levels: conjugation invariance and
stabilisation by `t^{±1}`. -/
structure MarkovPair (G₂ G₃ R : Type*) [Group G₂] [Group G₃] where
  ι : G₂ →* G₃
  t : G₃
  f₂ : G₂ → R
  f₃ : G₃ → R
  conj : ∀ g h : G₃, f₃ (g * h * g⁻¹) = f₃ h
  stab_pos : ∀ w : G₂, f₃ (ι w * t) = f₂ w
  stab_neg : ∀ w : G₂, f₃ (ι w * t⁻¹) = f₂ w

variable {G₂ G₃ R : Type*} [Group G₂] [Group G₃]

/-- **Every Markov invariant takes the same value on the electron `σ₀σ₁σ₀` and on the Hopf meson
`σ₀²`.** -/
theorem markov_electron_eq_meson (M : MarkovPair G₂ G₃ R) (s0 : G₂) :
    M.f₃ (M.ι s0 * M.t * M.ι s0) = M.f₂ (s0 * s0) := by
  rw [← M.conj (M.ι s0), electron_conj_eq_meson_stab, ← map_mul, M.stab_pos]

/-- The same for the mirror words: the positron `σ₀⁻¹σ₁⁻¹σ₀⁻¹` and the antimeson `σ₀⁻²`. -/
theorem markov_positron_eq_antimeson (M : MarkovPair G₂ G₃ R) (s0 : G₂) :
    M.f₃ ((M.ι s0)⁻¹ * M.t⁻¹ * (M.ι s0)⁻¹) = M.f₂ (s0⁻¹ * s0⁻¹) := by
  rw [← M.conj (M.ι s0)⁻¹, inv_inv, positron_conj_eq_antimeson_stab, ← map_inv, ← map_mul,
    M.stab_neg]

/-- **No Markov-invariant lepton number.** No function of the oriented closure link gives the
electron `L = 1` and the Hopf meson `L = 0`. (Scope (b): this excludes `L` as a closure
invariant, for the ruled words `e = σ₀σ₁σ₀` and `M₊ = σ₀²`. It does not exclude `L`.) -/
theorem no_markov_lepton_number [Zero R] [One R] [NeZero (1 : R)]
    (M : MarkovPair G₂ G₃ R) (s0 : G₂) :
    ¬ (M.f₃ (M.ι s0 * M.t * M.ι s0) = 1 ∧ M.f₂ (s0 * s0) = 0) := by
  rintro ⟨he, hm⟩
  rw [markov_electron_eq_meson] at he
  exact one_ne_zero (he.symm.trans hm)

/-- The mass identity of `def:mass-identity` is a Markov invariant (lepton ledger, τ ruling of
2026-11-29), so it is subject to the same equality: on these words the meson and the electron
receive one mass. Stated for any Markov-invariant `mass`. -/
theorem markov_mass_electron_eq_meson (M : MarkovPair G₂ G₃ R) (s0 : G₂) :
    M.f₃ (M.ι s0 * M.t * M.ι s0) = M.f₂ (s0 * s0) :=
  markov_electron_eq_meson M s0

/-! ## §2 The linking sum on three-strand words -/

open QOU.Observations.RingMassLinkingThreeStrand

/-- The mirror of a three-strand word: every crossing reversed. -/
def mirror (w : List Letter) : List Letter := w.map fun l => ⟨l.first, !l.pos⟩

theorem perm_mirror (w : List Letter) : perm (mirror w) = perm w := by
  induction w with
  | nil => rfl
  | cons l w ih => simp [mirror, perm, Letter.gen] at ih ⊢; rw [ih]

theorem mirror_eraseIdx (w : List Letter) (j : ℕ) :
    mirror (w.eraseIdx j) = (mirror w).eraseIdx j := by
  simp [mirror, List.eraseIdx_eq_take_drop_succ, List.map_take, List.map_drop]

theorem sgn_flip (l : Letter) : (⟨l.first, !l.pos⟩ : Letter).sgn = -l.sgn := by
  cases l with
  | mk f p => cases p <;> simp [Letter.sgn]

theorem length_mirror (w : List Letter) : (mirror w).length = w.length := by
  simp [mirror]

set_option backward.isDefEq.respectTransparency false in
/-- **The mirror negates the linking sum** on every three-strand word. -/
theorem linkSum_mirror (w : List Letter) : linkSum (mirror w) = -linkSum w := by
  unfold linkSum
  rw [← Finset.sum_neg_distrib]
  refine Fintype.sum_equiv (finCongr (length_mirror w)) _ _ fun j => ?_
  have hI : QOU.Observations.RingMassLinkingThreeStrand.Inter (mirror w) j ↔
      QOU.Observations.RingMassLinkingThreeStrand.Inter w (finCongr (length_mirror w) j) := by
    unfold QOU.Observations.RingMassLinkingThreeStrand.Inter
    simp only [finCongr_apply, Fin.coe_cast]
    rw [← mirror_eraseIdx, perm_mirror, perm_mirror]
  have hs : ((mirror w).get j).sgn = -(w.get (finCongr (length_mirror w) j)).sgn := by
    simp only [mirror, List.get_eq_getElem, List.getElem_map, finCongr_apply, Fin.coe_cast]
    exact sgn_flip _
  by_cases h : QOU.Observations.RingMassLinkingThreeStrand.Inter w (finCongr (length_mirror w) j)
  · rw [if_pos (hI.mpr h), if_pos h, hs]
  · rw [if_neg (mt hI.mp h), if_neg h, neg_zero]

/-- `σ₀⁻¹`, in the letter encoding of `RingMassLinkingThreeStrand` (`first = true` is `σ₀`). -/
def s1i : Letter := ⟨true, false⟩

/-- Muon `σ₀⁴σ₁⁻¹` (`T(2,4)`): two components, `linkSum = 4`, so `lk = 2`. -/
theorem muon_linkSum : linkSum [s1, s1, s1, s1, s2i] = 4 ∧
    S3.comps (perm [s1, s1, s1, s1, s2i]) = 2 := by
  decide

/-- Both `τ` words of the `T(2,6)` class, `σ₀⁶σ₁⁻¹` and `σ₀⁵σ₁σ₀`: `linkSum = 6`, so `lk = 3`. -/
theorem tau_linkSum : linkSum [s1, s1, s1, s1, s1, s1, s2i] = 6 ∧
    linkSum [s1, s1, s1, s1, s1, s2, s1] = 6 := by
  decide

/-- The gluon unit `σ₀σ₁⁻¹`: one component, `linkSum = 0`. -/
theorem gluon_linkSum : linkSum [s1, s2i] = 0 ∧ S3.comps (perm [s1, s2i]) = 1 := by
  decide

/-- **The stabilised Hopf meson `σ₀²σ₁` has the electron's linking sum**, as §1 forces. -/
theorem meson_stab_linkSum : linkSum [s1, s1, s2] = 2 ∧ S3.comps (perm [s1, s1, s2]) = 2 := by
  decide

/-- On the ruled charged-lepton words and their mirrors, `linkSum = 2 · L · generation` with
`L = +1` for the word and `−1` for the mirror. -/
theorem charged_lepton_linkSum_signed :
    linkSum [s1, s2, s1] = 2 * 1 * 1 ∧ linkSum (mirror [s1, s2, s1]) = 2 * (-1) * 1 ∧
    linkSum [s1, s1, s1, s1, s2i] = 2 * 1 * 2 ∧
      linkSum (mirror [s1, s1, s1, s1, s2i]) = 2 * (-1) * 2 ∧
    linkSum [s1, s1, s1, s1, s1, s1, s2i] = 2 * 1 * 3 ∧
      linkSum (mirror [s1, s1, s1, s1, s1, s1, s2i]) = 2 * (-1) * 3 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    first
    | rw [linkSum_mirror]; decide
    | decide

/-! ## §3 Research path A: `L` reads the strand count (probe, not a definition)

Candidate: on a word with its strand count `n`, `L_A = sign(linkSum)` when `n = 3` and the closure
has two components, and `0` otherwise. This is a **probe**: adopting it would change a core
definition and needs the owner's card. -/

/-- The path-A probe on three-strand words; two-strand words get `0`. -/
def leptonA (n : ℕ) (w : List Letter) : ℤ :=
  if n = 3 ∧ S3.comps (perm w) = 2 then Int.sign (linkSum w) else 0

/-- Path A reproduces the ledger rows: `e, μ, τ` get `+1`, their mirrors `−1`, and the proton,
the gluon unit and the two-strand meson get `0` (the meson word `σ₀²` read on two strands). -/
theorem leptonA_rows :
    leptonA 3 [s1, s2, s1] = 1 ∧ leptonA 3 (mirror [s1, s2, s1]) = -1 ∧
    leptonA 3 [s1, s1, s1, s1, s2i] = 1 ∧ leptonA 3 [s1, s1, s1, s1, s1, s1, s2i] = 1 ∧
    leptonA 3 [s1, s2i, s1, s2i, s1, s2i] = 0 ∧ leptonA 3 [s1, s2i] = 0 ∧
    leptonA 2 [s1, s1] = 0 := by
  decide

/-- **Path A is not stabilisation invariant**, as §1 forces: the meson read on two strands gets
`0`, its stabilisation `σ₀²σ₁` read on three strands gets `1`. -/
theorem leptonA_not_stab_invariant : leptonA 2 [s1, s1] ≠ leptonA 3 [s1, s1, s2] := by
  decide

/-! ## §4 The neutrino obstruction: no word-level `L` at all

`def:neutrino-knot` makes the neutrino the empty word on one strand, and `def:antiparticle`
reverses every crossing. The empty word has no crossings, so it is its own antiparticle. Any `L`
that is a function of the word and is odd under the antiparticle map then vanishes on the
neutrino. This bites on path A, path B (any normal form of the word) and every other word-level
reading alike: the neutrino's `L = 1` must come from data that is not on the word. -/

/-- The neutrino word is its own antiparticle. -/
theorem mirror_nil : mirror [] = [] := rfl

/-- **Any antiparticle-odd function of the word vanishes on the neutrino.** -/
theorem oddL_neutrino_eq_zero (L : List Letter → ℤ) (hodd : ∀ w, L (mirror w) = -L w) :
    L [] = 0 := by
  have h := hodd []
  rw [mirror_nil] at h
  omega

/-- So no word-level, antiparticle-odd `L` gives the neutrino `L = 1`. -/
theorem no_wordlevel_neutrino_lepton_number (L : List Letter → ℤ)
    (hodd : ∀ w, L (mirror w) = -L w) : L [] ≠ 1 := by
  rw [oddL_neutrino_eq_zero L hodd]; decide

end QOU.StandardModel.LeptonNumberBraidLevel
