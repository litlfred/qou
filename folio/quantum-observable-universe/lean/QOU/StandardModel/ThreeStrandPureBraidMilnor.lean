import QOU.StandardModel.StrandComponentLedger

set_option autoImplicit false

/-!
# The shortest non-trivial pure 3-braid with pairwise linking zero is the vertex cube

Held reduction (b) of the 2026-12-07 n-table card: merge N9 with N26 into one pure-braid
constituent rule ("one strand per constituent; the shortest pure braid with the prescribed
pairwise linking"). Its three-strand case needs a *non-split* condition, and a combinatorial
ledger (`StrandComponentLedger`) cannot see one, because the Borromean rings have every pairwise
linking number zero. Audit: `docs/audits/2026-12-07-n-table-held-reductions.md` §(b).

## Method

* **Artin representation.** `σᵢ` acts on the free group `F₃ = ⟨x₀, x₁, x₂⟩` by
  `xᵢ ↦ xᵢ xᵢ₊₁ xᵢ⁻¹`, `xᵢ₊₁ ↦ xᵢ`, and `σᵢ⁻¹` by `xᵢ ↦ xᵢ₊₁`, `xᵢ₊₁ ↦ xᵢ₊₁⁻¹ xᵢ xᵢ₊₁`
  (`act`, with exact free reduction `red`). The representation is faithful (Artin's
  theorem, proved as `artinRep_injective`), so a word that fixes every `xⱼ` is the identity braid
  (`BraidWordEquality.isTrivial_iff`), whose closure is the three-component unlink (split).
* **Longitudes.** For a pure braid, `β(xⱼ) = λⱼ xⱼ λⱼ⁻¹`. The reduced form of a conjugate of `xⱼ`
  is `λ xⱼ λ⁻¹` with `xⱼ` in the middle, so `longitude` reads `λⱼ` off the reduced word, and returns
  `none` exactly when `xⱼ` is not sent to a conjugate of itself (the braid is not pure).
* **Milnor invariants.** The Magnus expansion `xₐ ↦ 1 + Xₐ` of `λⱼ` has degree-one coefficient of
  `Xₐ` equal to the exponent sum (`mag1`; the linking number of components `a`, `j`), and, for
  `a ≠ b`, degree-two coefficient of `XₐX_b` equal to `Σ_{i<k} εᵢ ε_k [gᵢ = a][g_k = b]` (`mag2`).
  For the closure of a pure braid these coefficients are Milnor's `μ(a j)` and `μ(a b j)`; when
  every pairwise linking number is zero, `μ̄(123)` has no indeterminacy and is the integer
  `mag2 λ₂ 0 1` (Milnor 1954; Murasugi 1966; Habegger–Lin 1990). A link with `μ̄(123) ≠ 0` is not
  split, because `μ̄` invariants with indices on both sides of a splitting sphere vanish.

## Results (all by `decide +kernel`; no `native_decide`)

* `vertexCube_*`: the four cubes `V³` of the four neutral photon vertices
  (`σ₀σ₁⁻¹`, `σ₀⁻¹σ₁`, `σ₁σ₀⁻¹`, `σ₁⁻¹σ₀`) are pure, have every pairwise linking number `0`,
  are not the identity, and have `μ̄(123) = ±1`. The first is the ledger's `borromean` word.
* `short_pure_lkZero_trivial`: every word of length `< 6` that is pure with all pairwise linking
  numbers `0` is the identity braid.
* `length_six_classification`: among the `4⁶ = 4096` words of length `6`, the pure, pairwise
  `lk = 0`, non-identity ones are exactly the four vertex cubes.
* `upto_six_dichotomy`: every pure, pairwise `lk = 0` word of length `≤ 6` is either the identity
  braid (split closure) or has `μ̄(123) = ±1` (non-split closure).

So the three-strand case of the pure-braid rule is a theorem: the shortest pure 3-braid with
pairwise linking zero and non-split closure has length `6`, and it is the vertex cube, which is
the baryon word (the former N3). Word length is a bound on crossing number, not equal to it; the
statement is about braid words, as the rule is.

Ref: [birman1974] J. S. Birman, *Braids, Links, and Mapping Class Groups* (1974), ch. 1 (closure, pure braids, Artin's faithfulness theorem). E. Artin, *Theorie der Zöpfe*, Abh. Math. Sem. Hamburg 4 (1925) 47.
J. Milnor, *Link groups*, Ann. of Math. 59 (1954) 177. N. Habegger and X.-S. Lin, *The
classification of links up to link-homotopy*, J. AMS 3 (1990) 389. K. Murasugi, *On Milnor's
invariant for links*, Trans. AMS 124 (1966) 94.
-/

namespace QOU.StandardModel.ThreeStrandPureBraidMilnor

open QOU.StandardModel.StrandComponentLedger (Letter Word borromean numComponents lk2)

/-! ## The free group `F₃` and the Artin action -/

/-- Push one letter onto a reduced stack (top first), cancelling `x x⁻¹`. -/
def push : Word → Letter → Word
  | [], x => [x]
  | y :: s, x => if y.1 == x.1 && y.2 != x.2 then s else x :: y :: s

/-- Free reduction. -/
def red (w : Word) : Word := (w.foldl push []).reverse

/-- Inverse of a free word. -/
def finv (w : Word) : Word := w.reverse.map (fun x => (x.1, !x.2))

/-- Image of the generator `x_k` under the Artin automorphism of one braid letter. -/
def img : Letter → ℕ → Word
  | (i, true), k =>
      if k == i then [(i, true), (i + 1, true), (i, false)]
      else if k == i + 1 then [(i, true)] else [(k, true)]
  | (i, false), k =>
      if k == i then [(i + 1, true)]
      else if k == i + 1 then [(i + 1, false), (i, true), (i + 1, true)] else [(k, true)]

/-- Apply the automorphism of one braid letter to a free word. -/
def subst (b : Letter) (w : Word) : Word :=
  red (w.flatMap (fun x => if x.2 then img b x.1 else finv (img b x.1)))

/-- The Artin action of a braid word on the generator `x_j`. -/
def act (β : Word) (j : ℕ) : Word := β.foldr subst [(j, true)]

/-- `β` is the identity braid (Artin: faithful), i.e. it fixes `x₀, x₁, x₂`. -/
def isTrivial (β : Word) : Bool := (List.range 3).all (fun j => act β j == [(j, true)])

/-- The longitude `λ_j`, when `β(x_j)` reduces to `λ x_j λ⁻¹`; `none` otherwise. -/
def longitude (β : Word) (j : ℕ) : Option Word :=
  let w := act β j
  let l := w.length / 2
  if w.length % 2 == 1 && w.getD l (0, false) == (j, true) && red (w.take l ++ [(j, true)] ++
      finv (w.take l)) == w then some (w.take l) else none

def sgnZ (b : Bool) : ℤ := if b then 1 else -1

/-- Degree-one Magnus coefficient of `X_a`: the exponent sum of `x_a`. -/
def mag1 (w : Word) (a : ℕ) : ℤ := (w.filter (fun x => x.1 == a)).foldr (fun x s => sgnZ x.2 + s) 0

/-- Degree-two Magnus coefficient of `X_a X_b` (`a ≠ b`). -/
def mag2 : Word → ℕ → ℕ → ℤ
  | [], _, _ => 0
  | x :: w, a, b => (if x.1 == a then sgnZ x.2 * mag1 w b else 0) + mag2 w a b

/-- Pure, with every pairwise linking number zero. -/
def pureLkZero (β : Word) : Bool :=
  match longitude β 0, longitude β 1, longitude β 2 with
  | some l0, some l1, some l2 =>
      mag1 l0 1 == 0 && mag1 l0 2 == 0 && mag1 l1 0 == 0 && mag1 l1 2 == 0 &&
        mag1 l2 0 == 0 && mag1 l2 1 == 0
  | _, _, _ => false

/-- Milnor's `μ̄(123)` as the `X₀X₁` coefficient of `λ₂` (`0` when `β` is not pure). -/
def mu123 (β : Word) : ℤ :=
  match longitude β 2 with
  | some l => mag2 l 0 1
  | none => 0

/-- All words of length `n` in `σ₀^{±1}, σ₁^{±1}`. -/
def letters : List Letter := [(0, true), (0, false), (1, true), (1, false)]

def allWords : ℕ → List Word
  | 0 => [[]]
  | n + 1 => (allWords n).flatMap (fun w => letters.map (fun x => x :: w))

/-! ## The four vertex cubes -/

def cube (v : Word) : Word := v ++ v ++ v

def vertexCubes : List Word :=
  [cube [(0, true), (1, false)], cube [(0, false), (1, true)],
   cube [(1, true), (0, false)], cube [(1, false), (0, true)]]

/-- The first vertex cube is the ledger's Borromean (baryon) word. -/
theorem vertexCube_eq_borromean : cube [(0, true), (1, false)] = borromean := rfl

theorem vertexCube_pureLkZero : vertexCubes.all pureLkZero = true := by decide +kernel

theorem vertexCube_nontrivial : vertexCubes.all (fun β => !isTrivial β) = true := by
  decide +kernel

/-- `μ̄(123) = ±1` on the four vertex cubes. -/
theorem vertexCube_mu : vertexCubes.map mu123 = [1, 1, -1, -1] := by decide +kernel

/-- Consistency with the ledger: the Borromean word closes to three components with zero
pairwise linking. -/
theorem borromean_ledger :
    numComponents 3 borromean = 3 ∧ lk2 3 borromean 0 1 = 0 ∧ lk2 3 borromean 0 2 = 0 ∧
      lk2 3 borromean 1 2 = 0 := by decide

/-! ## Exhaustion up to length six -/

/-- **Nothing shorter.** Every pure, pairwise `lk = 0` word of length `< 6` is the identity
braid. -/
theorem short_pure_lkZero_trivial :
    ∀ n, n < 6 → (allWords n).all (fun β => !pureLkZero β || isTrivial β) = true := by
  decide +kernel

/-- **Length six.** The pure, pairwise `lk = 0`, non-identity words of length `6` are exactly the
four vertex cubes (listed in the enumeration's order, the reverse of `vertexCubes`). -/
theorem length_six_classification :
    (allWords 6).filter (fun β => pureLkZero β && !isTrivial β) = vertexCubes.reverse := by
  decide +kernel

/-- **Dichotomy up to length six.** A pure, pairwise `lk = 0` word of length `≤ 6` is the
identity braid or has `μ̄(123) = ±1`. -/
theorem upto_six_dichotomy :
    ∀ n, n ≤ 6 → (allWords n).all (fun β =>
      !pureLkZero β || isTrivial β || mu123 β == 1 || mu123 β == -1) = true := by
  decide +kernel

end QOU.StandardModel.ThreeStrandPureBraidMilnor
