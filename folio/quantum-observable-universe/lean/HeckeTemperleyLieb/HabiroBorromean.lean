import HeckeTemperleyLieb.TLRectBraided
import Mathlib.Algebra.Polynomial.AlgebraMap

/-!
# The coloured Kauffman bracket of the Borromean rings (Habiro 2000, Proposition 7.1): statement

Everything is over a commutative ring `K` with a unit `A`. The source takes `K = ℤ[A, A⁻¹]`.

* **The bracket of a cabled link.** `TLCat K δ`, `δ = -(A² + A⁻²)`, is the Temperley–Lieb category, with
  the Kauffman crossing `σ = A·1 + A⁻¹·U` and the braiding `bK` of cables made from it. `closure` closes a
  morphism `n ⟶ n` strand by strand, so `closure` of a braid is the Kauffman bracket of the closed braid, in the
  blackboard framing, with the empty link sent to `1` and each unknot to `δ`.
* **The Borromean rings** are the closure of the 3-strand braid `(σ₁ σ₂⁻¹)³`. `borBraid l m n` is this
  braid with the three strands replaced by cables of `l`, `m`, `n` parallel strands. Each strand of the braid
  has self-writhe `0`, so the blackboard framing is the framing zero of the source.
* **The bracket on the skein module of the solid torus.** The module is `K[z]`, with `z` the core, and `bor p r s`
  is the value `⟨p, r, s⟩` of the source: the trilinear extension of `⟨z^l, z^m, z^n⟩ = closure (borBraid l m n)`.
* **Habiro's basis** `R_n = ∏_{i<n} (z + a^{2i+1} + a^{-(2i+1)})`, `a = A²`.

**The statement** (`HabiroProp71`): `⟨R_l, R_m, R_n⟩ = 0` unless `l = m = n`, and
`⟨R_n, R_n, R_n⟩ = (a - a⁻¹)^{4n} ([n]!)² [2n+1]!`.

**Relation with the printed form.** The source prints `⟨R'_n, R'_n, R'_n⟩ = (a - a⁻¹)^n [2n+1]!/[n]!` for
`R'_n = R_n/{n}!`, where `{n}! = (a - a⁻¹)^n [n]!`. Multiplying by `({n}!)³` gives the form here, which has no
fraction and so makes sense over every `K`. (The extracted text reads `R'_n = R_n/[n]!`. With that reading the
formula fails at `n = 1`, and so does Proposition 6.2 of the source; the power of `a - a⁻¹` belongs to `R'_n`.)

Cited result: 1172-3#proposition:7.1

-- Ref: [habiro2000] K. Habiro, On the colored Jones polynomials of some simple links, RIMS Kôkyûroku 1172
--   (2000) 34–43, §§2, 4, 5 and Prop. 7.1 (p. 41).
-/

open CategoryTheory MonoidalCategory Polynomial

namespace QOU.HeckeTemperleyLieb.TLRect

open RTL RTL.Assoc

universe u

variable {K : Type u} [CommRing K] {δ : K}

/-- Close the last strand of an endomorphism of `n + 1` strands. -/
noncomputable def closeLast (n : ℕ) (f : obj δ (n + 1) ⟶ obj δ (n + 1)) : obj δ n ⟶ obj δ n :=
  cupH n ≫ (f ▷ obj δ 1 : obj δ (n + 2) ⟶ obj δ (n + 2)) ≫ capH n

/-- The value of the closure of an endomorphism of `n` strands: close the strands one at a time and read the
coefficient of the empty diagram. -/
noncomputable def closure : (n : ℕ) → (obj δ n ⟶ obj δ n) → K
  | 0, f => f (TLDiagram.id 0)
  | n + 1, f => closure n (closeLast n f)

variable (A : Kˣ) (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2))

/-- `σ₁ σ₂⁻¹` on three cables: the first crosses the second, then the first and third cross the other way. -/
noncomputable def borStep (X Y Z : TLCat K δ) : (X ⊗ Y) ⊗ Z ⟶ (Y ⊗ Z) ⊗ X :=
  (brIso A hδ X.n Y.n).hom ▷ Z ≫ (α_ Y X Z).hom ≫ Y ◁ (brIso A hδ Z.n X.n).inv ≫ (α_ Y Z X).inv

/-- The braid `(σ₁ σ₂⁻¹)³` on cables of `l`, `m` and `n` strands. -/
noncomputable def borBraid (l m n : ℕ) : obj δ (l + m + n) ⟶ obj δ (l + m + n) :=
  borStep A hδ (obj δ l) (obj δ m) (obj δ n) ≫ borStep A hδ (obj δ m) (obj δ n) (obj δ l) ≫
    borStep A hδ (obj δ n) (obj δ l) (obj δ m)

/-- `⟨p, r, s⟩`: the Kauffman bracket of the Borromean rings coloured by three elements of `K[z]`. -/
noncomputable def bor (p r s : K[X]) : K :=
  p.sum fun l x => r.sum fun m y => s.sum fun n w => x * y * w * closure (l + m + n) (borBraid A hδ l m n)

/-- `a^k + a^{-k}` with `a = A²`. -/
def aSum (k : ℕ) : K := (A : K) ^ (2 * k) + ((A⁻¹ : Kˣ) : K) ^ (2 * k)

/-- Habiro's basis `R_n = ∏_{i<n} (z + a^{2i+1} + a^{-(2i+1)})`. -/
noncomputable def habR (n : ℕ) : K[X] := ∏ i ∈ Finset.range n, (X + C (aSum A (2 * i + 1)))

/-- The quantum integer `[n] = (a^n - a^{-n})/(a - a⁻¹) = Σ_{i<n} a^{n-1-2i}`, without division. -/
def aInt (n : ℕ) : K := ∑ i ∈ Finset.range n, (A : K) ^ (2 * (n - 1 - i)) * ((A⁻¹ : Kˣ) : K) ^ (2 * i)

/-- `[n]! = [1][2]⋯[n]`. -/
def aFact (n : ℕ) : K := ∏ i ∈ Finset.range n, aInt A (i + 1)

/-- **Habiro 2000, Proposition 7.1**, without fractions, over any commutative ring with a unit `A`. -/
def HabiroProp71 : Prop :=
  (∀ l m n : ℕ, ¬ (l = m ∧ m = n) → bor A hδ (habR A l) (habR A m) (habR A n) = 0) ∧
  ∀ n : ℕ, bor A hδ (habR A n) (habR A n) (habR A n) =
    ((A : K) ^ 2 - ((A⁻¹ : Kˣ) : K) ^ 2) ^ (4 * n) * aFact A n ^ 2 * aFact A (2 * n + 1)

end QOU.HeckeTemperleyLieb.TLRect
