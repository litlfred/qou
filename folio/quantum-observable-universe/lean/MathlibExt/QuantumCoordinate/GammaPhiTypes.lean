import MathlibExt.QuantumCoordinate.GammaPhi
import MathlibExt.PBWCrystal.SaitoBCF
import MathlibExt.PBWCrystal.SaitoADE

/-!
# `γ = Φ` for the simple types `A` to `F`

`koy_typeA`, …, `koy_typeF`: for each Cartan matrix `A_n`, `B_n`, `C_n`, `D_n`, `E_6`, `E_7`, `E_8`, `F_4` and any two reduced words of the longest element,
there is exactly one normalised intertwiner `Φ` of the two Fock representations, and its matrix is the transition matrix of the two PBW
bases (`Koy`). Each is an instance of `existsUnique_phi` and `gamma_eq_phi`; the definiteness of the forms is known.

-- Ref: [kuniba-okado-yamada2013] Thm 5
-/

set_option autoImplicit false

namespace MathlibExt.QuantumCoordinate

open QuantumWeight QuantumWeight.PBWCrystal UqSl2Mod
open QuantumWeight.PBWCrystal.Lusztig (Laced Lab PP laced_typeA laced_typeB laced_typeC laced_typeD laced_typeE laced_typeF posDef_typeA posDef_typeB
  posDef_typeC posDef_typeD posDef_typeE posDef_typeF typeA typeB typeC typeD typeE typeF)
open QuantumWeight.PBWCrystal.Weyl (PosDef Long)

variable {K : Type*} [CommRing K] {q : Kˣ}

/-- The statement for one Cartan matrix: `Φ` exists, is unique, and its matrix expresses the PBW basis of `w'` in that of `w`. -/
def Koy {I : Type*} [Fintype I] [DecidableEq I] {C : SymmCartan I} (hC : Laced C) (G : Gen q) (H : PosDef C) : Prop :=
  ∀ {w w' : List I} (hw : Long C w), Long C w' → ∃ Φ : (Lab w →₀ K) →ₗ[K] (Lab w' →₀ K),
    (∀ Ψ, IsPhi G C w w' Ψ ↔ Ψ = Φ) ∧ ∀ (a : Lab w) (b : Lab w'), (ppBasis hC G H hw).repr (PP hC G.good b.1) a = Φ (ket a) b

theorem koy {I : Type*} [Fintype I] [DecidableEq I] {C : SymmCartan I} (hC : Laced C) (G : Gen q) (H : PosDef C) : Koy hC G H := by
  intro w w' hw hw'
  refine ⟨phi hC G H hw hw', fun Ψ => ⟨fun h => isPhi_unique hC G H hw h (isPhi_phi hC G H hw hw'), ?_⟩, gamma_eq_phi hC G H hw hw' (isPhi_phi hC G H hw hw')⟩
  rintro rfl; exact isPhi_phi hC G H hw hw'

variable (G : Gen q)

theorem koy_typeA (n : ℕ) : Koy (laced_typeA n) G (posDef_typeA n) := koy _ G _
theorem koy_typeB (n : ℕ) : Koy (laced_typeB n) G (posDef_typeB n) := koy _ G _
theorem koy_typeC (n : ℕ) : Koy (laced_typeC n) G (posDef_typeC n) := koy _ G _
theorem koy_typeD (n : ℕ) (hn : 4 ≤ n) : Koy (laced_typeD n hn) G (posDef_typeD n hn) := koy _ G _
theorem koy_typeE (n : ℕ) (hn : 6 ≤ n) (hn' : n ≤ 8) : Koy (laced_typeE n hn) G (posDef_typeE n hn hn') := koy _ G _
theorem koy_typeF : Koy laced_typeF G posDef_typeF := koy _ G _

end MathlibExt.QuantumCoordinate
