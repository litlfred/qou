# Active Named Choice `N71` & Premise `F39`: Full $U_q(\mathfrak{sl}_2)$ Skew-Howe Completion and Exact Closure of the $W \boxtimes F$ Crossing Direction

**Date:** 2026-12-30  
**Scope:** Pure Stage-`T2` constructive `[CommRing R]` Lean `v4.35.0` formalization ([`N71FlavourDoubletAndCrossingLock.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/N71FlavourDoubletAndCrossingLock.lean)) upgrading `prop:sm-bond-from-colour` to the full quantum-group action $(E, F, K, K^{-1})$ on $\Lambda_q(2, 3)$ and closing the open crossing-direction clause of active counted choice **`N71`** (*"The direction in which $F$ crosses relative to $W$ is not part of the choice and is open"*).

---

## 1. The Open Gaps in `N71`, `F39`, and `prop:sm-bond-from-colour`

In [`folio/meqou-foundations/introduction/intro-named-choices.md`](../../folio/meqou-foundations/introduction/intro-named-choices.md) (row **`N71`**):
- Nuclear isospin places each quark strand on $W \boxtimes F$, with $F$ a second copy of the fundamental module of $U_q(\mathfrak{sl}_2)$ (`F39`).
- `prop:sm-bond-from-colour` showed that a single raising skew-derivation $E(ab) = a E(b) + E(a) S_E(b)$ on the colour quantum exterior algebra $\Lambda_q(2, 3)$ forces $S_E(u) = q$, $S_E(d) = q^{-1}$, leaving open:
  1. Completion of the full $U_q(\mathfrak{sl}_2)$ action $(E, F, K, K^{-1})$ and division-free inductive propagation of the cleared commutation law across all multi-quark states;
  2. **`N71`'s explicit open clause:** *"The direction in which $F$ crosses relative to $W$ is not part of the choice and is open"* ($\alpha = q$ parallel to colour $W$ vs $\alpha = q^{-1}$ opposite/mirror to colour $W$).

---

## 2. Proved Stage-`T2` Theorems in Lean `v4.35.0` (`N71FlavourDoubletAndCrossingLock.lean`)

Over **every** commutative ring `[CommRing R]` (requiring neither `[Field R]` nor `[IsDomain R]`, zero `Matrix`, zero `Classical.*`, zero `by_contra`, zero `ℝ/ℂ/ℚ`, zero `sorry`):

### Part I — Full $U_q(\mathfrak{sl}_2)$ Skew-Howe Uniqueness & Division-Free Propagation
1. **`skew_derivation_raising_unique` & `skew_derivation_lowering_unique`:**
   On any $R$-algebra carrying the $\Lambda_q(2, 3)$ colour-flavour exterior relations:
   - The raising skew-derivation $E(ab) = a E(b) + E(a) S_E(b)$ uniquely forces $S_E(u) = q, S_E(d) = q^{-1}$ ($S_E = K$).
   - The lowering skew-derivation $F(ab) = F(a) b + S_F(a) F(b)$ uniquely forces $S_F(u) = q^{-1}, S_F(d) = q$ ($S_F = K^{-1}$, the exact opposite coproduct $\Delta F = F \otimes 1 + K^{-1} \otimes F$).
2. **`uq_sl2_commutator_leibniz` & `uq_sl2_cleared_comm_mul`:**
   The cross-terms $E(K^{-1} a) K(F b) = K^{-1}(E a) F(K b)$ cancel identically, proving
   $$(EF - FE)(ab) = (EF - FE)(a) K(b) + K^{-1}(a) (EF - FE)(b)$$
   and propagating the division-free cleared commutation relation
   $$(q - q^{-1})(EF - FE)(x) = K(x) - K^{-1}(x)$$
   from single-quark generators to **every** multi-quark product (baryons, nucleons, and multi-nucleon states) over every `[CommRing R]`.

### Part II — Exact Two-Nucleon $U_q(\mathfrak{sl}_2)$ Intertwiner & 3-Strand Braid-Relation Lock
3. **`two_nucleon_uq_sl2_cleared_comm` & `bond_commutes_both`:**
   On $F \otimes F = \operatorname{span}\{pp, pn, np, nn\}$, the forced coproducts $(\Delta E, \Delta F, K \otimes K)$ obey the exact cleared $U_q(\mathfrak{sl}_2)$ commutator, and the Temperley–Lieb bond $e_q$ commutes with BOTH $\Delta E$ and $\Delta F$.
4. **`hecke_crossing_commutes_raise_iff` & `hecke_crossing_commutes_lower_iff` (Closing `N71`'s Crossing Direction via $U_q(\mathfrak{sl}_2)$ Intertwining):**
   The Temperley–Lieb Hecke crossing $R_F(\alpha) = \alpha I - e_\alpha$ on $F \otimes F$ commutes with colour-induced $\Delta E$ (equivalently with $\Delta F$) **if and only if $\alpha = q$** (exact `(pp, pn)` entry defect $q - \alpha$). Thus the opposite crossing $\alpha = q^{-1}$ fails to intertwine the colour-induced isospin symmetry whenever $q^2 \neq 1$.
5. **`tl_braid_defect_general`, `tl_hecke_braid_defect_factored`, & `tl_hecke_braid_forces_parameter_quadratic`:**
   In any associative $R$-algebra with 3-strand Temperley–Lieb generators $(e_1, e_2)$ of loop value $d = [2]_q$, any candidate Hecke crossing $R_i = \alpha \cdot 1 + b \cdot e_i$ obeying $b d = -(\alpha + \alpha^{-1})$ satisfies
   $$R_1 R_2 R_1 - R_2 R_1 R_2 = b(b - 1)(b + 1)(e_1 - e_2),$$
   forcing $b = \pm 1$ and hence $(\alpha - q)(\alpha - q^{-1}) = 0$ (for $b = -1$) — isolating $\alpha \in \{q, q^{-1}\}$ purely from the Hecke and braid relations on $e_q$.

### Part III — Composite Quark Crossing $R_{W \boxtimes F} = R_W \boxtimes R_F$ Dichotomy
6. **`mixed_quark_crossing_difference_eq`, `parallel_crossing_fermi_degeneracy`, `opposite_crossing_splits_mixed_and_collapses_diagonal`, & `baryon_diquark_hecke_dichotomy`:**
   Independently on $(W \otimes W) \boxtimes (F \otimes F)$, the four eigenvalues $(q\alpha, -q\alpha^{-1}, -q^{-1}\alpha, q^{-1}\alpha^{-1})$ obey:
   $$\lambda_{+-} - \lambda_{-+} = q^{-1}\alpha^{-1}(\alpha - q)(\alpha + q).$$
   - **Parallel crossing ($\alpha = q$):** both mixed Fermi–Bose channels collapse to the exact Fermi sign $\lambda_{+-} = \lambda_{-+} = -1$, and on the colour-antisymmetric baryon diquark sector $\Lambda^2_q W \boxtimes F^{\otimes 2}$ ($R_W = -q^{-1}$), $R_{\mathrm{dq}} = (-q^{-1}) R_F$ obeys $(R_{\mathrm{dq}} + 1)(R_{\mathrm{dq}} - q^{-2}) = 0$.
   - **Opposite crossing ($\alpha = q^{-1}$):** the mixed channels split by $-(q^2 - q^{-2}) = -(q - q^{-1})[2]_q$, the diagonal channels collapse to $\lambda_{++} = \lambda_{--} = +1$ (degenerating the exotic colour-sextet with the physical baryon diquark singlet), and the baryon diquark obeys $(R_{\mathrm{dq}} - 1)(R_{\mathrm{dq}} + q^{-2}) = 0$ (bosonic $+1$ on $\Lambda^2 F$).

---

## 3. Impact on the Active N-Table (`N71` & `F39`)

- **What is completely closed:** The open direction clause of **`N71`** (*"The direction in which $F$ crosses relative to $W$ is not part of the choice and is open"*) is now doubly locked to **parallel crossing $\alpha = q$** over every `[CommRing R]` — both by $U_q(\mathfrak{sl}_2)$ intertwining with the colour-induced $(\Delta E, \Delta F)$ action (`hecke_crossing_commutes_raise_iff`) and independently by mixed-channel Fermi degeneracy on $W \boxtimes F$ (`mixed_quark_crossing_difference_eq`).
- **What stays honestly open (pending owner ruling, no silent retirement):** The physical modelling assumptions of `prop:sm-bond-from-colour` / `F39` (that multi-quark states lie in $\Lambda_q(m, 3)$ and one uniform flavour-exchange rule applies across sites despite hypercharge breaking $u_R$ vs $d_R$) remain the single irreducible premise of `N71` / `F39`. Active N-table counts are not altered in this PR.

---

## 4. Literature

- **Cautis, S., Kamnitzer, J., & Morrison, S. (2014).** *Webs and quantum skew Howe duality.* Math. Ann. 360, 351–390. (Quantum skew Howe duality relating commuting $U_q(\mathfrak{sl}_m)$ and $U_q(\mathfrak{sl}_n)$ actions on $\Lambda_q(\mathbb{C}^m \otimes \mathbb{C}^n)$.)
- **Jimbo, M. (1986).** *A $q$-analogue of $U(\mathfrak{gl}(N+1))$, Hecke algebra, and the Yang–Baxter equation.* Lett. Math. Phys. 11, 247–252. (Hecke–Temperley–Lieb $R$-matrices intertwining $U_q(\mathfrak{sl}_N)$.)
- **Kassel, C. (1995).** *Quantum Groups.* Graduate Texts in Mathematics 155, Springer, Ch. VI–VIII. ($U_q(\mathfrak{sl}_2)$ coproducts, opposite skew-derivations, and universal $R$-matrix braiding.)
- **Klein-Kreisler, M., & Ruiz-Altaba, M. (1996).** *Quantum group isospin.* Phys. Lett. B 377, 102–108. (Quantum-group nuclear isospin $q$-doublet model.)
- **Miller, G. A., Nefkens, B. M. K., & Šlaus, I. (1990).** *Charge symmetry, quarks and mesons.* Phys. Rep. 194, 1–116. (Experimental and QCD-level approximate nature of nuclear isospin and charge-symmetry breaking.)
