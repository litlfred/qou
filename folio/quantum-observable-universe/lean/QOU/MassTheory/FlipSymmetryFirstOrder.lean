import QOU.MassTheory.FlipSymmetryAtOneBridge
import QOU.MassTheory.MarkovPivotalNucleonWeights
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.LinearAlgebra.Trace
import Mathlib.Tactic.NoncommRing

/-!
# Mirror weight sectors agree modulo `q − 1`

Let `D = q⁻¹(hol − 1) + (1 − q⁻¹)T³` be the jet derivative of a braid word acting on
`(C²)^{⊗n}`, realised as `St n → R`, and let the closed strands carry the pivotal weight
`K = diag(q, q⁻¹)`. For a polynomial `f`, compare the trace of `K f(D)` over the states with `m`
bits `u` (`false`) with the trace over the states with `n − m` bits `u`. The main theorem
`sub_one_dvd_sectorTr_sub` says that the two differ by a multiple of `q − 1`, over any
commutative ring, for every braid word, every `T³`, every `f` and every number of strands.

The proof has two steps. Let `F` be the operator that complements every bit.

1. The operators `M` for which `FM − MF` is divisible by `c` form a subalgebra
   (`commModSubalgebra`), because `F(MN) − (MN)F = (FM − MF)N + M(FN − NF)`. For `c = q − 1` it
   contains each braid letter, which is a strand swap plus a multiple of `q − 1`; it contains
   `K`, which is `1` plus a multiple of `q − 1`; and it contains `(1 − q⁻¹)T³`. So it contains
   `K f(D)`.
2. `F` is an involution that exchanges the two sectors. Conjugating by `F` preserves the trace,
   and changes an operator of the subalgebra by a multiple of `c`.

Two further results:

* `genEnd_eq_Rcheck`: the generator on strands `i, j` is Jimbo's `Ř` (the table
  `MarkovPivotalNucleonWeights.Rcheck`) on those two strands and the identity on the others.
* `sectorTr_eq_of_bicommutant`: if `M` commutes with `F`, then so does every operator that
  commutes with the commutant of `M`, and its two sector traces are equal. At `q = 1` this
  covers functions of the braid operator that are not polynomials, such as a logarithm.
-/

namespace QOU.MassTheory.FlipSymmetryFirstOrder

open QOU.MassTheory.FlipSymmetryAtOne

/-! ## Operators that commute with a fixed one modulo `c` -/

section Algebra

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The operators `M` for which `FM − MF` is a multiple of the scalar `c`. -/
def commModSubalgebra (c : R) (F : A) : Subalgebra R A where
  carrier := {M | ∃ E : A, F * M - M * F = c • E}
  mul_mem' := by
    rintro M N ⟨E, hE⟩ ⟨E', hE'⟩
    refine ⟨E * N + M * E', ?_⟩
    rw [smul_add, ← smul_mul_assoc, ← mul_smul_comm, ← hE, ← hE']
    noncomm_ring
  add_mem' := by
    rintro M N ⟨E, hE⟩ ⟨E', hE'⟩
    exact ⟨E + E', by rw [smul_add, ← hE, ← hE']; noncomm_ring⟩
  algebraMap_mem' a := ⟨0, by rw [smul_zero, sub_eq_zero]; exact (Algebra.commutes a F).symm⟩

theorem mem_of_commute (c : R) {F M : A} (h : F * M = M * F) : M ∈ commModSubalgebra c F :=
  ⟨0, by rw [h, sub_self, smul_zero]⟩

/-- Every multiple of `c` is in the subalgebra. -/
theorem smul_mem_of_dvd {c a : R} (h : c ∣ a) (F M : A) : a • M ∈ commModSubalgebra c F := by
  obtain ⟨b, rfl⟩ := h
  exact ⟨b • (F * M - M * F), by
    rw [mul_smul_comm, smul_mul_assoc, ← smul_sub, mul_smul]⟩

theorem aeval_mem {c : R} {F M : A} (hM : M ∈ commModSubalgebra c F) (f : Polynomial R) :
    Polynomial.aeval M f ∈ commModSubalgebra c F := by
  have h := Polynomial.aeval_subalgebra_coe f _ (⟨M, hM⟩ : commModSubalgebra c F)
  exact h ▸ (Polynomial.aeval (⟨M, hM⟩ : commModSubalgebra c F) f).2

end Algebra

variable {n : ℕ} {R : Type*} [CommRing R]

/-! ## The operators on `(C²)^{⊗n}` -/

/-- The diagonal operator with entries `d s`. -/
def diagOp (d : St n → R) : Module.End R (St n → R) where
  toFun x s := d s * x s
  map_add' x y := by funext s; simp [mul_add]
  map_smul' a x := by funext s; simp [mul_left_comm]

/-- The operator that complements every bit. -/
def flipOp : Module.End R (St n → R) := LinearMap.funLeft R R flip

/-- The operator that exchanges strands `i` and `j`. -/
def swapOp (i j : Fin n) : Module.End R (St n → R) :=
  LinearMap.funLeft R R fun s => s ∘ Equiv.swap i j

/-- The Hecke generator on strands `i, j`: `|uu⟩ ↦ q|uu⟩`, `|ud⟩ ↦ |du⟩`, `|du⟩ ↦ |ud⟩ + h|du⟩`,
`|dd⟩ ↦ q|dd⟩`, written as the strand swap plus a diagonal operator. -/
def genEnd (q h : R) (i j : Fin n) : Module.End R (St n → R) :=
  swapOp i j + diagOp fun s => if s i = s j then q - 1 else if s i = false then 0 else h

/-- The operator of a letter: `true` is the generator, `false` its inverse `σ − h`. -/
def letterEnd (q h : R) (l : Fin (n - 1) × Bool) : Module.End R (St n → R) :=
  if l.2 then genEnd q h (loStrand l.1) (hiStrand l.1)
  else genEnd q h (loStrand l.1) (hiStrand l.1) - h • 1

/-- The operator of a braid word. -/
def holEnd (q h : R) (w : List (Fin (n - 1) × Bool)) : Module.End R (St n → R) :=
  (w.map (letterEnd q h)).prod

/-- The jet derivative `q⁻¹(hol − 1) + (1 − q⁻¹)T³`. -/
def jetEnd (qi : R) (hol T3 : Module.End R (St n → R)) : Module.End R (St n → R) :=
  qi • (hol - 1) + (1 - qi) • T3

/-- The pivotal weight `K^{⊗n}`, with `K = diag(q, q⁻¹)` in the basis `u, d`. -/
def pivotalOp (q qi : R) : Module.End R (St n → R) :=
  diagOp fun s => ∏ i, if s i = false then q else qi

/-- The projection to the states with `m` bits `u`. -/
def sectorProj (m : ℕ) : Module.End R (St n → R) :=
  diagOp fun s => if uCount s = m then 1 else 0

/-- The trace over the states with `m` bits `u`. -/
noncomputable def sectorTr (L : Module.End R (St n → R)) (m : ℕ) : R :=
  LinearMap.trace R (St n → R) (sectorProj m * L)

/-- The sector trace is the sum of the diagonal entries over the states with `m` bits `u`. -/
theorem sectorTr_eq_sum (L : Module.End R (St n → R)) (m : ℕ) :
    sectorTr L m = ∑ s : St n, if uCount s = m then L (Pi.single s 1) s else 0 := by
  rw [sectorTr, LinearMap.trace_eq_matrix_trace R (Pi.basisFun R (St n))]
  refine Finset.sum_congr rfl fun s _ => ?_
  have h : (LinearMap.toMatrix (Pi.basisFun R (St n)) (Pi.basisFun R (St n))
      (sectorProj m * L)) s s = (sectorProj m * L : Module.End R (St n → R)) (Pi.single s 1) s := by
    rw [LinearMap.toMatrix_apply, Pi.basisFun_apply, Pi.basisFun_repr]
  refine h.trans ?_
  simp [sectorProj, diagOp]

/-! ## The generator is Jimbo's `Ř` -/

/-- `genEnd` has the entries of the generator of `FlipSymmetryAtOneBridge`. -/
theorem genEnd_single (q h : R) (i j : Fin n) (s t : St n) :
    genEnd q h i j (Pi.single t 1) s = gen q h i j s t := by
  have hsw : s ∘ Equiv.swap i j = t ↔ s = t ∘ Equiv.swap i j := by
    constructor
    · rintro rfl; funext k; simp
    · rintro rfl; funext k; simp
  have hval : genEnd q h i j (Pi.single t 1) s =
      (if s = t ∘ Equiv.swap i j then 1 else 0) +
        (if s i = s j then q - 1 else if s i = false then 0 else h) * (if s = t then 1 else 0) := by
    simp only [genEnd, swapOp, diagOp, LinearMap.add_apply, LinearMap.funLeft_apply,
      LinearMap.coe_mk, AddHom.coe_mk, Pi.add_apply, Pi.single_apply, hsw]
  rw [hval]
  unfold gen
  by_cases ht : t i = t j
  · rw [comp_swap_of_eq ht, if_pos ht]
    by_cases hst : s = t
    · subst hst; simp [ht]
    · simp [hst]
  · rw [if_neg ht]
    by_cases hst : s = t
    · subst hst
      rw [if_neg ht]
      by_cases hs : s i = false <;> simp [hs]
    · by_cases hti : t i = false <;> simp [hst, hti]

/-- Index of a pair of bits in the basis `uu, ud, du, dd` (`false = u`). -/
def pairIx : Bool → Bool → Fin 4
  | false, false => 0
  | false, true => 1
  | true, false => 2
  | true, true => 3

/-- On strands `i, j` the generator is `Ř`, and on every other strand it is the identity. -/
theorem genEnd_eq_Rcheck (q : Rˣ) (i j : Fin n) (s t : St n) :
    genEnd (q : R) ((q : R) - (↑q⁻¹ : R)) i j (Pi.single t 1) s =
      if ∀ k, k ≠ i → k ≠ j → s k = t k then
        MarkovPivotalNucleonWeights.Rcheck q (pairIx (s i) (s j)) (pairIx (t i) (t j))
      else 0 := by
  have e1 : s = t ↔ (∀ k, k ≠ i → k ≠ j → s k = t k) ∧ s i = t i ∧ s j = t j := by
    constructor
    · rintro rfl; simp
    · rintro ⟨h, hi, hj⟩
      funext k
      by_cases h1 : k = i
      · rw [h1, hi]
      by_cases h2 : k = j
      · rw [h2, hj]
      exact h k h1 h2
  have e2 : s = t ∘ Equiv.swap i j ↔
      (∀ k, k ≠ i → k ≠ j → s k = t k) ∧ s i = t j ∧ s j = t i := by
    constructor
    · rintro rfl
      refine ⟨fun k h1 h2 => ?_, by simp, by simp⟩
      simp [Equiv.swap_apply_of_ne_of_ne h1 h2]
    · rintro ⟨h, hi, hj⟩
      funext k
      by_cases h1 : k = i
      · rw [h1, hi]; simp
      by_cases h2 : k = j
      · rw [h2, hj]; simp
      rw [h k h1 h2]; simp [Equiv.swap_apply_of_ne_of_ne h1 h2]
  rw [genEnd_single]
  unfold gen
  simp only [e1, e2]
  by_cases hk : ∀ k, k ≠ i → k ≠ j → s k = t k
  · simp only [eq_true hk, true_and, if_true]
    cases s i <;> cases s j <;> cases t i <;> cases t j <;>
      simp [pairIx, MarkovPivotalNucleonWeights.Rcheck]
  · simp [hk]

/-! ## The bit complement -/

theorem flipOp_mul_self : (flipOp : Module.End R (St n → R)) * flipOp = 1 := by
  refine LinearMap.ext fun x => funext fun s => ?_
  change x (flip (flip s)) = x s
  rw [FlipSymmetryAtOne.flip_flip]

theorem flipOp_mul_swapOp (i j : Fin n) :
    (flipOp : Module.End R (St n → R)) * swapOp i j = swapOp i j * flipOp := by
  refine LinearMap.ext fun x => funext fun s => ?_
  rfl

theorem uCount_flip_eq_iff {m : ℕ} (hm : m ≤ n) (s : St n) :
    uCount (flip s) = m ↔ uCount s = n - m := by
  have := uCount_le s
  rw [uCount_flip]
  omega

/-- The bit complement exchanges the sectors `m` and `n − m`. -/
theorem flipOp_mul_sectorProj {m : ℕ} (hm : m ≤ n) :
    (flipOp : Module.End R (St n → R)) * sectorProj m = sectorProj (n - m) * flipOp := by
  refine LinearMap.ext fun x => funext fun s => ?_
  simp [flipOp, sectorProj, diagOp, LinearMap.funLeft_apply, uCount_flip_eq_iff hm s]

/-- A diagonal operator whose entries are multiples of `c` is a multiple of `c`. -/
theorem exists_diagOp_eq_smul {c : R} {d : St n → R} (h : ∀ s, c ∣ d s) :
    ∃ E : Module.End R (St n → R), diagOp d = c • E := by
  choose e he using h
  refine ⟨diagOp e, LinearMap.ext fun x => funext fun s => ?_⟩
  simp [diagOp, he s, mul_assoc]

theorem diagOp_mem {c : R} {d : St n → R} (h : ∀ s, c ∣ d s) :
    diagOp d ∈ commModSubalgebra c (flipOp : Module.End R (St n → R)) := by
  obtain ⟨E, hE⟩ := exists_diagOp_eq_smul h
  rw [hE]
  exact smul_mem_of_dvd dvd_rfl _ _

/-! ## Membership of the braid operators -/

theorem letterEnd_mem {q h : R} (hh : (q - 1) ∣ h) (l : Fin (n - 1) × Bool) :
    letterEnd q h l ∈ commModSubalgebra (q - 1) (flipOp : Module.End R (St n → R)) := by
  have hg : genEnd q h (loStrand l.1) (hiStrand l.1) ∈
      commModSubalgebra (q - 1) (flipOp : Module.End R (St n → R)) := by
    refine add_mem (mem_of_commute _ (flipOp_mul_swapOp _ _)) (diagOp_mem fun s => ?_)
    split_ifs
    exacts [dvd_rfl, dvd_zero _, hh]
  unfold letterEnd
  split_ifs
  · exact hg
  · exact sub_mem hg (Subalgebra.smul_mem _ (one_mem _) _)

theorem holEnd_mem {q h : R} (hh : (q - 1) ∣ h) (w : List (Fin (n - 1) × Bool)) :
    holEnd q h w ∈ commModSubalgebra (q - 1) (flipOp : Module.End R (St n → R)) := by
  refine list_prod_mem fun M hM => ?_
  obtain ⟨l, -, rfl⟩ := List.mem_map.1 hM
  exact letterEnd_mem hh l

theorem sub_one_dvd_one_sub_inv {q qi : R} (hq : q * qi = 1) : (q - 1) ∣ 1 - qi :=
  ⟨qi, by linear_combination -hq⟩

theorem jetEnd_mem {q qi : R} (hq : q * qi = 1) {hol : Module.End R (St n → R)}
    (hh : hol ∈ commModSubalgebra (q - 1) flipOp) (T3 : Module.End R (St n → R)) :
    jetEnd qi hol T3 ∈ commModSubalgebra (q - 1) flipOp :=
  add_mem (Subalgebra.smul_mem _ (sub_mem hh (one_mem _)) _)
    (smul_mem_of_dvd (sub_one_dvd_one_sub_inv hq) _ _)

theorem pivotalOp_mem {q qi : R} (hq : q * qi = 1) :
    pivotalOp q qi ∈ commModSubalgebra (q - 1) (flipOp : Module.End R (St n → R)) := by
  have hprod : ∀ s : St n, (q - 1) ∣ (∏ i, if s i = false then q else qi) - 1 := by
    intro s
    refine Finset.prod_induction _ (fun x => (q - 1) ∣ x - 1) ?_ (by simp) ?_
    · rintro a b ⟨u, hu⟩ ⟨v, hv⟩
      exact ⟨u * b + v, by linear_combination b * hu + hv⟩
    · intro i _
      split_ifs
      · exact dvd_rfl
      · simpa using (sub_one_dvd_one_sub_inv hq).neg_right
  have heq : pivotalOp q qi = (1 : Module.End R (St n → R)) +
      diagOp fun s => (∏ i, if s i = false then q else qi) - 1 := by
    refine LinearMap.ext fun x => funext fun s => ?_
    simp [pivotalOp, diagOp, sub_mul]
  rw [heq]
  exact add_mem (one_mem _) (diagOp_mem hprod)

/-! ## The mirror sectors -/

/-- If `L` commutes with the bit complement modulo `c`, its mirror sector traces agree
modulo `c`. -/
theorem dvd_sectorTr_sub {c : R} {L : Module.End R (St n → R)}
    (hL : L ∈ commModSubalgebra c flipOp) {m : ℕ} (hm : m ≤ n) :
    c ∣ sectorTr L m - sectorTr L (n - m) := by
  obtain ⟨E, hE⟩ := hL
  have hFL : flipOp * L * flipOp = L + c • (E * flipOp) := by
    rw [← smul_mul_assoc, ← hE, sub_mul, mul_assoc L, flipOp_mul_self, mul_one]
    abel
  have h1 : sectorTr L m = LinearMap.trace R _ (sectorProj (n - m) * (flipOp * L * flipOp)) := by
    have : sectorProj (n - m) * (flipOp * L * flipOp) = flipOp * (sectorProj m * L * flipOp) := by
      rw [← mul_assoc, ← mul_assoc, ← flipOp_mul_sectorProj hm]
      simp only [mul_assoc]
    rw [this, LinearMap.trace_mul_comm, mul_assoc, flipOp_mul_self, mul_one, sectorTr]
  refine ⟨LinearMap.trace R _ (sectorProj (n - m) * (E * flipOp)), ?_⟩
  rw [h1, hFL, mul_add, map_add, mul_smul_comm, map_smul, sectorTr, smul_eq_mul]
  ring

/-- **Mirror sectors agree modulo `q − 1`.** Let `q·q⁻¹ = 1`. For every braid word on `n`
strands, every `T³` and every polynomial `f`, the traces of `K f(D)` over the sector with `m`
bits `u` and over the sector with `n − m` bits `u` differ by a multiple of `q − 1`. -/
theorem sub_one_dvd_sectorTr_sub {q qi : R} (hq : q * qi = 1) (w : List (Fin (n - 1) × Bool))
    (T3 : Module.End R (St n → R)) (f : Polynomial R) {m : ℕ} (hm : m ≤ n) :
    (q - 1) ∣
      sectorTr (pivotalOp q qi * Polynomial.aeval (jetEnd qi (holEnd q (q - qi) w) T3) f) m
      - sectorTr (pivotalOp q qi * Polynomial.aeval (jetEnd qi (holEnd q (q - qi) w) T3) f)
          (n - m) := by
  have hh : (q - 1) ∣ q - qi := ⟨1 + qi, by linear_combination -hq⟩
  exact dvd_sectorTr_sub
    (mul_mem (pivotalOp_mem hq) (aeval_mem (jetEnd_mem hq (holEnd_mem hh w) T3) f)) hm

/-- If `M` commutes with the bit complement and `L` commutes with every operator that commutes
with `M`, then the two mirror sector traces of `L` are equal. -/
theorem sectorTr_eq_of_bicommutant {M L : Module.End R (St n → R)}
    (hM : Commute M flipOp) (hL : ∀ N, Commute M N → Commute L N) {m : ℕ} (hm : m ≤ n) :
    sectorTr L m = sectorTr L (n - m) :=
  sub_eq_zero.1 <| zero_dvd_iff.1 <|
    dvd_sectorTr_sub (mem_of_commute 0 (hL _ hM).eq.symm) hm

/-- The difference is not zero in general: already for one strand and `f = 1` it is `q − q⁻¹`. -/
theorem sectorTr_pivotalOp_one_strand (q qi : R) :
    sectorTr (pivotalOp (n := 1) q qi) 1 - sectorTr (pivotalOp (n := 1) q qi) 0 = q - qi := by
  have h : ∀ m, sectorTr (pivotalOp (n := 1) q qi) m =
      (if m = 0 then qi else 0) + if m = 1 then q else 0 := by
    intro m
    rw [sectorTr_eq_sum, ← (Equiv.funUnique (Fin 1) Bool).symm.sum_comp]
    simp [uCount, pivotalOp, diagOp, Finset.filter_singleton, eq_comm (a := m)]
  simp [h]

end QOU.MassTheory.FlipSymmetryFirstOrder
