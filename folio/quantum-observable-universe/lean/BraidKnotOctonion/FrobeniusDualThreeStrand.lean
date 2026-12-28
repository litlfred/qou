import BraidKnotOctonion.ThreeStrandStarForm

/-!
# The Frobenius dual on three strands

For a state `K = ∑ c_i b_i` in the normal-form basis of `H₃`, a dual of `K` is an element `a` of `H₃` with
`tr(a b_j) = c_j` for every `j`.

* If the determinant of the Gram table is a unit, every state has exactly one dual.
* At the Markov parameter `(q² + 1) z = q³` a state with a dual satisfies `∑ c_j v_j = 0`, where `v` is the vector of the
  antisymmetriser. If `(q⁴ + 1)(q⁴ + q² + 1)` is a unit this is also sufficient, and two duals differ by a multiple of the
  antisymmetriser. No single basis element has a dual.
* A dual of `b_k` reads the coefficient at `b_k`. The coefficients of the words that the page tabulates are listed.

Everything is over an arbitrary commutative ring.
-/

namespace QOU.BraidKnot.ThreeStrandGram

open QOU.BraidKnot.HeckeFunctional QOU.MathlibExt.HeckeTowerWitness
open QOU.MassTheory.Backing.FrobeniusGramMatrix QOU.MassTheory.Backing.MarkovGramStarPositive

universe u

variable {R : Type u} [CommRing R] (h : R)

/-- `a` is a Frobenius dual of the state with coefficients `c`. -/
def IsDual (z : R) (a : HeckeTower R h) (c : Fin 6 → R) : Prop :=
  a ∈ twH h 2 ∧ ∀ j, towerTr z h (a * pB h j) = c j

/-- The coordinates of the antisymmetriser. -/
def antiV (q : R) : Fin 6 → R := ![-q ^ 3, q ^ 2, q ^ 2, -q, -q, 1]

theorem anti_sum (q : R) : ∑ j, antiV q j • pB h j = anti h q := by
  rw [anti_eq]; simp [Fin.sum_univ_six, antiV]

theorem tr_sum (z : R) (x : Fin 6 → R) (j : Fin 6) :
    towerTr z h ((∑ i, x i • pB h i) * pB h j) = ∑ i, x i * stated z h i j := by
  simp only [Finset.sum_mul, smul_mul_assoc, map_sum, map_smul, gram_page, smul_eq_mul]

theorem tr_sum_right (z : R) (a : HeckeTower R h) (x : Fin 6 → R) :
    towerTr z h (a * ∑ j, x j • pB h j) = ∑ j, x j * towerTr z h (a * pB h j) := by
  simp only [Finset.mul_sum, mul_smul_comm, map_sum, map_smul, smul_eq_mul]

theorem coords (a : HeckeTower R h) : a ∈ twH h 2 ↔ ∃ x : Fin 6 → R, ∑ i, x i • pB h i = a :=
  (gram_every_item h).1.2 a

/-- A square table with a two-sided inverse gives a bijection `x ↦ x G`. -/
theorem solve {n : ℕ} {G J : Fin n → Fin n → R} (hGJ : ∀ i j, ∑ k, G i k * J k j = if i = j then 1 else 0)
    (hJG : ∀ i j, ∑ k, J i k * G k j = if i = j then 1 else 0) (c : Fin n → R) :
    ∃! x : Fin n → R, ∀ j, ∑ i, x i * G i j = c j := by
  refine ⟨fun i => ∑ k, c k * J k i, fun j => ?_, fun y hy => ?_⟩
  · simp only [Finset.sum_mul, mul_assoc]
    rw [Finset.sum_comm]
    simp only [← Finset.mul_sum, hJG]
    simp
  · funext i
    simp only [← hy, Finset.sum_mul, mul_assoc]
    rw [Finset.sum_comm]
    simp only [← Finset.mul_sum, hGJ]
    simp

theorem solve_stated {z : R} (u : IsUnit (stated z h).det) (c : Fin 6 → R) :
    ∃! x : Fin 6 → R, ∀ j, ∑ i, x i * stated z h i j = c j := by
  obtain ⟨d, hd⟩ := isUnit_iff_exists_inv'.1 u
  refine solve (J := fun i j => d * (stated z h).adjugate i j) (fun i j => ?_) (fun i j => ?_) c
  · have e : ∑ k, stated z h i k * (stated z h).adjugate k j = (stated z h).det * (if i = j then 1 else 0) :=
      congrFun (congrFun (stated z h).mul_adjugate i) j
    calc _ = d * ∑ k, stated z h i k * (stated z h).adjugate k j := by
          rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun k _ => by ring
      _ = _ := by rw [e, ← mul_assoc, hd, one_mul]
  · have e : ∑ k, (stated z h).adjugate i k * stated z h k j = (stated z h).det * (if i = j then 1 else 0) :=
      congrFun (congrFun (stated z h).adjugate_mul i) j
    calc _ = d * ∑ k, (stated z h).adjugate i k * stated z h k j := by
          rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun k _ => by ring
      _ = _ := by rw [e, ← mul_assoc, hd, one_mul]

theorem solve_minor {z : R} (u : IsUnit (leadingMinor z h).det) (c : Fin 5 → R) :
    ∃! x : Fin 5 → R, ∀ j, ∑ i, x i * leadingMinor z h i j = c j := by
  obtain ⟨d, hd⟩ := isUnit_iff_exists_inv'.1 u
  refine solve (J := fun i j => d * (leadingMinor z h).adjugate i j) (fun i j => ?_) (fun i j => ?_) c
  · have e : ∑ k, leadingMinor z h i k * (leadingMinor z h).adjugate k j = (leadingMinor z h).det * (if i = j then 1 else 0) :=
      congrFun (congrFun (leadingMinor z h).mul_adjugate i) j
    calc _ = d * ∑ k, leadingMinor z h i k * (leadingMinor z h).adjugate k j := by
          rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun k _ => by ring
      _ = _ := by rw [e, ← mul_assoc, hd, one_mul]
  · have e : ∑ k, (leadingMinor z h).adjugate i k * leadingMinor z h k j = (leadingMinor z h).det * (if i = j then 1 else 0) :=
      congrFun (congrFun (leadingMinor z h).adjugate_mul i) j
    calc _ = d * ∑ k, (leadingMinor z h).adjugate i k * leadingMinor z h k j := by
          rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun k _ => by ring
      _ = _ := by rw [e, ← mul_assoc, hd, one_mul]

/-- The dual through a left inverse of the Gram table: `K^∨ = ∑ c_i J_ij b_j` when `J G = 1`. -/
theorem dual_formula (z : R) (J : Fin 6 → Fin 6 → R) (hJ : ∀ i j, ∑ k, J i k * stated z h k j = if i = j then 1 else 0)
    (c : Fin 6 → R) : IsDual h z (∑ j, (∑ i, c i * J i j) • pB h j) c := by
  refine ⟨(coords h _).2 ⟨_, rfl⟩, fun j => ?_⟩
  rw [tr_sum]
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  simp_rw [mul_assoc, ← Finset.mul_sum, hJ]
  simp [Finset.sum_ite_eq]

/-- **The Frobenius dual on three strands.** -/
theorem frobenius_dual_every_item :
    -- a determinant that is a unit: exactly one dual for every state, and it reads the coefficients
    (∀ z : R, IsUnit (stated z h).det → ∀ c : Fin 6 → R, ∃! a, IsDual h z a c) ∧
    -- it is `∑ c_i (G⁻¹)_ij b_j`
    (∀ (z : R) (J : Fin 6 → Fin 6 → R), (∀ i j, ∑ k, J i k * stated z h k j = if i = j then 1 else 0) → ∀ c,
      IsDual h z (∑ j, (∑ i, c i * J i j) • pB h j) c) ∧
    (∀ (z : R) (a : HeckeTower R h) (c x : Fin 6 → R), IsDual h z a c →
      towerTr z h (a * ∑ j, x j • pB h j) = ∑ j, x j * c j) ∧
    -- the Markov parameter
    (∀ q qi : R, q * qi = 1 → h = q - qi → ∀ z : R, (q ^ 2 + 1) * z = q ^ 3 →
      (∀ a c, IsDual h z a c → ∑ j, antiV q j * c j = 0) ∧
      (Nontrivial R → ∀ k, ¬ ∃ a, IsDual h z a (Pi.single k 1)) ∧
      (∀ a c (r : R), IsDual h z a c → IsDual h z (a + r • anti h q) c) ∧
      (IsUnit ((q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1)) →
        (∀ c, ∑ j, antiV q j * c j = 0 → ∃ a, IsDual h z a c) ∧
        ∀ a a' c, IsDual h z a c → IsDual h z a' c → ∃ r : R, a' = a + r • anti h q)) ∧
    -- the words of the table: `σ_0`, `σ_0²`, `σ_0³`, `σ_0σ_1σ_0`, `(σ_0σ_1)²σ_0`
    (twGen h 0 = pB h 1 ∧ twGen h 0 ^ 2 = pB h 0 + h • pB h 1 ∧ twGen h 0 ^ 3 = h • pB h 0 + (h ^ 2 + 1) • pB h 1 ∧
      twGen h 0 * twGen h 1 * twGen h 0 = pB h 5 ∧
      (twGen h 0 * twGen h 1) ^ 2 * twGen h 0 = pB h 2 + h • pB h 3 + h • pB h 4 + h ^ 2 • pB h 5) ∧
    -- `e⁻` is a unit
    (twGen h 0 * twGen h 1 * twGen h 0) * (twGenInv h 0 * twGenInv h 1 * twGenInv h 0) = 1 := by
  have sq : ∀ i, twGen h i * twGen h i = h • twGen h i + 1 := fun i => by
    rw [twGen_quad, add_comm]
  have inv : ∀ i, twGen h i * twGenInv h i = 1 := mul_twGenInv h
  have dualOf : ∀ (z : R) (x c : Fin 6 → R), (∀ j, ∑ i, x i * stated z h i j = c j) → IsDual h z (∑ i, x i • pB h i) c :=
    fun z x c e => ⟨(coords h _).2 ⟨x, rfl⟩, fun j => by rw [tr_sum]; exact e j⟩
  refine ⟨fun z u c => ?_, dual_formula h, fun z a c x ha => ?_, fun q qi hq hh z hz => ?_, ⟨rfl, ?_, ?_, rfl, ?_⟩, ?_⟩
  · obtain ⟨x, hx, ux⟩ := solve_stated h u c
    refine ⟨_, dualOf z x c hx, ?_⟩
    rintro a ⟨ha, ea⟩
    obtain ⟨y, rfl⟩ := (coords h a).1 ha
    rw [ux y fun j => by rw [← tr_sum]; exact ea j]
  · rw [tr_sum_right]; exact Finset.sum_congr rfl fun j _ => by rw [ha.2 j]
  · have K := ((gram_every_item h).2.2.2.2 q qi hq hh).2 z hz
    have antiR : ∀ a, a ∈ twH h 2 → towerTr z h (a * anti h q) = 0 := fun a ha => by
      obtain ⟨y, rfl⟩ := (coords h a).1 ha
      simp only [Finset.sum_mul, smul_mul_assoc, map_sum, map_smul, K.1, smul_zero, Finset.sum_const_zero]
    have orth : ∀ a c, IsDual h z a c → ∑ j, antiV q j * c j = 0 := fun a c ha => by
      have := antiR a ha.1
      rw [← anti_sum, tr_sum_right] at this
      simpa only [ha.2] using this
    have mem : anti h q ∈ twH h 2 := (coords h _).2 ⟨_, anti_sum h q⟩
    have add : ∀ a c (r : R), IsDual h z a c → IsDual h z (a + r • anti h q) c := fun a c r ha =>
      ⟨Subalgebra.add_mem _ ha.1 (Subalgebra.smul_mem _ mem r), fun j => by
        rw [add_mul, smul_mul_assoc, map_add, map_smul, towerTr_mul_comm z h (anti h q), K.1, smul_zero, add_zero, ha.2]⟩
    refine ⟨orth, fun _ k => ?_, add, fun u => ?_⟩
    · rintro ⟨a, ha⟩
      have e := orth a _ ha
      have uq : IsUnit q := isUnit_iff_exists_inv.2 ⟨qi, hq⟩
      have uk : IsUnit (antiV q k) := by
        fin_cases k
        · exact (uq.pow 3).neg
        · exact uq.pow 2
        · exact uq.pow 2
        · exact uq.neg
        · exact uq.neg
        · exact isUnit_one
      simp only [Pi.single_apply, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true] at e
      exact not_isUnit_zero (e ▸ uk)
    · have um : IsUnit (leadingMinor z h).det := by
        have e : (q ^ 2 + 1) ^ 10 * (leadingMinor z h).det = -((q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1) ^ 4) := by
          rw [K.2.2.2.1]; ring
        have v : IsUnit (-((q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1) ^ 4)) :=
          ((isUnit_of_mul_isUnit_left u).mul ((isUnit_of_mul_isUnit_right u).pow 4)).neg
        exact isUnit_of_mul_isUnit_right (e ▸ v)
      have mn : ∀ i j : Fin 5, leadingMinor z h i j = stated z h i.castSucc j.castSucc := K.2.2.1
      have last1 : antiV q (Fin.last 5) = 1 := rfl
      refine ⟨fun c hc => ?_, fun a a' c ha ha' => ?_⟩
      · obtain ⟨x, hx, -⟩ := solve_minor h um fun j => c j.castSucc
        have first : ∀ j : Fin 5, ∑ i, (Fin.snoc x 0 : Fin 6 → R) i * stated z h i j.castSucc = c j.castSucc := fun j => by
          rw [Fin.sum_univ_castSucc]; simp only [Fin.snoc_castSucc, Fin.snoc_last, zero_mul, add_zero, ← mn]; exact hx j
        refine ⟨_, dualOf z (Fin.snoc x 0) c fun j => ?_⟩
        refine Fin.lastCases ?_ first j
        have o := orth _ _ (dualOf z (Fin.snoc x 0) _ fun _ => rfl)
        rw [Fin.sum_univ_castSucc, last1, one_mul] at o hc
        simp only [first] at o
        exact (add_left_cancel (o.trans hc.symm))
      · obtain ⟨x, rfl⟩ := (coords h a).1 ha.1
        obtain ⟨y, rfl⟩ := (coords h a').1 ha'.1
        refine ⟨y (Fin.last 5) - x (Fin.last 5), ?_⟩
        have b := add _ c (y (Fin.last 5) - x (Fin.last 5)) ha
        have e1 : ∑ i, x i • pB h i + (y (Fin.last 5) - x (Fin.last 5)) • anti h q =
            ∑ i, (x i + (y (Fin.last 5) - x (Fin.last 5)) * antiV q i) • pB h i := by
          rw [← anti_sum]; simp only [Finset.smul_sum, smul_smul, add_smul, Finset.sum_add_distrib]
        rw [e1] at b ⊢
        set w : Fin 6 → R := fun i => x i + (y (Fin.last 5) - x (Fin.last 5)) * antiV q i with hw
        have wl : w (Fin.last 5) = y (Fin.last 5) := by rw [hw]; simp only [last1]; ring
        obtain ⟨t, -, ut⟩ := solve_minor h um fun j => c j.castSucc - y (Fin.last 5) * stated z h (Fin.last 5) j.castSucc
        have red : ∀ s : Fin 6 → R, s (Fin.last 5) = y (Fin.last 5) → IsDual h z (∑ i, s i • pB h i) c →
            (fun i : Fin 5 => s i.castSucc) = t := fun s sl hs => ut _ fun j => by
          have := hs.2 j.castSucc
          rw [tr_sum, Fin.sum_univ_castSucc, sl] at this
          simp only [mn]; rw [← this]; ring
        have wy : w = y := funext fun i => Fin.lastCases wl (fun i => congrFun ((red w wl b).trans (red y rfl ha').symm) i) i
        exact congrArg (fun s : Fin 6 → R => ∑ i, s i • pB h i) wy.symm
  · rw [pow_two, sq, add_comm]; rfl
  · rw [pow_succ, pow_two, sq, add_mul, one_mul, smul_mul_assoc, sq]
    change _ = h • (1 : HeckeTower R h) + (h ^ 2 + 1) • twGen h 0
    module
  · have := (gram_every_item h).2.1.2.2.2.2.1
    change pB h 3 ^ 2 * twGen h 0 = _
    rw [pow_two, mul_assoc]
    refine Eq.trans this ?_
    module
  · calc _ = twGen h 0 * (twGen h 1 * (twGen h 0 * twGenInv h 0) * twGenInv h 1) * twGenInv h 0 := by simp only [mul_assoc]
      _ = 1 := by rw [inv, mul_one, inv, mul_one, inv]

end QOU.BraidKnot.ThreeStrandGram
