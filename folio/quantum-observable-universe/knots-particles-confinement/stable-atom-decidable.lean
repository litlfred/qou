import QOU.Confinement.AtomKnot
import QOU.BraidsAndKnots.ConfinementLevel
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Algebra.Order.Ring.Rat
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Order.Interval.Finset.Nat


/-!
# QOU.BraidKnot.StableAtom.decidable — stability is decidable

ILP feasibility in fixed dimension is decidable in poly time (Lenstra).

The `StableAtom` predicate is the `def:stable-atom` carrier; it is
re-stated here (faithfully copied from the `stable-atom.lean` sibling)
because content-block siblings are compiled standalone and are not Lake
modules, so this proof block cannot `import` the def block.  `AtomKnot`
is taken from the Lake library module
`QOU.ParticleInteractions.AtomKnot`.

LaTeX: `\label{prop:stable-atom-decidable}`
-/

namespace QOU.BraidKnot

universe u

/-- **Stable atom predicate** at substrate parameter `q : R`
    (faithful copy of `def:stable-atom`).

    Records ILP feasibility of the Frobenius positivity constraints in
    the confinement filtration `J^ℓ(q)`. -/
structure StableAtom (R : Type u) [CommRing R] where
  /-- The atom-knot. -/
  knot : AtomKnot
  /-- Substrate parameter. -/
  q : R
  /-- Boolean: ILP feasible at q. -/
  feasible : Bool

/-- Inhabitation of the `StableAtom` record (a witness with `feasible := false`). Superseded as
    the backing of `prop:stable-atom-decidable` by
    `QOU.BraidKnot.StableAtomDecidable.decideStable_iff` below.

    Former docstring: **Stability is decidable.**

    For any atom-knot K and q in the generic locus, `feasible` is
    computable: NF reduction terminates (Diamond Lemma), confinement
    level is finite, and ILP feasibility in fixed dimension is
    decidable by Lenstra's theorem.  The `StableAtom` predicate is
    therefore inhabited for every `(K, q)`. -/
-- Ref: [lenstra1983] Integer programming with a fixed number of variables
theorem StableAtom.decidable {R : Type u} [CommRing R] (K : AtomKnot) (q : R) :
    Nonempty (StableAtom R) :=
  ⟨{ knot := K, q := q, feasible := false }⟩

end QOU.BraidKnot

/-!
## Decidability with content: a decision procedure and its correctness

The data of an atom-knot `K` at a fixed parameter `q`, as the narrative proof uses them:

* `nf : σ → R` — the coefficients of the Hecke normal form `T_w = Σ_v a_v T_v` in the standard
  basis (`σ` is the finite index set, `S_{n(K)}`); this is the output of step 1;
* `toPrim : ι → σ → R` — the change of basis from `{T_v}` to the primitive Wedderburn-block
  operators `{e_λ}` (`ι` finite: `λ ⊢ k`, `k ≤ k_max`), so the coefficient vector is
  `x(K, q) = toPrim · nf`;
* `energy : ι → R` — the energies `E(λ, q)`;
* `gram : ι → ι → R` — the Frobenius Gram matrix `G(q)`.

The confinement filtration in these coordinates: `λ` enters at level `ℓ` iff `0 < E(λ, q)` and
`E(λ, q) ≤ E_ℓ(q)`, the `ℓ`-th distinct positive energy, i.e. iff its energy rank (the number of
distinct positive energies `≤ E(λ, q)`) is `≤ ℓ`; `T_w ∈ J^ℓ(q)` iff every primitive operator in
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
* `memLevel_iff`, `isLeast_levelValue`, `levelValue_le_card`: the confinement level exists iff
  every operator in the support has positive energy; it is then `max` of the energy ranks over
  the support, it is the least level, and it is at most the number `m` of distinct positive
  energies — the filtration has finitely many levels (the finiteness step 3 needs, proved here).
* `toConfinementLevel`: the computed level is a `ConfinementLevel` in the library's sense.
* `decideStable_iff`: `decideStable D = true ↔ Stable D`, for the computable `Bool`-valued
  `decideStable`; hence the constructive instance `decidablePredStable`.
-/

namespace QOU.BraidKnot.StableAtomDecidable

set_option linter.unusedSectionVars false

universe u v w

/-- The data of an atom-knot at a fixed parameter `q` (see the module docstring). -/
structure StabilityDatum (R : Type u) (ι : Type v) (σ : Type w) where
  /-- The atom-knot. -/
  knot : AtomKnot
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

/-- `λ` has entered the filtration at level `ℓ`: `0 < E(λ, q) ≤ E_ℓ(q)`. -/
def InLevel (ℓ : ℕ) (l : ι) : Prop := 0 < D.energy l ∧ D.rank l ≤ ℓ

instance (ℓ : ℕ) : DecidablePred (D.InLevel ℓ) := fun l => by
  unfold InLevel; infer_instance

/-- `T_w ∈ J^ℓ(q)`: every operator in the support of `x(K, q)` has entered at level `ℓ`. -/
def MemLevel (ℓ : ℕ) : Prop := ∀ l, D.coeff l ≠ 0 → D.InLevel ℓ l

/-- Every operator in the support has positive energy (the confinement level exists). -/
def Confinable : Prop := ∀ l, D.coeff l ≠ 0 → 0 < D.energy l

instance : Decidable D.Confinable := by unfold Confinable; infer_instance

instance (ℓ : ℕ) : Decidable (D.MemLevel ℓ) := by unfold MemLevel; infer_instance

/-- The support of `x(K, q)`. -/
def support : Finset ι := Finset.univ.filter (fun l => D.coeff l ≠ 0)

/-- The candidate level: the largest energy rank over the support. -/
def levelValue : ℕ := D.support.sup D.rank

theorem memLevel_iff (ℓ : ℕ) : D.MemLevel ℓ ↔ D.Confinable ∧ D.levelValue ≤ ℓ := by
  constructor
  · intro h
    refine ⟨fun l hl => (h l hl).1, Finset.sup_le fun l hl => ?_⟩
    exact (h l (Finset.mem_filter.mp hl).2).2
  · rintro ⟨hc, hle⟩ l hl
    refine ⟨hc l hl, le_trans ?_ hle⟩
    exact Finset.le_sup (f := D.rank) (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hl⟩)

/-- **The confinement level exists iff the support has positive energy.** -/
theorem exists_memLevel_iff : (∃ ℓ, D.MemLevel ℓ) ↔ D.Confinable := by
  constructor
  · rintro ⟨ℓ, h⟩; exact ((D.memLevel_iff ℓ).mp h).1
  · intro h; exact ⟨D.levelValue, (D.memLevel_iff _).mpr ⟨h, le_rfl⟩⟩

/-- **The confinement level is the computed value**: it is the least `ℓ` with `T_w ∈ J^ℓ(q)`. -/
theorem isLeast_levelValue (h : D.Confinable) : IsLeast {ℓ | D.MemLevel ℓ} D.levelValue :=
  ⟨(D.memLevel_iff _).mpr ⟨h, le_rfl⟩, fun _ hℓ => ((D.memLevel_iff _).mp hℓ).2⟩

theorem rank_le_card (l : ι) : D.rank l ≤ D.posEnergies.card :=
  Finset.card_filter_le _ _

/-- **Finitely many levels**: the confinement level is at most the number `m` of distinct
    positive energies, so the filtration is constant from level `m` on. -/
theorem levelValue_le_card : D.levelValue ≤ D.posEnergies.card :=
  Finset.sup_le fun l _ => D.rank_le_card l

theorem memLevel_stabilises {ℓ : ℕ} (h : D.MemLevel ℓ) : D.MemLevel D.posEnergies.card :=
  (D.memLevel_iff _).mpr ⟨((D.memLevel_iff ℓ).mp h).1, D.levelValue_le_card⟩

/-- The computed confinement level, if `T_w` lies in some level of the filtration. -/
def confinementLevel? : Option ℕ := if D.Confinable then some D.levelValue else none

theorem confinementLevel?_eq_some_iff (ℓ : ℕ) :
    D.confinementLevel? = some ℓ ↔ IsLeast {ℓ | D.MemLevel ℓ} ℓ := by
  unfold confinementLevel?
  split_ifs with h
  · constructor
    · rintro ⟨⟩; exact D.isLeast_levelValue h
    · intro hl; exact congrArg some ((D.isLeast_levelValue h).unique hl)
  · simp only [false_iff]
    intro hl
    exact h ((D.exists_memLevel_iff).mp ⟨ℓ, hl.1⟩)

/-- **The computed level is a confinement level in the library's sense** (`def:confinement-level`,
    `QOU.BraidKnot.ConfinementLevel`), for the filtration predicate `T_w ∈ J^ℓ(q)`. -/
def toConfinementLevel (d : BraidDatum R) (h : D.Confinable) :
    ConfinementLevel (fun _ ℓ => D.MemLevel ℓ) d where
  level := D.levelValue
  level_valid := (D.isLeast_levelValue h).1
  level_min := fun _ hℓ => (D.isLeast_levelValue h).2 hℓ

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

/-- **The decision procedure**: compute the confinement level (step 2); if there is none, the
    atom is not stable; otherwise run the finite check of steps 3–4 at that level. -/
def decideStable : Bool :=
  match D.confinementLevel? with
  | none => false
  | some ℓ => D.checkAt ℓ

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
  cases hc : D.confinementLevel? with
  | none =>
    simp only [Bool.false_eq_true, false_iff]
    rintro ⟨ℓ, hl, -⟩
    rw [(D.confinementLevel?_eq_some_iff ℓ).mpr hl] at hc
    exact Option.noConfusion hc
  | some ℓ =>
    rw [D.checkAt_iff]
    have hl := (D.confinementLevel?_eq_some_iff ℓ).mp hc
    constructor
    · rintro ⟨h1, h2⟩; exact ⟨ℓ, hl, h1, h2⟩
    · rintro ⟨ℓ', hl', h1, h2⟩
      obtain rfl : ℓ' = ℓ := hl'.unique hl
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

end QOU.BraidKnot.StableAtomDecidable
