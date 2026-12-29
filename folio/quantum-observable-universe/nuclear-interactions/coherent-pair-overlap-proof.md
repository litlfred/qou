*(a)* The number of subsets with $k$ elements is $\binom{\Omega}{k}$, which gives the norm. The coefficient of $e_J$ in $A^\dagger u_{k-1}$ counts the $\alpha \in J$ for which $J \setminus \{\alpha\}$ has $k - 1$ elements. That is $k$ if $|J| = k$, and $0$ otherwise. So
$$
  A^\dagger u_{k-1} = k\,u_k, \qquad \langle u_k, A^\dagger u_{k-1}\rangle = k\binom{\Omega}{k}.
$$
Now $k\binom{\Omega}{k} = (\Omega - k + 1)\binom{\Omega}{k-1}$. Squaring and using this for one of the two factors gives
$$
  k^2\binom{\Omega}{k}^2 = k\,(\Omega - k + 1)\binom{\Omega}{k}\binom{\Omega}{k-1}.
$$

*(b)* The coefficient of $e_J$ in $b_\alpha^\dagger u_{k-1}$ is $1$ if $|J| = k$ and $\alpha \in J$, and $0$ otherwise. So $\langle u_k, b_\alpha^\dagger u_{k-1}\rangle = \binom{\Omega - 1}{k-1}$, and $\Omega\binom{\Omega-1}{k-1} = k\binom{\Omega}{k}$. $\square$
