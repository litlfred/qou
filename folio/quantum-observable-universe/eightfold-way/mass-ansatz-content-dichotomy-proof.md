For part 1, any observable tuple is $A(v)$ for some $v$, and $\mathrm{rel}(A(v)) = 0$ (`vacuous_of_forces_of_unconstraining`).
Part 2 is the contrapositive; a tuple at which a non-vacuous forced relation fails cannot be in the image
(`not_unconstraining_of_discriminating`, `exists_unreachable_of_discriminating`).

For part 3, the octet ansatz sends the three breaking parameters to $(4m_\pi^2, 4m_\eta^2, 8m_K^2)$, and the
Gell-Mann–Okubo relation is $2x_3 - 3x_2 - x_1$. It is forced (`gmoAnsatz_forces_gmoRel`), and it is not vacuous because it is
$-1$ at $(1, 0, 0)$ (`gmoRel_not_vacuous`). The decuplet ansatz forces $(x_4 - x_3) - (x_3 - x_2) = 0$, which is not vacuous either
(`decupletAnsatz_forces_decupletRel`, `decupletRel_not_vacuous`). For part 4 the nonet ansatz is
$(d_2, e^2) \mapsto (d_1 + d_2,\ d_1 d_2 - e^2)$, with explicit preimage $d_2 = t - d_1$, $e^2 = d_1(t - d_1) - \delta$ for a target trace $t$ and
determinant $\delta$ (`nonetAnsatz_unconstraining`). The contrast is `decuplet_has_content_nonet_does_not`.
