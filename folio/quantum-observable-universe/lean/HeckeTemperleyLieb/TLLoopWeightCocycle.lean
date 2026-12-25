import HeckeTemperleyLieb.RTL.LoopsAssoc
import Mathlib.Algebra.DualNumber

/-!
# The loop-weight derivative of Temperley–Lieb composition is a Hochschild 2-cocycle

Composition in the rectangular Temperley–Lieb category stacks planar matchings and multiplies by
`δ` for every closed loop: `d₁ d₂ = δ^L d₀` (`RTL.compLin`). Differentiating in the loop weight
gives the **marked-circle cochain**

  `Φ_δ(d₁, d₂) = L δ^{L−1} d₀`  when `d₁ d₂ = δ^L d₀`,

extended bilinearly (`Phi`). This file proves, over every commutative ring and for every `δ`,
that `Φ_δ` satisfies the Hochschild 2-cocycle identity

  `Φ(f, g) h + Φ(f g, h) = f Φ(g, h) + Φ(f, g h)`

for all composable `f, g, h` (`phi_cocycle`), in particular on each endomorphism algebra
`End(n) ≅ TL_n(δ)`.

## Proof

Work over the dual numbers `K[ε]` with loop weight `δ + ε`. Since `(δ + ε)^L = δ^L + L δ^{L−1} ε`,
the `ε`-part of stacking two diagrams is `Φ_δ` (`snd_coef`). The ring-level associativity theorem
`RTL.Assoc.compLin_assoc_all`, applied over `K[ε]` to three morphisms with no `ε`-part, has as its
`ε`-part exactly the cocycle identity. No combinatorics beyond the existing associativity is used.

## Not proved here

Whether `[Φ_δ]` vanishes in `HH²`. At generic `q` every 2-cocycle of `TL_n(δ)` is a coboundary
(`KaroubiTLRigidity`). At a root of unity with `δ ≠ 0` and `ord(q²) ≥ 3`, `[Φ_δ]` is reported
nonzero on every nonsemisimple block, and `HH²` of the block is spanned by it, in V. Lopatkin,
arXiv:2611.04022 (2026), Theorems 1.2 and 19.4. That preprint is not yet refereed, and its
result is not formalized here.

No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLLoopWeightCocycle

open RTL RTL.Assoc TrivSqZeroExt

variable {K : Type*} [CommRing K] (δ : K)

/-- The loop-weight derivative of the stacking coefficient: `L δ^{L−1}` if stacking gives `e`
with `L` loops. -/
def coefD {n m k : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k) (e : TLDiagram n k) : K :=
  match d1.comp d2 with
  | some (e', L) => if e' = e then (L : K) * δ ^ (L - 1) else 0
  | none => 0

/-- **The marked-circle cochain** `Φ_δ`, extended bilinearly from diagrams. -/
def Phi {n m k : ℕ} (f : Hom (𝕜 := K) n m) (g : Hom (𝕜 := K) m k) : Hom (𝕜 := K) n k :=
  fun e => ∑ d1, ∑ d2, f d1 * g d2 * coefD δ d1 d2 e

/-- The loop weight `δ + ε` over the dual numbers. -/
abbrev δε : DualNumber K := inl δ + DualNumber.eps

theorem fst_pow_δε (L : ℕ) : fst (δε δ ^ L) = δ ^ L := by
  rw [fst_pow]; simp

theorem snd_pow_δε (L : ℕ) : snd (δε δ ^ L) = (L : K) * δ ^ (L - 1) := by
  induction L with
  | zero => simp
  | succ L ih =>
    rw [pow_succ, snd_mul, fst_pow_δε, ih]
    simp only [snd_add, snd_inl, DualNumber.snd_eps, fst_add, fst_inl, DualNumber.fst_eps,
      smul_eq_mul, MulOpposite.smul_eq_mul_unop, MulOpposite.unop_op, zero_add, add_zero,
      mul_one, Nat.cast_succ, Nat.add_sub_cancel]
    cases L with
    | zero => simp
    | succ L => simp only [Nat.add_sub_cancel, pow_succ]; ring

theorem fst_coef {n m k : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k) (e : TLDiagram n k) :
    fst (coef (δε δ) d1 d2 e) = coef δ d1 d2 e := by
  unfold coef; rcases d1.comp d2 with _ | ⟨e', L⟩
  · simp
  · dsimp only; split_ifs <;> simp

theorem snd_coef {n m k : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k) (e : TLDiagram n k) :
    snd (coef (δε δ) d1 d2 e) = coefD δ d1 d2 e := by
  unfold coef coefD; rcases d1.comp d2 with _ | ⟨e', L⟩
  · simp
  · dsimp only; split_ifs <;> simp

/-- Componentwise parts of a morphism over `K[ε]`. -/
def F0 {n m : ℕ} (F : Hom (𝕜 := DualNumber K) n m) : Hom (𝕜 := K) n m := fun d => fst (F d)
/-- The `ε`-part of a morphism over `K[ε]`. -/
def F1 {n m : ℕ} (F : Hom (𝕜 := DualNumber K) n m) : Hom (𝕜 := K) n m := fun d => snd (F d)

theorem F0_compLin {n m k : ℕ} (F : Hom (𝕜 := DualNumber K) n m) (G : Hom (𝕜 := DualNumber K) m k) :
    F0 (compLin (δε δ) F G) = compLin δ (F0 F) (F0 G) := by
  funext e
  simp only [F0, compLin, fst_sum, fst_mul, fst_coef]

theorem F1_compLin {n m k : ℕ} (F : Hom (𝕜 := DualNumber K) n m) (G : Hom (𝕜 := DualNumber K) m k) :
    F1 (compLin (δε δ) F G) =
      compLin δ (F0 F) (F1 G) + compLin δ (F1 F) (F0 G) + Phi δ (F0 F) (F0 G) := by
  funext e
  simp only [F0, F1, compLin, Phi, Pi.add_apply, snd_sum, snd_mul, fst_mul, fst_coef, snd_coef,
    smul_eq_mul, MulOpposite.smul_eq_mul_unop, MulOpposite.unop_op, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
  ring

/-- A morphism over `K` seen over `K[ε]`, with no `ε`-part. -/
def lift {n m : ℕ} (f : Hom (𝕜 := K) n m) : Hom (𝕜 := DualNumber K) n m := fun d => inl (f d)

@[simp] theorem F0_lift {n m : ℕ} (f : Hom (𝕜 := K) n m) : F0 (lift f) = f := by
  funext d; simp [F0, lift]

@[simp] theorem F1_lift {n m : ℕ} (f : Hom (𝕜 := K) n m) : F1 (lift f) = 0 := by
  funext d; simp [F1, lift]

theorem compLin_zero_left {n m k : ℕ} (g : Hom (𝕜 := K) m k) :
    compLin δ (0 : Hom (𝕜 := K) n m) g = 0 := by
  funext e; simp [compLin]

theorem compLin_zero_right {n m k : ℕ} (f : Hom (𝕜 := K) n m) :
    compLin δ f (0 : Hom (𝕜 := K) m k) = 0 := by
  funext e; simp [compLin]

/-- **The marked-circle cochain is a Hochschild 2-cocycle**, over every commutative ring and for
every loop weight `δ`: `Φ(f, g) h + Φ(f g, h) = f Φ(g, h) + Φ(f, g h)`. -/
theorem phi_cocycle {n m k l : ℕ} (f : Hom (𝕜 := K) n m) (g : Hom (𝕜 := K) m k)
    (h : Hom (𝕜 := K) k l) :
    compLin δ (Phi δ f g) h + Phi δ (compLin δ f g) h =
      compLin δ f (Phi δ g h) + Phi δ f (compLin δ g h) := by
  have hA := congrArg F1 (compLin_assoc_all (δε δ) (lift f) (lift g) (lift h))
  simp only [F1_compLin, F0_compLin, F0_lift, F1_lift, compLin_zero_left, compLin_zero_right,
    zero_add, add_zero] at hA
  linear_combination hA

end QOU.HeckeTemperleyLieb.TLLoopWeightCocycle
