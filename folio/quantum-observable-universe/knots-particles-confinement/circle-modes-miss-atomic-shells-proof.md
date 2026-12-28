The idea is to count exponentials instead of sines and cosines, and then to see that $2n-1$ has no common factor with $n$ or with $2$.

**Items 1 and 3.** Dimensions do not change when we pass from real to complex coefficients. Over $\mathbb{C}$ the functions $\cos\ell\theta$ and $\sin\ell\theta$ with $\ell \ge 1$ span the same space as $z^{\ell}$ and $z^{-\ell}$, where $z = e^{i\theta}$, and $\ell = 0$ gives the constant $1$. So one function with frequencies below $n$ is a combination of the powers $z^k$ with $|k| < n$. There are $2n-1$ of these powers and they are linearly independent. A section has $cr$ component functions, which can be chosen freely, so the dimension is $cr\,(2n-1)$. A single frequency $\ell \ge 1$ has the two powers $z^{\ell}$ and $z^{-\ell}$, which gives $2cr$.

**Item 2.** Suppose that $cr\,(2n-1)$ equals $n^2$ or $2n^2$. Then $2n-1$ divides $2n^2$, and so it divides $4n^2$. But

$$
  4n^2 = (2n-1)(2n+1) + 1 ,
$$

so $2n-1$ divides $1$. Hence $2n - 1 = 1$ and $n = 1$. $\square$
