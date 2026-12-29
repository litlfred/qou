import BraidKnotOctonion.ArikiKoike.Spanning
import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.RingQuot

/-!
# The Hecke algebra of `G(r,1,n)` (Ariki–Koike algebra)

`Alg q f n` is the algebra on `n + 1` strands over the commutative ring `R`, with generators
`τ, g₀, …, g_{n-1}` and the relations (1)–(5) of Halverson–Ram (`q-alg/9511222`, p. 3); the relation
(4) is `f(τ) = 0` for a polynomial `f`, which the paper writes as `∏ (X - uᵢ)`.
-/

namespace ArikiKoike

open Polynomial

variable {R : Type*} [CommRing R]

/-- The free generators: `none` for `τ`, `some i` for `g i`. -/
abbrev Free (R : Type*) [CommRing R] (n : ℕ) := FreeAlgebra R (Option (Fin n))


/-- The defining relations. -/
inductive Rel (q : Rˣ) (f : R[X]) (n : ℕ) : Free R n → Free R n → Prop
  | cyclotomic : Rel q f n (aeval (FreeAlgebra.ι R none) f) 0
  | quad (i : Fin n) : Rel q f n (FreeAlgebra.ι R (some i) * FreeAlgebra.ι R (some i))
      (1 + ((q : R) - ((q⁻¹ : Rˣ) : R)) • FreeAlgebra.ι R (some i))
  | braid (i j : Fin n) (h : (j : ℕ) = i + 1) : Rel q f n
      (FreeAlgebra.ι R (some i) * FreeAlgebra.ι R (some j) * FreeAlgebra.ι R (some i))
      (FreeAlgebra.ι R (some j) * FreeAlgebra.ι R (some i) * FreeAlgebra.ι R (some j))
  | far (i j : Fin n) (h : (i : ℕ) + 1 < j) : Rel q f n
      (FreeAlgebra.ι R (some i) * FreeAlgebra.ι R (some j))
      (FreeAlgebra.ι R (some j) * FreeAlgebra.ι R (some i))
  | τ_far (i : Fin n) (h : 0 < (i : ℕ)) : Rel q f n
      (FreeAlgebra.ι R none * FreeAlgebra.ι R (some i))
      (FreeAlgebra.ι R (some i) * FreeAlgebra.ι R none)
  | τ_braid (i : Fin n) (h : (i : ℕ) = 0) : Rel q f n
      (FreeAlgebra.ι R none * FreeAlgebra.ι R (some i) * FreeAlgebra.ι R none
        * FreeAlgebra.ι R (some i))
      (FreeAlgebra.ι R (some i) * FreeAlgebra.ι R none * FreeAlgebra.ι R (some i)
        * FreeAlgebra.ι R none)

/-- The Ariki–Koike algebra on `n + 1` strands. -/
def Alg (q : Rˣ) (f : R[X]) (n : ℕ) : Type _ := RingQuot (Rel q f n)

namespace Alg

variable (q : Rˣ) (f : R[X]) (n : ℕ)

instance : Ring (Alg q f n) := inferInstanceAs (Ring (RingQuot (Rel q f n)))
instance : Algebra R (Alg q f n) := inferInstanceAs (Algebra R (RingQuot (Rel q f n)))

/-- The quotient map. -/
def mk : Free R n →ₐ[R] Alg q f n := RingQuot.mkAlgHom R (Rel q f n)

variable {q f n} in
theorem mk_rel {x y : Free R n} (h : Rel q f n x y) : mk q f n x = mk q f n y :=
  RingQuot.mkAlgHom_rel R h

/-- The generators of the Ariki–Koike algebra. -/
def gens : Gens q f n (Alg q f n) where
  τ := mk q f n (FreeAlgebra.ι R none)
  g i := if h : i < n then mk q f n (FreeAlgebra.ι R (some ⟨i, h⟩)) else 0
  cyclotomic := by rw [← map_aeval_mk]; exact (mk_rel .cyclotomic).trans (map_zero _)
  quad i h := by
    rw [dif_pos h, ← map_mul, mk_rel (.quad _), map_add, map_one, map_smul]
  braid i h := by
    rw [dif_pos h, dif_pos (show i < n by omega)]
    simpa only [map_mul] using mk_rel (.braid (q := q) (f := f) ⟨i, by omega⟩ ⟨i + 1, h⟩ rfl)
  far i j h hj := by
    rw [dif_pos hj, dif_pos (show i < n by omega)]
    simpa only [map_mul] using mk_rel (.far (q := q) (f := f) ⟨i, by omega⟩ ⟨j, hj⟩ h)
  τ_far i h hi := by
    rw [dif_pos hi]
    simpa only [map_mul] using mk_rel (.τ_far (q := q) (f := f) ⟨i, hi⟩ h)
  τ_braid h := by
    rw [dif_pos h]
    simpa only [map_mul] using mk_rel (.τ_braid (q := q) (f := f) ⟨0, h⟩ rfl)
where
  map_aeval_mk : mk q f n (aeval (FreeAlgebra.ι R none) f)
      = aeval (mk q f n (FreeAlgebra.ι R none)) f := (aeval_algHom_apply _ _ _).symm

variable {q f n} {A : Type*} [Ring A] [Algebra R A]

/-- The universal property: elements with the relations give a map from the algebra. -/
def lift (G : Gens q f n A) : Alg q f n →ₐ[R] A :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R (fun o => o.elim G.τ (fun i => G.g i)), by
    intro x y h
    induction h with
    | cyclotomic =>
      rw [← aeval_algHom_apply, FreeAlgebra.lift_ι_apply, map_zero]; exact G.cyclotomic
    | quad i => simpa using G.quad i i.2
    | braid i j h => simpa [h] using G.braid i (h ▸ j.2)
    | far i j h => simpa using G.far i j h j.2
    | τ_far i h => simpa using G.τ_far i h i.2
    | τ_braid i h => simpa [h] using G.τ_braid (h ▸ i.2)⟩

theorem lift_mk (G : Gens q f n A) (x : Free R n) :
    lift G (mk q f n x) = FreeAlgebra.lift R (fun o => o.elim G.τ (fun i => G.g i)) x :=
  RingQuot.liftAlgHom_mkAlgHom_apply _ _ _ _

@[simp] theorem lift_τ (G : Gens q f n A) : lift G (gens q f n).τ = G.τ := by
  change lift G (mk q f n _) = _; rw [lift_mk]; simp

theorem lift_g (G : Gens q f n A) {i : ℕ} (h : i < n) : lift G ((gens q f n).g i) = G.g i := by
  change lift G (dite _ _ _) = _; rw [dif_pos h, lift_mk]; simp

theorem lift_x (G : Gens q f n A) {k : ℕ} (h : k ≤ n) :
    lift G ((gens q f n).x k) = G.x k := by
  induction k with
  | zero => exact lift_τ G
  | succ k ih => rw [Gens.x_succ, map_mul, map_mul, ih (by omega), lift_g G (by omega)]; rfl

/-- The generators generate. -/
theorem level_eq_top : (gens q f n).level (n + 1) = ⊤ := by
  rw [eq_top_iff]
  rintro x -
  obtain ⟨y, rfl⟩ := RingQuot.mkAlgHom_surjective R (Rel q f n) x
  change mk q f n y ∈ _
  induction y using FreeAlgebra.induction with
  | grade0 r => rw [AlgHom.commutes]; exact Subalgebra.algebraMap_mem _ _
  | grade1 o =>
    rcases o with _ | i
    · exact (gens q f n).τ_mem (Nat.succ_pos _)
    · have := (gens q f n).g_mem (i := i) (m := n + 1) (by omega)
      change dite _ _ _ ∈ _ at this
      rwa [dif_pos i.2] at this
  | mul a b ha hb => rw [map_mul]; exact mul_mem ha hb
  | add a b ha hb => rw [map_add]; exact add_mem ha hb

/-- Two homomorphisms that agree on the generators are equal. -/
theorem hom_ext {F G : Alg q f n →ₐ[R] A} (h : F (gens q f n).τ = G (gens q f n).τ)
    (h' : ∀ i < n, F ((gens q f n).g i) = G ((gens q f n).g i)) : F = G := by
  have H : ∀ x ∈ (gens q f n).level (n + 1), F x = G x := fun x hx => by
    refine Algebra.adjoin_induction ?_ ?_ ?_ ?_ hx
    · rintro _ (rfl | ⟨i, hi, rfl⟩)
      · exact h
      · exact h' i hi
    · intro r; rw [F.commutes, G.commutes]
    · intro a b _ _ ha hb; rw [map_add, map_add, ha, hb]
    · intro a b _ _ ha hb; rw [map_mul, map_mul, ha, hb]
  exact AlgHom.ext fun x => H x (by rw [level_eq_top]; trivial)

/-- **The Ariki–Koike algebra is spanned by `r^{n+1} (n+1)!` words**, over every commutative ring
and for every monic `f` of degree `r > 0`. -/
theorem span_eq_top (hf : f.Monic) (hr : 0 < f.natDegree) :
    Submodule.span R (Set.range ((gens q f n).word f.natDegree (n + 1))) = ⊤ := by
  have := (gens q f n).span_word hf hr (le_refl (n + 1))
  rw [level_eq_top] at this
  exact top_le_iff.1 (by simpa using this)

end Alg
end ArikiKoike
