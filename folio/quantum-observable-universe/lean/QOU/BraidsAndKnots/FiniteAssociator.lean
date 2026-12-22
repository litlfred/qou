import Mathlib.LinearAlgebra.Prod
import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
import Mathlib.RingTheory.Finiteness.Prod
import Mathlib.RingTheory.Finiteness.Basic
import QOU.BraidsAndKnots.FuchsianFormal
import QOU.BraidsAndKnots.KZResidues

/-!
# Drinfeld associators over finite algebras: the laws, without analysis

An **evaluated Drinfeld associator** over a commutative ring `k` is a rule `Φ` that assigns to two
admissible elements `A, B` of any `k`-algebra `R`, finitely generated as a `k`-module, an element
`Φ(A, B)` of `R`, subject to algebraic laws. Bean `qou-tnz5`.

`QOU.KZ.DrinfeldAssociator.Associator` states the same laws for complete normed `ℂ`-algebras. Two
of its laws mention analysis: the hexagon uses the exponential `e^{−iπX}`, and naturality is
restricted to continuous algebra maps. Here

* the exponential is replaced by a **half-twist** `e` (`HalfTwist`): a natural rule with `e(0) = 1`
  and `e(A + B) = e(A) e(B)` whenever `A` and `B` commute;
* naturality is along **every** `k`-algebra map, since on a finite-dimensional algebra every linear
  map is continuous.

The laws that remain are word for word those of the normed version: inversion, unit, central
shift, commutant, the pentagon on the four-point residues `Res`, and the hexagon in central form.
No norm, topology or matrix occurs. The algebras `D_ℏ` uses are matrix algebras, their products and
their block sums, all of them finite.

The class is inhabited over `ℂ`: `QOU/Transcendental/BraidsAndKnots/FiniteAssociator/Kz.lean`
builds the Knizhnik–Zamolodchikov instance, and `KzPhi.lean`, `KzHalfTwist.lean` show that it
agrees with `Φ_KZ` and `e^{−iπX}` for any complete norm.

What is not covered: infinite-dimensional complete normed algebras. The normed version still
states those.

Base ring (§7c): generic `CommRing k`. Sorry-free.

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-- Ref: [drinfeld1991] (the pentagon and hexagon equations)
-/

universe u v

namespace QOU.KZ.FiniteAssociator

open QOU.KZ.FuchsianFormal QOU.KZ.KZ4

/-- A **half-twist** over `k`: a rule `e` on finite `k`-algebras with the algebraic laws of the
exponential `X ↦ e^{−iπX}`. -/
structure HalfTwist (k : Type v) [CommRing k] where
  /-- The half-twist of an element. -/
  e : ∀ {R : Type u} [Ring R] [Algebra k R] [Module.Finite k R], R → R
  /-- `e(0) = 1`. -/
  zero : ∀ {R : Type u} [Ring R] [Algebra k R] [Module.Finite k R], e (0 : R) = 1
  /-- `e(A + B) = e(A) e(B)` for commuting `A, B`. -/
  add : ∀ {R : Type u} [Ring R] [Algebra k R] [Module.Finite k R] {A B : R},
    Commute A B → e (A + B) = e A * e B
  /-- Anything commuting with `A` commutes with `e(A)`. -/
  commute : ∀ {R : Type u} [Ring R] [Algebra k R] [Module.Finite k R] {c A : R},
    Commute c A → Commute c (e A)
  /-- Naturality along `k`-algebra homomorphisms. -/
  map : ∀ {R S : Type u} [Ring R] [Algebra k R] [Module.Finite k R]
    [Ring S] [Algebra k S] [Module.Finite k S] (f : R →ₐ[k] S) (A : R), f (e A) = e (f A)

namespace HalfTwist

variable {k : Type v} [CommRing k] (E : HalfTwist.{u} k)
  {R : Type u} [Ring R] [Algebra k R] [Module.Finite k R]

theorem mul_neg (A : R) : E.e A * E.e (-A) = 1 := by
  rw [← E.add (Commute.refl A).neg_right, add_neg_cancel, E.zero]

theorem neg_mul (A : R) : E.e (-A) * E.e A = 1 := by
  rw [← E.add (Commute.refl A).neg_left, neg_add_cancel, E.zero]

end HalfTwist

/-- An **evaluated Drinfeld associator** over `k`: a half-twist `e` and a rule `Φ(A, B)` on
admissible pairs, in every finite `k`-algebra of universe `u`, satisfying the associator laws. -/
structure Associator (k : Type v) [CommRing k] extends HalfTwist.{u} k where
  /-- Admissibility of an argument. -/
  Adm : ∀ {R : Type u} [Ring R] [Algebra k R] [Module.Finite k R], R → Prop
  /-- Every non-resonant element is admissible. -/
  adm_of_nonResonant : ∀ {R : Type u} [Ring R] [Algebra k R] [Module.Finite k R]
    {A : R}, NonResonant A → Adm A
  /-- The associator. -/
  Φ : ∀ {R : Type u} [Ring R] [Algebra k R] [Module.Finite k R] (A B : R), Adm A → Adm B → R
  /-- Inversion: `Φ(B, A) Φ(A, B) = 1 = Φ(A, B) Φ(B, A)`. -/
  swap_mul : ∀ {R : Type u} [Ring R] [Algebra k R] [Module.Finite k R]
    (A B : R) (hA : Adm A) (hB : Adm B), Φ B A hB hA * Φ A B hA hB = 1 ∧
      Φ A B hA hB * Φ B A hB hA = 1
  /-- Unit: `Φ(0, B) = 1`. -/
  zero_left : ∀ {R : Type u} [Ring R] [Algebra k R] [Module.Finite k R]
    (B : R) (h0 : Adm (0 : R)) (hB : Adm B), Φ 0 B h0 hB = 1
  /-- Central shift on the right argument. -/
  shift_right : ∀ {R : Type u} [Ring R] [Algebra k R] [Module.Finite k R]
    (A B z : R) (hA : Adm A) (hB : Adm B) (hBz : Adm (B + z)), Commute z A → Commute z B →
      Φ A (B + z) hA hBz = Φ A B hA hB
  /-- Anything commuting with both arguments commutes with the associator. -/
  commute_Φ : ∀ {R : Type u} [Ring R] [Algebra k R] [Module.Finite k R]
    {c A B : R} (hA : Adm A) (hB : Adm B), Commute c A → Commute c B → Commute c (Φ A B hA hB)
  /-- Naturality along `k`-algebra homomorphisms. -/
  map_Φ : ∀ {R S : Type u} [Ring R] [Algebra k R] [Module.Finite k R]
    [Ring S] [Algebra k S] [Module.Finite k S] (f : R →ₐ[k] S)
    (A B : R) (hA : Adm A) (hB : Adm B) (hfA : Adm (f A)) (hfB : Adm (f B)),
      f (Φ A B hA hB) = Φ (f A) (f B) hfA hfB
  /-- The pentagon, in Drinfeld's coproduct form, on residues with the infinitesimal braid
  relations. -/
  pentagon : ∀ {R : Type u} [Ring R] [Algebra k R] [Module.Finite k R]
    (t : Res R), t.Rel → ∀ (h12 : Adm t.t12) (h23 : Adm t.t23) (h34 : Adm t.t34)
    (_h123 : Adm t.T123) (_h234 : Adm t.T234) (h1213 : Adm (t.t12 + t.t13))
    (h2434 : Adm (t.t24 + t.t34)) (h2324 : Adm (t.t23 + t.t24)) (h1323 : Adm (t.t13 + t.t23)),
    Φ t.t23 t.t34 h23 h34 * Φ (t.t12 + t.t13) (t.t24 + t.t34) h1213 h2434 *
        Φ t.t12 t.t23 h12 h23 =
      Φ t.t12 (t.t23 + t.t24) h12 h2324 * Φ (t.t13 + t.t23) t.t34 h1323 h34
  /-- The hexagon in central form. -/
  hexagon : ∀ {R : Type u} [Ring R] [Algebra k R] [Module.Finite k R]
    (A B C' : R) (hA : Adm A) (hB : Adm B) (hC' : Adm C'), Adm (-A - B) →
    Commute (A + B + C') A → Commute (A + B + C') B → Commute (A + B + C') C' →
    e A * Φ C' A hC' hA * e C' * Φ B C' hB hC' * e B * Φ A B hA hB = e (A + B + C')

namespace Associator

variable {k : Type v} [CommRing k] (Ψ : Associator.{u} k)
  {R : Type u} [Ring R] [Algebra k R] [Module.Finite k R]

/-- `Φ` depends only on its arguments, not on the admissibility proofs. -/
theorem Φ_congr {A A' B B' : R} (eA : A = A') (eB : B = B') (hA : Ψ.Adm A) (hB : Ψ.Adm B)
    (hA' : Ψ.Adm A') (hB' : Ψ.Adm B') : Ψ.Φ A B hA hB = Ψ.Φ A' B' hA' hB' := by
  subst eA eB; rfl

/-- Central shift on the left argument, derived from `shift_right` and `swap_mul`. -/
theorem shift_left (A B z : R) (hA : Ψ.Adm A) (hB : Ψ.Adm B) (hAz : Ψ.Adm (A + z))
    (hzA : Commute z A) (hzB : Commute z B) : Ψ.Φ (A + z) B hAz hB = Ψ.Φ A B hA hB := by
  have h := Ψ.shift_right B A z hB hA hAz hzB hzA
  have i1 := (Ψ.swap_mul (A + z) B hAz hB).2
  have i2 := (Ψ.swap_mul A B hA hB).1
  rw [h] at i1
  calc _ = Ψ.Φ (A + z) B hAz hB * (Ψ.Φ B A hB hA * Ψ.Φ A B hA hB) := by rw [i2, mul_one]
    _ = _ := by rw [← mul_assoc, i1, one_mul]

/-- `Φ(A, 0) = 1`, derived from `zero_left` and `swap_mul`. -/
theorem zero_right (A : R) (hA : Ψ.Adm A) (h0 : Ψ.Adm (0 : R)) : Ψ.Φ A 0 hA h0 = 1 := by
  have i := (Ψ.swap_mul A 0 hA h0).1
  rw [Ψ.zero_left] at i
  simpa using i

/-- `Φ(A, B)` is a unit. -/
theorem isUnit (A B : R) (hA : Ψ.Adm A) (hB : Ψ.Adm B) : IsUnit (Ψ.Φ A B hA hB) :=
  ⟨⟨_, _, (Ψ.swap_mul A B hA hB).2, (Ψ.swap_mul A B hA hB).1⟩, rfl⟩

/-- If `A` and `B` commute, `Φ(A, B) = 1`: shift `B` away to `0` (with `z = −B`), then use
the unit law. -/
theorem eq_one_of_commute (A B : R) (hA : Ψ.Adm A) (hB : Ψ.Adm B) (h0 : Ψ.Adm (0 : R))
    (hAB : Commute A B) : Ψ.Φ A B hA hB = 1 := by
  have hB0 : Ψ.Adm (B + -B) := by simpa using h0
  have := Ψ.shift_right A B (-B) hA hB hB0 hAB.symm.neg_left (Commute.refl B).neg_left
  rw [← this, Ψ.Φ_congr rfl (add_neg_cancel B) hA hB0 hA h0]
  exact Ψ.zero_right A hA h0

/-- `Φ(A, B)` for non-resonant `A, B`. -/
def ΦN (A B : R) (hA : NonResonant A) (hB : NonResonant B) : R :=
  Ψ.Φ A B (Ψ.adm_of_nonResonant hA) (Ψ.adm_of_nonResonant hB)

theorem ΦN_congr {A A' B B' : R} (eA : A = A') (eB : B = B') (hA : NonResonant A)
    (hB : NonResonant B) (hA' : NonResonant A') (hB' : NonResonant B') :
    Ψ.ΦN A B hA hB = Ψ.ΦN A' B' hA' hB' := by
  subst eA eB; rfl

theorem ΦN_swap_mul (A B : R) (hA : NonResonant A) (hB : NonResonant B) :
    Ψ.ΦN B A hB hA * Ψ.ΦN A B hA hB = 1 ∧ Ψ.ΦN A B hA hB * Ψ.ΦN B A hB hA = 1 :=
  Ψ.swap_mul A B _ _

theorem ΦN_zero_left (B : R) (h0 : NonResonant (0 : R)) (hB : NonResonant B) :
    Ψ.ΦN 0 B h0 hB = 1 :=
  Ψ.zero_left B _ _

theorem ΦN_shift_right (A B z : R) (hA : NonResonant A) (hB : NonResonant B)
    (hBz : NonResonant (B + z)) (hzA : Commute z A) (hzB : Commute z B) :
    Ψ.ΦN A (B + z) hA hBz = Ψ.ΦN A B hA hB :=
  Ψ.shift_right A B z _ _ _ hzA hzB

theorem ΦN_shift_left (A B z : R) (hA : NonResonant A) (hB : NonResonant B)
    (hAz : NonResonant (A + z)) (hzA : Commute z A) (hzB : Commute z B) :
    Ψ.ΦN (A + z) B hAz hB = Ψ.ΦN A B hA hB :=
  Ψ.shift_left A B z _ _ _ hzA hzB

theorem commute_ΦN {c A B : R} (hA : NonResonant A) (hB : NonResonant B) (hcA : Commute c A)
    (hcB : Commute c B) : Commute c (Ψ.ΦN A B hA hB) :=
  Ψ.commute_Φ _ _ hcA hcB

theorem map_ΦN {S : Type u} [Ring S] [Algebra k S] [Module.Finite k S]
    (f : R →ₐ[k] S) (A B : R) (hA : NonResonant A) (hB : NonResonant B)
    (hfA : NonResonant (f A)) (hfB : NonResonant (f B)) :
    f (Ψ.ΦN A B hA hB) = Ψ.ΦN (f A) (f B) hfA hfB :=
  Ψ.map_Φ f A B _ _ _ _

theorem pentagon_drinfeldN (t : Res R) (h : t.Rel) (h12 : NonResonant t.t12)
    (h23 : NonResonant t.t23) (h34 : NonResonant t.t34) (h123 : NonResonant t.T123)
    (h234 : NonResonant t.T234) (h1213 : NonResonant (t.t12 + t.t13))
    (h2434 : NonResonant (t.t24 + t.t34)) (h2324 : NonResonant (t.t23 + t.t24))
    (h1323 : NonResonant (t.t13 + t.t23)) :
    Ψ.ΦN t.t23 t.t34 h23 h34 * Ψ.ΦN (t.t12 + t.t13) (t.t24 + t.t34) h1213 h2434 *
        Ψ.ΦN t.t12 t.t23 h12 h23 =
      Ψ.ΦN t.t12 (t.t23 + t.t24) h12 h2324 * Ψ.ΦN (t.t13 + t.t23) t.t34 h1323 h34 :=
  Ψ.pentagon t h _ _ _ (Ψ.adm_of_nonResonant h123) (Ψ.adm_of_nonResonant h234) _ _ _ _

theorem hexagon_centralN (A B C' : R) (hA : NonResonant A) (hB : NonResonant B)
    (hC' : NonResonant C') (hC : NonResonant (-A - B))
    (hTA : Commute (A + B + C') A) (hTB : Commute (A + B + C') B)
    (hTC : Commute (A + B + C') C') :
    Ψ.e A * Ψ.ΦN C' A hC' hA * Ψ.e C' * Ψ.ΦN B C' hB hC' * Ψ.e B * Ψ.ΦN A B hA hB =
      Ψ.e (A + B + C') :=
  Ψ.hexagon A B C' _ _ _ (Ψ.adm_of_nonResonant hC) hTA hTB hTC

/-- The hexagon rearranged, for any associator (for `Φ_KZ`,
`KZHexagonCentral.hexagon_rearranged`). -/
theorem hexagon_rearrangedN (A B C : R) (hA : NonResonant A) (hB : NonResonant B)
    (hC : NonResonant C) (hTA : Commute (A + B + C) A) (hTB : Commute (A + B + C) B)
    (hTC : Commute (A + B + C) C)
    (H : Ψ.e A * Ψ.ΦN C A hC hA * Ψ.e C * Ψ.ΦN B C hB hC * Ψ.e B * Ψ.ΦN A B hA hB =
      Ψ.e (A + B + C)) :
    Ψ.ΦN B C hB hC * Ψ.e (-(A + C)) * Ψ.ΦN A B hA hB =
      Ψ.e (-C) * Ψ.ΦN A C hA hC * Ψ.e (-A) := by
  set T := A + B + C with hT
  have hBAC : Commute B (A + C) := by
    have : A + C = T - B := by rw [hT]; abel
    rw [this]; exact (hTB.symm).sub_right (Commute.refl B)
  have heB : Ψ.e B = Ψ.e T * Ψ.e (-(A + C)) := by
    have : T = B + (A + C) := by rw [hT]; abel
    rw [this, Ψ.add hBAC, mul_assoc, Ψ.mul_neg, mul_one]
  have hinv := (Ψ.ΦN_swap_mul A C hA hC).2
  have H2 : Ψ.ΦN B C hB hC * Ψ.e B * Ψ.ΦN A B hA hB =
      Ψ.e (-C) * Ψ.ΦN A C hA hC * Ψ.e (-A) * Ψ.e T := by
    rw [← H]
    simp only [mul_assoc]
    rw [← mul_assoc (Ψ.e (-A)) (Ψ.e A), Ψ.neg_mul, one_mul, ← mul_assoc (Ψ.ΦN A C hA hC),
      hinv, one_mul, ← mul_assoc (Ψ.e (-C)) (Ψ.e C), Ψ.neg_mul, one_mul]
  have cT : ∀ {X : R}, Commute T X → Commute (Ψ.e T) X := fun h => (Ψ.commute h.symm).symm
  have c1 : Commute (Ψ.e T) (Ψ.ΦN B C hB hC) := cT (Ψ.commute_ΦN hB hC hTB hTC)
  have c2 : Commute (Ψ.e T) (Ψ.e (-C)) := cT (Ψ.commute hTC.neg_right)
  have c3 : Commute (Ψ.e T) (Ψ.ΦN A C hA hC) := cT (Ψ.commute_ΦN hA hC hTA hTC)
  have c4 : Commute (Ψ.e T) (Ψ.e (-A)) := cT (Ψ.commute hTA.neg_right)
  rw [heB] at H2
  have H3 : Ψ.e T * (Ψ.ΦN B C hB hC * Ψ.e (-(A + C)) * Ψ.ΦN A B hA hB) =
      Ψ.e T * (Ψ.e (-C) * Ψ.ΦN A C hA hC * Ψ.e (-A)) := by
    calc Ψ.e T * (Ψ.ΦN B C hB hC * Ψ.e (-(A + C)) * Ψ.ΦN A B hA hB)
        = Ψ.ΦN B C hB hC * (Ψ.e T * Ψ.e (-(A + C))) * Ψ.ΦN A B hA hB := by
          rw [← mul_assoc, ← mul_assoc, c1.eq, mul_assoc (Ψ.ΦN B C hB hC)]
      _ = Ψ.e (-C) * Ψ.ΦN A C hA hC * Ψ.e (-A) * Ψ.e T := by rw [← H2]
      _ = _ := by
          rw [mul_assoc (Ψ.e (-C) * Ψ.ΦN A C hA hC), ← c4.eq, ← mul_assoc,
            mul_assoc (Ψ.e (-C)), ← c3.eq, ← mul_assoc, ← c2.eq]; simp only [mul_assoc]
  have hu : Ψ.e (-T) * Ψ.e T = 1 := Ψ.neg_mul T
  calc _ = Ψ.e (-T) * (Ψ.e T * (Ψ.ΦN B C hB hC * Ψ.e (-(A + C)) * Ψ.ΦN A B hA hB)) := by
        rw [← mul_assoc, hu, one_mul]
    _ = _ := by rw [H3, ← mul_assoc, hu, one_mul]

section Product

variable {R' : Type u} [Ring R'] [Algebra k R'] [Module.Finite k R']

/-- On a product algebra the associator is computed in each factor. -/
theorem ΦN_prod (A B : R) (A' B' : R') (hA : NonResonant A) (hB : NonResonant B)
    (hA' : NonResonant A') (hB' : NonResonant B') (hAA : NonResonant ((A, A') : R × R'))
    (hBB : NonResonant ((B, B') : R × R')) :
    Ψ.ΦN ((A, A') : R × R') (B, B') hAA hBB = (Ψ.ΦN A B hA hB, Ψ.ΦN A' B' hA' hB') := by
  ext
  · exact Ψ.map_ΦN (AlgHom.fst k R R') ((A, A') : R × R') (B, B') hAA hBB hA hB
  · exact Ψ.map_ΦN (AlgHom.snd k R R') ((A, A') : R × R') (B, B') hAA hBB hA' hB'

end Product

section Intertwine

variable {V W : Type u} [AddCommGroup V] [Module k V] [Module.Free k V] [Module.Finite k V]
  [AddCommGroup W] [Module k W] [Module.Free k W] [Module.Finite k W]

/-- The block-diagonal embedding `End V × End W → End (V × W)`. -/
def blockEnd (k : Type v) [CommRing k] (V W : Type u) [AddCommGroup V] [Module k V]
    [AddCommGroup W] [Module k W] :
    Module.End k V × Module.End k W →ₐ[k] Module.End k (V × W) where
  toFun X := LinearMap.prodMap X.1 X.2
  map_one' := by ext <;> simp
  map_mul' X Y := by ext <;> simp
  map_zero' := by ext <;> simp
  map_add' X Y := by ext <;> simp
  commutes' r := by ext <;> simp [Module.algebraMap_end_apply]

/-- **The associator intertwines**: if a linear map `T : V → W` carries `A` to `A'` and `B` to
`B'`, it carries `Φ(A, B)` to `Φ(A', B')`. Naturality along the two projections and the block
embedding computes `Φ` on block-diagonal operators; the off-diagonal operator `(v, w) ↦ (0, T v)`
commutes with those of `(A, A')` and `(B, B')`, hence with `Φ`. -/
theorem ΦN_intertwine (A B : Module.End k V) (A' B' : Module.End k W) (T : V →ₗ[k] W)
    (hTA : T ∘ₗ A = A' ∘ₗ T) (hTB : T ∘ₗ B = B' ∘ₗ T)
    (hA : NonResonant A) (hB : NonResonant B) (hA' : NonResonant A') (hB' : NonResonant B')
    (hAA : NonResonant ((A, A') : Module.End k V × Module.End k W))
    (hBB : NonResonant ((B, B') : Module.End k V × Module.End k W))
    (hDA : NonResonant (blockEnd k V W (A, A'))) (hDB : NonResonant (blockEnd k V W (B, B'))) :
    T ∘ₗ Ψ.ΦN A B hA hB = Ψ.ΦN A' B' hA' hB' ∘ₗ T := by
  let off : Module.End k (V × W) := LinearMap.inr k V W ∘ₗ T ∘ₗ LinearMap.fst k V W
  have cA : Commute off (blockEnd k V W (A, A')) := by
    refine LinearMap.ext fun x => Prod.ext ?_ (LinearMap.congr_fun hTA x.1)
    simp [off, blockEnd]
  have cB : Commute off (blockEnd k V W (B, B')) := by
    refine LinearMap.ext fun x => Prod.ext ?_ (LinearMap.congr_fun hTB x.1)
    simp [off, blockEnd]
  have hc := Ψ.commute_ΦN hDA hDB cA cB
  rw [← Ψ.map_ΦN (blockEnd k V W) _ _ hAA hBB hDA hDB, Ψ.ΦN_prod A B A' B' hA hB hA' hB'] at hc
  refine LinearMap.ext fun v => ?_
  have h := congrArg Prod.snd (LinearMap.congr_fun hc.eq (v, 0))
  simpa [off, blockEnd] using h

end Intertwine

end Associator

end QOU.KZ.FiniteAssociator
