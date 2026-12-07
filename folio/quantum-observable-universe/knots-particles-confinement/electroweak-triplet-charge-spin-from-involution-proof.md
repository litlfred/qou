The idea is that the swap $\sigma(x, y) = (y, x)$ splits every vector into a part it fixes and a part it negates, like even and odd functions. A carrier's sector vector is one of these two parts, chosen by the postulate. A fixed vector gets label $0$ and has equal coordinates, so zero skew; a negated vector gets label $2$ and has opposite coordinates, so nonzero skew unless it is zero. The non-degeneracy assumption $a_c^2 \ne 1$ rules out zero.

**Step 1. The two projections.** For $v = (x, y)$ put $v_\pm = \tfrac12\bigl(v \pm \sigma v\bigr)$, which uses $\tfrac12 \in R$. Then $\sigma v_+ = v_+$ and $\sigma v_- = -v_-$. For the carrier vector $(a, a^{-1})$ this gives
$$
  v_+ = \tfrac12 (a + a^{-1},\ a + a^{-1}), \qquad v_- = \tfrac12 (a - a^{-1},\ a^{-1} - a),
$$
with skews $\mathrm{skew}(v_+) = 0$ and $\mathrm{skew}(v_-) = a - a^{-1}$.

**Step 2. Carriers in $A_+$.** If $c \in A_+$, then $v_c = v_+$ is $\sigma$-fixed, so $2s(c) = 0$, and $Q(c) = \mathrm{skew}(v_+) = 0$. The postulate puts $H$ in $A_+$, so $2s(H) = 0$ and $Q(H) = 0$.

**Step 3. Carriers in $A_-$.** If $c \in A_-$, then $v_c = v_-$ and $\sigma v_c = -v_c$. The skew $a_c - a_c^{-1}$ is nonzero: multiplying by the unit $a_c$, it would vanish only if $a_c^2 = 1$, which the postulate excludes. So $v_c \ne 0$, hence $-v_c \ne v_c$ (as $2$ is invertible), hence $\sigma v_c \ne v_c$ and $2s(c) = 2$; and $Q(c) = a_c - a_c^{-1} \ne 0$. The postulate puts $W^\pm$ and $Z$ in $A_-$, so all three have label $2$, and $Q(W^+) \ne 0$.

**Step 4. The sign of $W^-$.** The postulate gives $a_{W^-} = a_{W^+}^{-1}$, so
$$
  Q(W^-) = a_{W^+}^{-1} - a_{W^+} = -Q(W^+). \qquad \square
$$

Nothing beyond the postulated sectors and eigenvalues is used, and no isospin value enters. The comparisons with the isospin table and with Weinberg mixing in the statement's discussion are separate computations on these charges.

**The $\sigma_5^8$ slot.** The map from sector to label ($A_+ \mapsto 0$, $A_- \mapsto 2$) is injective, so the label determines the sector. If the Higgs is read as scalar and the hypercharge boson $B$ as vector, both in the slot $\sigma_5^8 = T(2,8)$, then $H \in A_+$ and $B \in A_-$ follow; what remains postulated is only that both live in that one slot.

In Lean, `QOU.ParticleInteractions` states the postulate as the class `EWSectorSelection` (sectors, eigenvalues, $a_{W^-} = a_{W^+}^{-1}$, $a_c^2 \ne 1$) and proves Steps 2 to 4 as `higgs_scalar`, `higgs_neutral`, `wPlus_vector`, `wMinus_vector`, `z_vector`, `wPlus_charged` and `wMinus_charge_neg`, collected in `ew_charge_spin_forced`; the last paragraph is `sector_forced_by_spin`.
