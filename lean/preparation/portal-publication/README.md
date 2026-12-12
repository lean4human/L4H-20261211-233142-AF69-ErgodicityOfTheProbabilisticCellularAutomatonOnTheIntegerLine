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

## Source attribution

Authors: Francisco J. Muñoz, Juan Carlos Nuño

Location: Page twelve, Section Nine, item three, on ergodicity, with the infinite-volume discussion in Section Eight and the local rule in Section Two, Equations One and Two.

Francisco J. Muñoz and Juan Carlos Nuño posed the question. Part d of Corollary Six gives an invariant measure on the fair tie-breaking slice. Section Eight reports evidence from finite rings and local structure approximations.

Previous manuscript commit: `80d0cd74ffeaad450cfd54ab2c60e09378da6694`

## 中文题面

令 $X=\{0,1\}^{\mathbb{Z}}$，赋予它乘积拓扑及相应的博雷尔西格玛代数。给定当前构型 $x\in X$，所有格点同步更新，更新后的位 $y_i$ 在给定 $x$ 的条件下相互独立。事件 $y_i=1$ 的概率 $q_i(x)$ 为
$$
q_i(x)=\begin{cases}
r & x_{i-1}=x_{i+1}=1,\\
1-r & x_{i-1}=x_{i+1}=0,\\
p & x_{i-1}\ne x_{i+1},\ x_i=1,\\
1-p & x_{i-1}\ne x_{i+1},\ x_i=0 .
\end{cases}
$$
对有限集 $F\subseteq\mathbb{Z}$ 及位模式 $a\in\{0,1\}^{F}$，记柱集 $C(F,a)=\{y\in X\mid y_i=a_i\text{ 对所有 }i\in F\}$。一步转移核 $P_{p,r}$ 由下列柱集概率确定。
$$
P_{p,r}(x,C(F,a))=\prod_{i\in F}
\begin{cases}
q_i(x) & a_i=1,\\
1-q_i(x) & a_i=0 .
\end{cases}
$$

对所有满足 $0<p<1$、$0<r<1$ 的参数，这个自动机是否存在唯一的不变概率测度 $\pi_{p,r}$，且从 $X$ 上任意初始概率律 $\mu$ 出发，时刻 $n$ 的概率律在 $n\to\infty$ 时均弱收敛到 $\pi_{p,r}$？用柱集表述，即要求对每个有限集 $F$ 及每个位模式 $a$ 都有
$$
(\mu P_{p,r}^{\,n})(C(F,a))\longrightarrow \pi_{p,r}(C(F,a)).
$$
原作者特别指出，至少应覆盖开参数正方形内的吸引区域 $r\ge \max\{p,1-p\}$。
