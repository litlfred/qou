import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Ring.Hom.Defs
import QOU.Nuclear.OneSidedVertexNormalisation

/-!
# Weak vertex exponent: connected (product) reading versus fused (composed) reading

Bean `qou-7kxf`. Scope (a): this file does not supply an instance of
`OneSidedVertexNormalised 2`; the per-vertex Gibbs factor stays a hypothesis.

What it proves, over generic rings:

* `char_connected_factor`: a one-dimensional representation `χ` (a ring hom) of the connected
  part `D₁⋯D_k` of a product of vertex words (PR #14068: the connected part is the product of
  departures) is `f ^ k · Π δⱼ` when each `χ Dⱼ = f · δⱼ`. A per-vertex scalar factor therefore
  enters with exponent equal to the number of factors in the connected part: the product
  reading `(1+o)^-k`.
* `fused_factor_eq_composed`: if instead the two weights are fused into one vertex of weight
  `q·q`, the "symmetric average over right weight" factor of that single vertex obeys
  `f·(1+o)² = 1 + o²`, i.e. it is the composed-rapidity reading, off the product reading by
  exactly `1 + o²`.

So exponent 2 for the two-vertex charged-current process is the statement that the process is
the connected part of two vertices (connected h-order 2) rather than one fused vertex of doubled
writhe (h-order 1). Granting the per-vertex factor, that decides between the two existing classes.

-- Ref: [leitner2026] docs/audits/2026-12-13-weak-vertex-exponent-connected.md
-/

namespace QOU.Nuclear.WeakVertexExponentConnected

/-- A one-dimensional representation of the connected part multiplies the per-vertex factors. -/
theorem char_connected_factor {A R : Type*} [Ring A] [CommRing R] (χ : A →+* R) (f : R) :
    ∀ l : List (A × R), (∀ p ∈ l, χ p.1 = f * p.2) →
      χ (l.map Prod.fst).prod = f ^ l.length * (l.map Prod.snd).prod
  | [], _ => by simp
  | (D, δ) :: l, h => by
    have hD : χ D = f * δ := h (D, δ) (List.mem_cons_self ..)
    have hl : ∀ p ∈ l, χ p.1 = f * p.2 := fun p hp => h p (List.mem_cons_of_mem _ hp)
    simp only [List.map_cons, List.prod_cons, map_mul, List.length_cons, hD,
      char_connected_factor χ f l hl, pow_succ]
    ring

/-- Fused vertex: the per-vertex factor of a single vertex of weight `q·q`
(`f·(2q²) = q² + qi²`) satisfies `f·(1+o)² = 1 + o²`: the composed-rapidity reading. -/
theorem fused_factor_eq_composed {R : Type*} [CommRing R] [NoZeroDivisors R]
    (q qi o o12 f : R) (ho : o * (q + qi) = q - qi)
    (h12 : o12 * (q * q + qi * qi) = q * q - qi * qi)
    (hs : (q + qi) * (q + qi) ≠ 0) (hs2 : q * q + qi * qi ≠ 0)
    (hf : f * (2 * (q * q)) = q * q + qi * qi) :
    f * (1 + o) ^ 2 = 1 + o ^ 2 := by
  have hd : o12 * (1 + o * o) = o + o :=
    QOU.Nuclear.OneSidedVertexNormalisation.velocity_addition q qi q qi o o o12 ho ho h12 hs
  have hf1 : f * (1 + o12) = 1 :=
    QOU.Nuclear.OneSidedVertexNormalisation.avg_over_right_mul (q * q) (qi * qi) o12 f h12 hf hs2
  linear_combination (1 + o ^ 2) * hf1 - f * hd

/-- Product reading for comparison: two separate vertices give `f₁·f₂·(1+o)² = 1`. -/
theorem product_factor {R : Type*} [CommRing R] [NoZeroDivisors R]
    (q qi o f : R) (ho : o * (q + qi) = q - qi) (hf : f * (2 * q) = q + qi) (hs : q + qi ≠ 0) :
    f * f * (1 + o) ^ 2 = 1 := by
  have h := QOU.Nuclear.OneSidedVertexNormalisation.avg_over_right_sq q qi o f ho hf hs
  linear_combination h

end QOU.Nuclear.WeakVertexExponentConnected
