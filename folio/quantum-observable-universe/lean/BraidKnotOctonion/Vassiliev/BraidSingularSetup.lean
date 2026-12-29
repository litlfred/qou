import BraidKnotOctonion.BraidGroupNStrand
import BraidKnotOctonion.Vassiliev.FiniteTypeInvariant
import BraidKnotOctonion.Vassiliev.ChordDiagram

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false


/-!
# Concrete `VassilievSetup` on `BraidWord n` & Surjective Chord Map (`qou-aezg`, parent `08a2`)

Constructs a concrete, inhabited `VassilievSetup (BraidWord n)` together with a canonical chord-diagram
projection `braidChord n : ∀ {m : ℕ}, (braidVassilievSetup n).Sing m → ChordDiagram m` matching the
exact signature expected by `SymbolIsWeightSystem` (`MilnorVassilievBridge.lean`), resolving bean
`qou-aezg` (`0 sorry`, `0` custom `axiom`s, `0` `[Field]` binders, `0` `Real.*`):

1. **`ChordDiagram.adjacentPairs k`:** constructs the adjacent-endpoint fixed-point-free involution on
   `Fin (2 * k)` (`2m ↔ 2m + 1`), establishing `Inhabited (ChordDiagram k)` constructively for **all** `k : ℕ`.
2. **`SingularBraidWord n k`:** models an `n`-strand braid word carrying `k` ordered transverse double
   points (`doublePoints : Fin k → Fin (n - 1)`) separating `k + 1` honest braid segments
   (`segments : Fin (k + 1) → BraidWord n`), decorated by its preimage pairing `diagram : ChordDiagram k`.
3. **`resolveSingularBraid` & `desingularizeBraid`:** resolves the `k` double points into the exact
   `2^k`-term signed formal sum in `BraidWord n →₀ ℤ` over smoothing sign vectors `signs : Fin k → Bool`,
   and proves the Vassiliev skein step `resolve s = resolve s₊ - resolve s₋` (`resolveSingularBraid_step`)
   unconditionally by splitting `Fin (k + 1) → Bool` along `consBoolEquiv`.
4. **`braidVassilievSetup n`, `braidChord n`, & Exact Vassiliev Order of `BraidWord.writhe`:**
   - proves `Function.Surjective (@braidChord n m)` for every `m : ℕ` whenever `2 ≤ n`;
   - proves every constant invariant `fun _ => c` has `IsFiniteType 0`;
   - proves `BraidWord.writhe : BraidWord n → ℤ` evaluates identically to `2` on every `1`-singular
     braid word and `0` on every `k`-singular braid word for `k ≥ 2`, establishing unconditionally
     `IsFiniteType 1 (@BraidWord.writhe n)` and (for `2 ≤ n`) `¬ IsFiniteType 0 (@BraidWord.writhe n)`.

-- Ref: [barnatan1995] Topology 34 (1995), 423–472, §2–§3
-- Ref: [leitner2026] QOU.KnotTheory.Vassiliev.{FiniteTypeInvariant, MilnorVassilievBridge}
-/

namespace QOU.KnotTheory.Vassiliev

open QOU.BraidKnot
open scoped BigOperators

/-! ## §1 — Constructive Inhabitation of `ChordDiagram k` for All `k : ℕ` -/

/-- Adjacent-pair involution on `Fin (2 * k)` sending `2m ↦ 2m + 1` and `2m + 1 ↦ 2m`. -/
def adjPairFun (k : ℕ) (i : Fin (2 * k)) : Fin (2 * k) :=
  ⟨if i.val % 2 = 0 then i.val + 1 else i.val - 1, by split_ifs <;> omega⟩

theorem adjPairFun_involutive (k : ℕ) : Function.Involutive (adjPairFun k) := by
  intro i
  apply Fin.ext
  dsimp [adjPairFun]
  split_ifs <;> omega

theorem adjPairFun_ne (k : ℕ) (i : Fin (2 * k)) : adjPairFun k i ≠ i := by
  intro heq
  have hv := congrArg Fin.val heq
  dsimp [adjPairFun] at hv
  split_ifs at hv <;> omega

/-- Canonical degree-`k` chord diagram pairing adjacent marked points `2m ↔ 2m + 1`. -/
def ChordDiagram.adjacentPairs (k : ℕ) : ChordDiagram k where
  pairing :=
    { toFun := adjPairFun k
      invFun := adjPairFun k
      left_inv := adjPairFun_involutive k
      right_inv := adjPairFun_involutive k }
  involutive := adjPairFun_involutive k
  fixedPointFree := adjPairFun_ne k

instance instInhabitedChordDiagramAll (k : ℕ) : Inhabited (ChordDiagram k) :=
  ⟨ChordDiagram.adjacentPairs k⟩

/-! ## §2 — `k`-Singular Braid Words, `2^k`-Term Resolution & Skein Step -/

/-- An `n`-strand braid word with `k` transverse double points, separated by `k + 1` honest
`BraidWord n` segments and equipped with its circle chord-diagram pairing `diagram : ChordDiagram k`. -/
structure SingularBraidWord (n k : ℕ) where
  segments : Fin (k + 1) → BraidWord n
  doublePoints : Fin k → Fin (n - 1)
  diagram : ChordDiagram k

/-- Raw recursive smoothing of `k + 1` braid segments separated by `k` double points along a smoothing
sign vector `signs : Fin k → Bool` (`true` = positive crossing `σ_i`, `false` = inverse `σ_i⁻¹`). -/
def smoothRaw {n : ℕ} : ∀ {k : ℕ},
    (Fin (k + 1) → BraidWord n) → (Fin k → Fin (n - 1)) → (Fin k → Bool) → BraidWord n
  | 0, segs, _, _ => segs 0
  | _ + 1, segs, pts, signs =>
      (segs 0 ++ [⟨pts 0, signs 0⟩]) ++
        smoothRaw (fun j => segs j.succ) (fun j => pts j.succ) (fun j => signs j.succ)

/-- Realizes a smoothing choice `signs : Fin k → Bool` of `s : SingularBraidWord n k` as a `BraidWord n`. -/
def smoothBraidWord {n k : ℕ} (s : SingularBraidWord n k) (signs : Fin k → Bool) : BraidWord n :=
  smoothRaw s.segments s.doublePoints signs

/-- Alternating Vassiliev sign `∏_{j < k} (if signs j then +1 else -1) ∈ {±1}` of a smoothing vector. -/
def signParity : ∀ {k : ℕ}, (Fin k → Bool) → ℤ
  | 0, _ => 1
  | _ + 1, signs => (if signs 0 then (1 : ℤ) else -1) * signParity (fun j => signs j.succ)

/-- Smooths only the first (`0`-th) double point of a `(k + 1)`-singular braid word with sign `b : Bool`,
merging `segments 0 ++ [⟨doublePoints 0, b⟩] ++ segments 1` into the initial segment. -/
def smoothHead {n k : ℕ} (s : SingularBraidWord n (k + 1)) (b : Bool) : SingularBraidWord n k where
  segments := Fin.cases
    ((s.segments 0 ++ [⟨s.doublePoints 0, b⟩]) ++ s.segments (Fin.succ 0))
    (fun j => s.segments j.succ.succ)
  doublePoints := fun j => s.doublePoints j.succ
  diagram := ChordDiagram.adjacentPairs k

/-- One-step desingularization into `(positive smoothing, negative smoothing)`. -/
def desingularizeBraid {n k : ℕ} (s : SingularBraidWord n (k + 1)) :
    SingularBraidWord n k × SingularBraidWord n k :=
  (smoothHead s true, smoothHead s false)

theorem smoothBraidWord_cons {n k : ℕ} (s : SingularBraidWord n (k + 1))
    (b : Bool) (tailSigns : Fin k → Bool) :
    smoothBraidWord s (Fin.cons b tailSigns) = smoothBraidWord (smoothHead s b) tailSigns := by
  cases k with
  | zero =>
      rfl
  | succ m =>
      simp only [smoothBraidWord, smoothHead, smoothRaw, Fin.cons_zero, Fin.cons_succ,
        Fin.cases_zero, Fin.cases_succ, List.append_assoc]

theorem signParity_cons {k : ℕ} (b : Bool) (tailSigns : Fin k → Bool) :
    signParity (Fin.cons b tailSigns) =
      (if b then (1 : ℤ) else -1) * signParity tailSigns := by
  conv_lhs => unfold signParity
  simp only [Fin.cons_zero, Fin.cons_succ]

/-- Explicit bijection `(Bool × (Fin k → Bool)) ≃ (Fin (k + 1) → Bool)` splitting off `signs 0`. -/
def consBoolEquiv (k : ℕ) : (Bool × (Fin k → Bool)) ≃ (Fin (k + 1) → Bool) where
  toFun bt := Fin.cons bt.1 bt.2
  invFun signs := (signs 0, fun j => signs j.succ)
  left_inv bt := by
    rcases bt with ⟨b, t⟩
    simp
  right_inv signs := by
    ext i
    refine Fin.cases ?_ ?_ i <;> simp

/-- Full `2^k`-term Vassiliev resolution of `s : SingularBraidWord n k` in `BraidWord n →₀ ℤ`. -/
noncomputable def resolveSingularBraid {n k : ℕ} (s : SingularBraidWord n k) : BraidWord n →₀ ℤ :=
  ∑ signs : Fin k → Bool, Finsupp.single (smoothBraidWord s signs) (signParity signs)

@[simp] theorem resolveSingularBraid_zero {n : ℕ} (s : SingularBraidWord n 0) :
    resolveSingularBraid s = Finsupp.single (s.segments 0) 1 := by
  unfold resolveSingularBraid
  rw [Finset.univ_unique, Finset.sum_singleton]
  rfl

/-- **Vassiliev Skein Step (`0 sorry`):**
Resolving all `k + 1` double points equals the difference of resolving the positive and negative
smoothings of the `0`-th double point. -/
theorem resolveSingularBraid_step {n k : ℕ} (s : SingularBraidWord n (k + 1)) :
    resolveSingularBraid s =
      resolveSingularBraid (desingularizeBraid s).1 -
        resolveSingularBraid (desingularizeBraid s).2 := by
  unfold resolveSingularBraid desingularizeBraid
  rw [← Equiv.sum_comp (consBoolEquiv k)]
  rw [Fintype.sum_prod_type, Fintype.sum_bool]
  have htrue :
      (∑ tail : Fin k → Bool,
        Finsupp.single (smoothBraidWord s ((consBoolEquiv k) (true, tail)))
          (signParity ((consBoolEquiv k) (true, tail)))) =
      ∑ tail : Fin k → Bool,
        Finsupp.single (smoothBraidWord (smoothHead s true) tail) (signParity tail) := by
    refine Finset.sum_congr rfl fun tail _ => ?_
    dsimp [consBoolEquiv]
    rw [smoothBraidWord_cons, signParity_cons]
    simp
  have hfalse :
      (∑ tail : Fin k → Bool,
        Finsupp.single (smoothBraidWord s ((consBoolEquiv k) (false, tail)))
          (signParity ((consBoolEquiv k) (false, tail)))) =
      - ∑ tail : Fin k → Bool,
          Finsupp.single (smoothBraidWord (smoothHead s false) tail) (signParity tail) := by
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun tail _ => ?_
    dsimp [consBoolEquiv]
    rw [smoothBraidWord_cons, signParity_cons]
    simp [Finsupp.single_neg]
  rw [htrue, hfalse, ← sub_eq_add_neg]

/-! ## §3 — Concrete `VassilievSetup (BraidWord n)` & Surjective `braidChord` (`qou-aezg`) -/

/-- Concrete `VassilievSetup` on `n`-strand braid words `BraidWord n` (`0 sorry`). -/
noncomputable def braidVassilievSetup (n : ℕ) : VassilievSetup (BraidWord n) where
  Sing := SingularBraidWord n
  resolve := resolveSingularBraid
  desingularize := desingularizeBraid
  resolve_step := resolveSingularBraid_step

/-- Canonical chord-diagram map `(braidVassilievSetup n).Sing m → ChordDiagram m`, matching the
polymorphic signature required by `SymbolIsWeightSystem` (`MilnorVassilievBridge.lean`). -/
def braidChord (n : ℕ) {m : ℕ} (s : (braidVassilievSetup n).Sing m) : ChordDiagram m :=
  s.diagram

/-- **Surjectivity of `braidChord` (`qou-aezg`, `0 sorry`):**
Whenever `2 ≤ n` (so `B_n` has at least one crossing generator `σ_0`), every degree-`m` chord
diagram is realized by a concrete `m`-singular `n`-strand braid word. -/
theorem braidChord_surjective {n : ℕ} (hn : 2 ≤ n) (m : ℕ) :
    Function.Surjective (@braidChord n m) := by
  intro D
  refine ⟨{ segments := fun _ => []
            doublePoints := fun _ => ⟨0, by omega⟩
            diagram := D }, rfl⟩

@[simp] theorem braidVassilievSetup_vExt_zero {n : ℕ} {R : Type*} [CommRing R]
    (v : BraidWord n → R) (s : SingularBraidWord n 0) :
    (braidVassilievSetup n).vExt v s = v (s.segments 0) := by
  unfold VassilievSetup.vExt braidVassilievSetup
  dsimp only
  rw [resolveSingularBraid_zero]
  simp

/-- Every constant function on `BraidWord n` is a finite-type invariant of order `0`. -/
theorem braidVassilievSetup_isFiniteType_const (n : ℕ) {R : Type*} [CommRing R] (c : R) :
    (braidVassilievSetup n).IsFiniteType 0 (fun _ : BraidWord n => c) := by
  intro k hk
  induction k with
  | zero => omega
  | succ m ih =>
      intro s
      rw [(braidVassilievSetup n).vExt_desingularize]
      cases m with
      | zero =>
          simp [braidVassilievSetup_vExt_zero]
      | succ m' =>
          have hm : 0 < m' + 1 := Nat.succ_pos m'
          rw [ih hm, ih hm, sub_zero]

/-! ## §4 — Exact Vassiliev Order `1` of `BraidWord.writhe` (`0 sorry`) -/

theorem writhe_append {n : ℕ} (u v : BraidWord n) :
    (u ++ v).writhe = u.writhe + v.writhe := by
  induction u with
  | nil => simp
  | cons c tail ih =>
      simp [BraidWord.writhe_cons, ih, add_assoc]

/-- On **every** `1`-singular braid word, the Vassiliev extension of `BraidWord.writhe` equals `2`
(`writhe(u σ_i v) - writhe(u σ_i⁻¹ v) = +1 - (-1) = 2`). -/
theorem vExt_writhe_one {n : ℕ} (s : SingularBraidWord n 1) :
    (braidVassilievSetup n).vExt BraidWord.writhe s = 2 := by
  rw [(braidVassilievSetup n).vExt_desingularize]
  change (braidVassilievSetup n).vExt BraidWord.writhe (smoothHead s true) -
      (braidVassilievSetup n).vExt BraidWord.writhe (smoothHead s false) = 2
  rw [braidVassilievSetup_vExt_zero, braidVassilievSetup_vExt_zero]
  unfold smoothHead
  simp only [Fin.cases_zero, writhe_append, BraidWord.writhe_cons, BraidWord.writhe_nil,
    ↓reduceIte, Bool.false_eq_true]
  ring

/-- **Exact Vassiliev Order of `BraidWord.writhe` (`qou-aezg`, `0 sorry`):**
`BraidWord.writhe : BraidWord n → ℤ` has finite type `1`, and whenever `2 ≤ n` it does **not**
have finite type `0` (so its exact Vassiliev order is `1`). -/
theorem writhe_isFiniteType_one (n : ℕ) :
    (braidVassilievSetup n).IsFiniteType 1 (@BraidWord.writhe n) := by
  intro k hk
  obtain ⟨d, rfl⟩ : ∃ d, k = d + 2 := ⟨k - 2, by omega⟩
  induction d with
  | zero =>
      intro s
      rw [(braidVassilievSetup n).vExt_desingularize]
      rw [vExt_writhe_one, vExt_writhe_one, sub_self]
  | succ d' ih =>
      intro s
      rw [(braidVassilievSetup n).vExt_desingularize]
      have hd : 1 < d' + 2 := by omega
      rw [ih hd, ih hd, sub_self]

theorem writhe_not_isFiniteType_zero {n : ℕ} (hn : 2 ≤ n) :
    ¬ (braidVassilievSetup n).IsFiniteType 0 (@BraidWord.writhe n) := by
  intro h0
  let s₁ : SingularBraidWord n 1 :=
    { segments := fun _ => []
      doublePoints := fun _ => ⟨0, by omega⟩
      diagram := ChordDiagram.oneChord }
  have hz : (braidVassilievSetup n).vExt BraidWord.writhe s₁ = 0 :=
    h0 (Nat.zero_lt_one) s₁
  rw [vExt_writhe_one] at hz
  omega

end QOU.KnotTheory.Vassiliev
