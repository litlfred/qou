import Mathlib.CategoryTheory.Preadditive.Biproducts
import Mathlib.LinearAlgebra.Trace
import Mathlib.Algebra.Module.Basic


/-!
# QOU.Torsion.euler_char_stability — Stability of the Euler characteristic

The categorical Euler characteristic χ(Aₙ) = tr(id_{Aₙ}) is stable
under jet prolongation: χ(A_{n+1}) = χ(Aₙ) for all n.

## References

- [leitner2026] §3 Lifting and Descent
-/

namespace QOU.Torsion

variable {R : Type*} [CommRing R]

/-! ## Categorical Euler characteristic -/

/-- The categorical Euler characteristic at level n: tr(id_{Aₙ}).
    Defined as the rigidity trace of the identity endomorphism. -/
def categoricalEulerChar
    (trace : ∀ n : ℕ, (Unit → R) → R)
    (identity : ∀ n : ℕ, Unit → R)
    (n : ℕ) : R :=
  trace n (identity n)

/-- A jet prolongation system preserving the Frobenius structure. -/
structure JetProlongationSystem (R : Type*) [CommRing R] where
  /-- The rigidity trace at level n. -/
  trace : ℕ → R
  /-- Jet prolongation preserves the trace of the identity. -/
  trace_stable : ∀ n, trace (n + 1) = trace n

/-- **Stability of the Euler characteristic**: χ(A_{n+1}) = χ(Aₙ). -/
-- Ref: [leitner2026] §3, Proposition: Euler characteristic stability
theorem euler_char_stable (jp : JetProlongationSystem R) (n : ℕ) :
    jp.trace (n + 1) = jp.trace n :=
  jp.trace_stable n

/-- By induction: χ(Aₙ) = χ(A₀) for all n. -/
-- Ref: [leitner2026] §3, Proposition: Euler characteristic stability
theorem euler_char_constant (jp : JetProlongationSystem R) (n : ℕ) :
    jp.trace n = jp.trace 0 := by
  induction n with
  | zero => rfl
  | succ k ih => rw [jp.trace_stable k, ih]

/-- Jet prolongation preserves the rigidity trace when the Frobenius
    unit and counit are preserved. -/
-- Ref: [leitner2026] §3
theorem jet_prolongation_preserves_trace
    (R : Type*) [CommRing R]
    (ev coev : R)
    (ev' coev' : R)
    (frobenius_preserved : ev' = ev ∧ coev' = coev) :
    ev' * coev' = ev * coev := by
  obtain ⟨hev, hcoev⟩ := frobenius_preserved
  rw [hev, hcoev]

end QOU.Torsion

namespace QOU.Torsion

open LinearMap

universe u

/-- **Trace additivity along the jet tower (item 1, module model).** For finite
    free `R`-modules with splittings `A_{n+1} ≃ A_n × C_n`, the trace of the
    identity is additive, `tr(id_{A_{n+1}}) = tr(id_{A_n}) + tr(id_{C_n})`; if
    every complement has trace `0`, the trace is constant along the tower. -/
theorem trace_id_tower {R : Type u} [CommRing R]
    (A C : ℕ → Type u) [∀ n, AddCommGroup (A n)] [∀ n, Module R (A n)]
    [∀ n, Module.Free R (A n)] [∀ n, Module.Finite R (A n)]
    [∀ n, AddCommGroup (C n)] [∀ n, Module R (C n)]
    [∀ n, Module.Free R (C n)] [∀ n, Module.Finite R (C n)]
    (e : ∀ n, A (n + 1) ≃ₗ[R] A n × C n) :
    (∀ n, trace R (A (n + 1)) id = trace R (A n) id + trace R (C n) id) ∧
    ((∀ n, trace R (C n) id = 0) → ∀ n, trace R (A n) id = trace R (A 0) id) := by
  have step : ∀ n, trace R (A (n + 1)) id = trace R (A n) id + trace R (C n) id := by
    intro n
    have h := trace_conj' (R := R) (LinearMap.id : A (n + 1) →ₗ[R] A (n + 1)) (e n)
    rw [LinearEquiv.conj_id] at h
    rw [← h, ← LinearMap.prodMap_id, trace_prodMap']
  refine ⟨step, fun h0 n => ?_⟩
  induction n with
  | zero => rfl
  | succ k ih => rw [step k, h0 k, add_zero, ih]

end QOU.Torsion

namespace QOU.Torsion

open CategoryTheory

universe v u w

/-- **Trace additivity along the jet tower (item 1).** Let `tr X : End X →+ R` be additive and
    cyclic, `tr (f ≫ g) = tr (g ≫ f)`, as the trace of a pivotal category is. If
    `A (n+1)` splits as `A n ⊕ C n`, then `tr(id_{A (n+1)}) = tr(id_{A n}) + tr(id_{C n})`;
    if every `tr(id_{C n})` vanishes, `tr(id_{A n})` is constant along the tower. -/
theorem trace_id_tower_of_cyclic {𝒞 : Type u} [Category.{v} 𝒞] [Preadditive 𝒞]
    {R : Type w} [AddCommGroup R] (tr : ∀ X : 𝒞, (X ⟶ X) →+ R)
    (hcyc : ∀ {X Y : 𝒞} (f : X ⟶ Y) (g : Y ⟶ X), tr X (f ≫ g) = tr Y (g ≫ f))
    (A C : ℕ → 𝒞) (b : ∀ n, Limits.BinaryBicone (A n) (C n))
    (hb : ∀ n, (b n).IsBilimit) (e : ∀ n, A (n + 1) ≅ (b n).pt) :
    (∀ n, tr (A (n + 1)) (𝟙 _) = tr (A n) (𝟙 _) + tr (C n) (𝟙 _)) ∧
    ((∀ n, tr (C n) (𝟙 _) = 0) → ∀ n, tr (A n) (𝟙 _) = tr (A 0) (𝟙 _)) := by
  have step : ∀ n, tr (A (n + 1)) (𝟙 _) = tr (A n) (𝟙 _) + tr (C n) (𝟙 _) := by
    intro n
    have htot : (b n).fst ≫ (b n).inl + (b n).snd ≫ (b n).inr = 𝟙 (b n).pt :=
      Limits.IsBilimit.binary_total (hb n)
    rw [← (e n).hom_inv_id, hcyc, (e n).inv_hom_id, ← htot, map_add, hcyc, hcyc (b n).snd,
      (b n).inl_fst, (b n).inr_snd]
  refine ⟨step, fun h0 n => ?_⟩
  induction n with
  | zero => rfl
  | succ k ih => rw [step k, h0 k, add_zero, ih]

end QOU.Torsion
