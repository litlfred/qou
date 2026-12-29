import QOU.Transcendental.InformationTheory.ToffoliHadamard.AharonovTangent
import QOU.Transcendental.SolovayKitaev.ShortWords

/-!
# Short Toffoli–Hadamard circuits on three wires

All coordinate planes are tangent to the closed Toffoli–Hadamard group on three wires, and in
dimension eight their brackets span the skew operators. The Solovay–Kitaev theorem then compiles
every product of orthogonal operators near the identity, with one pair of constants for all.

Archimedean step: T3 `three_wire_compiler`
-/

namespace QOU.InformationTheory.ToffoliHadamard

/-- Products of orthogonal operators near the identity on three wires are approximated to `2 ^ (-n)`
by Toffoli–Hadamard circuits of length `c (n + 1) ^ d`, with `c` and `d` independent of the
operator. -/
theorem three_wire_compiler {s : ℝ} (hs : 2 * s ^ 2 = 1) :
    ∃ (c d : ℕ) (r : ℝ), 0 < r ∧ ∀ us : List (unitary (WireOp 3)),
      (∀ u ∈ us, ‖(u : WireOp 3) - 1‖ ≤ r) → ∀ n : ℕ, ∃ C : THCircuit 3,
        (∀ g ∈ C, g.IsProper) ∧ C.length ≤ c * (n + 1) ^ d ∧
        ‖((us.prod : unitary (WireOp 3)) : WireOp 3) -
          ((C.reverse.map (gateU hs)).prod : unitary (WireOp 3))‖ ≤ (1 / 2) ^ n := by
  let e := EuclideanSpace.basisFun (BitVec 3) ℝ
  have h3 : ∀ i j : BitVec 3, ∃ k, k ≠ i ∧ k ≠ j := by decide
  choose third h1 h2 using h3
  let φ := Fintype.equivFin (BitVec 3 × BitVec 3)
  have hmem : ∀ i j, wedgeOp (e i) (e j) ∈ tangentSpace (wireGroup hs) :=
    wedgeOp_basis_mem_tangentSpace hs
  obtain ⟨c, d, r, hr, H⟩ := exists_short_words (𝓡 := WireOp 3) (fun g : ProperGate 3 => gateU hs g.1)
    (fun g => Subtype.ext (by
      ext1 v; exact congrArg (WithLp.toLp 2) (evalTHGate_involution hs g.1 v.ofLp)))
    (fun m => wedgeOp (e (φ.symm m).1) (e (third (φ.symm m).1 (φ.symm m).2)))
    (fun m => wedgeOp (e (third (φ.symm m).1 (φ.symm m).2)) (e (φ.symm m).2))
    (fun m => hmem _ _) (fun m => hmem _ _)
    (fun m X => 1 / 2 * inner ℝ (e (φ.symm m).1) (X (e (φ.symm m).2))) (b := 1 / 2) (by norm_num)
    (fun m X => by
      rw [abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 1 / 2)]
      gcongr
      refine (abs_real_inner_le_norm _ _).trans ?_
      rw [e.orthonormal.1, one_mul]
      exact (X.le_opNorm _).trans_eq (by rw [e.orthonormal.1, mul_one]))
    (fun X hX => (skew_eq_sum_brackets e h1 h2 hX).trans
      (Equiv.sum_comp φ.symm (fun p => (1 / 2 * inner ℝ (e p.1) (X (e p.2))) •
        (wedgeOp (e p.1) (e (third p.1 p.2)) * wedgeOp (e (third p.1 p.2)) (e p.2) -
          wedgeOp (e (third p.1 p.2)) (e p.2) * wedgeOp (e p.1) (e (third p.1 p.2))))).symm)
  refine ⟨c, d, r, hr, fun us hus n => ?_⟩
  obtain ⟨l, hl, hln⟩ := H us hus n
  refine ⟨(l.map Subtype.val).reverse, ?_, by simpa using hl, ?_⟩
  · intro g hg
    obtain ⟨g', -, rfl⟩ := List.mem_map.1 (List.mem_reverse.1 hg)
    exact g'.2
  · rw [List.reverse_reverse, List.map_map]; exact hln

end QOU.InformationTheory.ToffoliHadamard
