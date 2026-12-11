# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Quantum channels that violate the determinant bound by smallest singular values

## Original statement

    Does there exist a positive integer $d$ and a quantum channel $T\colon M_d(\mathbb C)\to M_d(\mathbb C)$ outside the set of infinitesimally Markovian divisible channels, such that the determinant upper bound
    $$
    \det(T) \le \prod_{i=1}^{k} s_i^\uparrow(T)
    $$
    fails for at least one of the following two choices of $k$?
    
    - The proved cutoff in Corollary Four dot Sixteen, $k=\lfloor 2d-2\sqrt{2d}+1\rfloor$.
    - The proposed optimal cutoff tested in Remark Four dot Twenty, $k=2d-2$.
    
    In either case the desired witness satisfies $\det(T)>\prod_{i=1}^{k}s_i^\uparrow(T)$.

## Source or original work

    Matthias C. Caro and Benedikt R. Graswald, Necessary Criteria for Markovian Divisibility of Linear Maps, Journal of Mathematical Physics 62, 042203 (2021). See Remark Four dot Twenty on page nineteen and the follow-up question in Section Five on page twenty-two of the fixed arXiv revision.

## Definitions and assumptions

    A quantum channel is complex-linear, completely positive and trace-preserving. The determinant is that of the linear operator on the full complex matrix space. It is real because every quantum channel preserves Hermiticity. The numbers $s_1^\uparrow(T)\le\cdots\le s_{d^2}^\uparrow(T)$ are the singular values for the Hilbert–Schmidt inner product, counted with multiplicity. An empty product equals one.
    
    Let $\overline{\mathcal I}_d$ be the closure of the set of finite ordered products of time-one maps of continuous quantum dynamical semigroups on $M_d(\mathbb C)$. A continuous quantum dynamical semigroup is a continuous family $(F_t)_{t\ge0}$ of quantum channels with $F_0=\operatorname{id}$ and $F_{t+u}=F_tF_u$ for all $t,u\ge0$. The closure is taken in the finite-dimensional operator space. A channel is infinitesimally Markovian divisible precisely when it belongs to $\overline{\mathcal I}_d$. For Lindblad generators this description agrees with the original definition, since each exponential can be written as a product of arbitrarily small equal steps.
