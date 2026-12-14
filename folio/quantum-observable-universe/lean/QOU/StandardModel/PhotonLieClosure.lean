/-
  The Lie closure of the photon directions in `H₃(q)`, over any commutative ring.

  `W = span{σ₀, σ₁, V}`, `V = σ₀σ₁⁻¹` (`def:photon`). In the regular model of `H₃(q)`
  (`QOU.HeckeH3Model`, basis `T_e, T_0, T_1, T_01, T_10, T_010`) put

      C = [σ₀, σ₁],   D = σ₀σ₁σ₀,   𝔤_W = span{σ₀, σ₁, V, C, D}.

  Then, for every commutative ring `R` and every `h = q − q⁻¹ ∈ R`:

  * `C` and `D` are reached from `W` by one bracket each, with no division:
    `C = [σ₀, σ₁]` and `D = h²σ₀ + σ₁ + hV − [σ₀, V]` (`D_from_W`);
  * `𝔤_W` is closed under the commutator (`gW_bracket_closed`), so it is the Lie closure of `W`;
  * `σ₀, σ₁, V, C, D` are linearly independent (`gW_basis_independent`), so `𝔤_W` is free of
    rank `5`;
  * an element `Σ cᵢTᵢ` lies in `𝔤_W` exactly when its `T_e`-coefficient `c₀` is zero
    (`elem_mem_gW_iff`); in particular `1 ∉ 𝔤_W` when `R` is nontrivial (`one_not_mem_gW`).

  The `T_e`-coefficient is the canonical symmetrising trace of the Hecke algebra
  (Geck–Pfeiffer, §8.1), so the last item says: the Lie closure of the photon directions is the
  kernel of that trace. This file proves the coordinate statement only; the trace reading is in
  the block's prose.

  -- Ref: [iwahori1964] https://doi.org/10.15083/00039809
  -- Ref: [leitner2026] prop:photon-lie-closure
-/
import QOU.StandardModel.HeckeH3Model
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Algebra.Module.Submodule.Bilinear

set_option autoImplicit false

namespace QOU.StandardModel.PhotonLieClosure

open QOU.HeckeH3Model
open QOU.Mass.BorromeanPhotonFactorisation (vertex)

variable {R : Type*} [CommRing R]

/-- `σ₀` in the model. -/
abbrev s0 (h : R) : M6 R := heckeL0 h
/-- `σ₁` in the model. -/
abbrev s1 (h : R) : M6 R := heckeL1 h
/-- `C = [σ₀, σ₁]`. -/
abbrev cC (h : R) : M6 R := s0 h * s1 h - s1 h * s0 h
/-- `D = σ₀σ₁σ₀`, the electron word. -/
abbrev dD (h : R) : M6 R := s0 h * s1 h * s0 h

/-- The five spanning elements of the Lie closure. -/
def gens (h : R) : Set (M6 R) := {s0 h, s1 h, modelV h, cC h, dD h}

/-- `𝔤_W = span{σ₀, σ₁, V, [σ₀,σ₁], σ₀σ₁σ₀}`. -/
def gW (h : R) : Submodule R (M6 R) := Submodule.span R (gens h)

/-- The element of `𝔤_W` with `T_e`-coordinates `(0, a, b, c, d, e)`. -/
def comb (h a b c d e : R) : M6 R :=
  (a + h * (c + d)) • s0 h + b • s1 h + (c + d) • modelV h + (-d) • cC h + e • dD h

theorem comb_mem (h a b c d e : R) : comb h a b c d e ∈ gW h := by
  unfold comb gW gens
  refine Submodule.add_mem _ (Submodule.add_mem _ (Submodule.add_mem _
    (Submodule.add_mem _ ?_ ?_) ?_) ?_) ?_ <;>
  exact Submodule.smul_mem _ _ (Submodule.subset_span (by simp))

/-- **`D` is one bracket away from `W`:** `σ₀σ₁σ₀ = h²σ₀ + σ₁ + hV − [σ₀, V]`. -/
theorem D_from_W (h : R) :
    dD h = (h ^ 2) • s0 h + s1 h + h • modelV h - (s0 h * modelV h - modelV h * s0 h) := by
  ext v i; fin_cases i <;> simp [vertex, Module.End.mul_apply] <;> ring

/-- The bracket as an `R`-bilinear map. -/
def bracket : M6 R →ₗ[R] M6 R →ₗ[R] M6 R :=
  LinearMap.mk₂ R (fun x y => x * y - y * x)
    (fun x y z => by noncomm_ring) (fun c x y => by simp [smul_sub])
    (fun x y z => by noncomm_ring) (fun c x y => by simp [smul_sub])

/-- The bracket of two generators, written in `𝔤_W`; coordinates read off the regular
representation. -/
theorem br_mem (h : R) (x y : M6 R) (a b c d e : R) (hxy : x * y - y * x = comb h a b c d e) :
    x * y - y * x ∈ gW h := hxy ▸ comb_mem h a b c d e

theorem br_mem_swap (h : R) {x y : M6 R} (hm : x * y - y * x ∈ gW h) : y * x - x * y ∈ gW h := by
  have := (gW h).neg_mem hm; rwa [neg_sub] at this

theorem br_01 (h : R) : s0 h * s1 h - s1 h * s0 h ∈ gW h :=
  br_mem h _ _ 0 0 1 (-1) 0 (by ext v i; fin_cases i <;> simp [comb, vertex, Module.End.mul_apply])

theorem br_0V (h : R) : s0 h * modelV h - modelV h * s0 h ∈ gW h :=
  br_mem h _ _ 0 1 h 0 (-1) (by ext v i; fin_cases i <;> simp [comb, vertex, Module.End.mul_apply] <;> try ring)

theorem br_0C (h : R) : s0 h * cC h - cC h * s0 h ∈ gW h :=
  br_mem h _ _ 0 2 h h (-2) (by ext v i; fin_cases i <;> simp [comb, vertex, Module.End.mul_apply] <;> try ring)

theorem br_0D (h : R) : s0 h * dD h - dD h * s0 h ∈ gW h :=
  br_mem h _ _ 0 0 (-1) 1 0 (by ext v i; fin_cases i <;> simp [comb, vertex, Module.End.mul_apply] <;> try ring)

theorem br_1V (h : R) : s1 h * modelV h - modelV h * s1 h ∈ gW h :=
  br_mem h _ _ (-1) 0 0 (-h) 1 (by ext v i; fin_cases i <;> simp [comb, vertex, Module.End.mul_apply] <;> try ring)

theorem br_1C (h : R) : s1 h * cC h - cC h * s1 h ∈ gW h :=
  br_mem h _ _ (-2) 0 (-h) (-h) 2 (by ext v i; fin_cases i <;> simp [comb, vertex, Module.End.mul_apply] <;> try ring)

theorem br_1D (h : R) : s1 h * dD h - dD h * s1 h ∈ gW h :=
  br_mem h _ _ 0 0 1 (-1) 0 (by ext v i; fin_cases i <;> simp [comb, vertex, Module.End.mul_apply] <;> try ring)

theorem br_VC (h : R) : modelV h * cC h - cC h * modelV h ∈ gW h :=
  br_mem h _ _ (-h) (-h) (-h ^ 2) (-h ^ 2) (2 * h) (by ext v i; fin_cases i <;> simp [comb, vertex, Module.End.mul_apply] <;> try ring)

theorem br_VD (h : R) : modelV h * dD h - dD h * modelV h ∈ gW h :=
  br_mem h _ _ (-1) 1 h (-h) 0 (by ext v i; fin_cases i <;> simp [comb, vertex, Module.End.mul_apply] <;> try ring)

theorem br_CD (h : R) : cC h * dD h - dD h * cC h ∈ gW h :=
  br_mem h _ _ (-2) 2 0 0 0 (by ext v i; fin_cases i <;> simp [comb, vertex, Module.End.mul_apply] <;> try ring)

/-- Brackets of the five generators lie in `𝔤_W`. -/
theorem bracket_gens_mem (h : R) {x y : M6 R} (hx : x ∈ gens h) (hy : y ∈ gens h) :
    x * y - y * x ∈ gW h := by
  simp only [gens, Set.mem_insert_iff, Set.mem_singleton_iff] at hx hy
  rcases hx with rfl | rfl | rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl | rfl | rfl <;>
  first
    | (rw [sub_self]; exact Submodule.zero_mem _)
    | exact br_01 h
    | exact br_mem_swap h (br_01 h)
    | exact br_0V h
    | exact br_mem_swap h (br_0V h)
    | exact br_0C h
    | exact br_mem_swap h (br_0C h)
    | exact br_0D h
    | exact br_mem_swap h (br_0D h)
    | exact br_1V h
    | exact br_mem_swap h (br_1V h)
    | exact br_1C h
    | exact br_mem_swap h (br_1C h)
    | exact br_1D h
    | exact br_mem_swap h (br_1D h)
    | exact br_VC h
    | exact br_mem_swap h (br_VC h)
    | exact br_VD h
    | exact br_mem_swap h (br_VD h)
    | exact br_CD h
    | exact br_mem_swap h (br_CD h)

/-- **`𝔤_W` is closed under the commutator.** -/
theorem gW_bracket_closed (h : R) {x y : M6 R} (hx : x ∈ gW h) (hy : y ∈ gW h) :
    x * y - y * x ∈ gW h := by
  have hle : Submodule.map₂ (bracket (R := R)) (gW h) (gW h) ≤ gW h := by
    rw [gW, Submodule.map₂_span_span, Submodule.span_le]
    rintro _ ⟨u, hu, w, hw, rfl⟩
    exact bracket_gens_mem h hu hw
  exact hle (Submodule.apply_mem_map₂ _ hx hy)

/-- `W ⊆ 𝔤_W`, and `𝔤_W` is generated from `W` by brackets (`D_from_W`), so it is the
smallest bracket-closed submodule containing `W`. -/
theorem gW_le_of_bracket_closed (h : R) (S : Submodule R (M6 R))
    (h0 : s0 h ∈ S) (h1 : s1 h ∈ S) (hV : modelV h ∈ S)
    (hbr : ∀ x ∈ S, ∀ y ∈ S, x * y - y * x ∈ S) : gW h ≤ S := by
  have hC : cC h ∈ S := hbr _ h0 _ h1
  have hD : dD h ∈ S := by
    rw [D_from_W]
    exact S.sub_mem (S.add_mem (S.add_mem (S.smul_mem _ h0) h1) (S.smul_mem _ hV))
      (hbr _ h0 _ hV)
  rw [gW, Submodule.span_le]
  intro x hx
  simp only [gens, Set.mem_insert_iff, Set.mem_singleton_iff] at hx
  rcases hx with rfl | rfl | rfl | rfl | rfl <;> assumption

/-- **The five generators are linearly independent**, over any commutative ring. -/
theorem gW_basis_independent (h : R) {x₁ x₂ x₃ x₄ x₅ : R}
    (hz : x₁ • s0 h + x₂ • s1 h + x₃ • modelV h + x₄ • cC h + x₅ • dD h = 0) :
    x₁ = 0 ∧ x₂ = 0 ∧ x₃ = 0 ∧ x₄ = 0 ∧ x₅ = 0 := by
  have e : ∀ i, coord (x₁ • s0 h + x₂ • s1 h + x₃ • modelV h + x₄ • cC h + x₅ • dD h) i = 0 :=
    fun i => by rw [hz]; rfl
  have e1 := e 1; have e2 := e 2; have e3 := e 3; have e4 := e 4; have e5 := e 5
  simp [coord, te, vertex, Module.End.mul_apply] at e1 e2 e3 e4 e5
  have k4 : x₄ = 0 := e4
  have k3 : x₃ = 0 := by linear_combination e3 - e4
  refine ⟨by linear_combination e1 + h * k3, e2, k3, k4, e5⟩

/-- **An element lies in `𝔤_W` exactly when its `T_e`-coefficient vanishes.** -/
theorem elem_mem_gW_iff (h : R) (c : Fin 6 → R) : elem h c ∈ gW h ↔ c 0 = 0 := by
  constructor
  · intro hm
    have hcoord : ∀ x ∈ gW h, coord x 0 = 0 := by
      intro x hx
      induction hx using Submodule.span_induction with
      | mem y hy =>
        simp only [gens, Set.mem_insert_iff, Set.mem_singleton_iff] at hy
        rcases hy with rfl | rfl | rfl | rfl | rfl <;>
          simp [coord, te, vertex, Module.End.mul_apply]
      | zero => rfl
      | add y z _ _ hy hz => simp only [coord] at hy hz ⊢; simp [hy, hz]
      | smul r y _ hy => simp only [coord] at hy ⊢; simp [hy]
    have := hcoord _ hm
    simpa [coord, te, elem, Module.End.mul_apply] using this
  · intro h0
    have : elem h c = comb h (c 1) (c 2) (c 3) (c 4) (c 5) := by
      ext v i; fin_cases i <;> simp [elem, comb, vertex, Module.End.mul_apply, h0] <;> ring
    rw [this]; exact comb_mem _ _ _ _ _ _

/-- **`1 ∉ 𝔤_W`.** -/
theorem one_not_mem_gW [Nontrivial R] (h : R) : (1 : M6 R) ∉ gW h := by
  have : (1 : M6 R) = elem h ![1, 0, 0, 0, 0, 0] := by
    ext v i; fin_cases i <;> simp [elem]
  rw [this, elem_mem_gW_iff]
  simp

end QOU.StandardModel.PhotonLieClosure
