import QOU.Transcendental.SolovayKitaev.TangentComplex.MemTangentSpaceOfMemSpan

/-!
# conj mem cspan

One step of `TangentComplex.lean`.

Archimedean step: T3 `conj_mem_cspan`
-/

namespace QOU.InformationTheory

open Complex

variable {𝓡 : Type*} [CStarAlgebra 𝓡] [Nontrivial 𝓡] {K : Subgroup (unitary 𝓡)}

theorem conj_mem_cspan {Z : 𝓡} (hZ : Z ∈ cspan K) {h : unitary 𝓡}
    (hh : ∀ g ∈ K, h * g * h⁻¹ ∈ K) : (h : 𝓡) * Z * star (h : 𝓡) ∈ cspan K := by
  obtain ⟨X, hX, Y, hY, rfl⟩ := Submodule.mem_span_real.1 hZ
  refine Submodule.mem_span_real.2 ⟨_, conj_mem_tangentSpace_of_normal hX hh, _,
    conj_mem_tangentSpace_of_normal hY hh, ?_⟩
  simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm]

end QOU.InformationTheory
