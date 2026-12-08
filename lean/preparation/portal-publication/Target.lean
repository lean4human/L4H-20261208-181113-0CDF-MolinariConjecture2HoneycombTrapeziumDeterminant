import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Nat.Choose.Basic

/-- The sites in rows `k` through `n`, with an offset row index and a site index. -/
abbrev MolinariTrapezium.Site (k n : ℕ) :=
  Σ row : Fin (n + 1 - k), Fin (2 * (row.val + k) + 1)

/-- Entries of the diagonal block in source row `m`. -/
def MolinariTrapezium.horizontal {R : Type*} [CommRing R]
    (x y : ℕ → R) (m s t : ℕ) : R :=
  if m = 0 then x 0 + y 0
  else if s + 1 = t ∨ t + 1 = s then 1
  else if s = 0 ∧ t = 2 * m then y m
  else if s = 2 * m ∧ t = 0 then x m
  else 0

/-- Entries of the block with matrix rows in source row `m` and columns in row `m-1`. -/
def MolinariTrapezium.vertical {R : Type*} [CommRing R] (s t : ℕ) : R :=
  if s % 2 = 1 ∧ s = t + 1 then 1 else 0

/-- The Hückel matrix of the retained sites, using source rows in increasing order. -/
def MolinariTrapezium.huckel {R : Type*} [CommRing R] (k n : ℕ) (x y : ℕ → R) :
    Matrix (Site k n) (Site k n) R := fun a b =>
  let m := a.1.val + k
  let l := b.1.val + k
  if m = l then horizontal x y m a.2.val b.2.val
  else if m = l + 1 then vertical a.2.val b.2.val
  else if l = m + 1 then vertical b.2.val a.2.val
  else 0

/-- The reduced Pascal matrix of §5, with the source rows ordered from `n` down to `k`. -/
def MolinariTrapezium.reducedPascal {R : Type*} [CommRing R]
    (k n : ℕ) (x y : ℕ → R) : Matrix (Fin (n + 1 - k)) (Fin (n + 1 - k)) R := fun i j =>
  if i = j then x (n - i.val) + y (n - i.val)
  else if i.val < j.val then
    (-1 : R) ^ (j.val - i.val) * (Nat.choose (n - i.val) (j.val - i.val) : R) * y (n - i.val)
  else (Nat.choose (n - j.val) (i.val - j.val) : R) * x (n - j.val)

/-- Molinari, arXiv:2206.14428v2, §5, Conjecture 2. -/
def wishpool_target_prop : Prop :=
  ∀ (R : Type) [CommRing R] (k n : ℕ), k ≤ n → ∀ (x y : ℕ → R),
    (MolinariTrapezium.huckel k n x y).det = (MolinariTrapezium.reducedPascal k n x y).det
