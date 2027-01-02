/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Core.HuygensQGeodesicAndTetrahedralReggeBridge

/-!
# Content-Block Formalisation: `prop:huygens-q-geodesic-caustic-and-belt-folding`

Packages the five constructive results of
`QOU.Core.HuygensQGeodesicAndTetrahedralReggeBridge` (`0 sorry`, `0` custom axioms,
`0` `ℝ`/`ℂ` imports):

1. Johann Bernoulli's cleared Fermat–Snell geodesic refraction invariant on Huygens's cycloid
   (`bernoulli_cycloid_snell_geodesic_law` & `bernoulli_snell_implies_cleared_cycloid_ode`);
2. Discrete Fermat geodesic stationarity on Yekutieli kite tails (`fermat_kite_tail_first_variation_zero`),
   non-conjugate local uniqueness (`jacobi_nonconjugate_unique_min`), and Jacobi conjugate caustic
   degeneracy at $p_0$ (`jacobi_caustic_morse_nullity_pos`);
3. $q$-Reeb contact geodesic dressing and bar-conjugate Hecke skein split
   (`qReeb_geodesic_dressing_split`);
4. Algebraic Chebyshev evaluation at the regular-tetrahedron dihedral cosine $1/3$ certifying the
   positive 5-tetrahedron Regge gap $1 - T_5(1/3) = 2/243 > 0$ and the 6-tetrahedron Quadrant-I
   buckling sign flip $U_4(1/3) = -11/81 < 0 < 230/243 = U_5(1/3)$
   (`rotPow_eq_cheb`, `five_tet_regge_gap_ordered_field`);
5. All-shell telescoping bridge between smooth single-hinge oscillator closures
   $M_{\mathrm{HO}}(N)$ (`[2, 8, 20, 40, 70, 112]`) and closed $2(K + 1)$-belt nuclear magic
   closures (`[2, 8, 20, 28, 50, 82, 126]`) (`three_mul_hoCumulative_eq`,
   `derivedNuclearMagicClosure_eq_hoCumulative_add_intruder`,
   `bring_shell_binding_and_tet_belt_magic_bridge`).

-- Ref: [huygens1673] C. Huygens, Horologium Oscillatorium (1673), Pars II.
-- Ref: [huygens1690] C. Huygens, Traité de la Lumière (1690), Ch. I.
-- Ref: [regge1961] T. Regge, Nuovo Cimento 19 (1961) 558–571.
-- Ref: [mayer1949] M. Goeppert Mayer, Phys. Rev. 75 (1949) 1969–1970.
-- Ref: [haxel-jensen-suess1949] O. Haxel, J. H. D. Jensen, H. E. Suess, Phys. Rev. 75 (1949) 1766.
-- Ref: [gamow1928] G. Gamow, Z. Phys. 51 (1928) 204–212.
-- Ref: [leitner2026] prop:huygens-q-geodesic-caustic-and-belt-folding
-/

set_option autoImplicit false

namespace QOU.QuantumNetworks

open QOU.Core.HuygensTautochroneAndAbelCatalanBridge
open QOU.Core.HuygensQGeodesicAndTetrahedralReggeBridge
open QOU.Interactions.BringShellBinding
open QOU.BraidKnot.BraidWordOnShellAndMagicReadout

/-- **Huygens $q$-geodesic stationarity, focal caustic nullity, and tetrahedral Regge belt folding
(`prop:huygens-q-geodesic-caustic-and-belt-folding`).** -/
theorem huygens_q_geodesic_caustic_and_belt_folding.{u} :
    ((∀ {R : Type u} [CommRing R] (rad θ c s : R),
        c ^ 2 + s ^ 2 = 1 →
        (cycloidVel rad c s).1 ^ 2 = (cycloidPoint rad θ c s).2 ^ 2 ∧
          (cycloidVel rad c s).1 ^ 2 + (cycloidVel rad c s).2 ^ 2 =
            2 * rad * (cycloidPoint rad θ c s).2 ∧
          2 * rad * (cycloidVel rad c s).1 ^ 2 =
            (cycloidPoint rad θ c s).2 *
              ((cycloidVel rad c s).1 ^ 2 + (cycloidVel rad c s).2 ^ 2)) ∧
      (∀ {R : Type u} [CommRing R] (rad y vx vy : R),
        vx ^ 2 + vy ^ 2 = 2 * rad * y →
        2 * rad * vx ^ 2 = y * (vx ^ 2 + vy ^ 2) →
        2 * rad * vx ^ 2 = 2 * rad * y ^ 2 ∧
          2 * rad * (y * vy ^ 2 - vx ^ 2 * (2 * rad - y)) = 0)) ∧
    ((∀ {R V : Type u} [CommRing R] [AddCommGroup V] [Module R V]
         (J : QuadraticActionExpansion R V),
        J.L = 0 → ∀ (ε : R) (η : V),
          J.S (J.x₀ + ε • η) - J.S J.x₀ = ε ^ 2 * J.Q η ∧
            dualNumberActionJet J η = algebraMap R (DualNumber R) (J.S J.x₀)) ∧
      (∀ {R V : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
         [AddCommGroup V] [Module R V] (J : QuadraticActionExpansion R V),
        J.L = 0 → (∀ η : V, η ≠ 0 → 0 < J.Q η) →
        (∀ η : V, η ≠ 0 → J.S J.x₀ < J.S (J.x₀ + η)) ∧
          (∀ η : V, J.S (J.x₀ + η) = J.S J.x₀ → η = 0)) ∧
      (∀ {R V : Type u} [CommRing R] [AddCommGroup V] [Module R V]
         (J : QuadraticActionExpansion R V) (B : V →ₗ[R] V →ₗ[R] R) {η_foc : V},
        J.L = 0 → (∀ η : V, J.Q η = B η η) → η_foc ≠ 0 → (∀ v : V, B η_foc v = 0) →
        (η_foc ∈ jacobiKernel B ∧ J.Q η_foc = 0) ∧
          (∀ ε : R, J.S (J.x₀ + ε • η_foc) = J.S J.x₀) ∧
          (∃ x' : V, x' ≠ J.x₀ ∧ J.S x' = J.S J.x₀))) ∧
    (∀ {R V : Type u} [CommRing R] [AddCommGroup V] [Module R V]
       (q : Rˣ) (v v_xi : V),
      qReebWeight (1 : Rˣ) = 0 ∧
        qReebDressing (1 : Rˣ) v v_xi = v ∧
        qReebWeight q - qReebWeight q⁻¹ = heckeSkeinParam q ∧
        qReebDressing q v v_xi - qReebDressing q⁻¹ v v_xi = heckeSkeinParam q • v_xi ∧
        qReebWeight q + qReebWeight q⁻¹ = (1 - (q : R)) * (1 - (↑q⁻¹ : R)) ∧
        heckeSkeinParam q = ((q : R) + 1) * qReebWeight q) ∧
    ((∀ {R : Type u} [CommRing R] (c s : R),
        c ^ 2 + s ^ 2 = 1 → ∀ n : ℕ,
          rotPow (c, s) (n + 1) = (chebT (n + 1) c, s * chebU n c) ∧
            chebT (n + 1) c ^ 2 + s ^ 2 * chebU n c ^ 2 = 1) ∧
      (∀ {K : Type u} [Field K] [LinearOrder K] [IsStrictOrderedRing K],
        (0 : K) < 1 / 3 ∧ (1 / 3 : K) < 1 / 2 ∧
          chebT 3 (1 / 3 : K) = -23 / 27 ∧
          chebT 5 (1 / 3 : K) = 241 / 243 ∧
          1 - chebT 5 (1 / 3 : K) = 2 / 243 ∧
          0 < 1 - chebT 5 (1 / 3 : K) ∧
          chebT 6 (1 / 3 : K) = 329 / 729 ∧
          chebU 4 (1 / 3 : K) = -11 / 81 ∧ chebU 4 (1 / 3 : K) < 0 ∧
          chebU 5 (1 / 3 : K) = 230 / 243 ∧ 0 < chebU 5 (1 / 3 : K)) ∧
      (∀ {K : Type u} [Field K] [LinearOrder K] [IsStrictOrderedRing K],
        chebU 0 (1 / 3 : K) = 1 ∧ 0 < chebU 0 (1 / 3 : K) ∧
          chebU 1 (1 / 3 : K) = 2 / 3 ∧ 0 < chebU 1 (1 / 3 : K) ∧
          chebU 2 (1 / 3 : K) = -5 / 9 ∧ chebU 2 (1 / 3 : K) < 0 ∧
          chebU 3 (1 / 3 : K) = -28 / 27 ∧ chebU 3 (1 / 3 : K) < 0)) ∧
    ((∀ N : ℕ, 3 * hoCumulative N = (N + 1) * (N + 2) * (N + 3)) ∧
      (∀ m : ℕ,
        derivedNuclearMagicClosure (m + 3) = hoCumulative (m + 2) + intruderCap (m + 3) ∧
          derivedNuclearMagicClosure (m + 3) + residualHoCap (m + 3) = hoCumulative (m + 3) ∧
          3 * derivedNuclearMagicClosure (m + 3) =
            (m + 4) * ((m + 3) ^ 2 + 2 * (m + 3) + 6)) ∧
      ((∀ N : ℕ, N < 3 →
          borromeanIntrusionActive N = false ∧
            derivedNuclearMagicClosure N = hoCumulative N ∧
            ∀ k ∈ bringKnotsAtShell (N + 1), k.p = 2) ∧
        (borromeanIntrusionActive 3 = true ∧
          derivedNuclearMagicClosure 3 = 28 ∧
          magicToBringKnot 28 = some ⟨3, 4⟩ ∧
          derivedNuclearMajorShellCap 3 = intruderCap 3 ∧
          intruderCap 3 = 8 ∧
          bringKnotsAtShell 4 = [⟨2, 5⟩, ⟨3, 4⟩]) ∧
        (bringCumulativeShells = [0, 1, 2, 3, 4, 5].map derivedNuclearMagicClosure ∧
          ([1, 2, 3, 4, 5, 6, 7].map magicAt) =
            ([0, 1, 2, 3, 4, 5, 6].map derivedNuclearMagicClosure).map some ∧
          bringKnotsAtShell 6 = [⟨2, 9⟩, ⟨3, 4⟩] ∧
          bringKnotsAtShell 7 = [⟨2, 9⟩, ⟨3, 5⟩]))) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_⟩, ?_, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, bring_shell_binding_and_tet_belt_magic_bridge⟩⟩
  · intro R _ rad θ c s hc
    exact bernoulli_cycloid_snell_geodesic_law rad θ c s hc
  · intro R _ rad y vx vy hvis hsnell
    exact bernoulli_snell_implies_cleared_cycloid_ode rad y vx vy hvis hsnell
  · intro R V _ _ _ J hgeo ε η
    exact fermat_kite_tail_first_variation_zero J hgeo ε η
  · intro R V _ _ _ _ _ J hgeo hpos
    exact jacobi_nonconjugate_unique_min J hgeo hpos
  · intro R V _ _ _ J B η_foc hgeo hQB hne hkern
    exact jacobi_caustic_morse_nullity_pos J B hgeo hQB hne hkern
  · intro R V _ _ _ q v v_xi
    exact qReeb_geodesic_dressing_split q v v_xi
  · intro R _ c s hc n
    exact rotPow_eq_cheb c s hc n
  · intro K _ _ _
    simpa only [Ring.inverse_eq_inv', ← div_eq_mul_inv, one_div] using
      five_tet_regge_gap_ordered_field (K := K) (isUnit_iff_ne_zero.2 two_ne_zero) (isUnit_iff_ne_zero.2 three_ne_zero)
  · intro K _ _ _
    simp only [chebU]
    norm_num
  · exact fun N => (three_mul_hoCumulative_eq N).1
  · exact derivedNuclearMagicClosure_eq_hoCumulative_add_intruder

end QOU.QuantumNetworks

