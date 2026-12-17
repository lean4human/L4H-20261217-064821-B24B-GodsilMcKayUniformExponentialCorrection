# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Godsil–McKay Conjecture C on uniform exponential bounds for Latin rectangles

## Original statement

    Let $L(k,n)$ be the number of labelled $k\times n$ Latin rectangles on $n$ symbols. Define the positive normalization
    $$
    B(k,n)=(n!)^k\left(\frac{[n;k]}{n^k}\right)^n.
    $$
    Godsil and McKay conjectured that there exist real constants $0\le c_1\le c_2$ such that for every positive integer $n$ and every integer $k$ with $0\le k\le n$,
    $$
    \exp\!\left(c_1\frac{k^2}{n}\right)
    \le \frac{L(k,n)}{B(k,n)}
    \le \exp\!\left(c_2\frac{k^2}{n}\right).
    $$

## Source or original work

    C. D. Godsil and Brendan D. McKay, Asymptotic Enumeration of Latin Rectangles, Journal of Combinatorial Theory, Series B 48, no. 1 (1990), 19–44. DOI 10.1016/0095-8956(90)90128-M. Section 7, Conjecture C on printed page 43 (PDF page 25). The rectangle definition is on printed page 19 and the falling factorial is on printed page 20.

## Definitions and assumptions

    The rows, columns and symbols have fixed labels. A Latin rectangle is an array with entries in $\{1,\ldots,n\}$ in which no symbol repeats within a row or within a column. The empty rectangle is counted once, so $L(0,n)=1$.
    
    The falling factorial is
    $$
    [n;k]=\prod_{j=0}^{k-1}(n-j),\qquad [n;0]=1.
    $$
    The same two constants must work for all admissible pairs, including $k=0$ and the square case $k=n$.
