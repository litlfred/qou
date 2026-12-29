import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Algebra.MonoidAlgebra.Support
import Mathlib.LinearAlgebra.Finsupp.LSum
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Module
import MathlibExt.Cluster.QuantumMutation
import MathlibExt.Cluster.SpiderMovePartition

/-!
# The quantum spider move (Goncharov–Kenyon, Proposition 4.9)

The Hamiltonians of the dimer model on a bipartite graph `Γ` are sums of monomials with
coefficient `1`, one for each perfect matching. Replacing each monomial by the basis element `X_v`
of the quantum torus gives the quantum Hamiltonians, (45). A spider move `Γ → Γ'` comes with a
quantum cluster transformation: the identification of the two lattices followed by the quantum
mutation at the class `e` of the quadrilateral face. The theorem is that it sends the quantum
Hamiltonians of `Γ'` to those of `Γ`, and Casimirs to Casimirs.

## How the graph enters

Each edge has a vector in the lattice `Λ` of `Γ`. (The vector of an edge is its image under a
projection of the edge chains onto the cycles; the class of a closed cycle does not depend on the
projection.) `partition` is then the partition function with values in the group ring `R[Λ]`, for
any outside graph `L` with parallel edges allowed, and `α` is the reference class that is
subtracted from every matching. `quantize g X` is the linear map with `x^v ↦ g v X_v`. The function
`g` selects a homology class of the torus: it is any function with `g (v + e) = g v`, and the
Hamiltonian `H_{α;a}` belongs to the indicator function of the class `a`.

The skew form enters only through the pairing with the face `e` (`IsLocal`): an edge pairs with `e`
as one of the four sides of the face or not, up to a term for each of its two end points. Such
terms add up to the same number for every perfect matching. The face vector pairs with a matching
minus the reference as `1`, `0` or `-1`: this is the number of sides of the face in the matching,
minus one, after the move with the opposite sign.

* `quantum_hamiltonian_eq`: Proposition 4.9 for the Hamiltonians;
* `QuantumMutation.mutate_casimir`: Proposition 4.9 for the Casimirs.

`QuantumSpiderGraph` derives the hypotheses on the classes from a ribbon graph and states the
proposition for its dimer covers.

## References

* A. B. Goncharov, R. Kenyon, *Dimers and cluster integrable systems*, Ann. Sci. Éc. Norm.
  Supér. 46 (2013), Proposition 4.9, (45). [goncharov-kenyon2013]
-/

namespace MathlibExt.Cluster.SpiderMove

open Finset QuantumMutation AddMonoidAlgebra

variable {R : Type*} [CommRing R] {Λ : Type*} [AddCommGroup Λ] {A : Type*} [Ring A] [Algebra R A]

/-- The linear map `R[Λ] → A` with `x^v ↦ g v X_v`: a sum of monomials becomes the sum of the
corresponding basis elements of the quantum torus, weighted by `g`. -/
noncomputable def quantize (g : Λ → R) (X : Λ → A) : AddMonoidAlgebra R Λ →ₗ[R] A :=
  (Finsupp.lsum R fun v => (LinearMap.toSpanSingleton R A (g v • X v))) ∘ₗ
    (AddMonoidAlgebra.coeffLinearEquiv R).toLinearMap

omit [AddCommGroup Λ] in
@[simp] theorem quantize_single (g : Λ → R) (X : Λ → A) (v : Λ) (r : R) :
    quantize g X (single v r) = r • g v • X v :=
  (Finsupp.lsum_single R _ v r).trans (by (try simp))

/-- The elements of `R[Λ]` whose monomials `x^v` all have `h v = n`. -/
def Homog (h : Λ →+ ℤ) (n : ℤ) (f : AddMonoidAlgebra R Λ) : Prop :=
  ∀ v, f.coeff v ≠ 0 → h v = n

theorem Homog.induction {h : Λ →+ ℤ} {n : ℤ} {f : AddMonoidAlgebra R Λ} (hf : Homog h n f)
    {F G : AddMonoidAlgebra R Λ →ₗ[R] A}
    (H : ∀ v, h v = n → F (single v 1) = G (single v 1)) : F f = G f := by
  have hs : f = ∑ v ∈ f.coeff.support, f.coeff v • (single v 1 : AddMonoidAlgebra R Λ) := by
    conv_lhs => rw [← AddMonoidAlgebra.sum_coeff_single f]
    exact Finset.sum_congr rfl fun v _ => by simp [smul_single']
  rw [hs, map_sum, map_sum]
  exact Finset.sum_congr rfl fun v hv => by
    rw [map_smul, map_smul, H v (hf v (Finsupp.mem_support_iff.1 hv))]

theorem Homog.single (h : Λ →+ ℤ) (v : Λ) (r : R) : Homog h (h v) (single v r) := by
  intro w hw
  by_contra hne
  exact hw (Finsupp.single_eq_of_ne fun e => hne (by rw [e]))

theorem Homog.mul [DecidableEq Λ] {h : Λ →+ ℤ} {m n : ℤ} {f f' : AddMonoidAlgebra R Λ} (hf : Homog h m f)
    (hf' : Homog h n f') : Homog h (m + n) (f * f') := by
  intro w hw
  obtain ⟨x, hx, y, hy, rfl⟩ := Finset.mem_add.1
    (AddMonoidAlgebra.support_coeff_mul_subset f f' (Finsupp.mem_support_iff.2 hw))
  rw [map_add, hf x (Finsupp.mem_support_iff.1 hx), hf' y (Finsupp.mem_support_iff.1 hy)]

theorem Homog.prod [DecidableEq Λ] {h : Λ →+ ℤ} {κ : Type*} (s : Finset κ) {n : κ → ℤ}
    {f : κ → AddMonoidAlgebra R Λ} (hf : ∀ i, Homog h (n i) (f i)) :
    Homog h (∑ i ∈ s, n i) (∏ i ∈ s, f i) := by
  induction s using Finset.cons_induction with
  | empty =>
    have e := Homog.single (R := R) h (0 : Λ) 1
    rw [map_zero] at e
    rwa [sum_empty, prod_empty, AddMonoidAlgebra.one_def]
  | cons i s hi ih => rw [sum_cons, prod_cons]; exact (hf i).mul ih

section Dimer

variable {O B : Type*} [Fintype O] [DecidableEq O] [Fintype B] [DecidableEq B]

/-- Two insides whose pair weights have the same image under two linear maps, whatever the
outside contributes, have partition functions with the same image. -/
theorem map_partition_eq {S : Type*} [CommRing S] [Algebra R S] {K K' : Fin 2 → B → S}
    {L : O → B → S} {F G : S →ₗ[R] A}
    (h : ∀ σ : Fin 2 ⊕ O ≃ B,
      F (pairWeight K' (σ (.inl 0)) (σ (.inl 1)) * ∏ o, L o (σ (.inr o)))
        = G (pairWeight K (σ (.inl 0)) (σ (.inl 1)) * ∏ o, L o (σ (.inr o)))) :
    F (partition K' L) = G (partition K L) := by
  rw [← sub_eq_zero, partition, partition, map_sum, map_sum, ← sum_sub_distrib]
  let s : (Fin 2 ⊕ O) ≃ (Fin 2 ⊕ O) := Equiv.swap (.inl 0) (.inl 1)
  have h0 : ∀ σ : Fin 2 ⊕ O ≃ B, (s.trans σ) (.inl 0) = σ (.inl 1) := fun σ => by simp [s]
  have h1 : ∀ σ : Fin 2 ⊕ O ≃ B, (s.trans σ) (.inl 1) = σ (.inl 0) := fun σ => by simp [s]
  have hr : ∀ (σ : Fin 2 ⊕ O ≃ B) o, (s.trans σ) (.inr o) = σ (.inr o) := fun σ o => by
    simp [s, Equiv.swap_apply_of_ne_of_ne]
  refine sum_involution (fun σ _ => s.trans σ) (fun σ _ => ?_) (fun σ _ _ he => ?_)
    (fun _ _ => mem_univ _) (fun σ _ => ?_)
  · have := h σ
    simp only [h0, h1, hr]
    unfold pairWeight at this
    rw [add_mul, add_mul, map_add, map_add] at this
    rw [sub_add_sub_comm, this, sub_self]
  · have e := congrArg (fun τ : Fin 2 ⊕ O ≃ B => τ (.inl 0)) he
    simp only [h0] at e
    simpa using σ.injective e
  · ext x
    simp [s, Equiv.trans_apply]

end Dimer

/-! ## The data of a spider move -/

/-- The monomial `x^v`. -/
noncomputable abbrev mono (R : Type*) [CommRing R] (v : Λ) : AddMonoidAlgebra R Λ := single v 1

/-- The pairing `h = ω(w, ·)` with the face `w` on the edges of the graph before the move, with the
edge vectors of `before` inside and `L` outside, and on the reference `α`. The sides of the face
are the edges `b, c, d, e`. Each edge contributes `1` if it is a side of the face and `0` otherwise,
and in addition a term `φ` for its white and a term `ψ` for its black end point. The reference
pairs with the face as a matching that contains exactly one side. -/
structure IsLocal {O B' : Type*} [Fintype O] [Fintype B'] (h : Λ →+ ℤ) (ι : Fin 4 → B')
    (L : O → B' → AddMonoidAlgebra R Λ) (a b c d e f α : Λ) (φ : Fin 2 ⊕ O → ℤ) (ψ : B' → ℤ) :
    Prop where
  a : h a = φ (.inl 0) + ψ (ι 0)
  b : h b = φ (.inl 0) + ψ (ι 3) + 1
  c : h c = φ (.inl 0) + ψ (ι 1) + 1
  d : h d = φ (.inl 1) + ψ (ι 3) + 1
  e : h e = φ (.inl 1) + ψ (ι 1) + 1
  f : h f = φ (.inl 1) + ψ (ι 2)
  outside : ∀ o x, Homog h (φ (.inr o) + ψ x) (L o x)
  reference : h α = ∑ x, φ x + ∑ x, ψ x + 1

/-- The vectors of the edges after the move, in the lattice of the graph before the move. The two
lattices are identified by `w' = -w`, `w₁' = w₁`, `w₂' = w₂ + w`, `w₃' = w₃`, `w₄' = w₄ + w` for the
central face and its four neighbours; the boundary of a neighbour is an inside part, written out
here, and an outside part that does not change. The reference moves with the matchings. -/
structure VectorMutation (w a b c d e f α A B C D E F α' : Λ) : Prop where
  centre : w = d + c - (b + e)
  one : F - A = b - a
  two : B - E = a - c + w
  three : E - C = e - f
  four : D - F = f - d + w
  reference : α' - α = A + E - (a + e)

/-- The class of the central face after the move is `-w`. -/
theorem VectorMutation.centre' {w a b c d e f α A B C D E F α' : Λ}
    (hv : VectorMutation w a b c d e f α A B C D E F α') : A + C - (B + D) = -w := by
  have h : A + C - (B + D) = -((F - A) + (B - E) + (E - C) + (D - F)) := by abel
  rw [h, hv.one, hv.two, hv.three, hv.four, hv.centre]
  abel

/-! ### The reference

In the paper the reference is a chain `Φ = ∑ ϕ(E) [E]`, where the weights `ϕ(E)` of the edges at
each vertex add up to `1`, as for a perfect matching. The weight `ϕ(E)` is the length of the arc
between the two zig-zag paths that cross at `E`. The four zig-zag paths around a quadrilateral face
are in cyclic order, so the four arcs cover the circle once and the weights of the four sides add
up to `1`. A spider move keeps the four crossings at the face, so the sides `A, B, C, D` after the
move have the weights of `e, d, b, c`. The next two lemmas show that these references have the two
properties used in `IsLocal` and in `VectorMutation`. -/

/-- A chain `x + ∑ ϕ(E) E`, whose weights at the two inner white vertices add up to `1` and whose
weights on the four sides of the face add up to `1`, pairs with the face as a reference must. The
hypothesis on `x` is the same count for the edges outside. -/
theorem reference_pairing {O B' : Type*} [Fintype O] [Fintype B'] {h : Λ →+ ℤ}
    {a b c d e f x : Λ} {φ : Fin 2 ⊕ O → ℤ} {ψ : B' → ℤ} {ι : Fin 4 → B'}
    (ha : h a = φ (.inl 0) + ψ (ι 0)) (hb : h b = φ (.inl 0) + ψ (ι 3) + 1)
    (hc : h c = φ (.inl 0) + ψ (ι 1) + 1) (hd : h d = φ (.inl 1) + ψ (ι 3) + 1)
    (he : h e = φ (.inl 1) + ψ (ι 1) + 1) (hf : h f = φ (.inl 1) + ψ (ι 2))
    {pa pb pc pd pe pf : ℤ} (h0 : pa + pb + pc = 1) (h1 : pd + pe + pf = 1)
    (hs : pb + pc + pd + pe = 1)
    (hx : h x = ∑ o, φ (.inr o) + ∑ y, ψ y
      - (pa * ψ (ι 0) + (pc + pe) * ψ (ι 1) + pf * ψ (ι 2) + (pb + pd) * ψ (ι 3))) :
    h (x + (pa • a + pb • b + pc • c + pd • d + pe • e + pf • f))
      = ∑ y, φ y + ∑ y, ψ y + 1 := by
  simp only [map_add, map_zsmul, smul_eq_mul, hx, ha, hb, hc, hd, he, hf, Fintype.sum_sum_type,
    Fin.sum_univ_two]
  linear_combination φ (.inl 0) * h0 + φ (.inl 1) * h1 + hs

/-- The references before and after the move, with the weights of the four sides carried over and
the same outside part, differ as `VectorMutation` says. -/
theorem reference_mutation {w a b c d e f A B C D E F x : Λ}
    (centre : w = d + c - (b + e)) (one : F - A = b - a) (two : B - E = a - c + w)
    (three : E - C = e - f) (four : D - F = f - d + w)
    {pa pb pc pd pe pf : ℤ} (h0 : pa + pb + pc = 1) (h1 : pd + pe + pf = 1)
    (hs : pb + pc + pd + pe = 1) :
    (x + (pe • A + pd • B + pb • C + pc • D + (pc + pe) • E + (pb + pd) • F))
      - (x + (pa • a + pb • b + pc • c + pd • d + pe • e + pf • f)) = A + E - (a + e) := by
  obtain rfl : F = A + (b - a) := by rw [← one]; abel
  obtain rfl : C = E - (e - f) := by rw [← three]; abel
  obtain rfl : B = E + (a - c + w) := by rw [← two]; abel
  obtain rfl : D = A + (b - a) + (f - d + w) := by rw [← four]; abel
  obtain rfl : pa = pd + pe := by linarith
  obtain rfl : pf = pb + pc := by linarith
  obtain rfl : pb = 1 - pc - pd - pe := by linarith
  subst centre
  module

set_option linter.unusedSimpArgs false in
/-- **Goncharov–Kenyon, Proposition 4.9: the quantum spider move preserves the quantum
Hamiltonians.** The quantum mutation at the face `w` sends the quantum Hamiltonian of the graph
after the move to the quantum Hamiltonian of the graph before the move. The outside graph `L` is
arbitrary, and `g` selects the homology class. `X` is any realisation of the quantum torus in an
algebra in which the factors `1 + q ^ (2 i + 1) X_w` are units.
Ref: [goncharov-kenyon2013] Proposition 4.9, eq. (45). Cited result:
arxiv-1107.5588v2#proposition:4.9 -/
theorem quantum_hamiltonian_eq [DecidableEq Λ] {O B' : Type*} [Fintype O] [DecidableEq O] [Fintype B']
    [DecidableEq B'] {ι : Fin 4 → B'} (hι : Function.Injective ι)
    {q : Rˣ} {ω : Λ →+ Λ →+ ℤ} (hω : ∀ v, ω v v = 0) {X : Λ → A} (hX : IsTorus q ω X)
    {w : Λ} {t : ℤ → Aˣ} (ht : Factors q (X w) t) {g : Λ → R} (hg : ∀ v, g (v + w) = g v)
    {L : O → B' → AddMonoidAlgebra R Λ} {a b c d e f α A₁ B₁ C₁ D₁ E₁ F₁ α' : Λ}
    {φ : Fin 2 ⊕ O → ℤ} {ψ : B' → ℤ} (hl : IsLocal (ω w) ι L a b c d e f α φ ψ)
    (hv : VectorMutation w a b c d e f α A₁ B₁ C₁ D₁ E₁ F₁ α') :
    quantize g (mutate ω X w t) (mono R (-α') * partition (extend ι
        (after (mono R A₁) (mono R B₁) (mono R C₁) (mono R D₁) (mono R E₁) (mono R F₁))) L)
      = quantize g X (mono R (-α) * partition (extend ι
        (before (mono R a) (mono R b) (mono R c) (mono R d) (mono R e) (mono R f))) L) := by
  set K' := after (mono R A₁) (mono R B₁) (mono R C₁) (mono R D₁) (mono R E₁) (mono R F₁) with hK'
  set K := before (mono R a) (mono R b) (mono R c) (mono R d) (mono R e) (mono R f) with hK
  -- one pair of external vertices, and one monomial `x^v` from the outside
  have key : ∀ i j : Fin 4, i < j → ∀ v : Λ, ω w v = ∑ x, φ x - φ (.inl 0) - φ (.inl 1)
      + ∑ x, ψ x - ψ (ι i) - ψ (ι j) →
      quantize g (mutate ω X w t) (mono R (-α') * (pairWeight K' i j * mono R v))
        = quantize g X (mono R (-α) * (pairWeight K i j * mono R v)) := by
    obtain ⟨p1, p2, p3, p4, p5, p6⟩ := pairWeight_before (mono R a) (mono R b) (mono R c)
      (mono R d) (mono R e) (mono R f)
    obtain ⟨q1, q2, q3, q4, q5, q6⟩ := pairWeight_after (mono R A₁) (mono R B₁) (mono R C₁)
      (mono R D₁) (mono R E₁) (mono R F₁)
    have hα := hl.reference
    have hF : F₁ = A₁ + (b - a) := by rw [← hv.one]; abel
    have hC : C₁ = E₁ - (e - f) := by rw [← hv.three]; abel
    have hB : B₁ = E₁ + (a - c + w) := by rw [← hv.two]; abel
    have hD : D₁ = F₁ + (f - d + w) := by rw [← hv.four]; abel
    have hα' : α' = α + (A₁ + E₁ - (a + e)) := by rw [← hv.reference]; abel
    -- a class that pairs to zero with the face, and the two classes that differ by the face
    have h0 : ∀ u u' : Λ, u' = u → ω w u = 0 →
        g u' • mutate ω X w t u' = g u • X u := fun u u' e h => by rw [e, mutate_of_eq_zero h]
    have h1 : ∀ u u' u'' : Λ, u' = u → u'' = u + w → ω w u = 1 →
        g u' • mutate ω X w t u' = g u • X u + g u'' • X u'' := fun u u' u'' e e' h => by
      rw [e, e', hg, mutate_of_eq_one hX hω ht h, smul_add]
    have h2 : ∀ u u' u'' : Λ, u' = u → u'' = u + w → ω w u = -1 →
        g u' • mutate ω X w t u' + g u'' • mutate ω X w t u'' = g u • X u :=
      fun u u' u'' e e' h => by
        rw [e, e', hg, ← smul_add, mutate_add_of_eq_neg_one hX hω ht h]
    have k01 : ∀ v : Λ, ω w v = ∑ x, φ x - φ (.inl 0) - φ (.inl 1) + ∑ x, ψ x - ψ (ι 0) - ψ (ι 1) →
        quantize g (mutate ω X w t) (mono R (-α') * (pairWeight K' 0 1 * mono R v))
          = quantize g X (mono R (-α) * (pairWeight K 0 1 * mono R v)) := fun v h => by
      rw [p1, q1]
      simp only [mono, single_mul_single, mul_one, quantize_single, one_smul]
      refine h0 _ _ (by simp only [hα', hB, hD, hC, hF, hv.centre]; abel) ?_
      simp only [map_add, map_neg, hα, hl.a, hl.e, h]; ring
    have k02 : ∀ v : Λ, ω w v = ∑ x, φ x - φ (.inl 0) - φ (.inl 1) + ∑ x, ψ x - ψ (ι 0) - ψ (ι 2) →
        quantize g (mutate ω X w t) (mono R (-α') * (pairWeight K' 0 2 * mono R v))
          = quantize g X (mono R (-α) * (pairWeight K 0 2 * mono R v)) := fun v h => by
      rw [p2, q2]
      simp only [mono, add_mul, mul_add, map_add, single_mul_single, mul_one, quantize_single,
        one_smul]
      refine h2 _ _ _ (by simp only [hα', hB, hD, hC, hF, hv.centre]; abel)
        (by simp only [hα', hB, hD, hC, hF, hv.centre]; abel) ?_
      simp only [map_add, map_neg, hα, hl.a, hl.f, h]; ring
    have k03 : ∀ v : Λ, ω w v = ∑ x, φ x - φ (.inl 0) - φ (.inl 1) + ∑ x, ψ x - ψ (ι 0) - ψ (ι 3) →
        quantize g (mutate ω X w t) (mono R (-α') * (pairWeight K' 0 3 * mono R v))
          = quantize g X (mono R (-α) * (pairWeight K 0 3 * mono R v)) := fun v h => by
      rw [p3, q3]
      simp only [mono, single_mul_single, mul_one, quantize_single, one_smul]
      refine h0 _ _ (by simp only [hα', hB, hD, hC, hF, hv.centre]; abel) ?_
      simp only [map_add, map_neg, hα, hl.a, hl.d, h]; ring
    have k12 : ∀ v : Λ, ω w v = ∑ x, φ x - φ (.inl 0) - φ (.inl 1) + ∑ x, ψ x - ψ (ι 1) - ψ (ι 2) →
        quantize g (mutate ω X w t) (mono R (-α') * (pairWeight K' 1 2 * mono R v))
          = quantize g X (mono R (-α) * (pairWeight K 1 2 * mono R v)) := fun v h => by
      rw [p4, q4]
      simp only [mono, single_mul_single, mul_one, quantize_single, one_smul]
      refine h0 _ _ (by simp only [hα', hB, hD, hC, hF, hv.centre]; abel) ?_
      simp only [map_add, map_neg, hα, hl.c, hl.f, h]; ring
    have k13 : ∀ v : Λ, ω w v = ∑ x, φ x - φ (.inl 0) - φ (.inl 1) + ∑ x, ψ x - ψ (ι 1) - ψ (ι 3) →
        quantize g (mutate ω X w t) (mono R (-α') * (pairWeight K' 1 3 * mono R v))
          = quantize g X (mono R (-α) * (pairWeight K 1 3 * mono R v)) := fun v h => by
      rw [p5, q5]
      simp only [mono, add_mul, mul_add, map_add, single_mul_single, mul_one, quantize_single,
        one_smul]
      refine h1 _ _ _ (by simp only [hα', hB, hD, hC, hF, hv.centre]; abel)
        (by simp only [hα', hB, hD, hC, hF, hv.centre]; abel) ?_
      simp only [map_add, map_neg, hα, hl.b, hl.e, h]; ring
    have k23 : ∀ v : Λ, ω w v = ∑ x, φ x - φ (.inl 0) - φ (.inl 1) + ∑ x, ψ x - ψ (ι 2) - ψ (ι 3) →
        quantize g (mutate ω X w t) (mono R (-α') * (pairWeight K' 2 3 * mono R v))
          = quantize g X (mono R (-α) * (pairWeight K 2 3 * mono R v)) := fun v h => by
      rw [p6, q6]
      simp only [mono, single_mul_single, mul_one, quantize_single, one_smul]
      refine h0 _ _ (by simp only [hα', hB, hD, hC, hF, hv.centre]; abel) ?_
      simp only [map_add, map_neg, hα, hl.b, hl.f, h]; ring
    intro i j hij
    fin_cases i <;> fin_cases j <;> first | exact absurd hij (by decide) | skip
    exacts [k01, k02, k03, k12, k13, k23]
  -- both orders of the two external vertices
  have key' : ∀ i j : Fin 4, i ≠ j → ∀ v : Λ, ω w v = ∑ x, φ x - φ (.inl 0) - φ (.inl 1)
      + ∑ x, ψ x - ψ (ι i) - ψ (ι j) →
      quantize g (mutate ω X w t) (mono R (-α') * (pairWeight K' i j * mono R v))
        = quantize g X (mono R (-α) * (pairWeight K i j * mono R v)) := by
    intro i j hij v h
    rcases lt_or_gt_of_ne hij with h' | h'
    · exact key i j h' v h
    · rw [pairWeight_comm K', pairWeight_comm K]
      exact key j i h' v (by rw [h]; ring)
  refine map_partition_eq (F := quantize g (mutate ω X w t) ∘ₗ LinearMap.mulLeft R (mono R (-α')))
    (G := quantize g X ∘ₗ LinearMap.mulLeft R (mono R (-α))) fun σ => ?_
  have hne : σ (.inl 0) ≠ σ (.inl 1) := fun e => by simpa using σ.injective e
  have hN : Homog (ω w) (∑ x, φ x - φ (.inl 0) - φ (.inl 1) + ∑ x, ψ x - ψ (σ (.inl 0))
      - ψ (σ (.inl 1))) (∏ o, L o (σ (.inr o))) := by
    have h := Homog.prod univ fun o => hl.outside o (σ (.inr o))
    convert h using 1
    rw [← Equiv.sum_comp σ ψ, Fintype.sum_sum_type, Fintype.sum_sum_type, sum_add_distrib,
      Fin.sum_univ_two, Fin.sum_univ_two]
    ring
  generalize ∏ o, L o (σ (.inr o)) = N at hN
  generalize σ (.inl 0) = x at hN hne
  generalize σ (.inl 1) = y at hN hne
  by_cases hx : ∃ i, ι i = x
  · by_cases hy : ∃ j, ι j = y
    · obtain ⟨i, rfl⟩ := hx
      obtain ⟨j, rfl⟩ := hy
      have hp : ∀ M : Fin 2 → Fin 4 → AddMonoidAlgebra R Λ,
          pairWeight (extend ι M) (ι i) (ι j) = pairWeight M i j := fun M => by
        simp [pairWeight, extend, hι.extend_apply]
      rw [hp, hp]
      exact hN.induction
        (F := (quantize g (mutate ω X w t) ∘ₗ LinearMap.mulLeft R (mono R (-α')))
          ∘ₗ LinearMap.mulLeft R (pairWeight K' i j))
        (G := (quantize g X ∘ₗ LinearMap.mulLeft R (mono R (-α)))
          ∘ₗ LinearMap.mulLeft R (pairWeight K i j))
        fun v h => key' i j (fun e => hne (by rw [e])) v h
    · simp [pairWeight, extend, Function.extend_apply' _ _ _ hy]
  · simp [pairWeight, extend, Function.extend_apply' _ _ _ hx]

/-- **Proposition 4.9 as a conjugation.** For a unit `Ψ 0` with the functional equation of the
quantum dilogarithm of `X_w`, conjugation by it sends the quantum Hamiltonian of the graph after
the move to the quantum Hamiltonian of the graph before the move.
Ref: [goncharov-kenyon2013] Proposition 4.9, eq. (34) and (45). -/
theorem quantum_hamiltonian_conj [DecidableEq Λ] {O B' : Type*} [Fintype O] [DecidableEq O]
    [Fintype B'] [DecidableEq B'] {ι : Fin 4 → B'} (hι : Function.Injective ι)
    {q : Rˣ} {ω : Λ →+ Λ →+ ℤ} (hω : ∀ v, ω v v = 0) {X : Λ → A} (hX : IsTorus q ω X)
    {w : Λ} {t : ℤ → Aˣ} (ht : Factors q (X w) t) {Ψ : ℤ → Aˣ}
    (hΨ : ∀ k, Ψ (k + 1) = Ψ k * t k) (h0 : ∀ k, Commute (Ψ 0) (t k))
    (hΨX : ∀ v, (Ψ 0 : A) * X v = X v * Ψ (ω w v)) {g : Λ → R} (hg : ∀ v, g (v + w) = g v)
    {L : O → B' → AddMonoidAlgebra R Λ} {a b c d e f α A₁ B₁ C₁ D₁ E₁ F₁ α' : Λ}
    {φ : Fin 2 ⊕ O → ℤ} {ψ : B' → ℤ} (hl : IsLocal (ω w) ι L a b c d e f α φ ψ)
    (hv : VectorMutation w a b c d e f α A₁ B₁ C₁ D₁ E₁ F₁ α') :
    (Ψ 0 : A) * quantize g X (mono R (-α') * partition (extend ι
        (after (mono R A₁) (mono R B₁) (mono R C₁) (mono R D₁) (mono R E₁) (mono R F₁))) L)
        * ((Ψ 0)⁻¹ : Aˣ)
      = quantize g X (mono R (-α) * partition (extend ι
        (before (mono R a) (mono R b) (mono R c) (mono R d) (mono R e) (mono R f))) L) := by
  rw [← quantum_hamiltonian_eq hι hω hX ht hg hl hv]
  have h : ∀ z : AddMonoidAlgebra R Λ, (Ψ 0 : A) * quantize g X z * ((Ψ 0)⁻¹ : Aˣ)
      = quantize g (mutate ω X w t) z := fun z => by
    induction z using AddMonoidAlgebra.induction_linear with
    | zero => simp
    | add x y hx hy =>
      exact (by rw [map_add, mul_add, add_mul, hx, hy, map_add])
    | single v r =>
      refine Eq.trans ?_ (quantize_single g _ v r).symm
      refine (congrArg (fun u => (Ψ 0 : A) * u * ((Ψ 0)⁻¹ : Aˣ)) (quantize_single g X v r)).trans ?_
      simp only [mul_smul_comm, smul_mul_assoc, mutate_eq_conj hΨ h0 (hΨX v)]
  exact h _

end MathlibExt.Cluster.SpiderMove
