-- trureturing-ref: 9bab5c7c2519d9d1788252cc833805f4da5c33fa
import Target
import D5.S3.Combinatorics.Graph.HoneycombTrapeziumHuckelDeterminant

private theorem molinariHuckel_eq {R : Type} [CommRing R] (k n : ℕ) (x y : ℕ → R) :
    MolinariTrapezium.huckel k n x y =
      D5.S3.Combinatorics.Graph.HoneycombTrapeziumHuckelDeterminant.huckel k n x y := by
  apply Matrix.ext
  intro a b
  simp only [MolinariTrapezium.huckel,
    D5.S3.Combinatorics.Graph.HoneycombTrapeziumHuckelDeterminant.huckel,
    D5.S3.Combinatorics.Graph.HoneycombTrapeziumHuckelDeterminant.sourceTriangle,
    Matrix.submatrix_apply, Fin.mk.injEq]
  rfl

private theorem molinariPascal_eq {R : Type} [CommRing R] (k n : ℕ) (x y : ℕ → R) :
    MolinariTrapezium.reducedPascal k n x y =
      D5.S3.Combinatorics.Graph.HoneycombTrapeziumHuckelDeterminant.reducedPascal k n x y := rfl

theorem wishpool_solution : wishpool_target_prop := by
  intro R inst k n hkn x y
  rw [molinariHuckel_eq, molinariPascal_eq]
  exact D5.S3.Combinatorics.Graph.HoneycombTrapeziumHuckelDeterminant.result R k n hkn x y
