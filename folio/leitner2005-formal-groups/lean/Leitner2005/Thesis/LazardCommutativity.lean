import MathlibExt.DividedPowerBialgebra
import Leitner2005.Thesis.DistDvps
import Leitner2005.Thesis.DistHom
import Leitner2005.Thesis.DistCommutativeModel
import Mathlib.RingTheory.Ideal.Quotient.Basic
import Mathlib.RingTheory.Nilpotent.Lemmas

/-!
# One-dimensional formal group laws are commutative over a ring without nilpotent torsion

`isComm`: if no nonzero element of the commutative ring `R` is both nilpotent and torsion, for
example if `R` is reduced or a `ℚ`-algebra, then every one-dimensional formal group law over `R`
is commutative. The converse is `LazardTheorem.lean`.

-- Ref: M. Lazard, Sur les groupes de Lie formels à un paramètre, Bull. SMF 83 (1955).
-/

namespace Leitner2005.Thesis.LazardCommutativity

open MvPowerSeries FormalGroups Leitner2005.Thesis.DistFiltration
  Leitner2005.Thesis.DistHom Leitner2005.Thesis.DistDvps DividedPowerBialgebra
  Leitner2005.DistPresentation
open scoped TensorProduct

noncomputable section

/-- A multi-index in one variable is a number. -/
def idx : ℕ ≃ (Unit →₀ ℕ) where
  toFun n := Finsupp.single () n
  invFun d := d ()
  left_inv n := by simp
  right_inv d := by ext; simp

lemma idx_add (a c : ℕ) : idx (a + c) = idx a + idx c := Finsupp.single_add _ _ _

lemma sum_idx {M : Type*} [AddCommMonoid M] (n : ℕ) (f : (Unit →₀ ℕ) → (Unit →₀ ℕ) → M) :
    ∑ q ∈ Finset.antidiagonal (idx n), f q.1 q.2 =
      ∑ q ∈ Finset.antidiagonal n, f (idx q.1) (idx q.2) := by
  refine (Finset.sum_nbij' (fun q => (idx q.1, idx q.2)) (fun q => (idx.symm q.1, idx.symm q.2))
    ?_ ?_ ?_ ?_ ?_).symm
  · intro q hq
    rw [Finset.mem_antidiagonal] at hq ⊢
    rw [← idx_add, hq]
  · intro q hq
    rw [Finset.mem_antidiagonal] at hq ⊢
    apply idx.injective
    rw [idx_add]; simpa using hq
  · intro q _; simp
  · intro q _; simp
  · intro q _; rfl

section Law

variable {R : Type*} [CommRing R] (G : FormalGroupLaw R Unit)

/-- The basis `δ_n` of `Dist(G)`. -/
def dbasis : Module.Basis ℕ R (DistConvAlg G) :=
  (Finsupp.basisSingleOne (R := R) (ι := Unit →₀ ℕ) : Module.Basis _ R (Dist R Unit)).reindex
    idx.symm

lemma dbasis_apply (n : ℕ) : dbasis G n = (Finsupp.single (idx n) 1 : Dist R Unit) := by
  change (Finsupp.basisSingleOne.reindex idx.symm : Module.Basis ℕ R (Dist R Unit)) n = _
  rw [Module.Basis.reindex_apply]; simp

lemma dbasis_repr (x : DistConvAlg G) (n : ℕ) :
    (dbasis G).repr x n = (show Dist R Unit from x) (idx n) := by
  change (Finsupp.basisSingleOne.reindex idx.symm : Module.Basis ℕ R (Dist R Unit)).repr x n = _
  exact (Module.Basis.repr_reindex_apply _ _ _ _).trans rfl

lemma dbasis_zero : dbasis G 0 = 1 := by
  rw [dbasis_apply]
  change (Finsupp.single (Finsupp.single () 0) 1 : Dist R Unit) = Finsupp.single 0 1
  rw [Finsupp.single_zero]

lemma comul_dbasis (n : ℕ) : comul G (dbasis G n) =
    ∑ q ∈ Finset.antidiagonal n, dbasis G q.1 ⊗ₜ[R] dbasis G q.2 := by
  simp only [dbasis_apply]
  refine (comulLin_single (R := R) (idx n)).trans ?_
  exact (Finset.sum_congr (Finset.ext fun y =>
    (@Finset.mem_antidiagonal _ _ (_) _ _).trans (@Finset.mem_antidiagonal _ _ (_) _ _).symm)
    fun _ _ => rfl).trans (sum_idx (M := Dist R Unit ⊗[R] Dist R Unit) n
      (fun a c => (Finsupp.single a (1 : R) : Dist R Unit) ⊗ₜ[R] (Finsupp.single c (1 : R) : Dist R Unit)))

/-- The structure constants of `Dist(G)` are the coefficients of the powers of `F`. -/
lemma con_dbasis (k i j : ℕ) :
    con (dbasis G) k i j = coeff (pairIdx (idx i) (idx j)) (G.F () ^ k) := by
  rw [con, dbasis_repr, dbasis_apply, dbasis_apply]
  refine (conv_single_single_apply (G := G) (idx i) (idx j) (idx k)).trans ?_
  congr 1
  exact Finsupp.prod_single_index (h := fun j n => G.F j ^ n) (pow_zero _)

lemma con_dbasis_map {S : Type*} [CommRing S] (φ : R →+* S) (k i j : ℕ) :
    con (dbasis (G.map φ)) k i j = φ (con (dbasis G) k i j) := by
  rw [con_dbasis, con_dbasis]
  change coeff _ (MvPowerSeries.map φ (G.F ()) ^ k) = _
  rw [← map_pow, coeff_map]

/-- `R` has no nonzero element that is both nilpotent and torsion. -/
def NoNilpotentTorsion (R : Type*) [CommRing R] : Prop :=
  ∀ x : R, IsNilpotent x → ∀ N : ℕ, N ≠ 0 → N • x = 0 → x = 0

lemma noNilpotentTorsion_of_isReduced (R : Type*) [CommRing R] [IsReduced R] :
    NoNilpotentTorsion R := fun _ hx _ _ _ => hx.eq_zero

variable {G}

/-- Over a domain, `Dist(G)` is commutative. -/
theorem con_comm_of_domain [IsDomain R] (k i j : ℕ) :
    con (dbasis G) k i j = con (dbasis G) k j i := by
  obtain ⟨p, hp⟩ := CharP.exists R
  rcases CharP.char_is_prime_or_zero R p with hpr | rfl
  · haveI : Fact p.Prime := ⟨hpr⟩
    rw [con, con, comm_of_domain (dbasis G) (comul G) (comul_dbasis G) (dbasis_zero G) p]
  · haveI : CharZero R := CharP.charP_to_charZero R
    obtain ⟨N, hN, h⟩ := exists_smul_con (dbasis G) (comul G) (comul_dbasis G) (dbasis_zero G) i j
    have h1 := h k
    rw [nsmul_eq_mul] at h1
    exact sub_eq_zero.mp ((mul_eq_zero.mp h1).resolve_left (Nat.cast_ne_zero.mpr hN))

theorem con_comm (hR : NoNilpotentTorsion R) (k i j : ℕ) :
    con (dbasis G) k i j = con (dbasis G) k j i := by
  rw [← sub_eq_zero]
  obtain ⟨N, hN, h⟩ := exists_smul_con (dbasis G) (comul G) (comul_dbasis G) (dbasis_zero G) i j
  refine hR _ ?_ N hN (h k)
  rw [nilpotent_iff_mem_prime]
  intro P hP
  rw [← Ideal.Quotient.eq_zero_iff_mem, map_sub, ← con_dbasis_map, ← con_dbasis_map,
    con_comm_of_domain, sub_self]

end Law

/-- **A bialgebra with a divided power basis `δ_0 = 1, δ_1, δ_2, …` is commutative**, if the
ring of scalars has no nilpotent torsion. -/
theorem mul_comm_of_divided_powers {R : Type*} [CommRing R] (hR : NoNilpotentTorsion R)
    {D : Type*} [Ring D] [Algebra R D] (b : Module.Basis ℕ R D) (Δ : D →ₐ[R] D ⊗[R] D)
    (hΔ : ∀ n, Δ (b n) = ∑ q ∈ Finset.antidiagonal n, b q.1 ⊗ₜ[R] b q.2) (h0 : b 0 = 1)
    (x y : D) : x * y = y * x := by
  let c := b.reindex idx
  have hc : ∀ d, c d = b (idx.symm d) := fun d => Module.Basis.reindex_apply _ _ _
  obtain ⟨G, hG, -⟩ := exists_law_of_comul c Δ (fun J => by
    obtain ⟨n, rfl⟩ := idx.surjective J
    simp only [hc]
    rw [Equiv.symm_apply_apply, hΔ]
    have h1 := sum_idx (M := D ⊗[R] D) n fun a d => b (idx.symm a) ⊗ₜ[R] b (idx.symm d)
    simp only [Equiv.symm_apply_apply] at h1
    convert h1.symm) (by rw [hc, ← h0]; rfl)
  have key : ∀ i j, b i * b j = b j * b i := fun i j => by
    refine c.repr.injective (Finsupp.ext fun K => ?_)
    obtain ⟨k, rfl⟩ := idx.surjective K
    have hb : ∀ i, c.repr (b i) = (Finsupp.single (idx i) 1 : Dist R Unit) := fun i => by
      rw [← Module.Basis.repr_self c, hc, Equiv.symm_apply_apply]
    rw [hG, hG, hb, hb]
    have := con_comm (G := G) hR k i j
    rw [con, con, dbasis_repr, dbasis_repr, dbasis_apply, dbasis_apply] at this
    exact this
  have h : LinearMap.mul R D = (LinearMap.mul R D).flip :=
    b.ext fun i => b.ext fun j => (key i j : _)
  exact LinearMap.congr_fun₂ h x y

/-- **Lazard.** A one-dimensional formal group law over a ring without nilpotent torsion is
commutative. -/
theorem isComm {R : Type*} [CommRing R] (hR : NoNilpotentTorsion R) (G : FormalGroupLaw R Unit) :
    G.IsComm := by
  rintro ⟨⟩
  let sw : Fin 2 × Unit → Fin 2 × Unit := fun x => (Equiv.swap 0 1 x.1, x.2)
  have hsw : Function.Injective sw := fun x y h =>
    Prod.ext ((Equiv.swap 0 1).injective (congrArg Prod.fst h)) rfl
  have hemb : subst2 (coords 1) (coords 0) (G.F ()) = embed sw (G.F ()) := by
    rw [subst2, embed]
    congr 1
    funext ⟨k, i⟩
    fin_cases k <;> rfl
  have hpair : ∀ i j, Finsupp.mapDomain sw (pairIdx (idx i) (idx j)) = pairIdx (idx j) (idx i) := by
    intro i j
    rw [pairIdx, Finsupp.mapDomain_add, ← Finsupp.mapDomain_comp, ← Finsupp.mapDomain_comp,
      pairIdx, add_comm]
    rfl
  rw [hemb]
  ext d
  obtain ⟨i, j, rfl⟩ : ∃ i j, d = pairIdx (idx i) (idx j) :=
    ⟨d (0, ()), d (1, ()), pairIdx_ext (fun _ => by rw [pairIdx_apply_zero]; simp [idx])
      (fun _ => by rw [pairIdx_apply_one]; simp [idx])⟩
  rw [← hpair j i, coeff_embed_mapDomain hsw, hpair]
  have := con_comm (G := G) hR 1 j i
  rwa [con_dbasis, con_dbasis, pow_one] at this

end

end Leitner2005.Thesis.LazardCommutativity
