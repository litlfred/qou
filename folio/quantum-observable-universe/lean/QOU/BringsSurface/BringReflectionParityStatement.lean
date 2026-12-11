import QOU.BringsSurface.BringReflectionParity
import QOU.Core.BringMaassTypes
import QOU.BringsSurface.BringMapAutomorphisms

/-!
# Reflection parity of Bring's surface: the full statement

`prop:bring-reflection-parity` in one declaration. The pieces are proved in
`BringReflectionParity.lean` (the reflection `T`, the free action of `c`, the flag triangle,
the boundary conditions, `H¹`, the vertex functions, the fourteen types) and in
`QOU/Core/BringMaassTypes.lean` (recovery of the fourteen multiplicities from the fourteen
quotient spectra). All finite; no empirical input.

The automorphism group of the *map* is proved to be `S₅ × ⟨c⟩` (`BringMapAutomorphisms.lean`,
`map_automorphisms`). What is **not** here, and is stated as a cited input in the block: that the
conformal automorphism group of Bring's *curve* is `S₅` (Riera–Rodríguez 1992, after
González–Rodríguez), from which `S₅ × ⟨c⟩` is the full isometry group, and that `c` is complex
conjugation on the curve.
-/

namespace QOU.Brings.ReflectionParity

open Equiv QOU.BringRegularMap QOU.Brings.S5Char QOU.Brings.HarmonicTypes

set_option maxRecDepth 100000

/-- **`prop:bring-reflection-parity`, the finite part.** -/
theorem reflection_parity_statement :
    -- the map automorphisms: `x ↦ g x` and `x ↦ g x T`, the group `S₅ × ⟨c⟩` of order `240`
    ((∀ f : Perm QOU.BringsSurface.BringMapChain.Dart,
        (f * QOU.BringsSurface.BringMapChain.σ = QOU.BringsSurface.BringMapChain.σ * f ∧
          f * QOU.BringsSurface.BringMapChain.α = QOU.BringsSurface.BringMapChain.α * f) ↔
        ∃ g, f = Equiv.mulLeft g)
      ∧ (∀ f : Perm QOU.BringsSurface.BringMapChain.Dart,
        f * QOU.BringsSurface.BringMapChain.σ = QOU.BringsSurface.BringMapChain.σ⁻¹ * f →
        f * QOU.BringsSurface.BringMapChain.α = QOU.BringsSurface.BringMapChain.α * f →
          ∃ g : Perm (Fin 5), ∀ x, f x = g * x * T)
      ∧ (Equiv.mulRight T * QOU.BringsSurface.BringMapChain.σ =
            QOU.BringsSurface.BringMapChain.σ⁻¹ * Equiv.mulRight T ∧
          Equiv.mulRight T * QOU.BringsSurface.BringMapChain.α =
            QOU.BringsSurface.BringMapChain.α * Equiv.mulRight T)
      ∧ Fintype.card QOU.BringsSurface.BringMapChain.Dart * 2 = 240)
    -- `T` and its uniqueness
    ∧ (T * S * T⁻¹ = S⁻¹ ∧ T * A * T⁻¹ = A ∧ T * T = 1 ∧
      ∀ t : Perm (Fin 5), t * S * t⁻¹ = S⁻¹ → t * A * t⁻¹ = A → t * t = 1 → t = T)
    -- 1. `c` fixes no cell; `χ(B/c) = −3`; no real point
    ∧ (T ∉ vStab ∧ (T ≠ 1 ∧ T ≠ A) ∧ T * A ∉ fStab)
    ∧ (30 / 2 : ℤ) - 60 / 2 + 24 / 2 = -3
    ∧ (∀ x : Fin 5 → ℚ, x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2 + x 3 ^ 2 + x 4 ^ 2 = 0 → ∀ i, x i = 0)
    -- 2. the flag triangle and its boundary conditions
    ∧ (T * T = 1 ∧ (S * T) * (S * T) = 1 ∧ (A * T) * (A * T) = 1 ∧
      T * (S * T) = S⁻¹ ∧ T * (A * T) = A ∧ (S * T) * (A * T) = S * A)
    ∧ (Perm.sign T = -1 ∧ Perm.sign (S * T) = 1 ∧ Perm.sign (A * T) = 1)
    -- 3. `H¹`, the vertex functions, and the fourteen types
    ∧ (fun i => (1 : ℤ) + (-1) - (revC0 i - revC1 i + revC2 i)) = (fun _ => 0)
    ∧ (fun i => 2 * chiTriv i - (chiC0 i - chiC1 i + chiC2 i)) = (fun i => 2 * chi2111 i)
    ∧ chiC0 = (fun i => chiTriv i + chiStd i + chi2111 i + chi32 i + 2 * chi221 i + chi311 i)
    ∧ (List.finRange 7).map (fun r => inner revC0 (irr r)) = [120, 0, 120, -120, 120, 0, -120]
    ∧ (∀ (f₀ f₁ : Fin 7 → ℚ) (i : Fin 7),
        combo (fun r => pairQ (fun j => f₀ j + f₁ j) r / 240) i +
            combo (fun r => pairQ (fun j => f₀ j - f₁ j) r / 240) i = f₀ i ∧
          combo (fun r => pairQ (fun j => f₀ j + f₁ j) r / 240) i -
            combo (fun r => pairQ (fun j => f₀ j - f₁ j) r / 240) i = f₁ i)
    ∧ (∀ a b : Fin 7 → ℚ, (∀ i, combo a i + combo b i = 0) → (∀ i, combo a i - combo b i = 0) →
        a = 0 ∧ b = 0)
    -- 4. recovery from the fourteen quotient spectra
    ∧ (∀ {Λ : Type} (D : QOU.Transcendental.Brings.MaassTypes.ParitySpectrum Λ) (l : Λ),
        recoveryMatrix.mulVec (D.nonorientableMult l)
            = D.plus l ∧
          recoveryMatrix.mulVec
            (D.orientableMult l - D.nonorientableMult l) = D.minus l) :=
  ⟨QOU.BringsSurface.BringMapAutomorphisms.map_automorphisms,
    ⟨T_inverts_S, T_fixes_A, T_involutive, T_unique⟩,
    ⟨c_fixes_no_vertex, c_fixes_no_edge, c_fixes_no_face⟩, quotient_by_c_euler,
    no_real_points, triangle_reflections, triangle_parities, hopf_trace_h1_reversing,
    hopf_trace_h1, vertex_functions_decomposition, vertex_parity, parity_split, parity_unique,
    fun D l => QOU.Transcendental.Brings.MaassTypes.parity_types_from_quotient_spectra D l⟩

end QOU.Brings.ReflectionParity
