# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is the Muñoz–Nuño probabilistic cellular automaton ergodic on the integer line?

## Original statement

    Let $X=\{0,1\}^{\mathbb{Z}}$ with the product topology and its Borel sigma algebra. Given the current configuration $x\in X$, all sites update synchronously, and the new bits $y_i$ are conditionally independent given $x$. The probability $q_i(x)$ that $y_i=1$ is
    $$
    q_i(x)=\begin{cases}
    r & x_{i-1}=x_{i+1}=1,\\
    1-r & x_{i-1}=x_{i+1}=0,\\
    p & x_{i-1}\ne x_{i+1},\ x_i=1,\\
    1-p & x_{i-1}\ne x_{i+1},\ x_i=0 .
    \end{cases}
    $$
    For a finite set $F\subseteq\mathbb{Z}$ and a pattern $a\in\{0,1\}^{F}$, write $C(F,a)=\{y\in X\mid y_i=a_i\text{ for all }i\in F\}$. The one-step kernel $P_{p,r}$ is determined by these cylinder probabilities.
    $$
    P_{p,r}(x,C(F,a))=\prod_{i\in F}
    \begin{cases}
    q_i(x) & a_i=1,\\
    1-q_i(x) & a_i=0 .
    \end{cases}
    $$
    
    For every $0<p<1$ and $0<r<1$, does this automaton have a unique invariant probability measure $\pi_{p,r}$, with the law at time $n$ converging weakly to $\pi_{p,r}$ as $n\to\infty$ from every initial probability law $\mu$ on $X$? In cylinder form, the required convergence for every finite $F$ and every pattern $a$ is
    $$
    (\mu P_{p,r}^{\,n})(C(F,a))\longrightarrow \pi_{p,r}(C(F,a)).
    $$
    The authors single out the attractive region $r\ge \max\{p,1-p\}$ inside the open square as the minimum scope.

## Source or original work

    Francisco J. Muñoz and Juan Carlos Nuño, Exact structure and metastability in a probabilistic cellular automaton between Wolfram rules 23, 77, 178 and 232, 2026. The question is posed in Section Nine, item three, on page twelve of the first arXiv version, with infinite-volume context in Section Eight.

## Definitions and assumptions

    The parameters $p$ and $r$ are real and satisfy $0<p<1$ and $0<r<1$. The sites are the integers. An initial law may be any Borel probability measure on $X$.
