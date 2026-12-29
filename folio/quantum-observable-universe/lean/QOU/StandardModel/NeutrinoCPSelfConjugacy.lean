import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

/-!
# QOU.StandardModel.NeutrinoCPSelfConjugacy: is the neutrino its own CP image?

Bean `qou-8are` (lepton number and the neutrino). Follow-on to
`docs/audits/2026-12-04-electroweak-gap-map.md` §3b, §8, §8a, under the current `def:antiparticle`
(owner rulings 2026-12-07: the antiparticle is the CP image, the mirror word with every strand
weight dualised). Preregistration: `docs/audits/2026-12-18-lepton-number-cp-followon-prereg.md`.
Research only: nothing here changes a definition.

* **§1 Weighted words.** The CP image `(w; λ) ↦ (w^σ; −λ)` is an involution, and a weighted word
  is CP-fixed iff its word is mirror-fixed (only the empty word is) and every weight is
  `2`-torsion (`cp_fixed_iff`). In a torsion-free weight lattice `ℤⁿ` that means weight `0`
  (`cp_fixed_iff_int`).
* **§2 The neutrino word.** `σ₁ ∈ B₂` is not its own mirror (`nu_ne_mirror`), so `ν ≠ ν̄` as
  weighted words whatever the weights. Destabilised to `B₁`, both are the empty word
  (`destab_nu`, `destab_nubar`): the separation is the framing, which `def:antiparticle` reads as
  the helicity.
* **§3 Stabilisation.** CP commutes with Markov stabilisation once the stabilising letter's sign
  is flipped and the new strand's weight is dualised (`cp_stab`), and stabilisation is injective
  (`stab_injective`). So the tower carries a particle–antiparticle pair to a pair and cannot
  create or remove a self-conjugacy. A per-strand weight sum moves by the added strand's weight
  (`strandSum_stab`).
* **§4 The exterior model `Λ•K⁵`** (`prop:even-strand-generation`). Dualisation `S ↦ Sᶜ` has no
  fixed point on subsets of `Fin 5` (`compl_ne_self`), because `5` is odd. Every traceless charge
  takes the same value `0` on `∅` and `univ` (`traceless_empty_eq_univ`): the traceless (SM)
  charges do not see the difference between `ν^c = e_∅` and its conjugate `e_{Fin 5}`; only the
  strand count does. `X = 5 − 2|S|` is odd under `S ↦ Sᶜ` (`X_compl`).
* **§5 Lepton number from weights** (one left-handed generation, `Y_Q = 1/6`). With
  `X = 5 − 2k` (`k` the exterior degree), `L = B − (X + 4Y)/5` on all sixteen states
  (`L_from_weights`). No `ℚ`-linear function of `(B, Y, T₃)` gives `L` on the fifteen states
  without `ν^c` (`no_linear_L_BYT3`). On the two doublets `L = B − 2Y` (`L_doublets`), and
  this fails on `e^c` (`L_doublets_fails_ec`).
* **§6 Majorana pairing.** `ν^c ν^c` has total weight `0` in `(T₃, B, Y)` and weight `X = 10` in
  the `X` direction (`majorana_pair_weights`); its `ℤ/4` charge `i^X` is `i^{10} = −1`
  (`majorana_Z4`). Any CP-odd function of `(T₃, B, Y)` vanishes on `ν^c` (`cpOdd_zero`).
* **§7 Jet-tower weight under the bar.** `ℏ_{q⁻¹} = −q ℏ_q` (`hbar_bar`): the level weight is
  not bar-invariant at fixed `q`, and the factor is weight-blind.

Everything is exact over `ℤ`, `ℚ`, `ZMod 4` or a commutative ring; no measured value enters.

Ref: [leitner2026] `def:antiparticle`, `def:neutrino-knot`, `prop:even-strand-generation`,
`thm:weyl-fermion-count-mod-sixteen`; J. Schechter, J. W. F. Valle, Phys. Rev. D 25 (1982) 2951;
I. García-Etxebarria, M. Montero, JHEP 08 (2019) 003; J. C. Baez, J. Huerta, Bull. AMS 47 (2010)
483; J. S. Birman, *Braids, Links, and Mapping Class Groups* (1974), Thm 2.3.
-/

set_option autoImplicit false

namespace QOU.StandardModel.NeutrinoCPSelfConjugacy

/-! ## §1 Weighted words and the CP image -/

/-- A braid letter `σ_gen^{±1}`; `pos = true` is the positive crossing. -/
structure Letter where
  gen : ℕ
  pos : Bool
  deriving DecidableEq

/-- The mirror: every crossing reversed, letters kept in order. -/
def mirror (w : List Letter) : List Letter := w.map fun l => ⟨l.gen, !l.pos⟩

theorem mirror_mirror (w : List Letter) : mirror (mirror w) = w := by
  simp [mirror, Function.comp_def]

/-- Only the empty word is its own mirror. -/
theorem mirror_eq_self_iff (w : List Letter) : mirror w = w ↔ w = [] := by
  constructor
  · intro h
    cases w with
    | nil => rfl
    | cons l t =>
      simp only [mirror, List.map_cons, List.cons.injEq] at h
      have := congrArg Letter.pos h.1
      cases hp : l.pos <;> simp [hp] at this
  · rintro rfl; rfl

/-- A word with a weight on each strand. -/
structure WWord (Λ : Type*) where
  word : List Letter
  wts : List Λ

/-- The CP image of `def:antiparticle`: mirror word, dual weights. -/
def cp {Λ : Type*} [Neg Λ] (x : WWord Λ) : WWord Λ := ⟨mirror x.word, x.wts.map (-·)⟩

theorem cp_cp {Λ : Type*} [InvolutiveNeg Λ] (x : WWord Λ) : cp (cp x) = x := by
  cases x; simp [cp, mirror_mirror]

theorem wts_map_neg_eq_iff {Λ : Type*} [Neg Λ] (l : List Λ) :
    l.map (-·) = l ↔ ∀ a ∈ l, -a = a := by
  induction l with
  | nil => simp
  | cons a t ih => simp [ih]

/-- **CP-fixed iff the word is empty and every weight is its own dual.** -/
theorem cp_fixed_iff {Λ : Type*} [Neg Λ] (x : WWord Λ) :
    cp x = x ↔ x.word = [] ∧ ∀ a ∈ x.wts, -a = a := by
  cases x with
  | mk w l =>
    simp only [cp, WWord.mk.injEq, mirror_eq_self_iff, wts_map_neg_eq_iff]

/-- In the torsion-free lattice `ℤⁿ`, self-dual means zero. -/
theorem neg_eq_self_int {n : ℕ} (a : Fin n → ℤ) : -a = a ↔ a = 0 := by
  constructor
  · intro h; funext i; have := congrFun h i; simp at this; simp; omega
  · rintro rfl; simp

theorem cp_fixed_iff_int {n : ℕ} (x : WWord (Fin n → ℤ)) :
    cp x = x ↔ x.word = [] ∧ ∀ a ∈ x.wts, a = 0 := by
  rw [cp_fixed_iff]; simp [neg_eq_self_int]

/-! ## §2 The neutrino word `σ₁ ∈ B₂` (owner ruling 2026-12-07) -/

def nu : List Letter := [⟨1, true⟩]

theorem nu_ne_mirror : mirror nu ≠ nu := by decide

/-- Hence `ν ≠ ν̄` as weighted words, for any weights. -/
theorem nu_ne_cp {Λ : Type*} [Neg Λ] (l : List Λ) : cp ⟨nu, l⟩ ≠ ⟨nu, l⟩ := by
  rw [Ne, cp_fixed_iff]; simp [nu]

/-- Markov destabilisation `B_{n+1} → B_n` of a word `β σ_n^{±1}` with `β ∈ B_n`. -/
def destab (n : ℕ) (w : List Letter) : List Letter := w.filter (fun l => l.gen ≠ n)

theorem destab_nu : destab 1 nu = [] := by decide
theorem destab_nubar : destab 1 (mirror nu) = [] := by decide

/-! ## §3 Stabilisation commutes with CP -/

/-- Markov stabilisation by `σ_n^{e}`, the new strand carrying weight `a`. -/
def stab {Λ : Type*} (n : ℕ) (e : Bool) (a : Λ) (x : WWord Λ) : WWord Λ :=
  ⟨x.word ++ [⟨n, e⟩], x.wts ++ [a]⟩

theorem cp_stab {Λ : Type*} [Neg Λ] (n : ℕ) (e : Bool) (a : Λ) (x : WWord Λ) :
    cp (stab n e a x) = stab n (!e) (-a) (cp x) := by
  simp [cp, stab, mirror]

theorem stab_injective {Λ : Type*} (n : ℕ) (e : Bool) (a : Λ) :
    Function.Injective (stab n e a) := by
  rintro ⟨w, l⟩ ⟨w', l'⟩ h
  simp only [stab, WWord.mk.injEq, List.append_cancel_right_eq] at h
  rw [h.1, h.2]

/-- A per-strand sum of weights moves by the added strand's weight. -/
theorem strandSum_stab {Λ : Type*} [AddCommMonoid Λ] (n : ℕ) (e : Bool) (a : Λ) (x : WWord Λ) :
    (stab n e a x).wts.sum = x.wts.sum + a := by
  simp [stab]

/-! ## §4 The exterior model `Λ•K⁵` -/

/-- Dualisation `S ↦ Sᶜ` has no fixed point (five is odd). -/
theorem compl_ne_self : ∀ S : Finset (Fin 5), Sᶜ ≠ S := fun _ => _root_.compl_ne_self

/-- The central weight `X = 5 − 2|S|`. -/
def X (S : Finset (Fin 5)) : ℤ := 5 - 2 * S.card

theorem X_compl : ∀ S : Finset (Fin 5), X Sᶜ = -X S := by decide

theorem X_even_part : X ∅ = 5 ∧ (∀ S : Finset (Fin 5), S.card = 2 → X S = 1) ∧
    (∀ S : Finset (Fin 5), S.card = 4 → X S = -3) := by
  refine ⟨by decide, fun S h => ?_, fun S h => ?_⟩ <;> simp [X, h]

/-- Every traceless charge is `0` on both `∅` and `univ`. -/
theorem traceless_empty_eq_univ (y : Fin 5 → ℚ) (hy : ∑ i, y i = 0) :
    (∑ i ∈ (∅ : Finset (Fin 5)), y i) = ∑ i ∈ (Finset.univ : Finset (Fin 5)), y i := by
  simp [hy]

/-! ## §5 Lepton number from weights (one left-handed generation, `Y_Q = 1/6`) -/

/-- A left-handed Weyl state: isospin, baryon number, hypercharge, exterior degree, lepton number. -/
structure St where
  T3 : ℚ
  B : ℚ
  Y : ℚ
  k : ℚ
  L : ℚ

def Qu : St := ⟨1/2, 1/3, 1/6, 2, 0⟩
def Qd : St := ⟨-1/2, 1/3, 1/6, 2, 0⟩
def uc : St := ⟨0, -1/3, -2/3, 2, 0⟩
def dc : St := ⟨0, -1/3, 1/3, 4, 0⟩
def Lnu : St := ⟨1/2, 0, -1/2, 4, 1⟩
def Le : St := ⟨-1/2, 0, -1/2, 4, 1⟩
def ec : St := ⟨0, 0, 1, 2, -1⟩
def nuc : St := ⟨0, 0, 0, 0, -1⟩

/-- The sixteen states by type (multiplicities do not matter for the identities below). -/
def rows16 : List St := [Qu, Qd, uc, dc, Lnu, Le, ec, nuc]
def rows15 : List St := [Qu, Qd, uc, dc, Lnu, Le, ec]

def Xs (s : St) : ℚ := 5 - 2 * s.k

/-- **`L = B − (X + 4Y)/5` with `X = 5 − 2k`, on every state.** -/
theorem L_from_weights : ∀ s ∈ rows16, s.L = s.B - (Xs s + 4 * s.Y) / 5 := by
  simp only [rows16, List.mem_cons, List.not_mem_nil, or_false]
  rintro s (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl) <;>
    simp [Xs, Qu, Qd, uc, dc, Lnu, Le, ec, nuc] <;> norm_num

/-- `X = 5(B − L) − 4Y`, the table of `weyl-fermion-count-mod-sixteen`. -/
theorem X_eq_table : ∀ s ∈ rows16, Xs s = 5 * (s.B - s.L) - 4 * s.Y := by
  simp only [rows16, List.mem_cons, List.not_mem_nil, or_false]
  rintro s (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl) <;>
    simp [Xs, Qu, Qd, uc, dc, Lnu, Le, ec, nuc] <;> norm_num

/-- **No `ℚ`-linear function of `(B, Y, T₃)` gives `L`**, even without `ν^c`. -/
theorem no_linear_L_BYT3 :
    ¬ ∃ a b c : ℚ, ∀ s ∈ rows15, s.L = a * s.B + b * s.Y + c * s.T3 := by
  rintro ⟨a, b, c, h⟩
  have h1 := h Qu (by simp [rows15])
  have h2 := h Qd (by simp [rows15])
  have h3 := h uc (by simp [rows15])
  have h5 := h Lnu (by simp [rows15])
  simp [Qu, Qd, uc, Lnu] at h1 h2 h3 h5
  linarith

/-- On the doublets `L = B − 2Y` (with `Q = T₃ + Y`), that is `2Y = B − L`. -/
theorem L_doublets : ∀ s ∈ [Qu, Qd, Lnu, Le], s.L = s.B - 2 * s.Y := by
  simp only [List.mem_cons, List.not_mem_nil, or_false]
  rintro s (rfl | rfl | rfl | rfl) <;> simp [Qu, Qd, Lnu, Le] <;> norm_num

theorem L_doublets_fails_ec : ec.L ≠ ec.B - 2 * ec.Y := by simp [ec]

/-! ## §6 The Majorana pairing of `ν^c` -/

theorem majorana_pair_weights :
    (2 * nuc.T3, 2 * nuc.B, 2 * nuc.Y) = (0, 0, 0) ∧ 2 * Xs nuc = 10 := by
  simp [nuc, Xs]; norm_num

/-- The `ℤ/4` charge `X mod 4` of `ν^c ν^c` is `2`, so `i^X = −1`. -/
theorem majorana_Z4 : ((10 : ℤ) : ZMod 4) = 2 := by decide

/-- Any CP-odd function of the weights vanishes on a zero weight, e.g. `ν^c` in `(T₃, B, Y)`. -/
theorem cpOdd_zero {Λ : Type*} [AddGroup Λ] (f : Λ → ℚ) (hf : ∀ v, f (-v) = -f v) : f 0 = 0 := by
  have := hf 0; rw [neg_zero] at this; linarith

/-! ## §7 The jet-tower weight under the bar involution -/

theorem hbar_bar {R : Type*} [CommRing R] (q qi : R) (h : q * qi = 1) :
    1 - q = -q * (1 - qi) := by
  linear_combination (-1 : R) * h

end QOU.StandardModel.NeutrinoCPSelfConjugacy
