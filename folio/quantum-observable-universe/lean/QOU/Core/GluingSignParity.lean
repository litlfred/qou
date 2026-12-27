import QOU.Core.GluingFaceSum
import QOU.Core.GluingFlags
import MathlibExt.PermFourWeight

/-!
# The parity of the signs on a gluing

Two systems of signs on the edges of the tetrahedra of a gluing, that change by a cocycle across the faces, give the same total modulo two.

The numbers are modulo two. `s i a b` belongs to the edge from `a` to `b` of the tetrahedron `i`, and changes by `1` if the direction changes. Across the
face `k` it changes by `χ i k a + χ i k b`. The numbers `χ` add up to `0` around every edge, in the form `flat`.
-/

set_option autoImplicit false

namespace QOU.Core.GluingSignParity

open QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags MathlibExt.PermFourWeight Equiv Finset

variable {n : ℕ} {G : Gluing n}

/-- **A system of signs** on the edges and at the faces. -/
structure Signs (h : G.WellFormed) where
  s : Fin n → Fin 4 → Fin 4 → ZMod 2
  χ : Fin n → Fin 4 → Fin 4 → ZMod 2
  K : TetFlag n → ZMod 2
  swap : ∀ i a b, a ≠ b → s i b a = s i a b + 1
  cross : ∀ i k a b, a ≠ k → b ≠ k → a ≠ b → s (G.partner i k).1 (G.perm i k a) (G.perm i k b) = s i a b + χ i k a + χ i k b
  K_two : ∀ x, K (step h 2 x) = K x
  flat : ∀ x : TetFlag n, χ x.1 (x.2 3) (x.2 0) = K (step h 3 x) + K x

/-- **A direction on every edge** of the glued space. -/
structure Directions (h : G.WellFormed) where
  u : Fin n → Fin 4 → Fin 4 → ZMod 2
  swap : ∀ i a b, a ≠ b → u i b a = u i a b + 1
  cross : ∀ i k a b, a ≠ k → b ≠ k → a ≠ b → u (G.partner i k).1 (G.perm i k a) (G.perm i k b) = u i a b

/-- `1` for the even flags. -/
def e (x : TetFlag n) : ZMod 2 := ev (sgn x)

theorem e_step (h : G.WellFormed) (j : Fin 4) (x : TetFlag n) : e (step h j x) = e x + 1 := by
  unfold e
  rw [sgn_step, ev_neg (sgn_eq x)]

theorem sum_step (h : G.WellFormed) (j : Fin 4) (F : TetFlag n → ZMod 2) : ∑ x, F (step h j x) = ∑ x, F x :=
  Equiv.sum_comp (Function.Involutive.toPerm (step h j) (step_step h j)) F

theorem two_mul_zmod (a : ZMod 2) : a + a = 0 := CharTwo.add_self_eq_zero a

/-- **The sum over the flags.** -/
theorem sum_flags (h : G.WellFormed) {d σ r μ₀ μ₁ K : TetFlag n → ZMod 2} (d0 : ∀ x, d (step h 0 x) = d x + 1) (d2 : ∀ x, d (step h 2 x) = d x)
    (d3 : ∀ x, d (step h 3 x) = d x) (s3 : ∀ x, σ (step h 3 x) = σ x + μ₀ x + μ₁ x) (r0 : ∀ x, r (step h 0 x) = r x)
    (r3 : ∀ x, r (step h 3 x) = r x + 1) (m0 : ∀ x, μ₀ (step h 0 x) = μ₁ x) (m3 : ∀ x, μ₁ (step h 3 x) = μ₁ x) (k2 : ∀ x, K (step h 2 x) = K x)
    (k3 : ∀ x, μ₀ x = K (step h 3 x) + K x) : ∑ x, (e x * d x * σ x + d x * r x * σ x + e x * r x * μ₀ x) = 0 := by
  have a1 : ∑ x, (e x + 1) * d x * r x * σ x = ∑ x, e x * d x * (r x + 1) * (σ x + μ₀ x + μ₁ x) := by
    rw [← sum_step h 3]
    refine sum_congr rfl fun x _ => ?_
    rw [e_step, d3, r3, s3]
    linear_combination d x * (r x + 1) * (σ x + μ₀ x + μ₁ x) * two_mul_zmod 1
  have a2 : ∑ x, e x * (d x + 1) * r x * μ₀ x = ∑ x, (e x + 1) * d x * r x * μ₁ x := by
    rw [← sum_step h 0]
    refine sum_congr rfl fun x _ => ?_
    rw [e_step, d0, r0, m0]
    linear_combination (e x + 1) * r x * μ₁ x * two_mul_zmod 1
  have a3 : ∑ x, (e x + 1) * d x * r x * μ₁ x = ∑ x, e x * d x * (r x + 1) * μ₁ x := by
    rw [← sum_step h 3]
    refine sum_congr rfl fun x _ => ?_
    rw [e_step, d3, r3, m3]
    linear_combination d x * (r x + 1) * μ₁ x * two_mul_zmod 1
  have a4 : ∑ x, e x * d x * K (step h 3 x) = ∑ x, e x * d x * K x := by
    rw [← sum_step h 3, ← sum_step h 2]
    refine sum_congr rfl fun x _ => ?_
    rw [step_step, e_step, e_step, d3, d2, k2]
    linear_combination d x * K x * two_mul_zmod 1
  have key : ∑ x, (e x * d x * σ x + d x * r x * σ x + e x * r x * μ₀ x) =
      ∑ x, e x * d x * σ x + ∑ x, e x * d x * r x * σ x + ∑ x, (e x + 1) * d x * r x * σ x + ∑ x, e x * d x * r x * μ₀ x +
        ∑ x, e x * (d x + 1) * r x * μ₀ x := by
    simp only [← sum_add_distrib]
    refine sum_congr rfl fun x _ => ?_
    linear_combination (-(e x * d x * r x * σ x) - e x * d x * r x * μ₀ x) * two_mul_zmod 1
  rw [key, a1, a2, a3]
  have : ∑ x, e x * d x * μ₀ x = 0 := by
    rw [sum_congr rfl fun x _ => by rw [k3, mul_add], sum_add_distrib, a4]
    exact two_mul_zmod _
  rw [← this]
  simp only [← sum_add_distrib]
  refine sum_congr rfl fun x _ => ?_
  linear_combination (e x * d x * σ x + e x * d x * r x * σ x + e x * d x * r x * μ₀ x + e x * d x * (r x + 1) * μ₁ x) * two_mul_zmod 1

theorem step_comm (h : G.WellFormed) (x : TetFlag n) : step h 0 (step h 3 x) = step h 3 (step h 0 x) := by
  obtain ⟨i, σ⟩ := x
  have e3 : (σ * Equiv.swap 0 1 : Perm (Fin 4)) 3 = σ 3 := congrArg σ (show Equiv.swap (0 : Fin 4) 1 3 = 3 by decide)
  show ((G.partner i (σ 3)).1, permEquiv h i (σ 3) * σ * Equiv.swap 0 1) =
    ((G.partner i ((σ * Equiv.swap 0 1 : Perm (Fin 4)) 3)).1, permEquiv h i ((σ * Equiv.swap 0 1 : Perm (Fin 4)) 3) * (σ * Equiv.swap 0 1))
  rw [e3, mul_assoc]

/-- **The parity of the signs.** Two systems of signs on a gluing have the same total, if the number for the pairs of edges is the area form of the
numbers of the two systems. -/
theorem total (h : G.WellFormed) (S T : Signs h) (U : Directions h) :
    ∑ i, (numB (S.s i) * numA (T.s i) + numA (S.s i) * numB (T.s i) + (S.s i 1 2 + S.s i 0 3) + (T.s i 1 2 + T.s i 0 3)) +
      ∑ p ∈ faceRep G, ∑ a ∈ univ.erase p.2, (S.χ p.1 p.2 a + T.χ p.1 p.2 a) = 0 := by
  have ne : ∀ (x : TetFlag n) {a b : Fin 4}, a ≠ b → x.2 a ≠ x.2 b := fun x a b hab he => hab (x.2.injective he)
  have h03 : ∀ x : TetFlag n, (step h 3 x).2 3 = (G.partner x.1 (x.2 3)).2 := fun x => h.2.2.1 x.1 (x.2 3)
  let r : Fin n × Fin 4 → ZMod 2 := fun p => if p ∈ faceRep G then 1 else 0
  have hr : ∀ p : Fin n × Fin 4, r (G.partner p.1 p.2) = r p + 1 := fun p => by
    have h1 : toLex p ≠ toLex (G.partner p.1 p.2) := fun e => h.1 p.1 p.2 (toLex.injective e).symm
    have h2 : p ∈ faceRep G ↔ toLex p < toLex (G.partner p.1 p.2) := by simp [faceRep]
    have h3 : G.partner p.1 p.2 ∈ faceRep G ↔ toLex (G.partner p.1 p.2) < toLex p := by simp [faceRep, h.2.1 p.1 p.2]
    simp only [r, h2, h3]
    rcases lt_or_gt_of_ne h1 with h4 | h4
    · rw [if_neg h4.asymm, if_pos h4]; rfl
    · rw [if_pos h4, if_neg h4.asymm]; rfl
  let σ : Fin n → Fin 4 → Fin 4 → ZMod 2 := fun i a b => S.s i a b + T.s i a b
  let μ : Fin n → Fin 4 → Fin 4 → ZMod 2 := fun i k a => S.χ i k a + T.χ i k a
  have hσ : ∀ i a b, a ≠ b → σ i b a = σ i a b := fun i a b hab => by
    simp only [σ]; rw [S.swap i a b hab, T.swap i a b hab]; linear_combination two_mul_zmod 1
  have hσ3 : ∀ i k a b, a ≠ k → b ≠ k → a ≠ b → σ (G.partner i k).1 (G.perm i k a) (G.perm i k b) = σ i a b + μ i k a + μ i k b :=
    fun i k a b h1 h2 h3 => by simp only [σ, μ]; rw [S.cross i k a b h1 h2 h3, T.cross i k a b h1 h2 h3]; ring
  have hK : ∀ x : TetFlag n, μ x.1 (x.2 3) (x.2 0) = (S.K (step h 3 x) + T.K (step h 3 x)) + (S.K x + T.K x) := fun x => by
    simp only [μ]; rw [S.flat, T.flat]; ring
  have s0 : ∀ (x : TetFlag n) , (step h 0 x).2 0 = x.2 1 ∧ (step h 0 x).2 1 = x.2 0 ∧ (step h 0 x).2 2 = x.2 2 ∧ (step h 0 x).2 3 = x.2 3 := fun x =>
    ⟨congrArg x.2 (show Equiv.swap (0 : Fin 4) 1 0 = 1 by decide), congrArg x.2 (show Equiv.swap (0 : Fin 4) 1 1 = 0 by decide),
      congrArg x.2 (show Equiv.swap (0 : Fin 4) 1 2 = 2 by decide), congrArg x.2 (show Equiv.swap (0 : Fin 4) 1 3 = 3 by decide)⟩
  have s2 : ∀ (x : TetFlag n) , (step h 2 x).2 0 = x.2 0 ∧ (step h 2 x).2 1 = x.2 1 := fun x =>
    ⟨congrArg x.2 (show Equiv.swap (2 : Fin 4) 3 0 = 0 by decide), congrArg x.2 (show Equiv.swap (2 : Fin 4) 3 1 = 1 by decide)⟩
  have m0 : ∀ x : TetFlag n, μ (step h 0 x).1 ((step h 0 x).2 3) ((step h 0 x).2 0) = μ x.1 (x.2 3) (x.2 1) := fun x => by
    rw [(s0 x).2.2.2, (s0 x).1]; rfl
  have m1 : ∀ x : TetFlag n, μ (step h 0 x).1 ((step h 0 x).2 3) ((step h 0 x).2 1) = μ x.1 (x.2 3) (x.2 0) := fun x => by
    rw [(s0 x).2.2.2, (s0 x).2.1]; rfl
  have r0 : ∀ x : TetFlag n, r ((step h 0 x).1, (step h 0 x).2 3) = r (x.1, x.2 3) := fun x => by rw [(s0 x).2.2.2]; rfl
  have r3 : ∀ x : TetFlag n, r ((step h 3 x).1, (step h 3 x).2 3) = r (x.1, x.2 3) + 1 := fun x => by
    rw [h03]; exact hr (x.1, x.2 3)
  have key := sum_flags h (d := fun x => U.u x.1 (x.2 0) (x.2 1)) (σ := fun x => σ x.1 (x.2 0) (x.2 1)) (r := fun x => r (x.1, x.2 3))
    (μ₀ := fun x => μ x.1 (x.2 3) (x.2 0)) (μ₁ := fun x => μ x.1 (x.2 3) (x.2 1)) (K := fun x => S.K x + T.K x)
    (fun x => by beta_reduce; rw [(s0 x).1, (s0 x).2.1]; exact U.swap _ _ _ (ne x (by decide)))
    (fun x => by beta_reduce; rw [(s2 x).1, (s2 x).2]; rfl)
    (fun x => U.cross _ _ _ _ (ne x (by decide)) (ne x (by decide)) (ne x (by decide)))
    (fun x => hσ3 _ _ _ _ (ne x (by decide)) (ne x (by decide)) (ne x (by decide))) r0 r3 m0
    (fun x => by
      beta_reduce
      rw [← m0, step_comm, hK, step_step, ← m0, hK]; ring)
    (fun x => by beta_reduce; rw [S.K_two, T.K_two]) hK
  -- the numbers of the faces
  have p1 : ∑ x : TetFlag n, e x * ((orient (T.s x.1) (sgn x) (x.2 0) (x.2 1) (x.2 2) + r (x.1, x.2 3)) * cyc (σ x.1) (x.2 0) (x.2 1) (x.2 2)) = 0 := by
    have hc : ∀ x : TetFlag n, cyc (σ (step h 3 x).1) ((step h 3 x).2 0) ((step h 3 x).2 1) ((step h 3 x).2 2) = cyc (σ x.1) (x.2 0) (x.2 1) (x.2 2) :=
      fun x => by
        have e1 := hσ3 x.1 (x.2 3) (x.2 0) (x.2 1) (ne x (by decide)) (ne x (by decide)) (ne x (by decide))
        have e2 := hσ3 x.1 (x.2 3) (x.2 1) (x.2 2) (ne x (by decide)) (ne x (by decide)) (ne x (by decide))
        have e3 := hσ3 x.1 (x.2 3) (x.2 2) (x.2 0) (ne x (by decide)) (ne x (by decide)) (ne x (by decide))
        show σ (G.partner x.1 (x.2 3)).1 (G.perm x.1 (x.2 3) (x.2 0)) (G.perm x.1 (x.2 3) (x.2 1)) +
          σ (G.partner x.1 (x.2 3)).1 (G.perm x.1 (x.2 3) (x.2 1)) (G.perm x.1 (x.2 3) (x.2 2)) +
          σ (G.partner x.1 (x.2 3)).1 (G.perm x.1 (x.2 3) (x.2 2)) (G.perm x.1 (x.2 3) (x.2 0)) = _
        rw [e1, e2, e3]
        unfold cyc
        linear_combination (μ x.1 (x.2 3) (x.2 0) + μ x.1 (x.2 3) (x.2 1) + μ x.1 (x.2 3) (x.2 2)) * two_mul_zmod 1
    have hc0 : ∀ x : TetFlag n, cyc (σ (step h 0 x).1) ((step h 0 x).2 0) ((step h 0 x).2 1) ((step h 0 x).2 2) = cyc (σ x.1) (x.2 0) (x.2 1) (x.2 2) :=
      fun x => by
        rw [(s0 x).1, (s0 x).2.1, (s0 x).2.2.1]
        show σ x.1 _ _ + σ x.1 _ _ + σ x.1 _ _ = σ x.1 _ _ + σ x.1 _ _ + σ x.1 _ _
        rw [hσ x.1 (x.2 0) (x.2 1) (ne x (by decide)), hσ x.1 (x.2 2) (x.2 0) (ne x (by decide)), hσ x.1 (x.2 1) (x.2 2) (ne x (by decide))]
        ring
    have ho : ∀ x : TetFlag n, orient (T.s (step h 3 x).1) (sgn (step h 3 x)) ((step h 3 x).2 0) ((step h 3 x).2 1) ((step h 3 x).2 2) =
        orient (T.s x.1) (sgn x) (x.2 0) (x.2 1) (x.2 2) + 1 := fun x => by
      have e1 := T.cross x.1 (x.2 3) (x.2 0) (x.2 1) (ne x (by decide)) (ne x (by decide)) (ne x (by decide))
      have e2 := T.cross x.1 (x.2 3) (x.2 1) (x.2 2) (ne x (by decide)) (ne x (by decide)) (ne x (by decide))
      have e3 := T.cross x.1 (x.2 3) (x.2 2) (x.2 0) (ne x (by decide)) (ne x (by decide)) (ne x (by decide))
      rw [sgn_step]
      show T.s (G.partner x.1 (x.2 3)).1 (G.perm x.1 (x.2 3) (x.2 0)) (G.perm x.1 (x.2 3) (x.2 1)) +
          T.s (G.partner x.1 (x.2 3)).1 (G.perm x.1 (x.2 3) (x.2 1)) (G.perm x.1 (x.2 3) (x.2 2)) +
          T.s (G.partner x.1 (x.2 3)).1 (G.perm x.1 (x.2 3) (x.2 2)) (G.perm x.1 (x.2 3) (x.2 0)) + ev (-sgn x) + 1 = _
      rw [e1, e2, e3, ev_neg (sgn_eq x)]
      unfold orient cyc
      linear_combination (T.χ x.1 (x.2 3) (x.2 0) + T.χ x.1 (x.2 3) (x.2 1) + T.χ x.1 (x.2 3) (x.2 2)) * two_mul_zmod 1
    have ho0 : ∀ x : TetFlag n, orient (T.s (step h 0 x).1) (sgn (step h 0 x)) ((step h 0 x).2 0) ((step h 0 x).2 1) ((step h 0 x).2 2) =
        orient (T.s x.1) (sgn x) (x.2 0) (x.2 1) (x.2 2) := fun x => by
      rw [(s0 x).1, (s0 x).2.1, (s0 x).2.2.1, sgn_step]
      show T.s x.1 _ _ + T.s x.1 _ _ + T.s x.1 _ _ + ev (-sgn x) + 1 = T.s x.1 _ _ + T.s x.1 _ _ + T.s x.1 _ _ + ev (sgn x) + 1
      rw [ev_neg (sgn_eq x), T.swap x.1 (x.2 0) (x.2 1) (ne x (by decide)), T.swap x.1 (x.2 2) (x.2 0) (ne x (by decide)),
        T.swap x.1 (x.2 1) (x.2 2) (ne x (by decide))]
      linear_combination 2 * two_mul_zmod 1
    refine Finset.sum_involution (fun x _ => step h 0 (step h 3 x)) (fun x _ => ?_) (fun x _ _ hx => ?_) (fun _ _ => mem_univ _) fun x _ => ?_
    · beta_reduce
      rw [e_step, e_step, ho0, ho, r0, r3, hc0, hc]
      linear_combination (e x * (orient (T.s x.1) (sgn x) (x.2 0) (x.2 1) (x.2 2) + r (x.1, x.2 3)) * cyc (σ x.1) (x.2 0) (x.2 1) (x.2 2) +
        (e x + 1 + (orient (T.s x.1) (sgn x) (x.2 0) (x.2 1) (x.2 2) + r (x.1, x.2 3)) + 1) * cyc (σ x.1) (x.2 0) (x.2 1) (x.2 2)) * two_mul_zmod 1
    · replace hx : step h 0 (step h 3 x) = x := hx
      refine h.1 x.1 (x.2 3) (Prod.ext (congrArg (fun y : TetFlag n => y.1) hx) ?_)
      rw [← h03, ← (s0 _).2.2.2, hx]
    · show step h 0 (step h 3 (step h 0 (step h 3 x))) = x
      rw [step_comm, step_step, step_step]
  have p2 : ∑ i, ∑ k, r (i, k) * ∑ a ∈ univ.erase k, μ i k a = ∑ p ∈ faceRep G, ∑ a ∈ univ.erase p.2, μ p.1 p.2 a := by
    rw [← Fintype.sum_prod_type fun p : Fin n × Fin 4 => r p * ∑ a ∈ univ.erase p.2, μ p.1 p.2 a]
    simp only [r, ite_mul, one_mul, zero_mul, sum_ite_mem, univ_inter]
  have p3 : ∑ i, (∑ p : Perm (Fin 4), ev (Perm.sign p : ℤ) * (orient (T.s i) (Perm.sign p : ℤ) (p 0) (p 1) (p 2) * cyc (σ i) (p 0) (p 1) (p 2)) +
      ∑ p : Perm (Fin 4), ev (Perm.sign p : ℤ) * (r (i, p 3) * cyc (σ i) (p 0) (p 1) (p 2))) = 0 := by
    rw [← p1, Fintype.sum_prod_type]
    refine sum_congr rfl fun i _ => ?_
    rw [← sum_add_distrib]
    refine sum_congr rfl fun p _ => ?_
    show _ = ev (Perm.sign p : ℤ) * ((orient (T.s i) (Perm.sign p : ℤ) (p 0) (p 1) (p 2) + r (i, p 3)) * cyc (σ i) (p 0) (p 1) (p 2))
    ring
  rw [Fintype.sum_prod_type] at key
  have q1 := fun i => sum_weights (σ i) (U.u i) (fun k => r (i, k)) (μ i) (hσ i) (U.swap i)
  have q2 := fun i => sum_orient (S.s i) (T.s i) (S.swap i) (T.swap i)
  replace key := (sum_congr rfl fun i _ => (q1 i).symm).trans key
  rw [sum_congr rfl fun i _ => q2 i]
  show ∑ i, (_ + (σ i 0 1 + σ i 0 2 + σ i 0 3 + σ i 1 2 + σ i 1 3 + σ i 2 3)) + ∑ p ∈ faceRep G, ∑ a ∈ univ.erase p.2, μ p.1 p.2 a = 0
  rw [← p2, ← sum_add_distrib]
  have p4 := congrArg₂ (· + ·) key p3
  beta_reduce at p4
  rw [← sum_add_distrib, add_zero] at p4
  rw [← p4]
  refine sum_congr rfl fun i _ => ?_
  linear_combination -(∑ p : Perm (Fin 4), ev (Perm.sign p : ℤ) * (r (i, p 3) * cyc (σ i) (p 0) (p 1) (p 2))) * two_mul_zmod 1

end QOU.Core.GluingSignParity
