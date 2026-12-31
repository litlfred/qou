# Audit: Generic-QOU First-Principles Pullback of Top Fan-Out Open Roots `N48` (`19` Dependents) & `F39` (`14` Dependents)

- **Date:** 2026-12-30
- **Lean Bridge (`v4.35.0`, Stage-`T2`):** `folio/quantum-observable-universe/lean/QOU/StandardModel/TopFanOutRootsN48AndF39GenericQOUPullbackBridge.lean` (registered in `folio/quantum-observable-universe/lean/QOU.lean`)
- **Dual-Engine Certified Probe:** `computations/standard_model/top_fanout_roots_n48_and_f39_generic_qou_pullback_probe.py`
- **Certified Witness:** `computations/standard_model/top-fanout-roots-n48-and-f39-generic-qou-pullback.witness.json`
- **Source of Truth Audited (Read-Only, Unmodified):** `folio/meqou-foundations/introduction/intro-named-choices.md`
- **Policy Invariants:** `selected = "none"`, `fitted_parameters = "0"`, `fake_retirements = "0"`, `quadrature_calls = "0"`, `0` raw JSON floats, strict 2-step `commitSha == scriptCommitSha`.

---

## Executive Summary

In PR `#22087`'s machine-verified `114`-node `(F1–F49 ∪ N1–N74)` dependency DAG (`167` directed edges, `0` cycles), the two highest-impact still-open roots across the entire specification are:
- **`N48`** (**#1 active counted `N`-root**): governs **`19` strict downstream nodes** spanning the entire nuclear close-packing, shell-closure, and bag/continuum sector (`N47, N43, N49, N50–N54, F14, F20, F25, F28, F37, F41–F44, F46, F49`), and
- **`F39`** (**#1 open algebraic `F`-root**): governs **`14` strict downstream nodes** uniquely crossing from `F` back into `N12` and `N71` and spanning the entire electroweak bidoublet, Higgs carrier, and nuclear-isospin sector (`N12, N71, N73, N4, N9, N10, N42, F1, F3, F4, F5, F8, F18, F21`).

Here we execute the **Generic-QOU First-Principles Pullback** of BOTH roots over arbitrary ordered commutative rings `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with **zero Standard-Model inputs up front**, proving every forced algebraic consequence and isolating each root's exact single irreducible physical remainder (`fake_retirements = 0`):

1. **Exact Disjointness & `35 / 114` (`30.70%`) Coverage (`n48_and_f39_cones_pairwise_disjoint_and_span_35_of_114`):**
   - `Cone(N48) ∩ Cone(F39) = ∅` (`0` overlap!).
   - Together, `N48` + `F39` and their pairwise-disjoint cones govern **`19 + 14 = 33` strict downstream nodes** (`35 / 114 = 30.701754%` of the entire unified `F ∪ N` specification!).
2. **§1 Generic-QOU Pullback of `F39` (`14`-Node Cascade):**
   - Starting from an arbitrary chiral bifundamental `(V_L, V_R)` with independent deformation parameters `(q_L, q_R)` (`q_L, q_R > 1`), `f39_generic_qou_bifundamental_custodial_lock` proves:
     $$q_L q_R \bigl([2]_{q_R} - [2]_{q_L}\bigr) = (q_R - q_L)(q_L q_R - 1)$$
     forcing **`[2]_{q_R} = [2]_{q_L} ↔ q_R = q_L`** and **`[2]_{q_L}[2]_{q_R} = [2]_{q_L}^2 ↔ q_R = q_L`** unconditionally!
   - `f39_classical_vs_custodial_gap_n64_lock` proves that a classical (`q_R = 1`) second doublet (`2 [2]_q = 4.0217937...`) falls strictly below the custodial (`q_R = q`) bidoublet (`[2]_q^2 = 4 + h^2 = 4.0437062...`) by the exact positive gap **`[2]_q^2 - 2 [2]_q = [2]_q |Q| = 0.0219125...` (`+0.5448%`)**, tying `F39` directly to `N64`'s bulk quantum-pressure gap `|Q| = (q - 1)^2/q`!
   - `f39_downstream_cascade_f5_f1_f4_n12_f18` proves that once `q_R = q_L = q`, `F5` (`[2]_q^2 = 1 + [3]_q`), `F1`/`F4` unified vacuum complexity (`2 q [2]_q P = (1 + [3]_q + [2]_q h) P`), `N12` Bring genus-4 saturation (`1 + 2 + 3 = 6 = 2·4 - 2`, `0` spare genus), and `F18` (`N_H = 1`) all follow automatically.
   - **Honest Irreducible Remainder of `F39` (`fake_retirements = 0`):** One binary structural bit — why the two hypercharge states `(±1/2)` of S1 transform at `q_R = q > 1` rather than classical `q_R = 1`.
3. **§2 Generic-QOU Pullback of `N48` (`19`-Node Cascade):**
   - `n48_antipodal_inversion_forces_fcc_excludes_hcp` proves over any ordered commutative ring that the `12` FCC (`D_3`) kissing vectors (`d^2 = 2 < 4` octahedral diagonal, unlocking `N49`) form `6` exact antipodal pairs under `x ↦ -x`, whereas any HCP (`ABAB`) reflected lower-layer contact `(u_x, u_y, -h)` matches `(-u_x, -u_y, -h)` iff `u_x = u_y = 0` — algebraically excluding HCP and every non-centrosymmetric Barlow stacking!
   - `n48_generic_qou_3d_harmonic_and_spin_orbit_magic_numbers` proves by universal induction over `n : Nat` (zero nuclear parameters!) the cleared 3D harmonic-oscillator shell closure **`3 · M_HO(n) = (n + 1)(n + 2)(n + 3)`** and proves that spin–orbit intruder descent `M_SO(n) = M_HO(n - 1) + 2(n + 1)` (`n ≥ 3`) generates **all seven nuclear magic numbers `[2, 8, 20, 28, 50, 82, 126]`** identically!
   - `n48_n43_n50_thomas_lock_and_dirac_effective_mass_monotonicity` proves `0 < D_Thomas(q) = (q - 1)/(4 q^2)` (`0.0223161...` at `q_0`, within `1.44%` of `11/500`), its exact lock to `N64`'s `|Q|`, and strict inverse monotonicity of the Dirac–Walecka spin–orbit cubic `12000 (M^*)^3 C_SO^3 = W_SO^3` (`(M_N / M^*)^3 = 6.563×` relativistic boost at `M^*/M_N = 0.5341`).
   - **Honest Irreducible Remainder of `N48` (`fake_retirements = 0`):** One close-packing symmetry choice — why touching nucleons dynamically select antipodal Borromean alignment (FCC) over equal-density HCP/Barlow close packings (`η = π / (3√2) = 0.74048049...`, Hales 2017).

---

## Certified `128/120/85`-dps Dual-Engine Summary (`8/8` Assertions)

- **Dual-engine parity (`18` pairs):** `max_rel_diff = 7.760e-119`, `max_rel_arb_radius = 1.016e-126`.
- **SymPy Stage-`T2` polynomial identities (`5/5`):** `0` defects.
- **Lean `v4.35.0` (`-DautoImplicit=false -DwarningAsError=true`):** `EXIT 0` (`8` theorems + `1` zero-global-instance Tier-2 quarantine premise).
- **`lean-best-practices-lint --fail-on minor`:** `critical=0, major=0, minor=0`; forbidden tokens `0` hits; `nonexact-compute-audit` `{"python": {}, "lean": {}}`; `ruff check` PASS.

---

## Literature

1. Sikivie, P., Susskind, L., Voloshin, M., & Zakharov, V. (1980), *Isospin breaking in technicolor models*, Nucl. Phys. B **173**, 189–207.
2. Bring, E. S. (1786), *Meletemata quaedam mathematica circa transformationem aequationum algebraicarum*; Weber, M. (2005), *Kepler's small stellated dodecahedron as a Riemann surface*, Pacific J. Math. **220**, 167–182.
3. Hales, T., Adams, M., Bauer, G., Dang, T. D., Harrison, J., Hoang, L. T., Kaliszyk, C., Magron, V., McLaughlin, S., Nguyen, T. T., Nguyen, Q. T., Nipkow, T., Obua, S., Pleso, J., Rute, J., Solovyev, A., Ta, T. H. A., Tran, N. T., Trieu, T. D., Urban, J., Vu, K., & Zumkeller, R. (2017), *A formal proof of the Kepler conjecture*, Forum of Mathematics, Pi **5**, e2.
4. Conway, J. H., & Sloane, N. J. A. (1999), *Sphere Packings, Lattices and Groups* (3rd ed.), Springer-Verlag.
5. Mayer, M. G. (1949), *On closed shells in nuclei II*, Phys. Rev. **75**, 1969–1970.
6. Haxel, O., Jensen, J. H. D., & Suess, H. E. (1949), *On the "magic numbers" in nuclear structure*, Phys. Rev. **75**, 1766.
7. Walecka, J. D. (1974), *A theory of highly condensed matter*, Ann. Phys. **83**, 491–529.
8. Serot, B. D., & Walecka, J. D. (1986), *The relativistic nuclear many-body problem*, Adv. Nucl. Phys. **16**, 1–327.
