import Mathlib.Algebra.Algebra.Pi
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.LinearAlgebra.Span.Basic

/-!
# Isomorphisms of multiplicity spaces glue to an isomorphism of modules

Let the algebra `H` be spanned by matrix units `e^l_{ij}`, with `Σ_{l,i} e^l_{ii} = 1`. Let `V` and `W` be modules of `H`, and choose an index
`o_l` in each block. The space `e^l_{oo} V` is the space of multiplicities of the block `l` in `V`.

**`exists_glue`**: isomorphisms `e^l_{oo} V ≅ e^l_{oo} W`, one for each `l`, extend to an isomorphism `V ≅ W` of `H`-modules. If operators `C_t` on `V`
and `S_t` on `W` commute with `H`, and the given isomorphisms carry `C_t` to `S_t`, then so does the extension.

An isomorphism `e^l_{oo} V ≅ e^l_{oo} W` is given here by two maps `f_l : V → W` and `g_l : W → V` with `g_l f_l = e^l_{oo}` and `f_l g_l = e^l_{oo}`.

*Proof.* `Φ = Σ_{l,i} e^l_{io} f_l e^l_{oi}` and `Ψ = Σ_{l,i} e^l_{io} g_l e^l_{oi}`. By the relations of the matrix units
`Ψ Φ = Σ e^l_{io} e^l_{oo} e^l_{oi} = Σ e^l_{ii} = 1`, and `e^l_{ij} Φ = e^l_{io} f_l e^l_{oj} = Φ e^l_{ij}`. ∎

Base ring: any commutative ring.
-/

set_option autoImplicit false

namespace MatrixUnitsGlue

variable {R H : Type*} [CommRing R] [Ring H] [Algebra R H] {Λ : Type*} [Fintype Λ] {ι : Λ → Type*} [∀ l, Fintype (ι l)]

/-- Matrix units that span `H`. -/
structure Units (e : ∀ l, ι l → ι l → H) : Prop where
  mul_same : ∀ l i j k, e l i j * e l j k = e l i k
  mul_ne : ∀ l i j j' k, j ≠ j' → e l i j * e l j' k = 0
  mul_block : ∀ l l' i j i' j', l ≠ l' → e l i j * e l' i' j' = 0
  sum : ∑ l, ∑ i, e l i i = 1
  span : Submodule.span R (Set.range fun p : Σ l, ι l × ι l => e p.1 p.2.1 p.2.2) = ⊤

variable {V W : Type*} [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W] (a : H →ₐ[R] Module.End R V) (b : H →ₐ[R] Module.End R W)
  {e : ∀ l, ι l → ι l → H} (o : ∀ l, ι l)

/-- The glued map. -/
def glue (e : ∀ l, ι l → ι l → H) (f : Λ → V →ₗ[R] W) : V →ₗ[R] W := ∑ l, ∑ i, b (e l i (o l)) ∘ₗ f l ∘ₗ a (e l (o l) i)

variable {a b o}

theorem glue_apply (f : Λ → V →ₗ[R] W) (v : V) : glue a b o e f v = ∑ l, ∑ i, b (e l i (o l)) (f l (a (e l (o l) i) v)) := by
  simp only [glue, LinearMap.sum_apply, LinearMap.comp_apply]

variable (he : Units (R := R) e)
include he

theorem glue_unit_right (f : Λ → V →ₗ[R] W) (l : Λ) (i j : ι l) (v : V) :
    glue a b o e f (a (e l i j) v) = b (e l i (o l)) (f l (a (e l (o l) j) v)) := by
  have h (l' i') : a (e l' (o l') i') (a (e l i j) v) = a (e l' (o l') i' * e l i j) v := by rw [map_mul]; rfl
  simp only [glue_apply, h]
  rw [Finset.sum_eq_single l (fun l' _ hl => Finset.sum_eq_zero fun i' _ => by
      rw [he.mul_block _ _ _ _ _ _ hl, map_zero, LinearMap.zero_apply, map_zero, map_zero]) fun h => absurd (Finset.mem_univ l) h,
    Finset.sum_eq_single i (fun i' _ hi => by rw [he.mul_ne _ _ _ _ _ hi, map_zero, LinearMap.zero_apply, map_zero, map_zero])
      fun h => absurd (Finset.mem_univ i) h, he.mul_same]

theorem glue_unit_left (f : Λ → V →ₗ[R] W) (l : Λ) (i j : ι l) (v : V) :
    b (e l i j) (glue a b o e f v) = b (e l i (o l)) (f l (a (e l (o l) j) v)) := by
  have h (l' i') (w : W) : b (e l i j) (b (e l' i' (o l')) w) = b (e l i j * e l' i' (o l')) w := by rw [map_mul]; rfl
  simp only [glue_apply, map_sum, h]
  rw [Finset.sum_eq_single l (fun l' _ hl => Finset.sum_eq_zero fun i' _ => by
      rw [he.mul_block _ _ _ _ _ _ (Ne.symm hl), map_zero, LinearMap.zero_apply]) fun h => absurd (Finset.mem_univ l) h,
    Finset.sum_eq_single j (fun i' _ hi => by rw [he.mul_ne _ _ _ _ _ (Ne.symm hi), map_zero, LinearMap.zero_apply])
      fun h => absurd (Finset.mem_univ j) h, he.mul_same]

/-- The glued map is a map of `H`-modules. -/
theorem glue_equivariant (f : Λ → V →ₗ[R] W) (h : H) (v : V) : glue a b o e f (a h v) = b h (glue a b o e f v) := by
  have hh : h ∈ Submodule.span R (Set.range fun p : Σ l, ι l × ι l => e p.1 p.2.1 p.2.2) := he.span ▸ Submodule.mem_top
  induction hh using Submodule.span_induction with
  | mem x hx => obtain ⟨p, rfl⟩ := hx; exact (glue_unit_right he f _ _ _ v).trans (glue_unit_left he f _ _ _ v).symm
  | zero => simp only [map_zero, LinearMap.zero_apply]
  | add x y _ _ hx hy => simp only [map_add, LinearMap.add_apply, hx, hy]
  | smul c x _ hx => simp only [map_smul, LinearMap.smul_apply, hx]

theorem glue_glue {f : Λ → V →ₗ[R] W} {g : Λ → W →ₗ[R] V} (hf : ∀ l v, b (e l (o l) (o l)) (f l v) = f l v)
    (h : ∀ l v, g l (f l v) = a (e l (o l) (o l)) v) (v : V) : glue b a o e g (glue a b o e f v) = v := by
  rw [glue_apply (a := b)]
  have h1 (l i) : a (e l i (o l)) (g l (b (e l (o l) i) (glue a b o e f v))) = a (e l i i) v := by
    rw [glue_unit_left he, hf, h, ← Module.End.mul_apply, ← map_mul, he.mul_same, ← Module.End.mul_apply, ← map_mul, he.mul_same]
  simp only [h1]
  have := LinearMap.congr_fun (congrArg a he.sum) v
  simpa only [map_sum, map_one, LinearMap.sum_apply, Module.End.one_apply] using this

/-- **Gluing.** Isomorphisms of the multiplicity spaces extend to an isomorphism of modules, and the extension carries the operators `C_t` to `S_t` if the
given isomorphisms do. -/
theorem exists_glue (a : H →ₐ[R] Module.End R V) (b : H →ₐ[R] Module.End R W) (o : ∀ l, ι l) {T : Type*} {C : T → Module.End R V} {S : T → Module.End R W}
    (hC : ∀ t h, Commute (C t) (a h)) (hS : ∀ t h, Commute (S t) (b h)) {f : Λ → V →ₗ[R] W} {g : Λ → W →ₗ[R] V}
    (hf : ∀ l v, b (e l (o l) (o l)) (f l v) = f l v) (hg : ∀ l w, a (e l (o l) (o l)) (g l w) = g l w)
    (hgf : ∀ l v, g l (f l v) = a (e l (o l) (o l)) v) (hfg : ∀ l w, f l (g l w) = b (e l (o l) (o l)) w)
    (hCS : ∀ l t v, f l (C t v) = S t (f l v)) :
    ∃ U : V ≃ₗ[R] W, (∀ h v, U (a h v) = b h (U v)) ∧ ∀ t v, U (C t v) = S t (U v) :=
  ⟨LinearEquiv.ofLinear (glue a b o e f) (glue b a o e g) (LinearMap.ext (glue_glue he hg hfg)) (LinearMap.ext (glue_glue he hf hgf)),
    glue_equivariant he f, fun t v => by
      change glue a b o e f (C t v) = S t (glue a b o e f v)
      simp only [glue_apply, map_sum]
      refine Finset.sum_congr rfl fun l _ => Finset.sum_congr rfl fun i _ => ?_
      rw [← Module.End.mul_apply (a _), ← (hC t _).eq, Module.End.mul_apply, hCS, ← Module.End.mul_apply (b _), ← (hS t _).eq, Module.End.mul_apply]⟩

end MatrixUnitsGlue
