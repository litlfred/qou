import Mathlib.Tactic

/-!
# QOU.MassTheory.LabelledMassTrace

The labelled (colour ⊠ weak) mass, beside `def:mass-identity` (block `def:labelled-mass-trace`).
Owner card "Wire as a named conditional" (2026-12-04, ~16:31Z, card
`cmsg_01CLiYvjTLE97k3bqmy2GDQMFUQ4MnkcrctYE8qYCXJewS`): the labelled trace goes in as a named
definition, and the colour-singlet channel rule is named choice N30, carried here as the
conjecture class `ColourSingletChannelRule` (no instance). `def:mass-identity` is unchanged.

**Model.** Strands carry a label `X ⊠ Y` in the Deligne product `C_colour ⊠ C_weak`: a lepton
`𝟙 ⊠ V`, a quark `W ⊠ F`, an antiquark `W̄ ⊠ F`, a `W`/`Z` boson `𝟙 ⊠ (V ⊗ V*)`. Here `F` is the
module `V` under a label of its own, the flavour label. The labelled mass of a word is
`F_colour · m_weak`: the colour factor of the quark sub-braid times the current mass of the
weak-labelled link (a `V ⊗ V*` strand read as its 2-cable).

**N30 (colour-singlet channel rule).** A hadron's colour factor is the scalar by which its
colour sub-braid acts on the colour-singlet channel. With `q = t³` (Hecke normalisation of
the `sl₃` R-matrix, `σ ↦ −q⁻¹` and `σ⁻¹ ↦ −q` on `Λ³W ≅ 𝟙`; twist `θ_W = q^{8/3} = t⁸`):
* a baryon word with `n₊` positive and `n₋` negative letters has factor `(−q⁻¹)^{n₊} (−q)^{n₋}`;
* the Hopf meson (antiparallel `(W, W̄)` clasp) has factor `θ_𝟙/(θ_W θ_W̄) = t⁻¹⁶`.

Proved here, from the class: the reduction to the current mass on colourless words, the proton
singlet factor `1` (so `q₀` does not move), and the meson factor `≠ 1` for `t > 0, t ≠ 1`.
The full-channel alternative (Borromean factor `≠ 1`) is in
`computations/probes/meson_electron/sl3_colour_factor_probe.py`. Ground ring: a field `K`.
Ledger: `docs/audits/2026-12-04-mass-tower-unknowns-ledger.md`. Bean `qou-wp3y`.

-- Ref: [deligne1990] P. Deligne, Catégories tannakiennes, Grothendieck Festschrift II (1990), §5.
-- Ref: [bakalovkirillov2001] B. Bakalov, A. Kirillov Jr., Lectures on Tensor Categories and
--   Modular Functors, AMS (2001), Ch. 1–3.
-- Ref: [turaev1994] V. G. Turaev, Quantum Invariants of Knots and 3-Manifolds (1994), Ch. I–II.
-/

namespace QOU.MassTheory.LabelledMassTrace

/-- The colour part of a strand label. -/
inductive ColourLabel
  | trivial
  | fund
  | antifund
  deriving DecidableEq

/-- The second part of a strand label: the weak label `V`, the flavour label `F` of a quark, or the boson label
`V ⊗ V*` (read as a 2-cable). `F` carries the same module as `V` and is a label of its own: the flavour weight of a quark
is not its weak weight. -/
inductive WeakLabel
  | fund
  | flavour
  | adjointCable
  deriving DecidableEq

/-- A strand label `X ⊠ Y`. -/
structure StrandLabel where
  colour : ColourLabel
  weak : WeakLabel
  deriving DecidableEq

def lepton : StrandLabel := ⟨.trivial, .fund⟩
def quark : StrandLabel := ⟨.fund, .flavour⟩
def antiquark : StrandLabel := ⟨.antifund, .flavour⟩
def boson : StrandLabel := ⟨.trivial, .adjointCable⟩

/-- A word is colourless when no strand carries colour. -/
def colourless (labels : List StrandLabel) : Bool :=
  labels.all (fun l => l.colour == .trivial)

/-- The labelled mass: colour factor times weak mass. `QOU.MassTheory.LabelledMassClosure` derives this product: it is
the closure of the labelled word with `p ≫ s` inserted on the colour strands. That theorem holds for any `p` and `s`, and
`p ≫ s` is a projector only if `s ≫ p = 𝟙`. Its two factors are `channelScalar` and `Comod.scalar`. It does not identify
them with the colour factor `F` of `ColourSingletChannelRule`, or with the mass of `def:mass-identity`. -/
def labelledMass {K : Type*} [CommRing K] (colourFactor weakMass : K) : K :=
  colourFactor * weakMass

/-- Braid letters `(i, ε)`: generator index and sign. -/
abbrev Letter := ℕ × ℤ

/-- Number of positive and of negative letters. -/
def nPos (w : List Letter) : ℕ := (w.filter (fun x => decide (0 < x.2))).length
def nNeg (w : List Letter) : ℕ := (w.filter (fun x => decide (x.2 < 0))).length

/-- The scalar by which a 3-strand word acts on the singlet `Λ³W` (Hecke normalisation). -/
noncomputable def singletScalar {K : Type*} [CommRing K] (q : K) (w : List Letter) : K :=
  (-Ring.inverse q) ^ nPos w * (-q) ^ nNeg w

/-- The Borromean baryon word `(σ₀σ₁⁻¹)³`. -/
def borromean : List Letter := [(0, 1), (1, -1), (0, 1), (1, -1), (0, 1), (1, -1)]

/-- **Named choice N30, the colour-singlet channel rule** (conjecture class, no instance).
`F` assigns a colour factor to every coloured word. The rule says: a colourless word has factor
`1`; a baryon word has its singlet scalar; the Hopf meson has the singlet twist `t⁻¹⁶`. -/
class ColourSingletChannelRule {K : Type*} [CommRing K] (t : K)
    (F : List StrandLabel → List Letter → K) : Prop where
  colourless_one : ∀ labels w, colourless labels = true → F labels w = 1
  baryon_singlet : ∀ w, F [quark, quark, quark] w = singletScalar (t ^ 3) w
  meson_singlet : F [quark, antiquark] [(0, 1), (0, 1)] = Ring.inverse (t ^ 16)

/-- **Reduction.** On colourless words the labelled mass is the weak mass; with every weak label
`V` this is the current mass of `def:mass-identity`. -/
theorem labelledMass_colourless {K : Type*} [CommRing K] (t : K)
    (F : List StrandLabel → List Letter → K) [ColourSingletChannelRule t F]
    (labels : List StrandLabel) (w : List Letter) (m : K) (h : colourless labels = true) :
    labelledMass (F labels w) m = m := by
  simp [labelledMass, ColourSingletChannelRule.colourless_one (t := t) (F := F) labels w h]

/-- The Borromean word has three positive and three negative letters. -/
theorem borromean_counts : nPos borromean = 3 ∧ nNeg borromean = 3 := by decide

/-- **The proton singlet factor is `1`**, so `q₀` does not move. -/
theorem proton_colour_factor_one {K : Type*} [CommRing K] (t : K) (ht : IsUnit t)
    (F : List StrandLabel → List Letter → K) [ColourSingletChannelRule t F] :
    F [quark, quark, quark] borromean = 1 := by
  rw [ColourSingletChannelRule.baryon_singlet (t := t) (F := F), singletScalar,
    borromean_counts.1, borromean_counts.2]
  rw [← mul_pow, neg_mul_neg, Ring.inverse_mul_cancel _ (ht.pow 3), one_pow]

/-- **The meson is separated from the electron.** The electron is colourless (factor `1`); the
Hopf meson has factor `t⁻¹⁶`, which is `≠ 1` for `t > 0`, `t ≠ 1`. -/
theorem meson_colour_factor_ne_one {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (t : K) (ht : 0 < t) (h1 : t ≠ 1)
    (F : List StrandLabel → List Letter → K) [ColourSingletChannelRule t F] :
    F [quark, antiquark] [(0, 1), (0, 1)] ≠ 1 := by
  rw [ColourSingletChannelRule.meson_singlet (t := t) (F := F)]
  intro h
  have h16 : t ^ 16 = 1 := by
    by_cases hu : IsUnit (t ^ 16)
    · calc t ^ 16 = t ^ 16 * Ring.inverse (t ^ 16) := by rw [h, mul_one]
        _ = 1 := Ring.mul_inverse_cancel _ hu
    · rw [Ring.inverse_non_unit _ hu] at h
      exact absurd h zero_ne_one
  exact h1 ((pow_eq_one_iff_of_nonneg ht.le (by norm_num)).mp h16)

/-- The electron (three lepton strands) and the meson differ in colour content. -/
theorem electron_colourless : colourless [lepton, lepton, lepton] = true := by decide
theorem meson_coloured : colourless [quark, antiquark] = false := by decide

end QOU.MassTheory.LabelledMassTrace
