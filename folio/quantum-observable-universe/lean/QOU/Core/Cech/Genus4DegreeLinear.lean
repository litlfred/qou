import MathlibExt.CechGenus4Degree

/-!
# The genus-4 nerve degree is additive and natural

For the degree `deg` of a 2-cochain `V : Fin 19 → Fin 19 → Fin 19 → A` on the
19-vertex genus-4 nerve (`MathlibExt.CechGenus4Degree`), with values in an additive
commutative group: `deg (V − V') = deg V − deg V'` and `deg (φ ∘ V) = φ (deg V)` for
every additive map `φ`. Linear algebra only.

Extracted from `QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover` by the
per-theorem transcendental strangler (owner 2026-12-04, bean `qou-tnz4`). Names and
namespace (`QOU.CentralExtension.Cech.Genus4`) are unchanged.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.CentralExtension.Cech.Genus4

open NerveNormalize (IsCocycle V2 V1 w1 w2)

/-! ### Linear algebra of the degree -/

section Lin

variable {A B : Type} [AddCommGroup A] [AddCommGroup B]

theorem deg_sub (V V' : Fin 19 → Fin 19 → Fin 19 → A) :
    deg (fun i j k => V i j k - V' i j k) = deg V - deg V' := by
  have h := deg_add (fun i j k => V i j k - V' i j k) V'
  simp only [sub_add_cancel] at h
  exact eq_sub_of_add_eq h.symm

theorem V2_map (φ : A →+ B) (V : Fin 19 → Fin 19 → Fin 19 → A) (a b c : Fin 19) :
    V2 (fun i j k => φ (V i j k)) a b c = φ (V2 V a b c) := by
  simp only [V2, V1, w1, w2, NerveNormalize.cob]
  split_ifs <;> simp [map_add, map_sub]

theorem deg_map (φ : A →+ B) (V : Fin 19 → Fin 19 → Fin 19 → A) :
    deg (fun i j k => φ (V i j k)) = φ (deg V) := by
  simp only [deg, V2_map, map_sum]

end Lin

end QOU.CentralExtension.Cech.Genus4
