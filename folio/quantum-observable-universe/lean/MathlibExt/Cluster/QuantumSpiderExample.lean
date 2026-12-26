import MathlibExt.Cluster.QuantumSpiderTorus
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Module.Pi
import Mathlib.Tactic.NormNum

/-!
# A quantum spider move in which every hypothesis holds

The lattice is `ℤ²` with the determinant form, `K` is a commutative ring, and the elements
`1 + q ^ (2 i + 1)` are units for a unit `q`. The quantum torus acts on the functions `ℤ → K` by
`(X_{(a, b)} f)(n) = q ^ (a (2 n - b)) f (n - b)`. The class `(1, 0)` acts by multiplication with
`q ^ (2 n)`, so the factors `1 + q ^ (2 i + 1) X_{(1, 0)}` are units.

* `isTorus_rep`, `factors_rep`: the representation;
* `quantum_hamiltonian_example`: a spider move on a graph with four white and four black vertices,
  with the central face of class `(1, 0)`;
* `spider_hamiltonian_example`: Proposition 4.9 for a ribbon graph with nine edges, whose quantum
  torus is realised by the same operators;
* `ribbonMove_example`: the ribbon structure of the graph after the move;
* `quantum_hamiltonian_rat`, `spider_hamiltonian_rat`: the case `K = ℚ`, `q = 2`.
-/

namespace MathlibExt.Cluster.SpiderMove.Example

open QuantumMutation AddMonoidAlgebra

variable {K : Type*} [CommRing K]

/-- The determinant form on `ℤ²`. -/
def form : ℤ × ℤ →+ ℤ × ℤ →+ ℤ :=
  AddMonoidHom.mk' (fun v => AddMonoidHom.mk' (fun w => v.1 * w.2 - v.2 * w.1)
    fun w w' => by simp only [Prod.fst_add, Prod.snd_add]; ring)
    fun v v' => by
      refine AddMonoidHom.ext fun w => ?_
      change (v.1 + v'.1) * w.2 - (v.2 + v'.2) * w.1
        = (v.1 * w.2 - v.2 * w.1) + (v'.1 * w.2 - v'.2 * w.1)
      ring

@[simp] theorem form_apply (v w : ℤ × ℤ) : form v w = v.1 * w.2 - v.2 * w.1 := rfl

/-- The action of the quantum torus on the functions `ℤ → K`. -/
def rep (q : Kˣ) (v : ℤ × ℤ) : Module.End K (ℤ → K) where
  toFun f n := ((q ^ (v.1 * (2 * n - v.2)) : Kˣ) : K) * f (n - v.2)
  map_add' f f' := by ext n; simp [mul_add]
  map_smul' r f := by ext n; simp [mul_left_comm]

theorem rep_apply (q : Kˣ) (v : ℤ × ℤ) (f : ℤ → K) (n : ℤ) :
    rep q v f n = ((q ^ (v.1 * (2 * n - v.2)) : Kˣ) : K) * f (n - v.2) := rfl

theorem isTorus_rep (q : Kˣ) : IsTorus q form (rep q) where
  zero := by ext f n; simp [rep_apply]
  mul v w := by
    refine LinearMap.ext fun f => funext fun n => ?_
    rw [Module.End.mul_apply, LinearMap.smul_apply, Pi.smul_apply, rep_apply, rep_apply, rep_apply,
      smul_eq_mul, ← mul_assoc, ← mul_assoc, ← Units.val_mul, ← Units.val_mul, ← zpow_add,
      ← zpow_add, form_apply, Prod.fst_add, Prod.snd_add, sub_sub]
    congr 3
    ring

/-- Multiplication by a function without zeros, as a unit. -/
def mulUnit (u : ℤ → Kˣ) : (Module.End K (ℤ → K))ˣ where
  val := { toFun := fun f n => (u n : K) * f n
           map_add' := fun f f' => by ext n; simp [mul_add]
           map_smul' := fun r f => by ext n; simp [mul_left_comm] }
  inv := { toFun := fun f n => ((u n)⁻¹ : Kˣ) * f n
           map_add' := fun f f' => by ext n; simp [mul_add]
           map_smul' := fun r f => by ext n; simp [mul_left_comm] }
  val_inv := by
    refine LinearMap.ext fun f => funext fun n => ?_
    exact Units.mul_inv_cancel_left (u n) (f n)
  inv_val := by
    refine LinearMap.ext fun f => funext fun n => ?_
    exact Units.inv_mul_cancel_left (u n) (f n)

/-- The factors `1 + q ^ (2 i + 1) X_{(1, 0)}`. -/
noncomputable def factor (q : Kˣ) (hq : ∀ i : ℤ, IsUnit (1 + ((q ^ (2 * i + 1) : Kˣ) : K))) (i : ℤ) :
    (Module.End K (ℤ → K))ˣ :=
  mulUnit fun n => (hq (i + n)).unit

theorem factors_rep (q : Kˣ) (hq : ∀ i : ℤ, IsUnit (1 + ((q ^ (2 * i + 1) : Kˣ) : K))) :
    Factors q (rep q (1, 0)) (factor q hq) := by
  intro i
  refine LinearMap.ext fun f => funext fun n => ?_
  change (1 + ((q ^ (2 * (i + n) + 1) : Kˣ) : K)) * f n
    = f n + ((q ^ (2 * i + 1) : Kˣ) : K) * (((q ^ (1 * (2 * n - 0)) : Kˣ) : K) * f (n - 0))
  rw [sub_zero, sub_zero, ← mul_assoc, ← Units.val_mul, ← zpow_add, add_mul, one_mul,
    show 2 * (i + n) + 1 = 2 * i + 1 + 1 * (2 * n) by ring]

/-- The pairing hypothesis for the edge vectors `a = f = 0`, `b = c = e = (0, 1)`, `d = (1, 1)`,
with two white vertices outside that are joined to all four external vertices. -/
theorem isLocal_example : IsLocal (R := K) (O := Fin 2) (form (1, 0)) (id : Fin 4 → Fin 4)
    (fun _ _ => mono K 0) (0, 0) (0, 1) (0, 1) (1, 1) (0, 1) (0, 0) (0, 1) 0 0 where
  a := by simp
  b := by simp
  c := by simp
  d := by simp
  e := by simp
  f := by simp
  outside _ _ := Homog.single _ _ _
  reference := by simp

theorem vectorMutation_example : VectorMutation ((1, 0) : ℤ × ℤ) (0, 0) (0, 1) (0, 1) (1, 1) (0, 1)
    (0, 0) (0, 1) (0, 0) (1, 0) (0, 0) (0, 0) (0, 1) (0, 1) (0, 1) := by
  constructor <;> decide

/-- The spider move of `quantum_hamiltonian_eq` for these vectors, for every function `g` with
`g (v + (1, 0)) = g v`. -/
theorem quantum_hamiltonian_example (q : Kˣ) (hq : ∀ i : ℤ, IsUnit (1 + ((q ^ (2 * i + 1) : Kˣ) : K)))
    {g : ℤ × ℤ → K} (hg : ∀ v, g (v + (1, 0)) = g v) :
    quantize g (mutate form (rep q) (1, 0) (factor q hq)) (mono K (-(0, 1)) *
        partition (O := Fin 2) (extend (id : Fin 4 → Fin 4) (after (mono K (0, 0)) (mono K (1, 0))
          (mono K (0, 0)) (mono K (0, 0)) (mono K (0, 1)) (mono K (0, 1)))) fun _ _ => mono K 0)
      = quantize g (rep q) (mono K (-(0, 1)) *
        partition (O := Fin 2) (extend (id : Fin 4 → Fin 4) (before (mono K (0, 0)) (mono K (0, 1))
          (mono K (0, 1)) (mono K (1, 1)) (mono K (0, 1)) (mono K (0, 0)))) fun _ _ => mono K 0) :=
  quantum_hamiltonian_eq Function.injective_id (fun v => by rw [form_apply]; ring) (isTorus_rep q)
    (factors_rep q hq) hg isLocal_example vectorMutation_example

theorem two_factor (i : ℤ) :
    IsUnit (1 + (((Units.mk0 (2 : ℚ) two_ne_zero) ^ (2 * i + 1) : ℚˣ) : ℚ)) := by
  rw [Units.val_zpow_eq_zpow_val, Units.val_mk0]
  have : (0 : ℚ) < 2 ^ (2 * i + 1) := zpow_pos (by norm_num) _
  exact IsUnit.mk0 _ (by linarith)

/-- The hypotheses hold over `ℚ` with `q = 2`. -/
theorem quantum_hamiltonian_rat {g : ℤ × ℤ → ℚ} (hg : ∀ v, g (v + (1, 0)) = g v) :
    quantize g (mutate form (rep (Units.mk0 (2 : ℚ) two_ne_zero)) (1, 0) (factor _ two_factor))
        (mono ℚ (-(0, 1)) * partition (O := Fin 2) (extend (id : Fin 4 → Fin 4)
          (after (mono ℚ (0, 0)) (mono ℚ (1, 0)) (mono ℚ (0, 0)) (mono ℚ (0, 0)) (mono ℚ (0, 1))
            (mono ℚ (0, 1)))) fun _ _ => mono ℚ 0)
      = quantize g (rep (Units.mk0 (2 : ℚ) two_ne_zero)) (mono ℚ (-(0, 1)) *
        partition (O := Fin 2) (extend (id : Fin 4 → Fin 4) (before (mono ℚ (0, 0)) (mono ℚ (0, 1))
          (mono ℚ (0, 1)) (mono ℚ (1, 1)) (mono ℚ (0, 1)) (mono ℚ (0, 0)))) fun _ _ => mono ℚ 0) :=
  quantum_hamiltonian_example (Units.mk0 (2 : ℚ) two_ne_zero) two_factor hg

/-! ## A ribbon graph with nine edges

Two outside white vertices: the first is joined to the external vertices `0` and `1`, the second to
the external vertex `2`. The lattice of cycles has rank two. -/

open ConjugateSurface SpiderGraph

/-- White ends of the three edges outside. -/
def outSrc : Fin 3 → Fin 2 := ![0, 0, 1]

/-- Black ends of the three edges outside. -/
def outTgt : Fin 3 → Fin 4 := ![0, 1, 2]

/-- Ranks of the edges at the white vertices. -/
def rankWhite : Fin 6 ⊕ Fin 3 → ℤ := Sum.elim ![2, 1, 0, 0, 1, 2] ![0, 1, 0]

/-- Ranks of the edges at the black vertices. -/
def rankBlack : Fin 6 ⊕ Fin 3 → ℤ := Sum.elim ![0, 0, 1, 1, 0, 0] ![1, 2, 1]

/-- The lattice of cycles of the graph. -/
abbrev Cyc : AddSubgroup (Fin 6 ⊕ Fin 3 → ℤ) := cycles (srcBefore outSrc) (tgtBefore id outTgt)

theorem ranked_white : Ranked (srcBefore outSrc) rankWhite := by unfold Ranked; decide

theorem ranked_black : Ranked (tgtBefore id outTgt) rankBlack := by unfold Ranked; decide

theorem isFace_example : IsFace (srcBefore outSrc) (tgtBefore id outTgt) rankWhite rankBlack
    (.inl 1) (.inl 2) (.inl 3) (.inl 4) := by
  constructor <;> unfold Next <;> decide

/-- The dimer cover used as reference. -/
def refChain : Fin 6 ⊕ Fin 3 → ℤ := Sum.elim ![1, 0, 0, 1, 0, 0] ![0, 1, 1]

theorem isReference_example : IsReference (srcBefore outSrc) (tgtBefore id outTgt) refChain := by
  constructor <;> funext x <;> revert x <;> simp only [weight_apply] <;> decide

/-- The second generator of the lattice. -/
def secondCycle : Cyc :=
  ⟨Sum.elim ![1, 0, -1, 0, 0, 0] ![-1, 1, 0],
    mem_cycles.2 (by constructor <;> funext x <;> revert x <;> simp only [weight_apply] <;> decide)⟩

/-- The coordinates of a cycle: its weights at the edge `d` and at the first edge outside. -/
def coords : Cyc →+ ℤ × ℤ where
  toFun z := (z.1 (.inl 3), z.1 (.inr 0))
  map_zero' := rfl
  map_add' _ _ := rfl

theorem cycle_eq (z : Cyc) :
    z = (coords z).1 • faceClass outSrc id outTgt - (coords z).2 • secondCycle := by
  obtain ⟨z, h⟩ := z
  obtain ⟨h1, h2⟩ := mem_cycles.1 h
  have w0 := congrFun h1 (.inl 0)
  have w1 := congrFun h1 (.inl 1)
  have w2 := congrFun h1 (.inr 0)
  have w3 := congrFun h1 (.inr 1)
  have b0 := congrFun h2 0
  have b1 := congrFun h2 1
  have b2 := congrFun h2 2
  have b3 := congrFun h2 3
  simp [weight_apply, Fin.sum_univ_six, Fin.sum_univ_three, srcBefore, tgtBefore, outSrc, outTgt]
    at w0 w1 w2 w3 b0 b1 b2 b3
  refine Subtype.ext (funext fun e => ?_)
  rcases e with k | k <;> fin_cases k <;>
    simp [coords, faceClass, faceChain, secondCycle] <;> linarith

theorem form_coords (z z' : Cyc) :
    ConjugateSurface.form ranked_white ranked_black z z' = form (coords z) (coords z') := by
  have hF := fun y : Cyc => form_face ranked_white ranked_black isFace_example
    (faceClass outSrc id outTgt) y rfl
  have h0 := form_swap (form_self ranked_white ranked_black) secondCycle
    (faceClass outSrc id outTgt)
  rw [hF] at h0
  have h1 : ((secondCycle : Cyc) : Fin 6 ⊕ Fin 3 → ℤ) (.inl 1) + secondCycle.1 (.inl 2)
      + secondCycle.1 (.inl 3) + secondCycle.1 (.inl 4) = -1 := by decide
  have h2 := form_self ranked_white ranked_black secondCycle
  have h3 := form_self ranked_white ranked_black (faceClass outSrc id outTgt)
  have h4 := hF secondCycle
  rw [h1] at h0 h4
  conv_lhs => rw [cycle_eq z, cycle_eq z']
  simp only [map_sub, map_zsmul, AddMonoidHom.sub_apply, AddMonoidHom.zsmul_apply, h0, h2, h3, h4,
    smul_eq_mul, form_apply]
  ring

/-- The quantum torus of the graph, acting on the functions `ℤ → K`. -/
def graphRep (q : Kˣ) (z : Cyc) : Module.End K (ℤ → K) := rep q (coords z)

theorem isTorus_graphRep (q : Kˣ) :
    IsTorus q (ConjugateSurface.form ranked_white ranked_black) (graphRep q) where
  zero := by rw [graphRep, map_zero]; exact (isTorus_rep q).zero
  mul z z' := by
    rw [form_coords, graphRep, graphRep, (isTorus_rep q).mul, graphRep, map_add]

/-- Proposition 4.9 for the graph with nine edges. -/
theorem spider_hamiltonian_example (q : Kˣ)
    (hq : ∀ i : ℤ, IsUnit (1 + ((q ^ (2 * i + 1) : Kˣ) : K))) {g : Cyc → K}
    (hg : ∀ z, g (z + faceClass outSrc id outTgt) = g z) :
    hamiltonian isReference_example.transfer_symm (fun z => g (transferCycles outSrc id outTgt z))
        (fun z => mutate (ConjugateSurface.form ranked_white ranked_black) (graphRep q)
          (faceClass outSrc id outTgt) (factor q hq) (transferCycles outSrc id outTgt z))
      = hamiltonian isReference_example g (graphRep q) :=
  spider_hamiltonian Function.injective_id ranked_white ranked_black isFace_example
    (isTorus_graphRep q) (factors_rep q hq) isReference_example (by decide) hg

/-- Ranks of the edges at the white vertices after the move. -/
def newRankWhite : Fin 6 ⊕ Fin 3 → ℤ := Sum.elim ![2, 0, 2, 0, 1, 1] ![0, 1, 0]

/-- Ranks of the edges at the black vertices after the move. -/
def newRankBlack : Fin 6 ⊕ Fin 3 → ℤ := Sum.elim ![0, -1, 0, -1, 0, 0] ![1, 2, 1]

theorem newRanked_white : Ranked (srcAfter outSrc) newRankWhite := by unfold Ranked; decide

theorem newRanked_black : Ranked (tgtAfter id outTgt) newRankBlack := by unfold Ranked; decide

theorem ribbonMove_example :
    RibbonMove id outTgt rankWhite rankBlack newRankWhite newRankBlack := by
  constructor <;> decide

/-- The quantum torus of the graph after the move, acting on the functions `ℤ → K` through the
quantum cluster transformation. -/
theorem isTorus_example (q : Kˣ) (hq : ∀ i : ℤ, IsUnit (1 + ((q ^ (2 * i + 1) : Kˣ) : K))) :
    IsTorus q (ConjugateSurface.form newRanked_white newRanked_black) fun z =>
      mutate (ConjugateSurface.form ranked_white ranked_black) (graphRep q)
        (faceClass outSrc id outTgt) (factor q hq) (transferCycles outSrc id outTgt z) :=
  isTorus_spider Function.injective_id ranked_white ranked_black newRanked_white newRanked_black
    ribbonMove_example (isTorus_graphRep q) (factors_rep q hq)

/-- The hypotheses hold over `ℚ` with `q = 2`. -/
theorem spider_hamiltonian_rat {g : Cyc → ℚ}
    (hg : ∀ z, g (z + faceClass outSrc id outTgt) = g z) :
    hamiltonian isReference_example.transfer_symm (fun z => g (transferCycles outSrc id outTgt z))
        (fun z => mutate (ConjugateSurface.form ranked_white ranked_black)
          (graphRep (Units.mk0 (2 : ℚ) two_ne_zero)) (faceClass outSrc id outTgt)
          (factor _ two_factor) (transferCycles outSrc id outTgt z))
      = hamiltonian isReference_example g (graphRep (Units.mk0 (2 : ℚ) two_ne_zero)) :=
  spider_hamiltonian_example _ two_factor hg

end MathlibExt.Cluster.SpiderMove.Example
