import QOU.Confinement.AtomWord
import QOU.BraidsAndKnots.ConfinementLevel
import QOU.Core.HeckeNormalFormBasis
import QOU.Core.HeckeWedderburnData
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Algebra.Order.Ring.Rat
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Order.Interval.Finset.Nat


/-!
# `prop:stable-atom-decidable` — stability is decidable from the normal-form data

LaTeX: `\label{prop:stable-atom-decidable}`

**The statement of `prop:stable-atom-decidable` is `stable_atom_decidable` at the end of this
file**, for the LP form of `def:stable-atom` (2026-12-25: `G(q) x(K, q) ≥ 0` on the normal-form
basis). The `StabilityDatum` part below decides the older reading of `def:stable-atom` (primitive
operators, confinement level, integrality) and is kept as library material.

The data of an atom-word `K` at a fixed parameter `q`, as the narrative proof uses them:

* `nf : σ → R` — the coefficients of the Hecke normal form `T_w = Σ_v a_v T_v` in the standard
  basis (`σ` is the finite index set, `S_{n(K)}`); this is the output of step 1;
* `toPrim : ι → σ → R` — the change of basis from `{T_v}` to the primitive Wedderburn-block
  operators `{e_λ}` (`ι` finite: `λ ⊢ k`, `k ≤ k_max`), so the coefficient vector is
  `x(K, q) = toPrim · nf`;
* `energy : ι → R` — the energies `E(λ, q)`;
* `gram : ι → ι → R` — the Frobenius Gram matrix `G(q)`.

The confinement filtration in these coordinates (`def:confinement-level`, with `E_0(q) := 0`):
`λ` enters at level `ℓ` iff `E(λ, q) ≤ E_ℓ(q)`, the `ℓ`-th distinct positive energy, i.e. iff its
energy rank (the number of distinct positive energies `≤ E(λ, q)`) is `≤ ℓ`. An operator of energy
`0` has rank `0` and enters at level `0`, so `J^0(q)` contains the blocks of energy `0`, and every
operator has entered by level `m`, so `J^m(q)` is everything. `T_w ∈ J^ℓ(q)` iff every primitive operator in
the support of `x(K, q)` has entered (`J^ℓ(q)` is taken as the span of the primitive operators
that have entered, which is how step 3 counts its `N` operators).

Stability (`def:stable-atom`, step 3–4): at the confinement level `ℓ = ℓ(K, q)`, the coefficients
`x_λ` of the `N` primitive operators of `J^ℓ(q)` are natural numbers, and `G(q) x ≥ 0` on those
`N` coordinates.

The order hypothesis is explicit: `R` is a linearly ordered commutative ring with a floor
(`[LinearOrder R] [IsStrictOrderedRing R] [FloorRing R]`). `LinearOrder` carries decidable `≤`
and `=` as data, and `FloorRing` decides "is a natural number" (`isNat`). For `R = ℚ` all of it
is computable: `#eval` below runs the procedure.

What is proved:
* `memLevel_iff`, `isLeast_levelValue`, `levelValue_le_card`, `memLevel_card`: `T_w` lies in
  `J^ℓ(q)` iff `ℓ` is at least the largest energy rank over the support; that largest rank is the
  least level, it is at most the number `m` of distinct positive energies, and `T_w ∈ J^m(q)` —
  the filtration has finitely many levels and the confinement level always exists.
* `toConfinementLevel`: the computed level is a `ConfinementLevel` in the library's sense.
* `decideStable_iff`: `decideStable D = true ↔ Stable D`, for the computable `Bool`-valued
  `decideStable`; hence the constructive instance `decidablePredStable`.
* Step 1 wired in: `ofWord` builds the datum whose `nf` is the computable Hecke normal form
  `QOU.Core.HeckeNormalForm.nf` of a braid word in `H_{n+1}(q)`; `ofWord_nf` identifies it with
  the coordinates of the word in the standard basis, and `ofWord_congr` shows the datum, hence
  the verdict, depends only on the element of `H_{n+1}(q)` and not on the word chosen for it
  (`QOU.Core.HeckeNormalFormBasis.nf_eq_iff`: the standard elements are a basis for every `n`).
  For `H_3(q)` and `H_4(q)` at `q = 2` over `ℚ` the Wedderburn data are computed
  (`QOU.Core.HeckeWedderburnData`): `datum3`, `datum4` build the datum of a braid word with
  computed change of basis, energies and convention-D Gram matrix, and `datum3_coeff`,
  `datum4_coeff` prove that its coordinates are the seminormal diagonal entries `(ρ_λ T_w)_{T,T}`.
  For general `n` the data remain inputs.
-/

namespace QOU.BraidKnot.StableAtomDecidable

set_option linter.unusedSectionVars false

universe u v w

/-- The data of an atom-word at a fixed parameter `q` (see the module docstring). -/
structure StabilityDatum (R : Type u) (ι : Type v) (σ : Type w) where
  /-- The atom-word. -/
  knot : AtomWord
  /-- The parameter `q`. -/
  q : R
  /-- Hecke normal-form coefficients in the standard basis `{T_v}`. -/
  nf : σ → R
  /-- Change of basis to the primitive Wedderburn-block operators `{e_λ}`. -/
  toPrim : ι → σ → R
  /-- Energies `E(λ, q)`. -/
  energy : ι → R
  /-- Frobenius Gram matrix `G(q)`. -/
  gram : ι → ι → R

namespace StabilityDatum

variable {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [FloorRing R]
variable {ι : Type v} [Fintype ι] [DecidableEq ι] {σ : Type w} [Fintype σ]
variable (D : StabilityDatum R ι σ)

/-- The coefficient vector `x(K, q)` of `T_w` in the primitive basis. -/
def coeff (l : ι) : R := ∑ v, D.toPrim l v * D.nf v

/-- The distinct positive energies `E_1(q) < ⋯ < E_m(q)`. -/
def posEnergies : Finset R := (Finset.univ.image D.energy).filter (fun e => 0 < e)

/-- The energy rank of `λ`: the number of distinct positive energies `≤ E(λ, q)`. -/
def rank (l : ι) : ℕ := (D.posEnergies.filter (fun e => e ≤ D.energy l)).card

/-- `λ` has entered the filtration at level `ℓ`: `E(λ, q) ≤ E_ℓ(q)` (with `E_0(q) = 0`), i.e. its
    energy rank is at most `ℓ`. An operator of energy `0` has rank `0`. -/
def InLevel (ℓ : ℕ) (l : ι) : Prop := D.rank l ≤ ℓ

instance (ℓ : ℕ) : DecidablePred (D.InLevel ℓ) := fun l => by
  unfold InLevel; infer_instance

/-- `T_w ∈ J^ℓ(q)`: every operator in the support of `x(K, q)` has entered at level `ℓ`. -/
def MemLevel (ℓ : ℕ) : Prop := ∀ l, D.coeff l ≠ 0 → D.InLevel ℓ l

instance (ℓ : ℕ) : Decidable (D.MemLevel ℓ) := by unfold MemLevel; infer_instance

/-- The support of `x(K, q)`. -/
def support : Finset ι := Finset.univ.filter (fun l => D.coeff l ≠ 0)

/-- The candidate level: the largest energy rank over the support. -/
def levelValue : ℕ := D.support.sup D.rank

theorem memLevel_iff (ℓ : ℕ) : D.MemLevel ℓ ↔ D.levelValue ≤ ℓ := by
  constructor
  · intro h
    exact Finset.sup_le fun l hl => h l (Finset.mem_filter.mp hl).2
  · intro hle l hl
    refine le_trans ?_ hle
    exact Finset.le_sup (f := D.rank) (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hl⟩)

/-- **The confinement level is the computed value**: it is the least `ℓ` with `T_w ∈ J^ℓ(q)`. -/
theorem isLeast_levelValue : IsLeast {ℓ | D.MemLevel ℓ} D.levelValue :=
  ⟨(D.memLevel_iff _).mpr le_rfl, fun _ hℓ => (D.memLevel_iff _).mp hℓ⟩

theorem rank_le_card (l : ι) : D.rank l ≤ D.posEnergies.card :=
  Finset.card_filter_le _ _

/-- **Finitely many levels**: the confinement level is at most the number `m` of distinct
    positive energies, so the filtration is constant from level `m` on. -/
theorem levelValue_le_card : D.levelValue ≤ D.posEnergies.card :=
  Finset.sup_le fun l _ => D.rank_le_card l

/-- **`J^m(q)` is everything**: `T_w` lies in the top level `m` (the number of distinct positive
    energies), so every `T_w` has a confinement level. -/
theorem memLevel_card : D.MemLevel D.posEnergies.card :=
  (D.memLevel_iff _).mpr D.levelValue_le_card

/-- **The computed level is a confinement level in the library's sense** (`def:confinement-level`,
    `QOU.BraidKnot.ConfinementLevel`), for the filtration predicate `T_w ∈ J^ℓ(q)`. -/
def toConfinementLevel (d : BraidDatum R) :
    ConfinementLevel (fun _ ℓ => D.MemLevel ℓ) d where
  level := D.levelValue
  level_valid := D.isLeast_levelValue.1
  level_min := fun _ hℓ => D.isLeast_levelValue.2 hℓ

/-- The `N` primitive operators of `J^ℓ(q)`. -/
def levelSet (ℓ : ℕ) : Finset ι := Finset.univ.filter (D.InLevel ℓ)

/-- The coordinate `λ` of `G(q) x(K, q)` restricted to the `N × N` block of `J^ℓ(q)`. -/
def gramAction (ℓ : ℕ) (l : ι) : R := ∑ m ∈ D.levelSet ℓ, D.gram l m * D.coeff m

/-- **Stability at `q`**: at the confinement level `ℓ`, `x(K, q)` restricted to the `N` primitive
    operators of `J^ℓ(q)` lies in `ℤ_{≥0}^N` and `G(q) x(K, q) ≥ 0` on those coordinates. -/
def Stable : Prop :=
  ∃ ℓ, IsLeast {ℓ | D.MemLevel ℓ} ℓ ∧
    (∀ l, D.InLevel ℓ l → ∃ n : ℕ, D.coeff l = n) ∧
    ∀ l, D.InLevel ℓ l → 0 ≤ D.gramAction ℓ l

end StabilityDatum

section IsNat

variable {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [FloorRing R]

/-- Test whether `x` is a natural number: `0 ≤ x` and `⌊x⌋ = x`. -/
def isNat (x : R) : Bool := decide (0 ≤ x) && decide (((⌊x⌋ : ℤ) : R) = x)

theorem isNat_iff (x : R) : isNat x = true ↔ ∃ n : ℕ, x = n := by
  unfold isNat
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  constructor
  · rintro ⟨h0, hf⟩
    refine ⟨(⌊x⌋).toNat, ?_⟩
    have hnn : 0 ≤ ⌊x⌋ := Int.floor_nonneg.mpr h0
    have ht : (((⌊x⌋).toNat : ℕ) : ℤ) = ⌊x⌋ := Int.toNat_of_nonneg hnn
    calc x = ((⌊x⌋ : ℤ) : R) := hf.symm
      _ = (((((⌊x⌋).toNat : ℕ) : ℤ)) : R) := by rw [ht]
      _ = (((⌊x⌋).toNat : ℕ) : R) := Int.cast_natCast _
  · rintro ⟨n, rfl⟩
    exact ⟨Nat.cast_nonneg n, by simp⟩

end IsNat

namespace StabilityDatum

variable {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [FloorRing R]
variable {ι : Type v} [Fintype ι] [DecidableEq ι] {σ : Type w} [Fintype σ]
variable (D : StabilityDatum R ι σ)

/-- Steps 3–4 at a given level: a finite check over the `N` operators of `J^ℓ(q)`. -/
def checkAt (ℓ : ℕ) : Bool :=
  decide (∀ l, D.InLevel ℓ l → isNat (D.coeff l) = true ∧ 0 ≤ D.gramAction ℓ l)

/-- **The decision procedure**: compute the confinement level (step 2), the largest energy rank
    over the support, and run the finite check of steps 3–4 at that level. -/
def decideStable : Bool := D.checkAt D.levelValue

theorem checkAt_iff (ℓ : ℕ) : D.checkAt ℓ = true ↔
    (∀ l, D.InLevel ℓ l → ∃ n : ℕ, D.coeff l = n) ∧ ∀ l, D.InLevel ℓ l → 0 ≤ D.gramAction ℓ l := by
  unfold checkAt
  simp only [decide_eq_true_eq, isNat_iff]
  constructor
  · intro h; exact ⟨fun l hl => (h l hl).1, fun l hl => (h l hl).2⟩
  · rintro ⟨h1, h2⟩ l hl; exact ⟨h1 l hl, h2 l hl⟩

/-- **`prop:stable-atom-decidable`.** The `Bool`-valued procedure `decideStable` returns `true`
    exactly on the stable atoms. -/
theorem decideStable_iff : D.decideStable = true ↔ D.Stable := by
  unfold decideStable
  rw [D.checkAt_iff]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨D.levelValue, D.isLeast_levelValue, h1, h2⟩
  · rintro ⟨ℓ', hl', h1, h2⟩
    obtain rfl : ℓ' = D.levelValue := hl'.unique D.isLeast_levelValue
    exact ⟨h1, h2⟩

/-- **Stability is decidable**, constructively: the instance is `decideStable` with its
    correctness proof, not `Classical.dec`. -/
instance decidablePredStable : DecidablePred (Stable (R := R) (ι := ι) (σ := σ)) :=
  fun D => decidable_of_iff _ D.decideStable_iff

end StabilityDatum

/-- A small datum over `ℚ` (two standard-basis elements, two primitive operators), to show the
    procedure runs. -/
def exampleDatum : StabilityDatum ℚ (Fin 2) (Fin 2) where
  knot := { Z := 1, N := 0, protonBlock := [], neutronBlock := [], interBlock := [] }
  q := 2
  nf := ![1, 1]
  toPrim := ![![1, 0], ![1, 1]]
  energy := ![1, 3]
  gram := ![![1, 0], ![-1, 1]]

/-- info: true -/
#guard_msgs in
#eval exampleDatum.decideStable

/-- The same datum with a Gram row that makes `G(q) x` negative in one coordinate: unstable. -/
def exampleDatumUnstable : StabilityDatum ℚ (Fin 2) (Fin 2) :=
  { exampleDatum with gram := ![![1, 0], ![-3, 1]] }

/-- info: false -/
#guard_msgs in
#eval exampleDatumUnstable.decideStable

/-! ## Step 1 wired in: the normal form of a braid word -/

section FromWord

open QOU.Core.HeckeNormalForm QOU.Core.HeckeNormalFormBasis

variable {R : Type u} [CommRing R] {ι : Type v}

/-- The stability datum of the braid word `l` in `H_{n+1}(q)`: its `nf` field is the computable
    Hecke normal form with `h = q - qi`; the Wedderburn data are supplied. -/
def ofWord (knot : AtomWord) (q qi : R) {n : ℕ} (l : List (Fin n))
    (toPrim : ι → Equiv.Perm (Fin (n + 1)) → R) (energy : ι → R) (gram : ι → ι → R) :
    StabilityDatum R ι (Equiv.Perm (Fin (n + 1))) :=
  { knot := knot, q := q, nf := nf (q - qi) l, toPrim := toPrim, energy := energy, gram := gram }

/-- The `nf` field of `ofWord` is the coordinate vector of the element `σ_{i₁} ⋯ σ_{i_k}` of the
    presented Hecke algebra `H_{n+1}(q)` in the standard basis. -/
theorem ofWord_nf (knot : AtomWord) (q qi : R) {n : ℕ} (l : List (Fin n))
    (toPrim : ι → Equiv.Perm (Fin (n + 1)) → R) (energy : ι → R) (gram : ι → ι → R) :
    (ofWord knot q qi l toPrim energy gram).nf = ev q qi n (word q qi n l) :=
  (ev_word q qi n l).symm

/-- Two braid words that are equal in `H_{n+1}(q)` give the same datum, so the stability verdict
    is a function of the Hecke element. -/
theorem ofWord_congr (knot : AtomWord) (q qi : R) {n : ℕ} (l₁ l₂ : List (Fin n))
    (toPrim : ι → Equiv.Perm (Fin (n + 1)) → R) (energy : ι → R) (gram : ι → ι → R)
    (h : word q qi n l₁ = word q qi n l₂) :
    ofWord knot q qi l₁ toPrim energy gram = ofWord knot q qi l₂ toPrim energy gram := by
  simp only [ofWord, (nf_eq_iff q qi n l₁ l₂).1 h]

end FromWord

/-- `H_2(q)` at `q = 2` over `ℚ`: the change of basis to the two eigen-idempotents of `σ₀`
    (eigenvalues `q` and `-q⁻¹`), `x₊ = a_1 + q a_σ`, `x₋ = a_1 - q⁻¹ a_σ`. The energies and Gram
    matrix are illustrative inputs, not computed. -/
def h2ToPrim : Fin 2 → Equiv.Perm (Fin 2) → ℚ :=
  fun l u => if u = 1 then 1 else if l = 0 then 2 else -1 / 2

def h2Datum (l : List (Fin 1)) : StabilityDatum ℚ (Fin 2) (Equiv.Perm (Fin 2)) :=
  ofWord { Z := 1, N := 0, protonBlock := [], neutronBlock := [], interBlock := [] }
    2 (1 / 2) l h2ToPrim ![1, 3] ![![1, 0], ![0, 1]]

-- The empty word: `x = (1, 1)`, stable.
/-- info: true -/
#guard_msgs in
#eval (h2Datum []).decideStable

-- `σ₀² = h σ₀ + 1` with `h = 3/2`: `x = (q², q⁻²) = (4, 1/4)`, not integral, unstable.
/-- info: false -/
#guard_msgs in
#eval (h2Datum [0, 0]).decideStable

/-! ## Steps 2–4 on computed data: `H_3(q)` and `H_4(q)` at `q = 2` -/

section Computed

open QOU.Core.HeckeNormalForm QOU.Core.HeckeWedderburnData
open QOU.BraidKnot.SeminormalGeneral (ratData vec)

/-- The stability datum of a braid word in `H_3(2)`, with computed Wedderburn data. -/
def datum3 (knot : AtomWord) (l : List (Fin 2)) : StabilityDatum ℚ Prim3 (Equiv.Perm (Fin 3)) :=
  ofWord knot ratData.q ratData.qi l toPrim3 energy3 gram3

/-- The stability datum of a braid word in `H_4(2)`, with computed Wedderburn data. -/
def datum4 (knot : AtomWord) (l : List (Fin 3)) : StabilityDatum ℚ Prim4 (Equiv.Perm (Fin 4)) :=
  ofWord knot ratData.q ratData.qi l toPrim4 energy4 gram4

/-- The coordinate of `T_w` on the primitive operator `(λ, T)` is the seminormal diagonal
    entry `(ρ_λ T_w)_{T,T}`. -/
theorem datum3_coeff (knot : AtomWord) (l : List (Fin 2)) (p : Prim3) :
    (datum3 knot l).coeff p = genWord ratData (shapes3 p.1) 2 l (vec ℚ p.2) p.2 :=
  toPrim_spec ratData (shapes3 p.1) 2 3 redWord_ok3 l p.2

theorem datum4_coeff (knot : AtomWord) (l : List (Fin 3)) (p : Prim4) :
    (datum4 knot l).coeff p = genWord ratData (shapes4 p.1) 3 l (vec ℚ p.2) p.2 :=
  toPrim_spec ratData (shapes4 p.1) 3 6 redWord_ok4 l p.2

/-- A placeholder atom-word label for the examples (the check reads only the Hecke data). -/
def exampleKnot : AtomWord :=
  { Z := 1, N := 0, protonBlock := [], neutronBlock := [], interBlock := [] }

-- The identity of `H_3(2)`: every coordinate `1`, stable.
/-- info: true -/
#guard_msgs in
#eval (datum3 exampleKnot []).decideStable

-- `σ₀σ₁σ₀` in `H_3(2)`: the coordinate on `(1,1,1)` is `−q⁻³ = −1/8`, unstable.
/-- info: false -/
#guard_msgs in
#eval (datum3 exampleKnot [0, 1, 0]).decideStable

-- `σ₀²σ₂²` in `H_4(2)`: coordinates `q^a·q^{−b}` with `a + b = 4`, not all integers, unstable.
/-- info: false -/
#guard_msgs in
#eval (datum4 exampleKnot [0, 0, 2, 2]).decideStable

end Computed

/-! ## The LP form of `def:stable-atom` (2026-12-25): `G(q) x(K, q) ≥ 0`

Since 2026-12-25 `def:stable-atom` reads: `K` is stable at `q` iff every coordinate of
`G(q) x(K, q)` is `≥ 0`, where `x(K, q)` are the coordinates of `T_K` in the normal-form basis
`{T_w}` and `G(q)` is the Markov-trace Gram matrix of that basis. Both are indexed by the same
finite set `σ` (`S_{n(K)}`); there is no change of basis, no confinement level and no integrality
clause. `LPDatum` carries exactly these data, `LPStable` is the predicate, `decideLPStable` is the
finite check (one Gram–vector product and `|σ|` sign tests) and `decideLPStable_iff` is its
correctness. `lpOfWord` wires in step 1 (the computable Hecke normal form of a braid word) and
`lpOfWord_congr` shows the verdict depends only on the element of `H_{n+1}(q)`.
`stable_atom_decidable` collects these: it is the statement of `prop:stable-atom-decidable`.
Only `[CommRing R] [LinearOrder R]` is used (the order decides `0 ≤ ·`); no floor. -/

/-- The data of `def:stable-atom` (LP form) for an atom word at a fixed `q`: the normal-form
    coordinates `x(K, q)` and the Markov-trace Gram matrix `G(q)`, both on the basis `σ`. -/
structure LPDatum (R : Type u) (σ : Type w) where
  /-- The atom-word. -/
  knot : AtomWord
  /-- The parameter `q`. -/
  q : R
  /-- The coordinates `x_w` of `T_K` in the normal-form basis `{T_w}`. -/
  nf : σ → R
  /-- The Gram matrix `G_{vw} = tr_M(T_v T_w)`. -/
  gram : σ → σ → R

namespace LPDatum

variable {R : Type u} [CommRing R] [LinearOrder R] {σ : Type w} [Fintype σ]
variable (D : LPDatum R σ)

/-- The coordinate `v` of `G(q) x(K, q)`: `Σ_w G_{vw} x_w`. -/
def gramAction (v : σ) : R := ∑ w, D.gram v w * D.nf w

/-- **Stability at `q`** (`def:stable-atom`, LP form): `G(q) x(K, q) ≥ 0` coordinatewise. -/
def LPStable : Prop := ∀ v, 0 ≤ D.gramAction v

/-- **The decision procedure**: compute the `|σ|` coordinates of `G(q) x(K, q)` and test each
    sign with the order of `R`. -/
def decideLPStable : Bool := decide (∀ v, 0 ≤ D.gramAction v)

/-- **Correctness of the check**: `decideLPStable` returns `true` exactly on the stable data. -/
theorem decideLPStable_iff : D.decideLPStable = true ↔ D.LPStable := by
  unfold decideLPStable LPStable
  exact decide_eq_true_iff

/-- Stability in the LP form is decidable, constructively, by `decideLPStable`. -/
instance decidablePredLPStable : DecidablePred (LPStable (R := R) (σ := σ)) :=
  fun D => decidable_of_iff _ D.decideLPStable_iff

end LPDatum

section LPFromWord

open QOU.Core.HeckeNormalForm QOU.Core.HeckeNormalFormBasis

variable {R : Type u} [CommRing R]

/-- The LP datum of the braid word `l` in `H_{n+1}(q)`: its coordinates are the computable Hecke
    normal form with `h = q - qi`; the Gram matrix is supplied. -/
def lpOfWord (knot : AtomWord) (q qi : R) {n : ℕ} (l : List (Fin n))
    (gram : Equiv.Perm (Fin (n + 1)) → Equiv.Perm (Fin (n + 1)) → R) :
    LPDatum R (Equiv.Perm (Fin (n + 1))) :=
  { knot := knot, q := q, nf := nf (q - qi) l, gram := gram }

/-- The coordinates of `lpOfWord` are those of the element `σ_{i₁} ⋯ σ_{i_k}` of `H_{n+1}(q)`
    in the standard basis. -/
theorem lpOfWord_nf (knot : AtomWord) (q qi : R) {n : ℕ} (l : List (Fin n))
    (gram : Equiv.Perm (Fin (n + 1)) → Equiv.Perm (Fin (n + 1)) → R) :
    (lpOfWord knot q qi l gram).nf = ev q qi n (word q qi n l) :=
  (ev_word q qi n l).symm

/-- Two braid words equal in `H_{n+1}(q)` give the same LP datum. -/
theorem lpOfWord_congr (knot : AtomWord) (q qi : R) {n : ℕ} (l₁ l₂ : List (Fin n))
    (gram : Equiv.Perm (Fin (n + 1)) → Equiv.Perm (Fin (n + 1)) → R)
    (h : word q qi n l₁ = word q qi n l₂) :
    lpOfWord knot q qi l₁ gram = lpOfWord knot q qi l₂ gram := by
  simp only [lpOfWord, (nf_eq_iff q qi n l₁ l₂).1 h]

end LPFromWord

/-- **`prop:stable-atom-decidable`** (LP form of `def:stable-atom`). Over a linearly ordered
    commutative ring: (1) for any normal-form coordinates and Gram matrix on a finite basis, the
    finite check `decideLPStable` returns `true` exactly when `G(q) x(K, q) ≥ 0`; (2) for a braid
    word, the coordinates used are the Hecke normal form, which is the coordinate vector of the
    element of `H_{n+1}(q)`, so the verdict depends only on that element. -/
theorem stable_atom_decidable {R : Type u} [CommRing R] [LinearOrder R] :
    (∀ {σ : Type w} [Fintype σ] (D : LPDatum R σ), D.decideLPStable = true ↔ D.LPStable) ∧
    ∀ (knot : AtomWord) (q qi : R) {n : ℕ} (l₁ l₂ : List (Fin n))
      (gram : Equiv.Perm (Fin (n + 1)) → Equiv.Perm (Fin (n + 1)) → R),
      (lpOfWord knot q qi l₁ gram).nf =
          QOU.Core.HeckeNormalFormBasis.ev q qi n (QOU.Core.HeckeNormalFormBasis.word q qi n l₁) ∧
        (QOU.Core.HeckeNormalFormBasis.word q qi n l₁ =
            QOU.Core.HeckeNormalFormBasis.word q qi n l₂ →
          (lpOfWord knot q qi l₁ gram).decideLPStable =
            (lpOfWord knot q qi l₂ gram).decideLPStable) :=
  ⟨fun D => D.decideLPStable_iff, fun knot q qi _ l₁ l₂ gram =>
    ⟨lpOfWord_nf knot q qi l₁ gram, fun h => by rw [lpOfWord_congr knot q qi l₁ l₂ gram h]⟩⟩

/-- An LP datum over `ℤ` on a two-element basis, to show the check runs: `x = (1, 1)`,
    `G = ((1, 0), (-1, 2))`, `G x = (1, 1) ≥ 0`. -/
def exampleLP : LPDatum ℤ (Fin 2) where
  knot := exampleKnot
  q := 1
  nf := ![1, 1]
  gram := ![![1, 0], ![-1, 2]]

/-- info: true -/
#guard_msgs in
#eval exampleLP.decideLPStable

/-- The same coordinates with `G = ((1, 0), (-3, 2))`: `G x = (1, -1)`, unstable. -/
def exampleLPUnstable : LPDatum ℤ (Fin 2) :=
  { exampleLP with gram := ![![1, 0], ![-3, 2]] }

/-- info: false -/
#guard_msgs in
#eval exampleLPUnstable.decideLPStable

end QOU.BraidKnot.StableAtomDecidable
